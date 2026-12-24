<#--
 ### '/' API调用 do or did
 ### '#' 覆盖页 goto
 ### '%' 侧边页 goto
 ### '$' 正常页 goto
 ### '^' 弹出式（对话框）open
 ### ‘@’ 对页面上的组件
 -->

<#--
 ###############################################################################
 ### 获取受参数影响的响应式组件 (Get Reactive Widgets For Param)
 ### 
 ### 该方法用于筛查指定页面中，其数据源 URL 包含特定查询变量（参数）的组件集合。
 ### 当这些参数发生变化时，相关的组件通常需要重新加载数据。
 ### 
 ### @param variable  待检测的依赖参数变量名称 (String)
 ### @param page      当前页面对象，用于获取下属 widgets 集合 (Object)
 ### @return          与该参数存在响应式数据依赖的组件数组 (Sequence)
 ###############################################################################
 -->
<#function get_reactive_widgets variable page>
  <#local retVal = []>
  <#list page.widgets as widget>
    <#if widget.value("data") == ""><#continue></#if>
    <#local url = valuebase.url(widget.value("data"))>
    <#if url.containVariable(variable)>
      <#local retVal += [widget]>
    </#if>
  </#list>
  <#return retVal>
</#function>

<#--
 ###############################################################################
 ### 获取组件的数据源定义 (Get Data Source Definition from Widget)
 ### 
 ### 优先获取传入组件自身绑定的有效数据源（data）定义；
 ### 若当前组件未直接定义 data，则基于其组件 ID 全局遍历应用中所有页面的下属组件，
 ### 回溯检索具有相同 ID 且包含有效数据源定义的组件并返回其值。
 ### 
 ### 异常中断场景：
 ### 1. 当前组件未配置 data 且缺少 ID 属性。
 ### 2. 全局遍历后仍未找到匹配该 ID 且包含有效 data 定义的组件。
 ### 
 ### @param widget    目标组件对象 (Object)
 ### @return         匹配组件所绑定的数据源定义内容 (String)
 ###############################################################################
 -->
<#function get_data_from_widget widget>
  <#if widget.value("data") != "">
    <#return widget.value("data")>
  </#if>
  <#if !widget.id??>
    <#stop "组件没有定义ID，无法获取Data定义，请检查Guidbase模型定义">
  </#if>
  <#list app.pages as page>
    <#list page.widgets as w>
      <#if w.id?? && w.id == widget.id && w.value("data") != "">
        <#return w.value("data")>
      </#if>
    </#list>
  </#list>
  <#stop "在这个ID（${(widget.id)!'空/未定义'}）下没有找到任何的Data定义，请检查Guidbase模型定义">
</#function>

<#--
 ###############################################################################
 ### 生成组件数据加载方法名 (Generate Widget Load Method Name)
 ### 
 ### 根据组件类型（widget.type）和唯一标识（widget.id），生成符合命名规范的
 ### 后端/前端数据加载或初始化方法名称。
 ### 
 ### 命名后缀规则：
 ### - 列表/网格/表格类组件 => "load[WidgetId]Rows" （多行数据）
 ### - 基础/展示表单类组件   => "load[WidgetId]Data" （单条数据对象）
 ### - 日历日程类组件       => "load[WidgetId]Cells"（网格/单元格数据）
 ### - 数据图表类组件       => "load[WidgetId]Conf" （配置与报表数据）
 ### 
 ### @param widget  目标组件对象 (Object)
 ### @return       对应的数据加载方法名，不匹配已知类型时返回空字符串 (String)
 ###############################################################################
 -->
<#function name_widget_method_load widget>
  <#if widget.type == "list_view">
    <#return naming.nameVariable("load_" + widget.id + "_rows")>; 
  <#elseif widget.type == "split_list">
    <#return naming.nameVariable("load_" + widget.id + "_groups")>; 
  <#elseif widget.type == "paged_table">
    <#return naming.nameVariable("load_" + widget.id + "_rows")>; 
  <#elseif widget.type == "paged_grid">
    <#return naming.nameVariable("load_" + widget.id + "_rows")>;      
  <#elseif widget.type == "excel_form">
    <#return naming.nameVariable("load_" + widget.id + "_rows")>; 
  <#elseif widget.type == "entry_form">
    <#return naming.nameVariable("load_" + widget.id + "_data")>; 
  <#elseif widget.type == "display_form">
    <#return naming.nameVariable("load_" + widget.id + "_data")>;  
  <#elseif widget.type == "official_form">
    <#return naming.nameVariable("load_" + widget.id + "_data")>; 
  <#elseif widget.type == "calendar">
    <#return naming.nameVariable("load_" + widget.id + "_cells")>;  
  <#elseif widget.type == "chart">
    <#return naming.nameVariable("load_" + widget.id + "_conf")>; 
  </#if>
  <#return "">
