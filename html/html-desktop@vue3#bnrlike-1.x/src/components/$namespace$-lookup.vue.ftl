<template>
  <div
    ref="rootEl"
    class="${namespace}-lk"
    :class="[
      sizeClass,
      {
        '${namespace}-lk--plain': plain,
        '${namespace}-lk--disabled': disabled,
        '${namespace}-lk--readonly': readonly,
        '${namespace}-lk--locked': readonly || mode === 'remote',
      }
    ]"
  >
    <!-- Input / Trigger -->
    <div class="${namespace}-lk-wrap">
      <input
        ref="inputEl"
        class="${namespace}-lk-input"
        :class="{ '${namespace}-lk-input--placeholder': !hasValue && !editing }"
        type="text"
        :value="inputDisplay"
        :placeholder="placeholder"
        :disabled="disabled"
        :readonly="readonly || mode === 'modal'"
        autocomplete="off"
        @focus="onInputFocus"
        @input="onInput"
        @keydown="onInputKeydown"
        @click="onInputClick"
      />
      <span
        v-if="clearable && hasValue && !disabled && !readonly"
        class="${namespace}-lk-clear"
        @mousedown.prevent
        @click.stop="clearValue"
        title="清除选择"
      >×</span>
    </div>

    <!-- Modal picker trigger button -->
    <button
      v-if="showModalTrigger"
      type="button"
      class="${namespace}-lk-trigger"
      :disabled="disabled"
      @click="handleOpenModal"
      :title="modalTitle"
    >
      {{ triggerText }}
    </button>

    <!-- Remote autocomplete panel (teleported to body) -->
    <teleport to="body">
      <div
        v-if="open && mode !== 'modal'"
        ref="panelEl"
        class="${namespace}-lk-panel"
        :style="panelStyle"
        @click.stop
      >
        <div class="${namespace}-lk-panel-head">
          <span>{{ panelStatusText }}</span>
          <span v-if="loading" class="${namespace}-lk-spinner">检索中...</span>
          <span v-else-if="totalCount > 0" class="${namespace}-lk-meta">Top {{ optionsList.length }} / 共 {{ totalCount }}</span>
        </div>

        <div class="${namespace}-lk-list">
          <div v-if="loading && !optionsList.length" class="${namespace}-lk-empty">正在检索数据...</div>
          <template v-else-if="optionsList.length">
            <div
              v-for="(item, idx) in optionsList"
              :key="getItemValue(item, idx)"
              class="${namespace}-lk-option"
              :class="{
                '${namespace}-lk-option--focused': idx === focusedIdx,
                '${namespace}-lk-option--selected': isSelected(item),
                '${namespace}-lk-option--disabled': isDisabled(item),
              }"
              @mousedown.prevent
              @click="selectItem(item)"
              @mouseenter="focusedIdx = idx"
            >
              <slot name="option" :item="item" :query="query">
                <div class="${namespace}-lk-opt-main">
                  <div class="${namespace}-lk-opt-title">
                    <span
                      v-if="getItemCode(item)"
                      class="${namespace}-lk-opt-code"
                      v-html="highlightLabel(getItemCode(item), query)"
                    ></span>
                    <span v-if="getItemCode(item)" class="${namespace}-lk-opt-sep"> · </span>
                    <span v-html="highlightLabel(getItemLabel(item), query)"></span>
                  </div>
                  <div
                    v-if="getItemSub(item)"
                    class="${namespace}-lk-opt-sub"
                    v-html="highlightLabel(getItemSub(item), query)"
                  ></div>
                </div>
                <span
                  v-if="getItemTag(item)"
                  class="${namespace}-tag"
                  :class="tagClass(getItemTagTone(item))"
                >{{ getItemTag(item) }}</span>
              </slot>
            </div>
          </template>
          <div v-else class="${namespace}-lk-empty">{{ emptyText }}</div>
        </div>

        <div v-if="mode === 'both'" class="${namespace}-lk-panel-foot">
          <span class="${namespace}-lk-foot-tip">↑↓ 切换，Enter 选中，Esc 关闭</span>
          <button
            type="button"
            class="${namespace}-lk-link"
            @mousedown.prevent
            @click="handleOpenModal"
          >打开完整查选 →</button>
        </div>
      </div>
    </teleport>

    <!-- Built-in modal table picker (teleported to body) -->
    <teleport to="body">
      <div
        v-if="modalOpen"
        class="${namespace}-lk-dialog-mask"
        @click.self="closeModal"
      >
        <div class="${namespace}-lk-dialog" role="dialog" aria-modal="true">
          <div class="${namespace}-lk-dialog-head">
            <span>{{ modalTitle }}</span>
            <button type="button" class="${namespace}-lk-dialog-close" @click="closeModal" title="关闭">×</button>
          </div>

          <div class="${namespace}-lk-dialog-filter">
            <input
              ref="modalSearchEl"
              v-model="modalQuery"
              class="${namespace}-lk-dialog-input"
              type="text"
              :placeholder="placeholder"
              @keydown.enter.prevent="searchModal"
              @keydown.escape="closeModal"
            />
            <slot name="modal-filters" :params="modalExtraParams" :search="searchModal"></slot>
            <button type="button" class="${namespace}-btn ${namespace}-btn--primary ${namespace}-btn--sm" @click="searchModal">查询</button>
            <button type="button" class="${namespace}-btn ${namespace}-btn--default ${namespace}-btn--sm" @click="resetModal">重置</button>
          </div>

          <div class="${namespace}-lk-dialog-body">
            <slot name="modal-body" :items="modalRows" :loading="modalLoading" :select="selectItem">
              <table class="${namespace}-lk-table">
                <thead>
                  <tr>
                    <th
                      v-for="col in effectiveColumns"
                      :key="col.key"
                      :style="{ width: col.width || 'auto', textAlign: col.align || 'left' }"
                    >{{ col.title }}</th>
                    <th style="width: 68px; text-align: center;">操作</th>
                  </tr>
                </thead>
                <tbody>
                  <tr v-if="modalLoading">
                    <td :colspan="effectiveColumns.length + 1" class="${namespace}-lk-table-empty">正在加载数据...</td>
                  </tr>
                  <tr v-else-if="!modalRows.length">
                    <td :colspan="effectiveColumns.length + 1" class="${namespace}-lk-table-empty">{{ emptyText }}</td>
                  </tr>
                  <template v-else>
                    <tr
                      v-for="(row, rIdx) in modalRows"
                      :key="getItemValue(row, rIdx)"
                      :class="{
                        '${namespace}-lk-row-selected': isSelected(row),
                        '${namespace}-lk-row-disabled': isDisabled(row),
                      }"
                      @dblclick="selectItem(row)"
                    >
                      <td
                        v-for="col in effectiveColumns"
                        :key="col.key"
                        :style="{ textAlign: col.align || 'left' }"
                        :class="{ '${namespace}-lk-mono': col.mono }"
                      >
                        <template v-if="col.tag">
                          <span
                            v-if="row[col.key]"
                            class="${namespace}-tag"
                            :class="tagClass(getItemTagTone(row))"
                          >{{ row[col.key] }}</span>
                        </template>
                        <template v-else>
                          {{ row[col.key] != null ? row[col.key] : '-' }}
                        </template>
                      </td>
                      <td style="text-align: center;">
                        <button
                          type="button"
                          class="${namespace}-btn ${namespace}-btn--primary ${namespace}-btn--sm"
                          :disabled="isDisabled(row)"
                          @click="selectItem(row)"
                        >选择</button>
                      </td>
                    </tr>
                  </template>
                </tbody>
              </table>
            </slot>
          </div>

          <div class="${namespace}-lk-dialog-foot">
            <span>共 {{ modalTotal }} 条（双击行亦可快速选中）</span>
            <div class="${namespace}-lk-pager">
              <button
                type="button"
                class="${namespace}-btn ${namespace}-btn--default ${namespace}-btn--sm"
                :disabled="modalPage <= 1"
                @click="changeModalPage(-1)"
              >上一页</button>
              <span class="${namespace}-lk-mono">{{ modalPage }} / {{ modalTotalPages }}</span>
              <button
                type="button"
                class="${namespace}-btn ${namespace}-btn--default ${namespace}-btn--sm"
                :disabled="modalPage >= modalTotalPages"
                @click="changeModalPage(1)"
              >下一页</button>
            </div>
          </div>
        </div>
      </div>
    </teleport>
  </div>
