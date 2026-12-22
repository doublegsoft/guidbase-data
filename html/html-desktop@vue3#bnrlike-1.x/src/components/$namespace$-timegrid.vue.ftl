<template>
  <div
    :class="[
      '${namespace}-timegrid',
      { '${namespace}-timegrid--compact': compact }
    ]"
  >
    <div class="${namespace}-tg-scroll">
      <table class="${namespace}-tg-table">
        <thead v-if="showHeader">
          <tr>
            <th
              class="${namespace}-tg-corner"
              :style="{ width: resolvedRowColWidth }"
            >
              <slot name="corner">{{ cornerText }}</slot>
            </th>
            <th
              v-for="col in normalizedCols"
              :key="col.key"
              class="${namespace}-tg-col-th"
              :class="{ '${namespace}-tg-clickable': selectable }"
              @click="onColHeaderClick(col)"
            >
              <slot name="col-header" :col="col">
                {{ compact && col.short ? col.short : col.label }}
              </slot>
            </th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="row in normalizedRows" :key="row.key">
            <td
              class="${namespace}-tg-row-th"
              :class="{ '${namespace}-tg-clickable': selectable }"
              :style="{ width: resolvedRowColWidth, height: resolvedRowHeight }"
              @click="onRowHeaderClick(row)"
            >
              <slot name="row-header" :row="row">
                {{ row.label }}
              </slot>
            </td>

            <td
              v-for="col in normalizedCols"
              :key="makeKey(col.key, row.key)"
              class="${namespace}-tg-cell"
              :class="resolveCellClass(col, row)"
              :style="{ height: resolvedRowHeight }"
              @click="onCellClick(col, row)"
            >
              <slot
                name="cell"
                :col="col"
                :row="row"
                :items="getCellItems(col, row)"
                :selected="isSelected(col, row)"
                :disabled="isDisabled(col, row)"
                :has-data="getCellItems(col, row).length > 0"
                :is-overlap="getCellItems(col, row).length > 1"
              >
                <div v-if="getCellItems(col, row).length > 0" class="${namespace}-tg-items">
                  <div
                    v-for="(item, idx) in getCellItems(col, row)"
                    :key="item.id ?? idx"
                    class="${namespace}-tg-item"
                    :class="[
                      item.tone ? '${namespace}-tg-item--' + item.tone : '${namespace}-tg-item--primary',
                      item.dashed ? '${namespace}-tg-item--dashed' : ''
                    ]"
                    @click.stop="onItemClick(item, col, row)"
                  >
                    <slot name="item" :item="item" :col="col" :row="row">
                      <div v-if="item.title ?? item.label" class="${namespace}-tg-item-title" :title="item.title ?? item.label">
                        {{ item.title ?? item.label }}
                      </div>
                      <div v-if="item.subtitle ?? item.desc" class="${namespace}-tg-item-sub" :title="item.subtitle ?? item.desc">
                        {{ item.subtitle ?? item.desc }}
                      </div>
                    </slot>
                  </div>
                </div>
              </slot>
            </td>
          </tr>
        </tbody>
      </table>
    </div>
  </div>
</template>

<script setup>
import { computed } from 'vue'

const props = defineProps({
  /** 横轴列定义：string[] 或 { key, label, short? }[] */
  columns: { type: Array, required: true },
  /** 纵轴行定义：string[] 或 { key, label }[] */
  rows: { type: Array, required: true },
  /** 单元格数据列表 */
  data: { type: Array, default: () => [] },
  /** 数据项中对应列 key 的字段名 */
  colKey: { type: String, default: 'col' },
  /** 数据项中对应行 key 的字段名 */
  rowKey: { type: String, default: 'row' },
  /** 是否开启单元格点选 */
  selectable: { type: Boolean, default: false },
  /** 选中单元格列表 (v-model) */
  modelValue: { type: Array, default: () => [] },
  /** 选中值格式：'object' ({ col, row }) | 'string' ('col|row') */
  valueType: { type: String, default: 'object' },
  /** 单元格禁用判断：({ col, row, items }) => boolean */
  cellDisabled: { type: Function, default: null },
  /** 自定义单元格类名：({ col, row, items, selected, disabled }) => string | array | object */
  cellClass: { type: Function, default: null },
  /** 紧凑模式 */
  compact: { type: Boolean, default: false },
  /** 是否显示顶部列头 */
  showHeader: { type: Boolean, default: true },
  /** 左上角文字 */
  cornerText: { type: String, default: '' },
  /** 左侧行头列宽 */
  rowColWidth: { type: String, default: '' },
  /** 单元格行高 */
  rowHeight: { type: String, default: '' },
})