</#function>

<#--
 ###############################################################################
 ### 生成按钮事件方法名称 (Generate Button Method Name)
 ### 
 ### 根据按钮对象的 ID，生成对应的事件处理方法（Handler）名称。
 ### 通常用于前端代码生成中，动态绑定按钮的点击或其他事件监听函数。
 ### 
 ### 命名生成规则：
 ### - 拼接固定前缀 "handle" 字符。
 ### - 结合 js.nameType 将按钮 ID 转换为符合规范的类型名称格式（如首字母大写）。
 ### - 示例：若按钮 ID 为 "submit_form"，生成的名称通常为 "handleSubmitForm"。
 ### 
 ### @param button  目标按钮对象 (Object)
 ### @return       生成的事件处理方法名称 (String)
 ###############################################################################
 -->
<#function name_button_method button>
  <#local ret = "handle">
  <#local action = valuebase.action(button.value("action"))>
  <#if action.resource?? && (action.method!"") == "save">
    <#if action.resource == "self">
      <#return "handle" + js.nameType(button.page.id) + js.nameType(action.method)>
    </#if>
    <#return "handle" + js.nameType(action.resource) + js.nameType(action.method)>
  </#if>
  <#return "handle" + js.nameType(button.id)>
</#function>

<#--
 ###############################################################################
 ### 获取输入项变量名称 (Get Input Variable Name)
 ### 
 ### 根据输入项（input）及其容器（container）的类型，生成对应的前端变量访问路径。
 ### 用于在前端代码中区分和绑定查询条件输入项与常规数据输入项的变量。
 ### 
 ### 容器类型与命名规则：
 ### - 容器类型为 "criteria_form" => "[containerId]Crit.[inputId]" （查询条件变量）
 ### - 其他容器类型              => "[containerId]Data.[inputId]" （常规数据变量）
 ### 
 ### @param input  目标输入项对象 (Object)
 ### @return       生成的变量路径名称 (String)
 ###############################################################################
 -->
<#function name_input_variable input>
  <#if input.container.type == "criteria_form">
    <#return js.nameVariable(input.container.id) + "Crit." + js.nameVariable(input.id)>
  <#else>
    <#return js.nameVariable(input.container.id) + "Data." + js.nameVariable(input.id)>
  </#if>
</#function>

<#--
 ###############################################################################
 ### 获取按钮样式变体 (Get Button Style Variant)
 ### 
 ### 根据按钮对象中的动作类型（action），返回对应的 UI 样式变体名称。
 ### 用于动态绑定前端组件的颜色和视觉风格。
 ### 
 ### 动作与样式映射规则：
 ### - "reset"  => "warning" （警告/重置操作）
 ### - "save"   => "primary" （主色/保存操作）
 ### - "search" => "success" （成功/查询操作）
 ### - "edit"   => "success" （成功/编辑操作）
 ### - "remove" => "danger"  （危险/删除操作）
 ### - 其他动作 => "default" （默认基础样式）
 ### 
 ### @param button  目标按钮对象 (Object)
 ### @return       对应的样式变体名称 (String)
 ###############################################################################
 -->
<#function get_button_variant button>
  <#if button.container.children?size == 1>
    <#return "primary">
  </#if>
  <#local action = valuebase.action(button.value("action"))>
  <#if action.method??>
    <#local method = action.method>
    <#if method == "reset" || method == "clear">
      <#return "warning">
    <#elseif method == "save">
      <#return "primary">
    <#elseif method == "search">
      <#return "primary">  
    <#elseif method == "edit">
      <#return "primary">
    <#elseif method == "open">
      <#return "success">  
    <#elseif method == "remove" || method == "delete">
      <#return "danger">
    <#elseif method == "close" || method == "cancel">
      <#return "warning">      
    </#if>
  <#elseif action.type?? && action.type.name() == "DRAWER">
    <#return "success">
  <#elseif action.type?? && action.type.name() == "DIALOG">
    <#return "primary">
  <#elseif action.type?? && action.type.name() == "SHEET">
    <#return "warning">    
  <#elseif action.type?? && action.type.name() == "GOTO">
    <#return "success">  
  </#if>
  <#return "default">  
</#function>