</template>

<script setup>
import { ref, computed, watch, nextTick, onMounted, onBeforeUnmount } from 'vue'

const props = defineProps({
  modelValue: { default: null },
  /** 初始展示文案（编辑页/回填时避免尚未搜索导致显示空白） */
  displayLabel: { type: String, default: '' },
  /** 交互模式：both=远程搜索+弹窗 | remote=仅远程搜索 | modal=仅弹窗选择 */
  mode: { type: String, default: 'both' },
  /** 远程搜索函数: (query, params) => Promise<Array | { data, total }> */
  fetchData: { type: Function, default: null },
  /** 弹窗分页查询函数: (params, page, pageSize) => Promise<{ data, total }> */
  fetchModalData: { type: Function, default: null },
  /** 根据 ID 反查对象用于回显: (id) => Promise<Object | null> */
  fetchById: { type: Function, default: null },
  /** 级联过滤参数（如 { semester_id }） */
  fetchParams: { type: Object, default: () => ({}) },
  /** 无 fetchData 时的本地候选项 */
  options: { type: Array, default: () => [] },
  /** 字段映射 */
  fieldMapping: {
    type: Object,
    default: () => ({
      value: 'value',
      label: 'label',
      code: 'code',
      sub: 'sub',
      tag: 'tag',
      tagTone: 'tone',
      disabled: 'disabled',
    }),
  },
  placeholder: { type: String, default: '输入关键词搜索...' },
  triggerText: { type: String, default: '查选' },
  emptyText: { type: String, default: '无匹配结果' },
  debounce: { type: Number, default: 250 },
  minLength: { type: Number, default: 0 },
  limit: { type: Number, default: 10 },
  modalTitle: { type: String, default: '请选择' },
  /** 弹窗表格列定义: [{ key, title, width?, align?, mono?, tag? }] */
  modalColumns: { type: Array, default: () => [] },
  pageSize: { type: Number, default: 10 },
  /** 为 true 时点击查选不打开内置弹窗，仅 emit open-modal 交由外部路由 (#xxx_lookup_page) 处理 */
  openModalExternally: { type: Boolean, default: false },
  clearable: { type: Boolean, default: false },
  disabled: { type: Boolean, default: false },
  readonly: { type: Boolean, default: false },
  plain: { type: Boolean, default: false },
  size: { type: String, default: '' },
})

