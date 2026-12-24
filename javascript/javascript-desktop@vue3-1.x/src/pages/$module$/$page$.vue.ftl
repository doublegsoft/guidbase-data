<#if (designSystem!"") == "bnrlike">
<#import "/$/vue3/vue3-bnrlike.ftl" as vue3>
<#elseif (designSystem!"") == "blueprint">
<#import "/$/vue3/vue3-blueprint.ftl" as vue3>
<#elseif (designSystem!"") == "softwire">
<#import "/$/vue3/vue3-softwire.ftl" as vue3>
<#elseif (designSystem!"") == "navypitch">
<#import "/$/vue3/vue3-navypitch.ftl" as vue3>
<#elseif (designSystem!"") == "tada">
<#import "/$/vue3/vue3-tada.ftl" as vue3>
<#else>
<#import "/$/vue3/vue3-default.ftl" as vue3>
</#if>
<#import "/$/guidbase.ftl" as guidbase>
<#import "/$/guidbase4js.ftl" as guidbase4js>
<#assign page = pageDef>
<#global pageVars = {}>
<template>
  <div class="${namespace}-page-body">
<@vue3.print_page_layout page=pageDef indent=4 />
  </div>
<#-- drawers and dialogs -->  
<#list page.widgets as button>
  <#if button.type != "button"><#continue></#if>
  <#assign action = valuebase.action(button.value("action"))>
  <#if !action.type??><#continue></#if>
  <#if action.type.name() == "drawer">
  <${namespace}-drawer v-model="${js.nameVariable(action.resource)}Open">
    <${namespace}-${js.nameFile(action.resource)} />
  </${namespace}-drawer>
    <#elseif action.type.name() == "dialog">
  <${namespace}-dialog v-model="${js.nameVariable(action.resource)}Open" size="lg">
    <${namespace}-${js.nameFile(action.resource)} />
  </${namespace}-dialog>
  </#if>
</#list>
</template>
<script setup>
import { ref, reactive, computed, inject, provide, nextTick, onMounted, onUnmounted } from 'vue'
import { useRoute } from 'vue-router'
import { useBreadcrumb } from '@/composables/useBreadcrumb'
import * as echarts from 'echarts'
<@vue3.print_page_imports page=pageDef />
import sdk from '@/sdk/sdk.js'
import { useFeedback } from '@/composables/useFeedback.js'

defineOptions({
  name: '${js.nameType(page.id)}'
})

const route = useRoute()
const { navigateWithCrumb } = useBreadcrumb()

// 数据加载状态，每页都必须有
const fb = useFeedback()
const isLoading = ref(true)
const props = defineProps({
<#if page.value("data") != "">
  <#assign url = valuebase.url(page.value("data"))>
  <#list url.params as param>
  ${js.nameVariable(param.name)}: null,
  </#list>  
</#if>
})
<@vue3.print_page_variables page=pageDef />
<#list page.widgets as button>
  <#if button.value("action") == ""><#continue></#if>
  <#assign action = valuebase.action(button.value("action"))>
  <#if action.type.name() == "DIALOG" || action.type.name() == "DRAWER">

provide('dialogClose', () => {
  ${java.nameVariable(action.resource)}Open.value = false;
});
  </#if>
</#list>
<@vue3.print_page_methods page=pageDef />
<#--  检查页面是否存在页面级别的保存操作，需要防手抖设计  -->
<#list page.widgets as button>
  <#if button.value("action") == ""><#continue></#if>
  <#assign action = valuebase.action(button.value("action"))>
  <#if (action.method!"") == "save" && (action.resource!"") == "self">

// 保存【${page.title!""}】页面数据
const save${js.nameType(page.id)}Data = async () => {
    <#list page.widgets as form>
      <#if form.type != "entry_form" && form.type != "official_form" && form.type != "excel_form"><#continue></#if>
  save${js.nameType(form.id)}Data();
    </#list>
}