<#--
 ###############################################################################
 ### 获取动作关联的组件 (Get Action Widget)
 ### 
 ### 根据按钮对象中的动作（action），获取并返回对应的页面组件（Widget）。
 ### 用于动态定位和操作与该按钮绑定的 UI 元素。
 ### 
 ### 查找与定位规则：
 ### - 优先从按钮中解析出 action 对象。
 ### - 若 action 存在 "resource" 属性，则优先通过该资源 ID 查找并返回组件。
 ### - 若无 "resource" 属性，则退而使用 "path" 属性的值进行组件查找与返回。
 ### 
 ### @param button  目标按钮对象 (Object)
 ### @return       对应的页面组件对象 (Widget Object)
 ###############################################################################
 -->
<#function get_action_widget button>
  <#local action = valuebase.action(button.value("action"))>
  <#if action.resource??>
    <#return button.page.byId(action.resource)>
  <#else>
    <#return button.page.byId(action.path)>
  </#if>
</#function>

<#--
 ###############################################################################
 ### 判断是否包含加载更多 (Check If Page Has Load More)
 ### 
 ### 根据页面对象中的 "containers" 和 "children" 属性，判断该页面是否支持加载更多功能。
 ### 主要用于检测页面底部是否为可滚动的列表或网格视图。
 ### 
 ### 查找与定位规则：
 ### - 检查页面的容器数量，若 "containers" 数量大于 1，则直接返回 false。
 ### - 获取页面的最后一个子元素 ("children" 列表中的最后一项)。
 ### - 若最后一个子元素的类型 ("type") 为 "list_view" 或 "grid_view"，则返回 true，否则返回 false。
 ### 
 ### @param page  页面对象 (Object)
 ### @return      是否支持加载更多 (Boolean)
 ###############################################################################
 -->
<#function has_loading_more page>
  <#if (page.containers?size > 1)>
    <#return false>
  </#if>
  <#local lastChild = page.children[page.children?size - 1]>
  <#if lastChild.type == "list_view" || lastChild.type == "grid_view">
    <#return true>
  </#if>
  <#return false>
</#function>

<#--
 ###############################################################################
 ### 判断页面是否包含按钮组件 (Check If Page Has Buttons)
 ### 
 ### 遍历页面对象中的子元素列表（children），检查是否存在类型为 "buttons" 的组件。
 ### 主要用于检测当前页面是否需要渲染底部操作栏或预留底部按钮安全区域。
 ### 
 ### 查找与匹配规则：
 ### - 遍历当前页面对象下的所有直接子组件 ("children" 列表)。
 ### - 检查子组件的类型 ("type") 是否等于 "buttons"。
 ### - 若遍历过程中匹配到该类型的组件，则立即终止遍历并返回 true。
 ### - 若遍历结束仍未找到任何 "buttons" 组件，则返回 false。
 ### 
 ### @param page  页面对象 (Object)
 ### @return      是否包含按钮组件 (Boolean)
 ###############################################################################
 -->
<#function has_page_buttons page>
  <#list page.children as child>
    <#if child.type == "buttons">
      <#return true>
    </#if>
  </#list>
  <#return false>
</#function>

<#--
 ###############################################################################
 ### 获取页面关联资源对象 (Get Page Resource Object)
 ### 
 ### 遍历页面中的组件列表，获取首个包含有效数据（"data"）的组件所关联的资源。
 ### 
 ### 查找与定位规则：
 ### - 依次遍历页面对象（page）中的组件列表（widgets）。
 ### - 检查每个组件的 "data" 属性，如果该属性值为空，则跳过当前组件。
 ### - 遇到首个包含非空 "data" 属性的组件时，解析该数据的 URL 并返回对应的资源（resource）。
 ### 
 ### @param page  页面对象 (Object)
 ### @return      解析后的资源对象或路径，若未找到有效数据则返回空 (Resource Object / Null)
 ###############################################################################
 -->
<#function get_page_object page>
  <#list page.widgets as widget>
    <#if widget.value("data") == ""><#continue></#if>
    <#return valuebase.url(widget.value("data")).resource>
  </#list>
</#function>

<#--
 ###############################################################################
 ### 获取加载更多组件 (Get Load More Widget)
 ### 
 ### 遍历页面中的组件，寻找第一个类型为列表视图（list_view）或分页网格（paged_grid）
 ### 且包含有效数据的组件对象。
 ### 
 ### 查找与定位规则：
 ### - 依次遍历页面对象（page）中的组件列表（widgets）。
 ### - 检查组件的 "data" 属性，若值为空字符串则忽略并继续。
 ### - 评估组件的类型（type），若为 "list_view" 或 "paged_grid"，则返回该组件。
 ### 
 ### @param page  页面对象 (Object)
 ### @return      符合条件的加载更多组件对象，若未找到则无返回值 (Widget Object / Null)
 ###############################################################################
 -->
<#function get_loading_more_widget page>
  <#list page.widgets as widget>
    <#if widget.value("data") == ""><#continue></#if>
    <#if widget.type == "list_view" || widget.type == "paged_grid">
      <#return widget>
    </#if>
  </#list>