const emit = defineEmits(['update:modelValue', 'change', 'select', 'clear', 'open-modal'])

const rootEl = ref(null)
const inputEl = ref(null)
const panelEl = ref(null)
const modalSearchEl = ref(null)

const open = ref(false)
const editing = ref(false)
const query = ref('')
const loading = ref(false)
const focusedIdx = ref(-1)
const optionsList = ref([])
const totalCount = ref(0)
const panelStyle = ref({})
const selectedItem = ref(null)
const resolvedLabel = ref(props.displayLabel || '')

const modalOpen = ref(false)
const modalQuery = ref('')
const modalExtraParams = ref({})
const modalLoading = ref(false)
const modalRows = ref([])
const modalTotal = ref(0)
const modalPage = ref(1)

let debounceTimer = null
let reqSeq = 0
let modalReqSeq = 0
let onResizeScroll = null

const sizeClass = computed(() => {
  if (props.size === 'sm') return '${namespace}-lk--sm'
  if (props.size === 'lg') return '${namespace}-lk--lg'
  return ''
})

const hasValue = computed(() => props.modelValue !== null && props.modelValue !== undefined && props.modelValue !== '')

const showModalTrigger = computed(() => !props.readonly && (props.mode === 'both' || props.mode === 'modal'))

const inputDisplay = computed(() => {
  if (editing.value && props.mode !== 'modal') return query.value
  if (!hasValue.value) return ''
  return resolvedLabel.value || props.displayLabel || String(props.modelValue)
})

const panelStatusText = computed(() => {
  if (props.minLength > 0 && query.value.trim().length < props.minLength) {
    return '请至少输入 ' + props.minLength + ' 个字符检索'
  }
  return query.value.trim() ? '检索结果' : '推荐候选'
})

const modalTotalPages = computed(() => Math.max(1, Math.ceil(modalTotal.value / props.pageSize)))

const effectiveColumns = computed(() => {
  if (props.modalColumns && props.modalColumns.length) return props.modalColumns
  const fm = props.fieldMapping
  const cols = []
  if (fm.code) cols.push({ key: fm.code, title: '编码', width: '110px', mono: true })
  cols.push({ key: fm.label, title: '名称', width: '140px' })
  if (fm.sub) cols.push({ key: fm.sub, title: '摘要信息' })
  if (fm.tag) cols.push({ key: fm.tag, title: '状态', width: '80px', align: 'center', tag: true })
  return cols
})