const emit = defineEmits(['update:modelValue', 'selection-change', 'cell-click', 'item-click'])

const resolvedRowColWidth = computed(() =>
  props.rowColWidth || (props.compact ? '36px' : '56px')
)

const resolvedRowHeight = computed(() =>
  props.rowHeight || (props.compact ? '24px' : '64px')
)

// ── 标准化横纵轴 ──
const normalizedCols = computed(() =>
  props.columns.map((c, idx) => {
    if (typeof c === 'string' || typeof c === 'number') {
      return { key: String(c), label: String(c), short: String(c), raw: c, index: idx }
    }
    const key = String(c.key ?? c.label ?? idx)
    return {
      ...c,
      key,
      label: c.label ?? key,
      short: c.short ?? c.label ?? key,
      raw: c,
      index: idx,
    }
  })
)

const normalizedRows = computed(() =>
  props.rows.map((r, idx) => {
    if (typeof r === 'string' || typeof r === 'number') {
      return { key: String(r), label: String(r), raw: r, index: idx }
    }
    const key = String(r.key ?? r.label ?? idx)
    return {
      ...r,
      key,
      label: r.label ?? key,
      raw: r,
      index: idx,
    }
  })
)

function makeKey(ck, rk) {
  return JSON.stringify([String(ck), String(rk)])
}

function parseKey(k) {
  return JSON.parse(k)
}

function resolveColKey(rawVal) {
  const s = String(rawVal)
  const hit = normalizedCols.value.find(
    (c) => c.key === s || c.label === s || c.short === s
  )
  return hit ? hit.key : s
}

function resolveRowKey(rawVal) {
  const s = String(rawVal)
  const hit = normalizedRows.value.find(
    (r) => r.key === s || r.label === s
  )
  return hit ? hit.key : s
}

// ── 索引单元格数据 ──
const cellMap = computed(() => {
  const map = new Map()
  for (const item of props.data) {
    if (!item) continue
    const ck = resolveColKey(item[props.colKey])
    const rk = resolveRowKey(item[props.rowKey])
    const k = makeKey(ck, rk)
    if (!map.has(k)) map.set(k, [])
    map.get(k).push(item)
  }
  return map
})

function getCellItems(col, row) {
  return cellMap.value.get(makeKey(col.key, row.key)) || []
}

// ── 选中态 ──
const selectedSet = computed(() => {
  const set = new Set()
  for (const v of props.modelValue || []) {
    if (typeof v === 'string') {
      const [c, r] = v.split('|')
      set.add(makeKey(resolveColKey(c), resolveRowKey(r)))
    } else if (v && typeof v === 'object') {
      set.add(makeKey(resolveColKey(v.col ?? v[props.colKey]), resolveRowKey(v.row ?? v[props.rowKey])))
    }
  }
  return set
})

function isSelected(col, row) {
  return selectedSet.value.has(makeKey(col.key, row.key))
}

function isDisabled(col, row) {
  if (!props.cellDisabled) return false
  return Boolean(props.cellDisabled({ col, row, items: getCellItems(col, row) }))
}

function formatOutValue(keySet) {
  const arr = []
  for (const k of keySet) {
    const [c, r] = parseKey(k)
    arr.push(props.valueType === 'string' ? (c + '|' + r) : { col: c, row: r })
  }
  return arr
}

function resolveCellClass(col, row) {
  const items = getCellItems(col, row)
  const selected = isSelected(col, row)
  const disabled = isDisabled(col, row)
  const classes = [
    {
      '${namespace}-tg-cell--selectable': props.selectable && !disabled,
      '${namespace}-tg-cell--selected': selected,
      '${namespace}-tg-cell--disabled': disabled,
      '${namespace}-tg-cell--has-data': items.length > 0,
      '${namespace}-tg-cell--overlap': items.length > 1,
    },
  ]
  if (props.cellClass) {
    classes.push(props.cellClass({ col, row, items, selected, disabled }))
  }
  return classes
}