</#function>

<#--
 ###############################################################################
 ### 获取可标识的组件 (Get Identifiable Widget)
 ### 
 ### 遍历组件的子元素，寻找第一个类型为隐藏（hidden）的子组件。
 ### 若未找到符合条件的子组件，则返回一个包含默认占位 ID 的对象。
 ### 
 ### 查找与定位规则：
 ### - 依次遍历传入组件对象（widget）中的子组件列表（children）。
 ### - 使用安全运算符 `![]` 处理子组件列表，避免因属性为空或未定义而触发异常。
 ### - 评估每个子组件的类型（type），若为 "hidden"，则返回该子组件。
 ### - 若遍历完毕仍未找到符合条件的子组件，则返回默认占位符对象 `{'id': 'TODO'}`。
 ### 
 ### @param widget  父组件对象 (Object)
 ### @return        隐藏类型的子组件或默认占位对象 (Object)
 ###############################################################################
 -->
<#function get_widget_identifiable widget>
  <#list widget.children![] as child>
    <#if child.type == 'hidden'>
      <#return child>
    </#if>
  </#list>
  <#return {'id': 'TODO'}>
</#function>

<#--
 ###############################################################################
 ### 获取主页面 (Get Main Page)
 ### 
 ### 遍历页面列表，寻找并返回被设定为主页（首页）的页面对象。
 ### 若未明确指定主页，则默认将列表中的第一个页面视为主页返回。
 ### 
 ### 查找与定位规则：
 ### - 依次遍历页面对象列表（pages）。
 ### - 检查每个页面的 "main" 配置属性值（通过 page.value("main") 获取）。
 ### - 若该配置值不为空，则判定该页面为主页，并立即返回该页面对象。
 ### - 若所有页面均未配置主页属性，作为兜底策略，默认返回列表中的第一个页面（pages[0]）。
 ### 
 ### @param app    应用程序对象
 ### @return       被选定为主页的页面对象 (Page Object)
 ###############################################################################
 -->
<#function get_main_page app>
  <#list app.pages as page>
    <#if page.value("main") != "">
      <#return page>
    </#if>
  </#list>
  <#return app.pages[0]>
</#function>

<#--
 ###############################################################################
 ### 获取指定页面 (Get Specific Page)
 ### 
 ### 根据页面名称在应用中检索并返回对应的页面对象。
 ### 常用于页面跳转配置解析、特定页面属性查询等业务场景。
 ### 
 ### 查找与定位规则：
 ### - 依次遍历应用对象（app）中的页面列表（pages）。
 ### - 将每个页面的名称（name）与目标页面名称（pageName）进行比对。
 ### - 一旦名称完全匹配，立即返回该页面对象。
 ### - 若遍历完毕仍未找到匹配的页面，则无返回值（默认返回空）。
 ### 
 ### @param app       应用对象 (App Object)
 ### @param pagename  目标页面名称 (String)
 ### @return          匹配的页面对象，若未找到则无返回值 (Page Object / Null)
 ###############################################################################
 -->
<#function get_page app panename>
  <#list app.pages as page>
    <#if page.name == panename>
      <#return page>
    </#if>
  </#list>
</#function>

<#--
 ###############################################################################
 ### 获取组件绑定的枚举引用 (Get Widget Enum Reference)
 ### 
 ### 检查指定组件绑定的数据源是否属于枚举类型（即以 "enum[" 开头）。
 ### 若为枚举类型，则通过系统类型库解析其对应的枚举选项列表；
 ### 当解析结果存在且仅包含唯一一个枚举项时，提取并返回该枚举项的引用。
 ### 
 ### @param widget  目标组件对象 (Widget Object)
 ### @return        单一枚举项引用；若非枚举或选项数不为 1 则返回空 (Single Enum Option Reference, or null/undefined)
 ###############################################################################
 -->
<#function get_widget_enum_ref widget>
  <#if widget.value("data")?starts_with("enum[")>
    <#local opts = typebase.enumtype(widget.value("data"))>
    <#if opts?size == 1>
      <#return opts?first>
    </#if>
  </#if>
</#function>

<#--
 ###############################################################################
 ### 获取组件绑定的枚举选项列表 (Get Widget Enum Option List)
 ### 
 ### 检查指定组件绑定的数据源是否属于枚举类型（即以 "enum[" 开头）。
 ### 若为枚举类型，则通过系统类型库解析其对应的全部枚举选项列表；
 ### 当选项数量不为 1 时（即多候选值场景，如下拉框、单选/多选组），返回完整的枚举选项序列；
 ### 若非枚举类型或仅包含单一项，则默认返回空序列 []。
 ### 
 ### @param widget  目标组件对象 (Widget Object)
 ### @return        枚举选项序列；若非多选项枚举则返回空序列 (Sequence of Enum Options, or empty sequence [])
 ###############################################################################
 -->