// 字段读取辅助
function getItemValue(item, idx) {
  const k = props.fieldMapping.value
  if (item && item[k] !== undefined) return item[k]
  if (item && item.id !== undefined) return item.id
  return '__lk_' + idx
}
function getItemLabel(item) {
  return item ? (item[props.fieldMapping.label] ?? item.name ?? item.label ?? '') : ''
}
function getItemCode(item) {
  const k = props.fieldMapping.code
  return k && item ? (item[k] ?? '') : ''
}
function getItemSub(item) {
  const k = props.fieldMapping.sub
  return k && item ? (item[k] ?? '') : ''
}
function getItemTag(item) {
  const k = props.fieldMapping.tag
  return k && item ? (item[k] ?? '') : ''
}
function getItemTagTone(item) {
  const k = props.fieldMapping.tagTone
  return k && item ? (item[k] ?? 'primary') : 'primary'
}
function isDisabled(item) {
  const k = props.fieldMapping.disabled
  return Boolean(k && item && item[k])
}
function isSelected(item) {
  return hasValue.value && getItemValue(item, -1) === props.modelValue
}
function formatSelectedText(item) {
  const code = getItemCode(item)
  const label = getItemLabel(item)
  return code ? code + ' · ' + label : String(label)
}
function tagClass(tone) {
  const allowed = ['success', 'danger', 'warning', 'primary', 'neutral', 'purple', 'teal']
  return '${namespace}-tag--' + (allowed.includes(tone) ? tone : 'primary')
}

