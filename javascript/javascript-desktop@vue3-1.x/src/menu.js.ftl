export const MODULE_LIST = [
<#list app.modules as module>
  { key: '${js.nameVariable(module)}', label: '${modules[module]}' },
</#list>  
]

export const MENUS = {
<#assign visited_modules = {}>
<#list app.modules as module>
  ${js.nameVariable(module)}: {
    label: '${modules[module]}',
    sections: [{ 
      title: '${modules[module]}', 
      items: [
  <#--  <#list app.pages as page>
    <#if page.module != module><#continue></#if>      
        { id: '${js.nameFile(page.name)}', label: '${page.title!"页面"}', path: '/${js.nameFile(page.module)}/${js.nameFile(page.name)}', },
  </#list>   -->
  <#list app.pages as page>
    <#if page.module != module><#continue></#if>      
    <#assign found = false>
    <#list app.pages as other>
      <#list other.widgets as widget>
        <#if widget.value("action") == ""><#continue></#if>
        <#assign action = valuebase.action(widget.value("action"))>
        <#if !action.path??><#continue></#if>
        <#if action.path == page.id>
          <#assign found = true>
          <#break>
        </#if>
      </#list>
    </#list>
    <#if found><#continue></#if>
        { id: '${js.nameFile(page.name)}', label: '${page.title!"页面"}', path: '/${js.nameFile(page.module)}/${js.nameFile(page.name)}', },
  </#list> 
      ],
    }],
  },
</#list>   
}