<#function get_widget_enum_vals widget>
  <#if widget.value("data")?starts_with("enum[")>
    <#local opts = typebase.enumtype(widget.value("data"))>
    <#if opts?size != 1>
      <#return opts>
    </#if>
  </#if>
  <#return []>
</#function>

<#--
 ###############################################################################
 ### 获取页面所需的所有参数名称 (Get All Parameter Names Required by the Page)
 ### 
 ### 遍历指定页面中的所有组件，解析其数据源绑定的 URL 路径，
 ### 提取并去重所有查询参数（Query Parameters），以便在页面初始化或跳转时声明对应的路由参数。
 ### 
 ### @param page  页面对象 (Page Object)
 ### @return      该页面所有去重后的路由/查询参数名称序列 (Sequence of Unique Parameter Keys)
 ###############################################################################
 -->
<#function get_page_params page>
  <#local ret = {}>
  <#list page.widgets as widget>
    <#local data = widget.value("data")>
    <#if data == ""><#continue></#if>
    <#local url = valuebase.url(data)>
    <#list url.params as param>
      <#local ret += {param.name: param}>
    </#list>
  </#list>
  <#return ret?values>
</#function>


<#--
 ###
 ###
 ###
 -->
<#function type_widget widget framework>
  <#local widgetsDelphi = {'text':'TEdit', 'button':'TButton', 'form':'TGroupBox'}>
  <#local widgetsFrameworks = {'delphi': widgetsDelphi}>
  <#local ret = widgetsFrameworks[framework][widget.type]!>
  <#return ret>
</#function>

<#function get_tab_order widgetId page>
  <#local ret = 0>
  <#list page.pageWidgets as pageWidget>
    <#if !pageWidget.id??><#continue></#if>
    <#if pageWidget.id == widgetId>
      <#return ret>  
    <#else>
      <#local ret = ret + 1>
    </#if> 
  </#list>
  <#stop '在页面部件中没有找到指定的部件：' + widgetId>
</#function>

<#function name_widget_variable widget>
  <#local id = widget.id>
  <#return naming.nameVariable(id)>
</#function>

<#--
 ### Gets the widget width.
 ###
 ### @param widget
 ###        the widget defined in guidbase
 ###
 ### @return the widget width
 -->
<#function get_widget_width position>
  <#if (position.size.width <= 0)><#return 12></#if>
  <#return (position.size.width / 100 * 12)?round>
</#function>

<#--
 ###############################################################################
 ### 公共函数
 ###############################################################################
 -->
 
<#function values_to_options_values values>
  <#if values == "[]">
    <#return []>
  </#if>  
  <#local str = values?substring(1,values?length-1)> 
  <#local strs = str?split(",")>
  <#local ret = []>
  <#list strs as s>
    <#local ss = s?split(":")>
    <#local ret += [{"value":ss[0]?trim,"text":ss[1]?trim}]>
  </#list>  
  <#return ret>
</#function>
 
<#function camel_to_snake str sep>
  <#local ret = "">
  <#list 0..str?length-1 as index>
    <#local char = str?substring(index, index+1)>
    <#if char?is_string && char?upper_case != char?lower_case && char == char?upper_case>
      <#local ret = ret + sep + char?lower_case>
    <#else>
      <#local ret = ret + char>
    </#if>
  </#list>
  <#if ret?starts_with(sep)>
    <#assign ret = ret?substring(1)>
  </#if>
  <#return ret>
</#function>
 
<#function has_toolbar_of_widget widget>
  <#list widget.widgets as child>
    <#if child.type?? && child.type == "toolbar">
      <#return true>
    </#if>
  </#list>
  <#return false>
</#function> 

<#function get_toolbar_of_widget widget>
  <#list widget.widgets as child>
    <#if child.type?? && child.type == "toolbar">
      <#return child>
    </#if>
  </#list>
</#function> 

<#function rename_widget_id widget>
  <#if !widget.id??><#return "unknown_id"></#if>
  <#return widget.id?replace("_id", "_name")?replace("_code", "_name")>
</#function>

<#function rename_widget_id widget>
  <#if !widget.id??><#return "unknown_id"></#if>
  <#return widget.id?replace("_id", "_name")?replace("_code", "_name")>
</#function>

<#function remake_column_width width>
  <#if width?length == 1><#return "0" + width></#if>
  <#return width>
</#function>