// ── 交互事件 ──
function onCellClick(col, row) {
  const items = getCellItems(col, row)
  const disabled = isDisabled(col, row)

  emit('cell-click', {
    col,
    row,
    items,
    selected: isSelected(col, row),
    disabled,
    hasData: items.length > 0,
    isOverlap: items.length > 1,
  })

  if (!props.selectable || disabled) return

  const next = new Set(selectedSet.value)
  const k = makeKey(col.key, row.key)
  let checked = false
  if (next.has(k)) {
    next.delete(k)
    checked = false
  } else {
    next.add(k)
    checked = true
  }
  const out = formatOutValue(next)
  emit('update:modelValue', out)
  emit('selection-change', { selected: out, col, row, checked })
}

function onItemClick(item, col, row) {
  emit('item-click', { item, col, row })
}

function onColHeaderClick(col) {
  if (!props.selectable) return
  const candidates = normalizedRows.value.filter((r) => !isDisabled(col, r))
  if (!candidates.length) return
  const allOn = candidates.every((r) => isSelected(col, r))
  const next = new Set(selectedSet.value)
  for (const r of candidates) {
    const k = makeKey(col.key, r.key)
    if (allOn) next.delete(k)
    else next.add(k)
  }
  const out = formatOutValue(next)
  emit('update:modelValue', out)
  emit('selection-change', { selected: out, col, row: null, checked: !allOn })
}

function onRowHeaderClick(row) {
  if (!props.selectable) return
  const candidates = normalizedCols.value.filter((c) => !isDisabled(c, row))
  if (!candidates.length) return
  const allOn = candidates.every((c) => isSelected(c, row))
  const next = new Set(selectedSet.value)
  for (const c of candidates) {
    const k = makeKey(c.key, row.key)
    if (allOn) next.delete(k)
    else next.add(k)
  }
  const out = formatOutValue(next)
  emit('update:modelValue', out)
  emit('selection-change', { selected: out, col: null, row, checked: !allOn })
}

// ── 暴露方法 ──
function clearSelection() {
  const out = []
  emit('update:modelValue', out)
  emit('selection-change', { selected: out, col: null, row: null, checked: false })
}

function selectAll() {
  const next = new Set()
  for (const c of normalizedCols.value) {
    for (const r of normalizedRows.value) {
      if (!isDisabled(c, r)) next.add(makeKey(c.key, r.key))
    }
  }
  const out = formatOutValue(next)
  emit('update:modelValue', out)
  emit('selection-change', { selected: out, col: null, row: null, checked: true })
}

function getOverlaps() {
  const list = []
  for (const c of normalizedCols.value) {
    for (const r of normalizedRows.value) {
      const items = getCellItems(c, r)
      if (items.length > 1) list.push({ col: c, row: r, items })
    }
  }
  return list
}

defineExpose({
  clearSelection,
  selectAll,
  getOverlaps,
})
</script>