function escapeHtml(str) {
  return String(str)
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
    .replace(/'/g, '&#39;')
}

function highlightLabel(text, q) {
  const safe = escapeHtml(text == null ? '' : text)
  const kw = (q || '').trim()
  if (!kw) return safe
  const escaped = escapeHtml(kw).replace(${r"/[.*+?^${}()|[\]\\]/g"}, '\\$&')
  return safe.replace(
    new RegExp(escaped, 'gi'),
    m => `<mark class="${namespace}-lk-mark">${r"${m}"}</mark>`
  )
}

// 远程搜索执行（带防竞态序号）
async function runSearch(kw) {
  const trimmed = (kw || '').trim()
  if (props.minLength > 0 && trimmed.length < props.minLength) {
    optionsList.value = []
    totalCount.value = 0
    loading.value = false
    return
  }

  const seq = ++reqSeq
  loading.value = true
  try {
    let rows = []
    let total = 0
    if (props.fetchData) {
      const res = await props.fetchData(trimmed, { ...props.fetchParams, limit: props.limit })
      if (seq !== reqSeq) return
      if (Array.isArray(res)) {
        rows = res
        total = res.length
      } else if (res && Array.isArray(res.data)) {
        rows = res.data
        total = res.total != null ? res.total : res.data.length
      }
    } else {
      const q = trimmed.toLowerCase()
      const matched = props.options.filter(item => {
        if (!q) return true
        return String(getItemCode(item)).toLowerCase().includes(q) ||
          String(getItemLabel(item)).toLowerCase().includes(q) ||
          String(getItemSub(item)).toLowerCase().includes(q)
      })
      total = matched.length
      rows = matched
    }
    optionsList.value = props.limit > 0 ? rows.slice(0, props.limit) : rows
    totalCount.value = total
    focusedIdx.value = optionsList.value.length ? 0 : -1
  } catch (err) {
    if (seq !== reqSeq) return
    optionsList.value = []
    totalCount.value = 0
  } finally {
    if (seq === reqSeq) loading.value = false
  }
}

// 输入与浮层控制
function onInputClick() {
  if (props.disabled || props.readonly) return
  if (props.mode === 'modal') {
    handleOpenModal()
  }
}

function onInputFocus() {
  if (props.disabled || props.readonly || props.mode === 'modal') return
  openPanel()
}

function onInput(e) {
  if (props.disabled || props.readonly || props.mode === 'modal') return
  editing.value = true
  query.value = e.target.value
  if (!open.value) open.value = true
  nextTick(positionPanel)
  clearTimeout(debounceTimer)
  debounceTimer = setTimeout(() => runSearch(query.value), props.debounce)
}

function openPanel() {
  if (props.disabled || props.readonly || props.mode === 'modal') return
  editing.value = true
  query.value = ''
  open.value = true
  focusedIdx.value = -1
  nextTick(positionPanel)
  runSearch('')
}

function closePanel() {
  open.value = false
  editing.value = false
  query.value = ''
  focusedIdx.value = -1
  clearTimeout(debounceTimer)
}

function selectItem(item) {
  if (isDisabled(item)) return
  const val = getItemValue(item, 0)
  selectedItem.value = item
  resolvedLabel.value = formatSelectedText(item)
  emit('update:modelValue', val)
  emit('select', item)
  emit('change', val, item)
  closePanel()
  closeModal()
}

function clearValue() {
  if (props.disabled || props.readonly) return
  selectedItem.value = null
  resolvedLabel.value = ''
  query.value = ''
  emit('update:modelValue', null)
  emit('change', null, null)
  emit('clear')
  nextTick(() => inputEl.value?.focus())
}

function positionPanel() {
  if (!inputEl.value) return
  const rect = inputEl.value.getBoundingClientRect()
  const spaceBelow = window.innerHeight - rect.bottom
  panelStyle.value = {
    position: 'fixed',
    zIndex: '10000',
    top: spaceBelow >= 280 ? rect.bottom + 2 + 'px' : 'auto',
    bottom: spaceBelow < 280 ? window.innerHeight - rect.top + 2 + 'px' : 'auto',
    left: rect.left + 'px',
    minWidth: Math.max(rect.width, 240) + 'px',
    maxWidth: Math.max(rect.width, 420) + 'px',
  }
}

function onInputKeydown(e) {
  if (props.disabled || props.readonly) return
  if (props.mode === 'modal') {
    if (e.key === 'Enter' || e.key === ' ') {
      e.preventDefault()
      handleOpenModal()
    }
    return
  }

  const opts = optionsList.value
  if (e.key === 'ArrowDown') {
    e.preventDefault()
    if (!open.value) { openPanel(); return }
    focusedIdx.value = Math.min(focusedIdx.value + 1, opts.length - 1)
    scrollFocused()
  } else if (e.key === 'ArrowUp') {
    e.preventDefault()
    focusedIdx.value = Math.max(focusedIdx.value - 1, 0)
    scrollFocused()
  } else if (e.key === 'Enter') {
    e.preventDefault()
    if (open.value && focusedIdx.value >= 0 && opts[focusedIdx.value]) {
      selectItem(opts[focusedIdx.value])
    } else if (!open.value) {
      openPanel()
    }
  } else if (e.key === 'Escape') {
    closePanel()
    inputEl.value?.blur()
  }
}

function scrollFocused() {
  nextTick(() => {
    const el = panelEl.value?.querySelectorAll('.${namespace}-lk-option')[focusedIdx.value]
    el?.scrollIntoView({ block: 'nearest' })
  })
}

// 弹窗查选逻辑
function handleOpenModal() {
  if (props.disabled || props.readonly) return
  const currentQ = query.value.trim()
  closePanel()
  if (props.openModalExternally) {
    emit('open-modal', { query: currentQ, params: { ...props.fetchParams } })
    return
  }
  modalQuery.value = currentQ
  modalPage.value = 1
  modalOpen.value = true
  nextTick(() => modalSearchEl.value?.focus())
  loadModalData()
}

function closeModal() {
  modalOpen.value = false
}

function searchModal() {
  modalPage.value = 1
  loadModalData()
}

function resetModal() {
  modalQuery.value = ''
  modalExtraParams.value = {}
  modalPage.value = 1
  loadModalData()
}

function changeModalPage(delta) {
  const next = modalPage.value + delta
  if (next < 1 || next > modalTotalPages.value) return
  modalPage.value = next
  loadModalData()
}

async function loadModalData() {
  const seq = ++modalReqSeq
  modalLoading.value = true
  const kw = modalQuery.value.trim()
  const params = { ...props.fetchParams, ...modalExtraParams.value, keyword: kw }

  try {
    if (props.fetchModalData) {
      const res = await props.fetchModalData(params, modalPage.value, props.pageSize)
      if (seq !== modalReqSeq) return
      modalRows.value = Array.isArray(res?.data) ? res.data : []
      modalTotal.value = res?.total != null ? res.total : modalRows.value.length
    } else if (props.fetchData) {
      const res = await props.fetchData(kw, params)
      if (seq !== modalReqSeq) return
      const rows = Array.isArray(res) ? res : (res?.data || [])
      const total = Array.isArray(res) ? res.length : (res?.total != null ? res.total : rows.length)
      const start = (modalPage.value - 1) * props.pageSize
      modalRows.value = rows.slice(start, start + props.pageSize)
      modalTotal.value = total
    } else {
      const q = kw.toLowerCase()
      const matched = props.options.filter(item => {
        if (!q) return true
        return String(getItemCode(item)).toLowerCase().includes(q) ||
          String(getItemLabel(item)).toLowerCase().includes(q) ||
          String(getItemSub(item)).toLowerCase().includes(q)
      })
      const start = (modalPage.value - 1) * props.pageSize
      modalRows.value = matched.slice(start, start + props.pageSize)
      modalTotal.value = matched.length
    }
  } catch (err) {
    if (seq !== modalReqSeq) return
    modalRows.value = []
    modalTotal.value = 0
  } finally {
    if (seq === modalReqSeq) modalLoading.value = false
  }
}

// 回显同步
async function syncDisplayLabel(val) {
  if (val === null || val === undefined || val === '') {
    selectedItem.value = null
    resolvedLabel.value = ''
    return
  }
  if (props.displayLabel) {
    resolvedLabel.value = props.displayLabel
    return
  }
  const localHit = props.options.find(o => getItemValue(o, -1) === val)
  if (localHit) {
    selectedItem.value = localHit
    resolvedLabel.value = formatSelectedText(localHit)
    return
  }
  if (props.fetchById) {
    const item = await props.fetchById(val)
    if (item && props.modelValue === val) {
      selectedItem.value = item
      resolvedLabel.value = formatSelectedText(item)
    }
  }
}

watch(() => props.displayLabel, (v) => {
  if (v) resolvedLabel.value = v
})

watch(() => props.modelValue, (val) => {
  if (!val) {
    selectedItem.value = null
    resolvedLabel.value = ''
  } else if (!selectedItem.value || getItemValue(selectedItem.value, -1) !== val) {
    syncDisplayLabel(val)
  }
}, { immediate: true })

watch(open, (val) => {
  if (val) {
    onResizeScroll = () => positionPanel()
    window.addEventListener('scroll', onResizeScroll, true)
    window.addEventListener('resize', onResizeScroll)
  } else if (onResizeScroll) {
    window.removeEventListener('scroll', onResizeScroll, true)
    window.removeEventListener('resize', onResizeScroll)
    onResizeScroll = null
  }
})

function onDocClick(e) {
  if (!rootEl.value?.contains(e.target) && !panelEl.value?.contains(e.target)) {
    closePanel()
  }
}

onMounted(() => document.addEventListener('click', onDocClick, true))
onBeforeUnmount(() => {
  document.removeEventListener('click', onDocClick, true)
  clearTimeout(debounceTimer)
  if (onResizeScroll) {
    window.removeEventListener('scroll', onResizeScroll, true)
    window.removeEventListener('resize', onResizeScroll)
  }
})

defineExpose({
  openPanel,
  closePanel,
  openModal: handleOpenModal,
  closeModal,
  clear: clearValue,
  refresh: () => (open.value ? runSearch(query.value) : syncDisplayLabel(props.modelValue)),
  focus: () => inputEl.value?.focus(),
})
</script>

<style scoped>
.${namespace}-lk {
  position: relative;
  display: inline-flex;
  align-items: center;
  width: 100%;
  min-width: 0;
}
.${namespace}-lk--disabled {
  opacity: .6;
  pointer-events: none;
}

/* ── Input wrap ── */
.${namespace}-lk-wrap {
  position: relative;
  flex: 1;
  min-width: 0;
  display: flex;
}
.${namespace}-lk-input {
  width: 100%;
  height: 22px;
  border: 1px solid var(--${namespace}-border);
  border-radius: var(--${namespace}-radius-sm) 0 0 var(--${namespace}-radius-sm);
  font-size: 12px;
  font-family: var(--${namespace}-font);
  padding: 0 22px 0 5px;
  background: var(--${namespace}-bg);
  color: var(--${namespace}-text);
  outline: none;
  min-width: 60px;
}
.${namespace}-lk--locked .${namespace}-lk-input {
  border-radius: var(--${namespace}-radius-sm);
}
.${namespace}-lk--readonly .${namespace}-lk-input {
  background: #f5f7fa;
  color: var(--${namespace}-text-muted);
  cursor: default;
  padding-right: 5px;
}
.${namespace}-lk-input::placeholder {
  color: var(--${namespace}-text-light);
}
.${namespace}-lk-input:focus {
  border-color: var(--${namespace}-primary);
  box-shadow: 0 0 0 2px rgba(26,79,138,.08);
  z-index: 1;
}

/* Plain variant */
.${namespace}-lk--plain .${namespace}-lk-input {
  border: none;
  background: transparent;
  padding: 0 4px;
  box-shadow: none;
}
.${namespace}-lk--plain .${namespace}-lk-trigger {
  display: none;
}

/* Size variants */
.${namespace}-lk--sm .${namespace}-lk-input,
.${namespace}-lk--sm .${namespace}-lk-trigger { height: 20px; font-size: 11px; }
.${namespace}-lk--lg .${namespace}-lk-input,
.${namespace}-lk--lg .${namespace}-lk-trigger { height: 28px; font-size: 13px; }

/* ── Clear button ── */
.${namespace}-lk-clear {
  position: absolute;
  right: 4px;
  top: 50%;
  transform: translateY(-52%);
  z-index: 2;
  width: 14px;
  height: 14px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 13px;
  color: var(--${namespace}-text-light);
  cursor: pointer;
  border-radius: 50%;
  line-height: 1;
}
.${namespace}-lk-clear:hover {
  background: var(--${namespace}-danger-bg);
  color: var(--${namespace}-danger);
}

/* ── Modal trigger button ── */
.${namespace}-lk-trigger {
  flex-shrink: 0;
  height: 22px;
  padding: 0 8px;
  font-size: 11px;
  font-family: var(--${namespace}-font);
  border: 1px solid var(--${namespace}-border);
  border-left: 0;
  border-radius: 0 var(--${namespace}-radius-sm) var(--${namespace}-radius-sm) 0;
  background: var(--${namespace}-primary-bg);
  color: var(--${namespace}-primary);
  cursor: pointer;
  white-space: nowrap;
}
.${namespace}-lk-trigger:hover:not(:disabled) {
  background: var(--${namespace}-primary-hover);
  border-color: var(--${namespace}-primary-border);
}

/* ── Remote dropdown panel ── */
.${namespace}-lk-panel {
  position: fixed;
  z-index: 10000;
  background: var(--${namespace}-bg);
  border: 1px solid var(--${namespace}-primary-border);
  border-radius: var(--${namespace}-radius-md);
  box-shadow: 0 4px 16px rgba(0,0,0,.12);
  display: flex;
  flex-direction: column;
  overflow: hidden;
}
.${namespace}-lk-panel-head {
  padding: 4px 8px;
  background: var(--${namespace}-primary-bg);
  border-bottom: 1px solid var(--${namespace}-primary-border);
  font-size: 10px;
  color: var(--${namespace}-text-muted);
  display: flex;
  justify-content: space-between;
  align-items: center;
}
.${namespace}-lk-meta,
.${namespace}-lk-spinner {
  color: var(--${namespace}-primary);
}
.${namespace}-lk-list {
  max-height: 220px;
  overflow-y: auto;
  overflow-x: hidden;
}
.${namespace}-lk-option {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 8px;
  padding: 6px 10px;
  font-size: 12px;
  color: var(--${namespace}-text);
  cursor: pointer;
  border-bottom: 1px solid var(--${namespace}-border-light);
  transition: background .1s;
}
.${namespace}-lk-option:last-child { border-bottom: 0; }
.${namespace}-lk-option:hover,
.${namespace}-lk-option--focused {
  background: var(--${namespace}-primary-bg);
  color: var(--${namespace}-primary);
}
.${namespace}-lk-option--selected {
  background: var(--${namespace}-primary-hover);
  font-weight: bold;
}
.${namespace}-lk-option--disabled {
  color: var(--${namespace}-text-disabled);
  cursor: not-allowed;
}
.${namespace}-lk-option--disabled:hover {
  background: none;
  color: var(--${namespace}-text-disabled);
}
.${namespace}-lk-opt-main {
  min-width: 0;
  flex: 1;
}
.${namespace}-lk-opt-title {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}
.${namespace}-lk-opt-code {
  font-family: var(--${namespace}-mono);
  color: var(--${namespace}-primary);
}
.${namespace}-lk-opt-sep {
  color: var(--${namespace}-text-light);
}
.${namespace}-lk-opt-sub {
  font-size: 11px;
  color: var(--${namespace}-text-muted);
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  margin-top: 1px;
}
.${namespace}-lk-empty {
  padding: 14px 12px;
  font-size: 12px;
  color: var(--${namespace}-text-light);
  text-align: center;
}
.${namespace}-lk-panel-foot {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 4px 8px;
  background: #f7fafc;
  border-top: 1px solid var(--${namespace}-border-light);
  font-size: 11px;
}
.${namespace}-lk-foot-tip {
  color: var(--${namespace}-text-light);
}
.${namespace}-lk-link {
  border: 0;
  background: transparent;
  color: var(--${namespace}-primary);
  font-size: 11px;
  font-family: var(--${namespace}-font);
  cursor: pointer;
  padding: 0;
}
.${namespace}-lk-link:hover { text-decoration: underline; }

/* ── Highlight ── */
.${namespace}-lk-mark {
  background: #fff3b0;
  color: var(--${namespace}-text);
}

/* ── Built-in modal picker ── */
.${namespace}-lk-dialog-mask {
  position: fixed;
  inset: 0;
  z-index: 10010;
  background: rgba(21, 40, 65, 0.38);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 16px;
}
.${namespace}-lk-dialog {
  width: 100%;
  max-width: 780px;
  max-height: 82vh;
  background: var(--${namespace}-bg);
  border: 1px solid var(--${namespace}-primary);
  box-shadow: 0 10px 28px rgba(15, 23, 42, 0.25);
  display: flex;
  flex-direction: column;
  overflow: hidden;
  font-family: var(--${namespace}-font);
  font-size: 12px;
}
.${namespace}-lk-dialog-head {
  height: 32px;
  padding: 0 10px;
  background: linear-gradient(90deg, #0d3a6e 0%, var(--${namespace}-primary) 100%);
  color: #fff;
  font-size: 12px;
  font-weight: bold;
  display: flex;
  align-items: center;
  justify-content: space-between;
  border-bottom: 1px solid var(--${namespace}-gold, #ffd700);
  flex-shrink: 0;
}
.${namespace}-lk-dialog-close {
  border: 0;
  background: transparent;
  color: rgba(255,255,255,.85);
  font-size: 17px;
  cursor: pointer;
  line-height: 1;
  padding: 0 4px;
}
.${namespace}-lk-dialog-close:hover { color: var(--${namespace}-gold, #ffd700); }
.${namespace}-lk-dialog-filter {
  display: flex;
  align-items: center;
  flex-wrap: wrap;
  gap: 6px;
  padding: 8px 10px;
  background: var(--${namespace}-bg-page);
  border-bottom: 1px solid var(--${namespace}-border-light);
  flex-shrink: 0;
}
.${namespace}-lk-dialog-input {
  flex: 1;
  min-width: 180px;
  height: 22px;
  border: 1px solid var(--${namespace}-border);
  border-radius: var(--${namespace}-radius-sm);
  padding: 0 6px;
  font-size: 12px;
  font-family: var(--${namespace}-font);
  outline: none;
}
.${namespace}-lk-dialog-input:focus {
  border-color: var(--${namespace}-primary);
}
.${namespace}-lk-dialog-body {
  flex: 1;
  min-height: 220px;
  overflow: auto;
  background: var(--${namespace}-bg);
}
.${namespace}-lk-table {
  width: 100%;
  border-collapse: collapse;
  font-size: 12px;
  table-layout: fixed;
}
.${namespace}-lk-table thead th {
  position: sticky;
  top: 0;
  z-index: 1;
  padding: 5px 6px;
  font-weight: bold;
  color: var(--${namespace}-primary);
  background: var(--${namespace}-primary-bg);
  border: 1px solid var(--${namespace}-primary-border);
  white-space: nowrap;
}
.${namespace}-lk-table tbody td {
  padding: 4px 6px;
  border: 1px solid var(--${namespace}-border-light);
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}
.${namespace}-lk-table tbody tr:nth-child(even) { background: #f7fafc; }
.${namespace}-lk-table tbody tr:hover { background: #ddeeff; cursor: pointer; }
.${namespace}-lk-row-selected { background: #cce0ff !important; }
.${namespace}-lk-row-disabled { opacity: .5; cursor: not-allowed; }
.${namespace}-lk-table-empty {
  text-align: center;
  padding: 20px;
  color: var(--${namespace}-text-light);
}
.${namespace}-lk-mono { font-family: var(--${namespace}-mono); }
.${namespace}-lk-dialog-foot {
  padding: 6px 10px;
  background: var(--${namespace}-primary-bg);
  border-top: 1px solid var(--${namespace}-primary-border);
  display: flex;
  align-items: center;
  justify-content: space-between;
  font-size: 11px;
  color: var(--${namespace}-text-muted);
  flex-shrink: 0;
}
.${namespace}-lk-pager {
  display: flex;
  align-items: center;
  gap: 6px;
}
</style>