<#--
 ### Gets the ancestor widget which has id value for the given widget.
 ###
 ### @param parent
 ###        the parent widget
 ### 
 ### @return the parent widget for this widget
 -->
<#function get_widget_ancestor parent>
  <#if !parent??><#return ''></#if>
  <#local id = parent.id!>
  <#if id != ''>
    <#return parent>
  </#if>
  <#return get_widget_ancestor(parent.parent)>
</#function>

<#function url_to_method_name url>
  <#local ret = "">
  <#if url?starts_with("/")>
    <#local ret = ret + "do_">
    <#local atIndex = url?index_of('@')>
    <#local dollarIndex = url?index_of('$')>
    <#local widgetName = "">
    <#if atIndex != -1>
      <#if dollarIndex == -1>
        <#local widgetName = url?substring(atIndex+1)>
      <#else>
        <#local widgetName = url?substring(atIndex+1,dollarIndex)>
      </#if>
      <#local url = url?substring(0, atIndex)>
    </#if>
    <#if url?index_of("?") != -1>
      <#local url = url?substring(0, url?index_of("?"))>
    </#if>
    <#local action = url?substring(url?last_index_of("/")+1)>
    <#if widgetName == "">
      <#local ret += action>
    <#else>
      <#local ret += action + "_" + widgetName>
    </#if>
    <#return ret>
  </#if>
  <#if url?index_of("?") != -1>
    <#local url = url?substring(0, url?index_of("?"))>
  </#if>
  <#if url?starts_with("%") || url?starts_with("#") || url?starts_with("$")>
    <#local ret = ret + "goto_">
    <#local url = url?substring(1)>
  <#elseif url?starts_with("$")>
    <#local ret = ret + "goto_">
    <#local url = url?substring(1)>
    <#if url?index_of(")") != -1>
      <#local url = url?substring(url?index_of(")") + 1)>
    </#if>
  <#elseif url?starts_with("^")>  
    <#local ret = ret + "open_">
    <#local url = url?substring(1)>
  </#if>
  <#local strs = url?split("/")>
  <#if strs?size == 1>
    <#local ret += strs[0]>
    <#return ret>
  </#if>
  <#if (strs?size >= 3)>
    <#list 1..(strs?size-1) as index>
      <#if ret != "goto_" && ret != "do_">
        <#local ret += "_">
      </#if>  
      <#local ret += strs[index]>
    </#list>
    <#return ret>
  </#if>
  <#local ret = ret + strs[strs?size - 1] + "_">
  <#local ret = ret + strs[strs?size - 2]>
  <#return ret>
</#function>

<#function url_to_method_sdk url>
  <#local ret = "">
  <#if url?starts_with("/")>
    <#if url?index_of("?") != -1>
      <#local url = url?substring(0, url?index_of("?"))>
    </#if>
    <#local atIndex = url?index_of('@')>
    <#if atIndex != -1>
      <#local url = url?substring(0, atIndex)>
    </#if>
    <#local dollarIndex = url?index_of('$')>
    <#if dollarIndex != -1>
      <#local url = url?substring(0, dollarIndex)>
    </#if>
    <#local strs = url?split("/")>
    <#return strs[strs?size-1] + "_" + strs[strs?size-2]>
  </#if>
  <#return ret>
</#function>

<#function url_to_page_name url>
  <#local method = url_to_method_name(url)>
  <#return method?replace("goto_", "page_")?replace("do_", "page_")>
</#function>

<#function url_to_api_url url>
  <#if !url?starts_with("/")>
    <#return "">
  </#if>
  <#if url?index_of("?") != -1>
    <#return url?substring(0, url?index_of("?"))>
  </#if>
  <#local atIndex = url?index_of('@')>
  <#if atIndex != -1>
    <#return url?substring(0, atIndex)>
  </#if>
  <#local dollarIndex = url?index_of('$')>
  <#if dollarIndex != -1>
    <#return url?substring(0, dollarIndex)>
  </#if>
  <#return url>
</#function>

<#function url_to_page_path url>
  <#if url?starts_with("/")>
    <#if url?index_of("$") == -1>
      <#return "">
    </#if>
    <#return url?substring(url?index_of("$")+1)>
  </#if>
  <#if url?index_of("?") != -1>
    <#local url = url?substring(0, url?index_of("?"))>
  </#if>
  <#if url?starts_with("%") || url?starts_with("#") || url?starts_with("^")>
    <#return url?substring(1)>
  <#elseif url?starts_with("$")>
    <#if url?index_of(")") != -1>
      <#return url?substring(url?index_of(")") + 1)>
    <#else>  
      <#return url?substring(1)>
    </#if>
  </#if>  
  <#return url>
</#function>

