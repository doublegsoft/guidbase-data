<#import "/$/guidbase.ftl" as guidbase>
let sdk
if (typeof sdk === 'undefined') {
  sdk = {};
}
<#assign visited_resources = {}>
<#-- 首先根据MODELBASE定义 -->
<#list model.objects as obj>
  <#list obj.attributes as attr>
    <#if visited_resources[obj.name + "." + attr.name]??><#continue></#if>
    <#if attr.constraint.domainType.name?starts_with("enum[")>
      <#assign visited_resources += {obj.name + "." + attr.name:attr}>
      <#assign opts = typebase.enumtype(attr.constraint.domainType.name)>

sdk.${js.nameVariable(obj.name)}${js.nameType(attr.name)}Options = [{
      <#list opts as opt>
        <#if opt?index != 0>
},{        
        </#if>
  value: '${opt.code}', label: '${opt.text}',
      </#list>
}];

sdk.get${js.nameType(obj.name)}${java.nameType(attr.name)}OptionLabel = function (value) {
  for (let i = 0; i < sdk.${js.nameVariable(obj.name)}${java.nameType(attr.name)}Options.length; i++) {
    if (sdk.${js.nameVariable(obj.name)}${java.nameType(attr.name)}Options[i].value == value) {
      return sdk.${js.nameVariable(obj.name)}${java.nameType(attr.name)}Options[i].label;
    }
  }
  return null;
};

sdk.get${js.nameType(obj.name)}${java.nameType(attr.name)}OptionValue = function (label) {
  for (let i = 0; i < sdk.${js.nameVariable(obj.name)}${java.nameType(attr.name)}Options.length; i++) {
    if (sdk.${js.nameVariable(obj.name)}${java.nameType(attr.name)}Options[i].label == label) {
      return sdk.${js.nameVariable(obj.name)}${java.nameType(attr.name)}Options[i].value;
    }
  }
  return null;
};
    </#if>
  </#list>
</#list>
<#-- 最后才是GUIDBASE定义 -->
<#list app.pages as page>
  <#list page.widgets as widget>
    <#if !widget.id?? || visited_resources[widget.id]??><#continue></#if>
    <#-- 支持的类型 -->
    <#if widget.type != "select" && 
         widget.type != "multiselect" && 
         widget.type != "segments" &&
         widget.type != "cascade">
      <#continue>
    </#if>
    <#if widget.value("data") == ""><#continue></#if>
    <#assign visited_resources += {widget.id: widget}>
    <#if guidbase.get_widget_enum_ref(widget)??>
      <#if widget.type == "cascade">

<#-- TODO: 这个要挪位置 -->
sdk.fetch${js.nameType(widget.id)}OptionLabels = async function (values) {
  return ['第一级','第二级','第三极'];
};
      <#else><#-- select and multiselect -->

sdk.get${js.nameType(widget.id)}OptionLabel = function (value, options) {
  for (let i = 0; i < options.length; i++) {
    if (options[i].value == value) {
      return options[i].label;
    }
  }
  return null;
};

sdk.get${js.nameType(widget.id)}OptionValue = function (label, options) {
  for (let i = 0; i < options.length; i++) {
    if (options[i].label == label) {
      return options[i].value;
    }
  }
  return null;
};      
      </#if>
    <#else>
      <#assign dataExpr = widget.value("data")>
      <#if dataExpr?starts_with("@")><#continue></#if>
      <#if dataExpr?contains(".") && model??>
        <#assign strs = dataExpr?split(".")>
        <#if model.findAttributeByNames(strs[0], strs[1])??>
          <#assign attr = model.findAttributeByNames(strs[0], strs[1])>
          <#assign dataExpr = attr.constraint.domainType.name>
        </#if>
      </#if>
      <#if !dataExpr?starts_with("enum[")><#continue></#if>
      <#assign opts = typebase.enumtype(dataExpr)>

sdk.${js.nameVariable(widget.id)}Options = [{
      <#list opts as opt>
        <#if opt?index != 0>
},{        
        </#if>
  value: '${opt.code}', label: '${opt.text}',
      </#list>
}];

sdk.get${js.nameType(widget.id)}OptionLabel = function (value) {
  for (let i = 0; i < sdk.${js.nameVariable(widget.id)}Options.length; i++) {
    if (sdk.${js.nameVariable(widget.id)}Options[i].value == value) {
      return sdk.${js.nameVariable(widget.id)}Options[i].label;
    }
  }
  return null;
};

sdk.get${js.nameType(widget.id)}OptionValue = function (label) {
  for (let i = 0; i < sdk.${js.nameVariable(widget.id)}Options.length; i++) {
    if (sdk.${js.nameVariable(widget.id)}Options[i].label == label) {
      return sdk.${js.nameVariable(widget.id)}Options[i].value;
    }
  }
  return null;
};
    </#if>
  </#list>
</#list>

export default sdk