<style scoped>
.${namespace}-timegrid {
  display: flex;
  flex-direction: column;
  min-width: 0;
  background: var(--${namespace}-bg, #ffffff);
  color: var(--${namespace}-t, #1c2833);
  font-size: 12px;
  user-select: none;
}

.${namespace}-tg-scroll {
  width: 100%;
  overflow: auto;
  border: 1px solid var(--${namespace}-pbd, #d0d8e8);
  background: var(--${namespace}-bg, #ffffff);
}

.${namespace}-tg-table {
  width: 100%;
  table-layout: fixed;
  border-collapse: separate;
  border-spacing: 0;
}

.${namespace}-tg-table thead th {
  position: sticky;
  top: 0;
  z-index: 2;
  background: var(--${namespace}-pb, #e8edf5);
  color: var(--${namespace}-p, #1a4f8a);
  font-weight: bold;
  text-align: center;
  vertical-align: middle;
  padding: 6px 4px;
  font-size: 12px;
  border-bottom: 1px solid var(--${namespace}-pbd, #d0d8e8);
  border-right: 1px solid var(--${namespace}-pbd, #d0d8e8);
  white-space: nowrap;
}

.${namespace}-tg-table thead th:last-child {
  border-right: none;
}

.${namespace}-tg-row-th {
  background: var(--${namespace}-pb, #e8edf5);
  color: var(--${namespace}-p, #1a4f8a);
  font-weight: bold;
  text-align: center;
  vertical-align: middle;
  padding: 4px;
  font-size: 11px;
  border-bottom: 1px solid var(--${namespace}-pbd, #d0d8e8);
  border-right: 1px solid var(--${namespace}-pbd, #d0d8e8);
  white-space: nowrap;
}

.${namespace}-tg-table tbody tr:last-child .${namespace}-tg-row-th {
  border-bottom: none;
}

.${namespace}-tg-clickable {
  cursor: pointer;
}
.${namespace}-tg-clickable:hover {
  background: var(--${namespace}-ph, #d0e0f5) !important;
}

/* ── 单元格 ── */
.${namespace}-tg-cell {
  padding: 3px;
  vertical-align: top;
  border-bottom: 1px solid var(--${namespace}-bl, #e4e8f0);
  border-right: 1px solid var(--${namespace}-bl, #e4e8f0);
  background: var(--${namespace}-bg, #ffffff);
  transition: background-color 0.12s;
}

.${namespace}-tg-cell:last-child {
  border-right: none;
}

.${namespace}-tg-table tbody tr:last-child .${namespace}-tg-cell {
  border-bottom: none;
}

.${namespace}-tg-cell--selectable {
  cursor: pointer;
}
.${namespace}-tg-cell--selectable:hover {
  background: var(--${namespace}-primary-bg, #e8edf5);
}

.${namespace}-tg-cell--selected {
  background: var(--${namespace}-primary-hover, #cce0ff);
}

.${namespace}-tg-cell--disabled {
  cursor: not-allowed;
  background: var(--${namespace}-bg-page, #f0f2f5);
}

.${namespace}-tg-cell--overlap {
  background: var(--${namespace}-rb, #fcecea);
}

/* ── 紧凑模式 ── */
.${namespace}-timegrid--compact .${namespace}-tg-table thead th {
  padding: 3px 2px;
  font-size: 11px;
}

.${namespace}-timegrid--compact .${namespace}-tg-row-th {
  padding: 2px;
  font-size: 10px;
}

.${namespace}-timegrid--compact .${namespace}-tg-cell {
  padding: 2px;
  vertical-align: middle;
  text-align: center;
}

/* ── 单元格内嵌项 ── */
.${namespace}-tg-items {
  display: flex;
  flex-direction: column;
  gap: 3px;
  height: 100%;
}

.${namespace}-tg-item {
  flex: 1;
  min-height: 0;
  display: flex;
  flex-direction: column;
  justify-content: center;
  padding: 3px 5px;
  border-radius: 2px;
  border: 1px solid var(--${namespace}-pbd, #d0d8e8);
  cursor: pointer;
  overflow: hidden;
  transition: filter 0.12s;
}

.${namespace}-tg-item:hover {
  filter: brightness(0.96);
}

.${namespace}-tg-item--dashed {
  border-style: dashed;
}

.${namespace}-tg-item-title {
  font-size: 11px;
  font-weight: bold;
  line-height: 1.25;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.${namespace}-tg-item-sub {
  font-size: 10px;
  line-height: 1.2;
  margin-top: 2px;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  opacity: 0.88;
}

/* 通用色调变体（无业务耦合） */
.${namespace}-tg-item--primary {
  background: var(--${namespace}-pb, #e8edf5);
  border-color: var(--${namespace}-p, #1a4f8a);
  color: var(--${namespace}-p, #1a4f8a);
}
.${namespace}-tg-item--success {
  background: #e6f5e6;
  border-color: #1e8449;
  color: #1e8449;
}
.${namespace}-tg-item--warning {
  background: var(--${namespace}-ob, #fef3e6);
  border-color: #d46b08;
  color: #d46b08;
}
.${namespace}-tg-item--danger {
  background: var(--${namespace}-rb, #fcecea);
  border-color: #c0392b;
  color: #c0392b;
}
.${namespace}-tg-item--purple {
  background: #f5eef8;
  border-color: #6c3483;
  color: #6c3483;
}
.${namespace}-tg-item--neutral {
  background: #f7fafc;
  border-color: #909eac;
  color: var(--${namespace}-tm, #5d6d7e);
}
</style>