<#function url_to_container url>
  <#if !url?starts_with("$")><#return "unknown"></#if>
  <#if url?index_of("(") != -1 && (url?index_of(")") > url?index_of("("))>
    <#return url?substring(url?index_of("(") + 1, url?index_of(")"))>
  </#if>
  <#return "unknown">
</#function>

<#function page_id_to_page_name pageId>
  <#local strs = pageId?split("/")>
  <#if (strs?size >= 3)>
    <#local ret = "">
    <#list 1..(strs?size-1) as index>
      <#if ret != "">
        <#local ret += "_">
      </#if>  
      <#local ret += strs[index]>
    </#list>
    <#return ret>
  </#if>
  <#return pageId>
</#function>

<#function page_id_to_module pageId>
  <#local strs = pageId?split("/")>
  <#if (strs?size >= 3)>
    <#return strs[0]>
  </#if>
  <#return "">
</#function>


<#-- 
 ### 处理url表达式
 -->
<#function get_uri_from_url url>
  <#if url?starts_with("%") || url?starts_with("#") || url?starts_with("$")  || url?starts_with("^") || url?starts_with("@")>
    <#local url = url?substring(1)>
  </#if>
  <#local indexOfParams = url?index_of("?")>
  <#local ret = []>
  <#if indexOfParams == -1>
    <#return url?substring(0)>
  </#if>
  <#return url?substring(0, indexOfParams)>
</#function>

<#function get_object_from_url url>
  <#if url?starts_with("%") || url?starts_with("#") || url?starts_with("$") || url?starts_with("^") || url?starts_with("@")>
    <#local url = url?substring(1)>
  </#if>
  <#local strs = url?split("/")>
  <#return strs[strs?size - 2]>
</#function>

<#-- 
 ### 处理object表达式
 -->
<#function get_module_from_object object>
  <#local strs = object?split("/")>
  <#if strs?size == 1>
    <#return "module">
  </#if>
  <#return strs[strs?size - 2]>
</#function>

<#function get_app_from_object object>
  <#local strs = object?split("/")>
  <#if (strs?size <= 2)>
    <#return "stdbiz">
  </#if>
  <#return strs[strs?size - 3]>
</#function>

<#function get_object_from_object object>
  <#local strs = object?split("/")>
  <#return strs[strs?size - 1]>
</#function>

<#function get_params_from_url url>
  <#local indexOfParams = url?index_of("?")>
  <#local ret = []>
  <#if indexOfParams == -1>
    <#return ret>
  </#if>
  <#local strParams = url?substring(indexOfParams + 1)>
  <#local params = strParams?split("&")>
  <#list params as param>
    <#local strs = param?split("=")>
    <#if strs?size == 1>
      <#local ret = ret + [{"name": strs[0]}]>
    <#else>
      <#local ret = ret + [{"name": strs[0], "value": strs[1]}]>
    </#if>
  </#list>
  <#return ret>
</#function>

<#function get_url_from_tile widget>
  <#if widget.options["url"]??>
    <#return widget.options["url"]>
  </#if>
  <#list widget.widgets as child>
    <#if child.options["url"]??>
      <#return child.options["url"]>
    </#if>
  </#list>
  <#return "">
</#function> 

<#--
 ###############################################################################
 ### 根据属性名从磁贴中获取子组件 (GET CHILD WIDGET FROM TILE BY PROPERTY)
 ### 
 ### @param widget  父级（Tile）组件对象 (The parent Tile widget object)
 ### @param prop    要查找的目标属性名称 (The property name to look for, e.g., "primary")
 ### @return      匹配的子组件对象 (The matched child widget object, or null if not found)
 ###############################################################################
 -->
<#function get_child_from_tile widget prop>
  <#list widget.children as child>
    <#if (child.options["property"]!"") == prop>
      <#return child>
    </#if>
  </#list>
</#function>

<#--
 ###############################################################################
 ### 检查磁贴是否包含指定属性或类型的子组件 (CHECK IF TILE CONTAINS CHILD WIDGET)
 ### 
 ### @param widget  父级（Tile）组件对象 (The parent Tile widget object)
 ### @param prop    要匹配的目标属性名或组件类型 (The property name or widget type to match)
 ### @return        包含返回 true，否则返回 false (True if matched child exists, false otherwise)
 ###############################################################################
 -->
<#function has_child_widget widget prop>
  <#list widget.children as child>
    <#if (child.options["property"]!"") == prop>
      <#return true>
    </#if>
    <#if child.type == prop>
      <#return true>
    </#if>
  </#list>
  <#return false>
</#function> 