// 防止保存【${page.title!""}】页面数据手抖的变量和函数
const { loading: is${js.nameType(page.id)}Submitting, run: handle${js.nameType(page.id)}Save } = useAsyncLock(save${js.nameType(page.id)}Data)
    <#break>
  </#if>
</#list>

// 页面加载初始化
onMounted(async () => {
<#-- 收集整理所有组件 -->
<#assign optionable_widgets = {}>
<#list app.pages as p>
  <#list p.widgets as widget>
    <#if widget.type != "select" && widget.type != "multiselect" && widget.type != "cascade"><#continue></#if>
    <#if widget.value("data") == ""><#continue></#if><#-- 没有定义数据源 -->
    <#assign dataExpr = widget.value("data")>
    <#if dataExpr?contains(".") && model??>
      <#assign strs = dataExpr?split(".")>
      <#if model.findAttributeByNames(strs[0], strs[1])??>
        <#assign attr = model.findAttributeByNames(strs[0], strs[1])>
        <#assign dataExpr = attr.constraint.domainType.name>
      </#if>
    </#if>
    <#if dataExpr?contains(".")><#continue></#if>
    <#if dataExpr?starts_with("enum[") && dataExpr?contains(":")>
      <#assign opts = typebase.enumtype(dataExpr)>
      <#assign optionable_widgets += {widget.id:{"value":opts,"isRef":false}}>
    <#else>
      <#assign ref = typebase.enumref(dataExpr)>
      <#assign optionable_widgets += {widget.id:{"value":ref,"isRef":true}}>
    </#if>
  </#list>
</#list>
<#assign visited_widgets = {}>
<#-- 前置加载各个选项枚举值 -->
<#list page.widgets as widget>
  <#if !widget.id?? || visited_widgets[widget.id]??><#continue></#if>
  <#if !optionable_widgets[widget.id]??><#continue></#if>
  <#if widget.container.type == "fixed_table" || widget.container.type == "paged_table" || widget.container.type == "paged_grid">
    <#continue>
  </#if>
  <#assign optVal = optionable_widgets[widget.id]>
  <#if widget.type == "select" || widget.type == "multiselect">
    <#if optVal.isRef>
  // 禁止全量带出
  // ${js.nameVariable(widget.id)}Options.value = await sdk.fetch${js.nameType(inflector.pluralize(optVal.value.name))}AsOptions();
    <#else>
  ${js.nameVariable(widget.id)}Options.value = sdk.${js.nameVariable(widget.id)}Options;
    </#if>
  </#if>
</#list>
<#-- 加载页面主要的数据 -->
<#assign visited_widgets = {}>
<#list page.widgets as widget>
  <#if !widget.id?? || visited_widgets[widget.id]??><#continue></#if>
  <#if widget.type == "entry_form" || widget.type == "display_form" || 
       widget.type == "official_form" || widget.type == "hero_card">
  load${js.nameType(widget.id)}Data();
  <#elseif widget.type == "excel_form" || widget.type == "list_view">
  load${js.nameType(widget.id)}Rows();
  <#elseif widget.type == "chart">
  load${js.nameType(widget.id)}Rows();
  <#elseif widget.type == "kpi_chart">
  load${js.nameType(widget.id)}Data();
  <#elseif widget.type == "map_view">
  init${js.nameType(widget.id)}Map();
  </#if>
</#list>
<#-- 后置加载需要根据主要数据加载的选项值 -->
<#list page.widgets as widget>
  <#if !widget.id?? || visited_widgets[widget.id]??><#continue></#if>
  <#if widget.type == "cascade">
    <#if widget.container.type == "entry_form" || widget.container.type == "official_form" ||
         widget.container.type == "display_form">
      <#assign optRef = typebase.enumref(guidbase.get_data_from_widget(widget))>
  ${js.nameVariable(widget.container.id)}Data.${js.nameVariable(widget.id)}OptionLabels = await sdk.fetch${js.nameType(widget.id)}OptionLabels(${js.nameVariable(widget.container.id)}Data.${js.nameVariable(widget.id)});
    </#if>
  </#if>
</#list>
})

onUnmounted(() => {
  
})
</script>