<#--
 ###############################################################################
 ### 判断组件是否为容器中的最后一个有效业务组件 (CHECK IF WIDGET IS LAST EFFECTIVE ONE)
 ### 
 ### 说明：如果处于容器末尾，或者处于倒数第二位但末尾组件为 "buttons" 按钮栏时，均视为最后一个组件。
 ### (Note: Returns true if it is the last item, or the second to last when the last item is a "buttons" widget)
 ### 
 ### @param widget  待判断的目标组件对象 (The target widget object to evaluate)
 ### @return        符合末尾条件返回 true，否则返回 false (True if it is the last effective widget, false otherwise)
 ###############################################################################
 -->
<#function is_last_widget widget>
  <#list widget.container.children as child>
    <#if child.id?? && child.id == widget.id>
      <#if child?index == widget.container.children?size - 1>
        <#return true>
      <#elseif child?index == widget.container.children?size - 2>
        <#if widget.container.children?last.type == "buttons">
          <#return true>
        </#if>
      </#if>
    </#if>
  </#list>
  <#return false>
</#function> 

<#function estimate_height_of_tile widget>
  <#local ret = 76>
  <#if get_child_from_tile(widget, "secondary")??>
    <#local ret = 76>
  </#if>
  <#if get_child_from_tile(widget, "image")??>
    <#local ret = 64>
  </#if>
  <#if get_child_from_tile(widget, "avatar")??>
    <#local ret = 72>
  </#if>
  <#if get_child_from_tile(widget, "tertiary")??>
    <#local ret = 78>
  </#if>
  <#-- TODO -->
  <#return ret>
</#function>

<#function get_clickable_from_tile widget>
  <#if widget.options["url"]??>
    <#return widget>
  </#if>
  <#list widget.widgets as child>
    <#if child.options["url"]??>
      <#return child>
    </#if>
  </#list>
</#function>

<#function state_params_in_url params>
  <#local ret = "?">
  <#list params as param>
    <#if ret != "?">
      <#local ret += "&">
    </#if>
    <#local ret += param.name>
    <#if param.value??>
      <#local ret += "=" + param.value>
    </#if>
  </#list>
  <#if ret == "?">
    <#return "">
  </#if>
  <#return ret>  
</#function>

<#function state_params_with_values_in_url params holder>
  <#local ret = "?">
  <#list params as param>
    <#if ret != "?">
      <#local ret += "&">
    </#if>
    <#local ret += param.name + "=${" + holder + "." + param.name + "}">
  </#list>
  <#if ret == "?">
    <#return "">
  </#if>
  <#return ret>  
</#function>

<#function pluralize_widget_object widget>
  <#local plural = widget.options["plural"]!"">
  <#local url = widget.options["url"]!"module/object/action">
  <#local objname = get_object_from_url(url)>
  <#if objname == "object" && widget.options["object"]??>
    <#local objname = widget.options["object"]>
  </#if>
  <#if plural == "">
    <#return objname + "s">
  </#if>
  <#return plural>
</#function>

<#function pluralize_object objname>
  <#return inflector.pluralize(objname)>
</#function>

<#-- 
 ### Gets object name defined in widget options.
 -->
<#function get_widget_object widget>
  <#local url = widget.options["url"]!"module/object/action">
  <#local objname = get_object_from_url(url)>
  <#if widget.options["object"]??>
    <#return widget.options["object"]>
  </#if>
  <#return objname>
</#function>

<#function get_widget_id_attribute widget>
  <#local url = widget.options["url"]!"module/object/action">
  <#local objname = get_object_from_url(url)>
  <#if widget.options["object"]??>
    <#return widget.options["object"] + "_id">
  </#if>
  <#return objname + "_id">
</#function>

<#-- 
 ### Gets all navigable pages defined in application, and the navigable 
 ### page is relative with bottom tab bar item.
 -->
<#function get_navigable_pages app>
  <#local navs = {}>
  <#list app.pages as page>
    <#if page.options["navigable"]?? && page.options["navigable"] == "true">
      <#local index = page.options["index"]!"9999">
      <#local navs += {index:page}>
    </#if>
  </#list>
  <#local ret = []>
  <#list navs?keys?sort as index>
    <#local ret += [navs[index]]>
  </#list>
  <#return ret>
</#function>

<#-- 
 ### Gets frontend model objects defined from guidbase files.
 ###
 ### @IMPORTANT
 -->
<#function get_frontend_model app>
  <#local existings = {}>
  <#list app.pages as page>
    <#list page.pageWidgets as widget>
      <#if !widget.options["url"]?? && widget.options["url"]?index_of("/") != 0><#continue></#if>
      <#local url = widget.options["url"]>
      <#local objname = guidbase.get_object_from_url(url)>
    </#list>
  </#list>
  <#local ret = []>

  <#return ret>
</#function>