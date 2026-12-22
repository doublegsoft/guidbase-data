<template>
  <div class="${namespace}-richtext" :style="{ height: height }">
    <!-- 加载遮罩 -->
    <div v-if="loading" class="${namespace}-richtext__loading-mask">
      <span class="${namespace}-richtext__loading-text">加载中...</span>
    </div>

    <!-- 顶部工具栏 -->
    <div class="${namespace}-toolbar ${namespace}-richtext__toolbar">
      <div class="${namespace}-richtext__toolbar-left">
        <span class="${namespace}-richtext__title">{{ title }}</span>

        <label class="${namespace}-richtext__tb-label">
          <span>主题</span>
          <select
            v-model="innerState.theme"
            class="${namespace}-select ${namespace}-richtext__select"
            @change="onMetaChange"
          >
            <option value="clean">简约清新</option>
            <option value="mag">杂志衬线</option>
            <option value="tech">科技蓝</option>
            <option value="warm">暖色手账</option>
          </select>
        </label>

        <label class="${namespace}-richtext__tb-check">
          <input v-model="includeMeta" type="checkbox" />
          <span>导出含标题和作者</span>
        </label>
      </div>

      <div class="${namespace}-richtext__toolbar-right">
        <button
          type="button"
          class="${namespace}-btn ${namespace}-btn--sm"
          :class="sourceMode ? '${namespace}-btn--primary' : '${namespace}-btn--default'"
          @click="toggleSourceMode"
        >
          {{ sourceMode ? '返回编辑' : 'HTML 源码' }}
        </button>
        <button
          type="button"
          class="${namespace}-btn ${namespace}-btn--default ${namespace}-btn--sm"
          title="复制带主题样式的富文本，可直接粘贴到公众号后台"
          @click="copyRichText"
        >
          复制富文本
        </button>
        <button
          type="button"
          class="${namespace}-btn ${namespace}-btn--default ${namespace}-btn--sm"
          @click="copyHtml"
        >
          复制 HTML
        </button>
      </div>
    </div>

    <!-- 富文本格式工具栏 -->
    <div v-if="!readonly && !sourceMode" class="${namespace}-richtext__fmt-bar">
      <button type="button" class="${namespace}-richtext__fmt-btn" title="撤销" @mousedown.prevent @click="execCmd('undo')">↶</button>
      <button type="button" class="${namespace}-richtext__fmt-btn" title="重做" @mousedown.prevent @click="execCmd('redo')">↷</button>

      <span class="${namespace}-richtext__sep" />

      <select
        v-model="blockStyle"
        class="${namespace}-select ${namespace}-richtext__fmt-select"
        @change="onBlockStyleChange"
      >
        <option value="p">正文</option>
        <option value="h2">二级标题</option>
        <option value="h3">三级标题</option>
        <option value="blockquote">引用</option>
        <option value="pre">代码块</option>
      </select>

      <span class="${namespace}-richtext__sep" />

      <button type="button" class="${namespace}-richtext__fmt-btn" title="加粗" @mousedown.prevent @click="execCmd('bold')"><b>B</b></button>
      <button type="button" class="${namespace}-richtext__fmt-btn" title="斜体" @mousedown.prevent @click="execCmd('italic')"><i>I</i></button>
      <button type="button" class="${namespace}-richtext__fmt-btn" title="下划线" @mousedown.prevent @click="execCmd('underline')"><u>U</u></button>
      <button type="button" class="${namespace}-richtext__fmt-btn" title="删除线" @mousedown.prevent @click="execCmd('strikeThrough')"><s>S</s></button>

      <input
        v-model="foreColor"
        type="color"
        class="${namespace}-richtext__color"
        title="文字颜色"
        @input="execCmd('foreColor', foreColor, true)"
      />
      <input
        v-model="hiliteColor"
        type="color"
        class="${namespace}-richtext__color"
        title="背景高亮"
        @input="execCmd('hiliteColor', hiliteColor, true)"
      />

      <span class="${namespace}-richtext__sep" />

      <button type="button" class="${namespace}-richtext__fmt-btn" title="左对齐" @mousedown.prevent @click="execCmd('justifyLeft', null, true)">≡</button>
      <button type="button" class="${namespace}-richtext__fmt-btn" title="居中对齐" @mousedown.prevent @click="execCmd('justifyCenter', null, true)">☰</button>
      <button type="button" class="${namespace}-richtext__fmt-btn" title="右对齐" @mousedown.prevent @click="execCmd('justifyRight', null, true)">≣</button>

      <span class="${namespace}-richtext__sep" />

      <button type="button" class="${namespace}-richtext__fmt-btn" @mousedown.prevent @click="execCmd('insertUnorderedList')">• 列表</button>
      <button type="button" class="${namespace}-richtext__fmt-btn" @mousedown.prevent @click="execCmd('insertOrderedList')">1. 列表</button>

      <span class="${namespace}-richtext__sep" />

      <button type="button" class="${namespace}-richtext__fmt-btn" @mousedown.prevent @click="toggleLinkBar">链接</button>
      <button type="button" class="${namespace}-richtext__fmt-btn" @mousedown.prevent @click="triggerImagePick">图片</button>
      <button type="button" class="${namespace}-richtext__fmt-btn" @mousedown.prevent @click="execCmd('insertHorizontalRule')">分割线</button>
      <button type="button" class="${namespace}-richtext__fmt-btn" @mousedown.prevent @click="insertTable">表格</button>
      <button type="button" class="${namespace}-richtext__fmt-btn" @mousedown.prevent @click="insertCallout('tip')">提示框</button>
      <button type="button" class="${namespace}-richtext__fmt-btn" @mousedown.prevent @click="insertCallout('warn')">警告框</button>
      <button type="button" class="${namespace}-richtext__fmt-btn" @mousedown.prevent @click="execCmd('removeFormat')">清除格式</button>

      <input ref="fileInputRef" type="file" accept="image/*" hidden @change="onImagePicked" />
    </div>

    <!-- 链接输入栏 -->
    <div v-if="linkRowOpen && !readonly && !sourceMode" class="${namespace}-richtext__link-row">
      <input
        ref="linkInputRef"
        v-model="linkUrl"
        type="text"
        class="${namespace}-input"
        placeholder="https://example.com"
        @keydown.enter.prevent="applyLink"
      />
      <button type="button" class="${namespace}-btn ${namespace}-btn--primary ${namespace}-btn--sm" @click="applyLink">
        确定
      </button>
      <button type="button" class="${namespace}-btn ${namespace}-btn--default ${namespace}-btn--sm" @mousedown.prevent @click="unlinkSelection">
        取消链接
      </button>
    </div>

    <!-- 主体编辑区 -->
    <div class="${namespace}-richtext__body">
      <!-- 元数据输入区 -->
      <div v-if="showMeta && !sourceMode" class="${namespace}-richtext__meta">
        <input
          v-model="innerState.title"
          type="text"
          class="${namespace}-richtext__meta-title"
          placeholder="文章标题"
          :readonly="readonly"
          @input="onMetaChange"
        />
        <input
          v-model="innerState.summary"
          type="text"
          class="${namespace}-richtext__meta-sub"
          placeholder="摘要（用于导出的 meta description）"
          :readonly="readonly"
          @input="onMetaChange"
        />
        <input
          v-model="innerState.author"
          type="text"
          class="${namespace}-richtext__meta-sub"
          placeholder="作者"
          :readonly="readonly"
          @input="onMetaChange"
        />
      </div>

      <!-- 可视化编辑区 -->
      <div
        v-show="!sourceMode"
        ref="edRef"
        class="${namespace}-richtext__editor"
        :class="{ 'is-readonly': readonly }"
        :contenteditable="!readonly"
        spellcheck="false"
        @input="onEditorInput"
        @paste="onEditorPaste"
      />

      <!-- HTML 源码 / 导入编辑区 -->
      <div v-show="sourceMode" class="${namespace}-richtext__source-wrap">
        <div class="${namespace}-richtext__source-bar">
          <select
            v-model="exportMode"
            class="${namespace}-select ${namespace}-richtext__select"
            @change="syncSourceText"
          >
            <option value="frag">正文片段（可清洗并应用回正文）</option>
            <option value="full">完整 HTML 文档（导出查看）</option>
          </select>
          <span class="${namespace}-richtext__tip">
            {{ exportMode === 'frag' ? '可粘贴或修改 HTML 后点击「应用到正文」，脚本与危险样式会被自动清除' : '完整 HTML 文档仅用于查看或复制' }}
          </span>
          <span style="flex: 1;" />
          <button
            v-if="!readonly && exportMode === 'frag'"
            type="button"
            class="${namespace}-btn ${namespace}-btn--primary ${namespace}-btn--sm"
            @click="applySourceToEditor"
          >
            应用到正文
          </button>
        </div>
        <textarea
          ref="srcTextRef"
          v-model="sourceDraft"
          class="${namespace}-textarea ${namespace}-richtext__code-area"
          :readonly="readonly || exportMode === 'full'"
        />
      </div>
    </div>

    <!-- 底部状态栏 -->
    <div class="${namespace}-statusbar ${namespace}-richtext__status">
      <span>
        <i class="${namespace}-status-dot" style="background: var(--${namespace}-success);" />
        字数：<strong class="${namespace}-richtext__mono">{{ wordCount }}</strong>
      </span>
      <span>约 <strong class="${namespace}-richtext__mono">{{ readingMinutes }}</strong> 分钟读完</span>
      <span style="margin-left: auto;" class="${namespace}-richtext__tip">
        图片以内嵌方式保存；发布到公众号时请在后台重新上传图片
      </span>
    </div>

    <!-- 轻提示 -->
    <div v-if="toastMsg" class="${namespace}-richtext__toast">
      {{ toastMsg }}
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, watch, nextTick, onMounted, onBeforeUnmount } from 'vue'

/* ── 主题与清洗常量 ── */
const makeTheme = (accent, font, h2Style, preColor) => ({
  root: `font-family:${'$'}{font};color:#2b2f36;font-size:16px;line-height:1.85;padding:22px 18px;background:#fff;word-break:break-word`,
  h1: 'font-size:24px;line-height:1.4;font-weight:700;margin:0 0 .5em;color:#111',
  meta: 'font-size:13px;color:#8a93a6;margin:0 0 1.6em',
  p: 'margin:0 0 1.1em',
  h2: h2Style,
  h3: `font-size:17px;font-weight:700;margin:1.5em 0 .6em;color:${'$'}{accent}`,
  blockquote: `margin:1.2em 0;padding:10px 14px;border-left:3px solid ${'$'}{accent};background:${'$'}{accent}14;color:#555`,
  ul: 'margin:0 0 1.1em;padding-left:1.4em',
  ol: 'margin:0 0 1.1em;padding-left:1.4em',
  li: 'margin:.3em 0',
  a: `color:${'$'}{accent};text-decoration:underline`,
  strong: `font-weight:700;color:${'$'}{accent}`,
  img: 'max-width:100%;height:auto;border-radius:6px;display:block;margin:1em auto',
  hr: `border:0;border-top:1px solid ${'$'}{accent}55;margin:1.8em 0`,
  pre: `background:${'$'}{preColor};color:#e2e8f0;padding:12px 14px;border-radius:8px;overflow:auto;font-size:13px;line-height:1.6;margin:1.1em 0`,
  precode: 'font-family:Menlo,Consolas,monospace;background:none;color:inherit',
  code: `font-family:Menlo,Consolas,monospace;background:${'$'}{accent}18;color:${'$'}{accent};padding:1px 5px;border-radius:4px;font-size:14px`,
  table: 'border-collapse:collapse;width:100%;margin:1em 0;font-size:14px',
  th: `border:1px solid ${'$'}{accent}55;padding:6px 8px;background:${'$'}{accent}18;text-align:left`,
  td: `border:1px solid ${'$'}{accent}33;padding:6px 8px`,
  'b:tip': `margin:1.2em 0;padding:10px 14px;border-radius:10px;background:${'$'}{accent}14;border:1px solid ${'$'}{accent}44`,
  'b:warn': 'margin:1.2em 0;padding:10px 14px;border-radius:10px;background:#fff4e3;border:1px solid #f0c27a',
})

const THEMES = {
  clean: makeTheme('#0f766e', '-apple-system,"PingFang SC","Microsoft YaHei",sans-serif', 'font-size:20px;font-weight:700;margin:1.8em 0 .8em;padding-left:10px;border-left:4px solid #0f766e;color:#111', '#1e293b'),
  mag: makeTheme('#9a3412', 'Georgia,"Songti SC","Noto Serif CJK SC",serif', 'font-size:21px;font-weight:700;margin:2em 0 .9em;text-align:center;color:#111;letter-spacing:2px;border-bottom:1px solid #9a3412;padding-bottom:.4em', '#292524'),
  tech: makeTheme('#2563eb', '-apple-system,"PingFang SC","Microsoft YaHei",sans-serif', 'font-size:20px;font-weight:700;margin:1.8em 0 .8em;color:#fff;background:#2563eb;padding:6px 14px;border-radius:6px', '#0f172a'),
  warm: makeTheme('#d97706', '"PingFang SC","Microsoft YaHei",sans-serif', 'font-size:19px;font-weight:700;margin:1.8em 0 .8em;color:#b45309;background:#fef3c7;padding:6px 14px;border-radius:999px;display:inline-block', '#44403c'),
}
THEMES.warm.root += ';background:#fffdf7'

const ALLOW_TAGS = new Set(
  'P,H2,H3,H4,BLOCKQUOTE,UL,OL,LI,A,IMG,STRONG,B,EM,I,U,S,STRIKE,BR,HR,PRE,CODE,SPAN,SECTION,TABLE,THEAD,TBODY,TR,TH,TD,DIV'.split(',')
)
const REMOVE_TAGS = new Set(['SCRIPT', 'STYLE', 'IFRAME', 'OBJECT', 'LINK', 'META', 'NOSCRIPT'])

/* ── Props & Emits ── */
const props = defineProps({
  modelValue:   { type: [Object, String], default: null },
  title:        { type: String,   default: 'HTML 文章编辑器' },
  height:       { type: String,   default: '100%' },
  readonly:     { type: Boolean,  default: false },
  showMeta:     { type: Boolean,  default: true },
  defaultTheme: { type: String,   default: 'clean' },
  fetchData:    { type: Function, default: null },
  fetchParams:  { type: Object,   default: () => ({}) },
  uploadImage:  { type: Function, default: null },
})

const emit = defineEmits(['update:modelValue', 'change', 'export'])

/* ── 默认示例数据 ── */
function createSeedArticle() {
  return {
    title: '为什么选择器要换成对象？',
    summary: '从一个下拉框谈信息展示的边界',
    author: '设计组',
    theme: props.defaultTheme || 'clean',
    html: '<h2>为什么选择器要换成对象？</h2><p>原生下拉框只能展示一行文字，当选项背后是<b>一整条业务记录</b>时，用户需要的信息远不止名字。</p><blockquote>好的选择器，让人在点下去之前就知道自己选的是什么。</blockquote><section data-b="tip"><p>提示：可在工具栏插入提示框、图片、表格，并支持一键复制带主题样式的富文本。</p></section><h3>写作建议</h3><ul><li>标题控制在 20 字以内</li><li>每段不超过 4 行</li><li>重点内容用<b>加粗</b>或颜色标出</li></ul>',
  }
}

function normalizeModel(val) {
  if (typeof val === 'string') {
    return {
      title: '',
      summary: '',
      author: '',
      theme: props.defaultTheme || 'clean',
      html: val,
    }
  }
  if (val && typeof val === 'object') {
    return {
      title: val.title ?? '',
      summary: val.summary ?? '',
      author: val.author ?? '',
      theme: val.theme || props.defaultTheme || 'clean',
      html: val.html ?? '',
    }
  }
  return null
}

/* ── 数据与远端加载 ── */
const hasFetcher = computed(() => typeof props.fetchData === 'function')
const loading = ref(false)
let reqId = 0

const initial = normalizeModel(props.modelValue) || (hasFetcher.value
  ? { title: '', summary: '', author: '', theme: props.defaultTheme || 'clean', html: '' }
  : createSeedArticle())

const innerState = reactive({
  title: initial.title,
  summary: initial.summary,
  author: initial.author,
  theme: initial.theme,
  html: initial.html,
})

/* ── DOM 引用与界面状态 ── */
const edRef = ref(null)
const fileInputRef = ref(null)
const linkInputRef = ref(null)
const srcTextRef = ref(null)

const sourceMode = ref(false)
const exportMode = ref('frag')
const sourceDraft = ref('')
const includeMeta = ref(true)
const blockStyle = ref('p')
const foreColor = ref('#d92d20')
const hiliteColor = ref('#fff3a3')
const linkRowOpen = ref(false)
const linkUrl = ref('')
const wordCount = ref(0)
const readingMinutes = ref(1)

const toastMsg = ref('')
let toastTimer = null

function showToast(msg) {
  toastMsg.value = msg
  clearTimeout(toastTimer)
  toastTimer = setTimeout(() => { toastMsg.value = '' }, 2400)
}

/* ── HTML 清洗与输出构建 ── */
function escHtml(s) {
  return String(s ?? '').replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]))
}

function filterAllowedStyles(s) {
  return s
    .split(';')
    .map(x => x.trim())
    .filter(x => /^(color|background-color|text-align|font-weight|font-style|text-decoration(-line)?)\s*:/i.test(x))
    .join(';')
}

function parseDomBody(html) {
  return new DOMParser().parseFromString(html || '', 'text/html').body
}

function cleanDom(nodeRoot) {
  ;[...nodeRoot.childNodes].forEach((node) => {
    if (node.nodeType === 3) return
    if (node.nodeType !== 1) {
      node.remove()
      return
    }
    const tag = node.tagName
    if (REMOVE_TAGS.has(tag)) {
      node.remove()
      return
    }
    cleanDom(node)
    if (!ALLOW_TAGS.has(tag)) {
      node.replaceWith(...node.childNodes)
      return
    }
    ;[...node.attributes].forEach((attr) => {
      const k = attr.name
      const v = attr.value
      if (k === 'href' && tag === 'A' && /^(https?:|mailto:|#)/i.test(v)) return
      if (k === 'src' && tag === 'IMG' && /^(https?:|data:image\/)/i.test(v)) return
      if (k === 'alt' || (k === 'data-b' && /^(tip|warn)$/.test(v))) return
      if (k === 'style') {
        const safe = filterAllowedStyles(v)
        if (safe) node.setAttribute('style', safe)
        else node.removeAttribute('style')
        return
      }
      node.removeAttribute(k)
    })
  })
}

function buildThemedSection() {
  const th = THEMES[innerState.theme] || THEMES.clean
  const body = parseDomBody(innerState.html)
  cleanDom(body)

  body.querySelectorAll('*').forEach((el) => {
    const t = el.tagName.toLowerCase()
    const key = el.dataset.b
      ? 'b:' + el.dataset.b
      : t === 'div'
        ? 'p'
        : t === 'b'
          ? 'strong'
          : t === 'strike'
            ? 's'
            : (t === 'code' && el.parentElement?.tagName === 'PRE')
              ? 'precode'
              : t
    if (th[key]) {
      const oldStyle = el.getAttribute('style') || ''
      el.setAttribute('style', th[key] + (oldStyle ? ';' + oldStyle : ''))
    }
    el.removeAttribute('data-b')
  })

  const root = document.createElement('section')
  root.setAttribute('style', th.root)

  if (includeMeta.value) {
    const h1 = document.createElement('h1')
    h1.setAttribute('style', th.h1)
    h1.textContent = innerState.title || '未命名文章'
    root.appendChild(h1)

    const metaP = document.createElement('p')
    metaP.setAttribute('style', th.meta)
    metaP.textContent = [innerState.author, new Date().toLocaleDateString('zh-CN')].filter(Boolean).join(' · ')
    root.appendChild(metaP)
  }

  while (body.firstChild) {
    root.appendChild(body.firstChild)
  }
  return root
}

function buildExportHtml(sectionEl, mode = 'full') {
  const inner = '<section style="' + sectionEl.getAttribute('style') + '">\n'
    + [...sectionEl.children].map(c => c.outerHTML).join('\n')
    + '\n</section>'

  if (mode === 'frag') return inner

  return `<!DOCTYPE html>
<html lang="zh-CN">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>${'$'}{escHtml(innerState.title || '未命名文章')}</title>
<meta name="description" content="${'$'}{escHtml(innerState.summary)}">
</head>
<body style="margin:0;background:#f3f4f6">
<article style="max-width:720px;margin:0 auto">
${'$'}{inner}
</article>
</body>
</html>`
}

function updateStats() {
  const text = edRef.value ? edRef.value.innerText : parseDomBody(innerState.html).innerText
  const cn = (text.match(/[\u4e00-\u9fff]/g) || []).length
  const en = (text.match(/[A-Za-z0-9]+/g) || []).length
  const total = cn + en
  wordCount.value = total
  readingMinutes.value = Math.max(1, Math.ceil(total / 400))
}

/* ── 数据同步 ── */
function emitChange() {
  const snapshot = {
    title: innerState.title,
    summary: innerState.summary,
    author: innerState.author,
    theme: innerState.theme,
    html: innerState.html,
  }
  if (typeof props.modelValue === 'string') {
    emit('update:modelValue', snapshot.html)
  } else {
    emit('update:modelValue', snapshot)
  }
  emit('change', {
    ...snapshot,
    wordCount: wordCount.value,
  })
}

function applyHtmlToEditor(html) {
  innerState.html = html || ''
  if (edRef.value && edRef.value.innerHTML !== innerState.html) {
    edRef.value.innerHTML = innerState.html
  }
  updateStats()
  if (sourceMode.value) syncSourceText()
}

watch(
  () => props.modelValue,
  (val) => {
    const next = normalizeModel(val)
    if (!next) return
    innerState.title = next.title
    innerState.summary = next.summary
    innerState.author = next.author
    innerState.theme = next.theme
    if (next.html !== innerState.html) {
      applyHtmlToEditor(next.html)
    } else {
      updateStats()
    }
  },
  { deep: true }
)

async function loadData() {
  if (!hasFetcher.value) return
  const id = ++reqId
  loading.value = true
  try {
    const res = await props.fetchData({ ...props.fetchParams })
    if (id !== reqId) return
    const next = normalizeModel(res?.data ?? res)
    if (next) {
      innerState.title = next.title
      innerState.summary = next.summary
      innerState.author = next.author
      innerState.theme = next.theme
      applyHtmlToEditor(next.html)
    }
  } catch (e) {
    if (id !== reqId) return
    console.error('RichText fetchData error:', e)
  } finally {
    if (id === reqId) loading.value = false
  }
}

watch(() => props.fetchParams, () => {
  if (hasFetcher.value) loadData()
}, { deep: true })

watch(() => props.fetchData, () => {
  if (hasFetcher.value) loadData()
})

/* ── 选区记忆与富文本命令 ── */
let savedRange = null

function onSelectionChange() {
  const ed = edRef.value
  if (!ed) return
  const sel = window.getSelection()
  if (sel && sel.rangeCount && ed.contains(sel.anchorNode)) {
    savedRange = sel.getRangeAt(0).cloneRange()
  }
}

function restoreSelection() {
  const ed = edRef.value
  if (!ed) return
  ed.focus()
  if (savedRange) {
    const sel = window.getSelection()
    sel.removeAllRanges()
    sel.addRange(savedRange)
  }
}

function execCmd(cmd, val = null, useCss = false) {
  if (props.readonly) return
  restoreSelection()
  document.execCommand('styleWithCSS', false, !!useCss)
  document.execCommand(cmd, false, val == null ? null : val)
  onEditorInput()
}

function onBlockStyleChange() {
  execCmd('formatBlock', blockStyle.value)
}

function toggleLinkBar() {
  linkRowOpen.value = !linkRowOpen.value
  if (linkRowOpen.value) {
    nextTick(() => linkInputRef.value?.focus())
  }
}

function applyLink() {
  const u = linkUrl.value.trim()
  if (/^(https?:|mailto:|#)/i.test(u)) {
    execCmd('createLink', u)
    linkRowOpen.value = false
    linkUrl.value = ''
  } else {
    showToast('请输入以 http(s):// 开头的链接')
  }
}

function unlinkSelection() {
  execCmd('unlink')
}

function triggerImagePick() {
  restoreSelection()
  fileInputRef.value?.click()
}

async function onImagePicked(ev) {
  const file = ev.target.files?.[0]
  if (!file) return
  try {
    if (typeof props.uploadImage === 'function') {
      const url = await props.uploadImage(file)
      if (url) {
        execCmd('insertHTML', `<img src="${'$'}{escHtml(url)}" alt="${'$'}{escHtml(file.name)}"><p><br></p>`)
      }
    } else {
      const reader = new FileReader()
      reader.onload = () => {
        execCmd('insertHTML', `<img src="${'$'}{reader.result}" alt="${'$'}{escHtml(file.name)}"><p><br></p>`)
      }
      reader.readAsDataURL(file)
    }
  } finally {
    ev.target.value = ''
  }
}

function insertTable() {
  const row = tag => '<tr>' + `<${'$'}{tag}>&nbsp;</${'$'}{tag}>`.repeat(3) + '</tr>'
  execCmd('insertHTML', '<table><tbody>' + row('th') + row('td') + row('td') + '</tbody></table><p><br></p>')
}

function insertCallout(type) {
  const text = type === 'warn' ? '注意事项' : '提示内容'
  execCmd('insertHTML', `<section data-b="${'$'}{type}"><p>${'$'}{text}</p></section><p><br></p>`)
}

function onEditorInput() {
  if (!edRef.value) return
  innerState.html = edRef.value.innerHTML
  updateStats()
  emitChange()
}

function onMetaChange() {
  if (sourceMode.value) syncSourceText()
  emitChange()
}

function onEditorPaste(ev) {
  if (props.readonly) return
  ev.preventDefault()
  const html = ev.clipboardData?.getData('text/html')
  const text = ev.clipboardData?.getData('text/plain') || ''
  if (html) {
    const body = parseDomBody(html)
    cleanDom(body)
    document.execCommand('insertHTML', false, body.innerHTML)
  } else {
    document.execCommand('insertText', false, text)
  }
  onEditorInput()
}

/* ── 源码模式与复制导出 ── */
function syncSourceText() {
  if (exportMode.value === 'full') {
    sourceDraft.value = buildExportHtml(buildThemedSection(), 'full')
  } else {
    sourceDraft.value = innerState.html
  }
}

function toggleSourceMode() {
  sourceMode.value = !sourceMode.value
  if (sourceMode.value) {
    syncSourceText()
  }
}

function applySourceToEditor() {
  const body = parseDomBody(sourceDraft.value)
  cleanDom(body)
  applyHtmlToEditor(body.innerHTML)
  emitChange()
  sourceMode.value = false
  showToast('已清洗并应用到正文')
}

async function copyHtml() {
  const src = getFullHtml('full')
  try {
    await navigator.clipboard.writeText(src)
    emit('export', { type: 'html', content: src })
    showToast('HTML 已复制')
  } catch (e) {
    sourceMode.value = true
    exportMode.value = 'full'
    syncSourceText()
    await nextTick()
    srcTextRef.value?.select()
    showToast('已选中源码，请按 Ctrl/⌘ + C 复制')
  }
}

function copyRichText() {
  const section = buildThemedSection()
  const host = document.createElement('div')
  host.style.cssText = 'position:fixed;left:-9999px;top:0;opacity:0;pointer-events:none;'
  host.appendChild(section)
  document.body.appendChild(host)

  let ok = false
  try {
    const sel = window.getSelection()
    const range = document.createRange()
    range.selectNodeContents(host)
    sel.removeAllRanges()
    sel.addRange(range)
    ok = document.execCommand('copy')
    sel.removeAllRanges()
  } catch (e) {
    ok = false
  } finally {
    host.remove()
  }

  if (ok) emit('export', { type: 'rich', content: section.outerHTML })
  showToast(ok ? '富文本已复制，可直接粘贴到公众号后台' : '复制失败，请使用「复制 HTML」')
}

/* ── 对外暴露方法 ── */
function refresh() {
  return loadData()
}

function getHtml() {
  return innerState.html
}

function getFullHtml(mode = 'full') {
  return buildExportHtml(buildThemedSection(), mode)
}

function getData() {
  return {
    title: innerState.title,
    summary: innerState.summary,
    author: innerState.author,
    theme: innerState.theme,
    html: innerState.html,
    wordCount: wordCount.value,
  }
}

function setHtml(html) {
  applyHtmlToEditor(html)
  emitChange()
}

onMounted(() => {
  document.addEventListener('selectionchange', onSelectionChange)
  try {
    document.execCommand('defaultParagraphSeparator', false, 'p')
  } catch (e) {}

  if (edRef.value) {
    edRef.value.innerHTML = innerState.html
  }
  updateStats()

  if (hasFetcher.value) {
    loadData()
  }
})

onBeforeUnmount(() => {
  document.removeEventListener('selectionchange', onSelectionChange)
  clearTimeout(toastTimer)
})

defineExpose({
  refresh,
  loading,
  getHtml,
  getFullHtml,
  getData,
  setHtml,
  copyRichText,
  copyHtml,
})
</script>

<style scoped>
/* ══════════════════════════════════════════════
   RichText — ${namespace}-richtext
   高密度工单风格 HTML 富文本文章编辑器组件
   ══════════════════════════════════════════════ */

.${namespace}-richtext {
  position: relative;
  display: flex;
  flex-direction: column;
  min-height: 0;
  overflow: hidden;
  border: 1px solid var(--${namespace}-border);
  background: var(--${namespace}-bg);
  font-family: var(--${namespace}-font);
  font-size: 12px;
  color: var(--${namespace}-text);
}

/* ── 加载遮罩 ── */
.${namespace}-richtext__loading-mask {
  position: absolute;
  inset: 0;
  z-index: 20;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(255, 255, 255, 0.6);
}
.${namespace}-richtext__loading-text {
  padding: 6px 16px;
  background: var(--${namespace}-primary-bg);
  border: 1px solid var(--${namespace}-primary-border);
  border-radius: var(--${namespace}-radius-sm);
  font-size: 12px;
  color: var(--${namespace}-primary);
}

/* ── 顶部工具栏 ── */
.${namespace}-richtext__toolbar {
  justify-content: space-between;
  flex-wrap: wrap;
  padding: 5px 10px;
  border-bottom: 1px solid var(--${namespace}-border-light);
}
.${namespace}-richtext__toolbar-left,
.${namespace}-richtext__toolbar-right {
  display: flex;
  align-items: center;
  gap: var(--${namespace}-sp-sm);
  flex-wrap: wrap;
}
.${namespace}-richtext__title {
  font-weight: bold;
  font-size: 12px;
  color: var(--${namespace}-primary);
  margin-right: 4px;
}
.${namespace}-richtext__tb-label,
.${namespace}-richtext__tb-check {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  font-size: 11px;
  color: var(--${namespace}-text-muted);
  cursor: pointer;
}
.${namespace}-richtext__select {
  flex: none;
  width: auto;
  min-width: 88px;
}

/* ── 格式工具栏 ── */
.${namespace}-richtext__fmt-bar {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  gap: 2px 3px;
  padding: 4px 10px;
  background: var(--${namespace}-primary-bg);
  border-bottom: 1px solid var(--${namespace}-primary-border);
  flex-shrink: 0;
}
.${namespace}-richtext__fmt-btn {
  height: 20px;
  padding: 0 6px;
  border: 1px solid transparent;
  border-radius: var(--${namespace}-radius-sm);
  background: transparent;
  color: var(--${namespace}-text);
  font-family: var(--${namespace}-font);
  font-size: 11px;
  cursor: pointer;
  line-height: 18px;
}
.${namespace}-richtext__fmt-btn:hover {
  background: var(--${namespace}-primary-hover);
  border-color: var(--${namespace}-primary-border);
  color: var(--${namespace}-primary);
}
.${namespace}-richtext__fmt-select {
  flex: none;
  width: auto;
  min-width: 78px;
  height: 20px;
  font-size: 11px;
}
.${namespace}-richtext__sep {
  width: 1px;
  height: 14px;
  background: var(--${namespace}-primary-border);
  margin: 0 3px;
}
.${namespace}-richtext__color {
  width: 22px;
  height: 20px;
  padding: 1px;
  border: 1px solid var(--${namespace}-border);
  border-radius: var(--${namespace}-radius-sm);
  background: var(--${namespace}-bg);
  cursor: pointer;
}

/* ── 链接输入行 ── */
.${namespace}-richtext__link-row {
  display: flex;
  align-items: center;
  gap: var(--${namespace}-sp-sm);
  padding: 4px 10px;
  border-bottom: 1px solid var(--${namespace}-warning-border);
  background: var(--${namespace}-warning-bg);
  flex-shrink: 0;
}

/* ── 主体区 ── */
.${namespace}-richtext__body {
  flex: 1;
  min-height: 0;
  display: flex;
  flex-direction: column;
  overflow: hidden;
  background: var(--${namespace}-bg);
}

/* ── 元数据区 ── */
.${namespace}-richtext__meta {
  padding: 10px 18px 4px;
  display: flex;
  flex-direction: column;
  gap: 4px;
  flex-shrink: 0;
}
.${namespace}-richtext__meta-title {
  width: 100%;
  border: 0;
  border-bottom: 1px solid var(--${namespace}-border-light);
  background: transparent;
  padding: 4px 0;
  font-family: var(--${namespace}-font);
  font-size: 16px;
  font-weight: bold;
  color: var(--${namespace}-primary);
  outline: none;
}
.${namespace}-richtext__meta-title:focus {
  border-bottom-color: var(--${namespace}-primary);
}
.${namespace}-richtext__meta-sub {
  width: 100%;
  border: 0;
  border-bottom: 1px dashed var(--${namespace}-border-light);
  background: transparent;
  padding: 3px 0;
  font-family: var(--${namespace}-font);
  font-size: 12px;
  color: var(--${namespace}-text-muted);
  outline: none;
}
.${namespace}-richtext__meta-sub:focus {
  border-bottom-color: var(--${namespace}-primary);
}
.${namespace}-richtext__meta-title::placeholder,
.${namespace}-richtext__meta-sub::placeholder {
  color: var(--${namespace}-text-light);
}

/* ── 正文编辑区 ── */
.${namespace}-richtext__editor {
  flex: 1;
  min-height: 240px;
  overflow-y: auto;
  padding: 12px 18px 28px;
  outline: none;
  font-family: var(--${namespace}-font);
  font-size: 13px;
  line-height: 1.8;
  color: var(--${namespace}-text);
}
.${namespace}-richtext__editor.is-readonly {
  background: var(--${namespace}-bg-page);
  color: var(--${namespace}-text-muted);
}
.${namespace}-richtext__editor :deep(h2) {
  font-size: 16px;
  color: var(--${namespace}-primary);
  margin: 1.2em 0 0.4em;
}
.${namespace}-richtext__editor :deep(h3) {
  font-size: 14px;
  color: var(--${namespace}-primary-dark);
  margin: 1em 0 0.3em;
}
.${namespace}-richtext__editor :deep(p) {
  margin: 0 0 0.8em;
}
.${namespace}-richtext__editor :deep(img) {
  max-width: 100%;
  border-radius: var(--${namespace}-radius-sm);
  border: 1px solid var(--${namespace}-border-light);
}
.${namespace}-richtext__editor :deep(blockquote) {
  margin: 0.8em 0;
  padding: 6px 12px;
  border-left: 3px solid var(--${namespace}-primary);
  background: var(--${namespace}-primary-bg);
  color: var(--${namespace}-text-muted);
}
.${namespace}-richtext__editor :deep(pre) {
  background: var(--${namespace}-text);
  color: var(--${namespace}-bg);
  padding: 8px 12px;
  border-radius: var(--${namespace}-radius-sm);
  font-family: var(--${namespace}-mono);
  font-size: 12px;
  overflow: auto;
}
.${namespace}-richtext__editor :deep(table) {
  width: 100%;
  border-collapse: collapse;
  margin: 0.8em 0;
  font-size: 12px;
}
.${namespace}-richtext__editor :deep(th) {
  border: 1px solid var(--${namespace}-primary-border);
  background: var(--${namespace}-primary-bg);
  color: var(--${namespace}-primary);
  padding: 4px 6px;
  text-align: left;
}
.${namespace}-richtext__editor :deep(td) {
  border: 1px solid var(--${namespace}-border-light);
  padding: 4px 6px;
}
.${namespace}-richtext__editor :deep([data-b]) {
  margin: 0.8em 0;
  padding: 6px 12px;
  border-radius: var(--${namespace}-radius-sm);
  position: relative;
}
.${namespace}-richtext__editor :deep([data-b="tip"]) {
  background: var(--${namespace}-teal-bg);
  border: 1px solid var(--${namespace}-teal-border);
}
.${namespace}-richtext__editor :deep([data-b="warn"]) {
  background: var(--${namespace}-warning-bg);
  border: 1px solid var(--${namespace}-warning-border);
}
.${namespace}-richtext__editor :deep([data-b])::before {
  content: attr(data-b);
  position: absolute;
  right: 8px;
  top: 2px;
  font-size: 10px;
  font-family: var(--${namespace}-mono);
  color: var(--${namespace}-text-light);
  text-transform: uppercase;
}

/* ── HTML 源码模式 ── */
.${namespace}-richtext__source-wrap {
  flex: 1;
  min-height: 0;
  display: flex;
  flex-direction: column;
  gap: var(--${namespace}-sp-sm);
  padding: var(--${namespace}-sp-md);
  background: var(--${namespace}-bg-page);
}
.${namespace}-richtext__source-bar {
  display: flex;
  align-items: center;
  gap: var(--${namespace}-sp-md);
  flex-wrap: wrap;
}
.${namespace}-richtext__code-area {
  flex: 1;
  width: 100%;
  min-height: 240px;
  padding: 8px 10px;
  border-radius: var(--${namespace}-radius-sm);
  background: var(--${namespace}-bg);
  font-family: var(--${namespace}-mono);
  font-size: 12px;
  line-height: 1.5;
  resize: none;
}

/* ── 底部状态栏 ── */
.${namespace}-richtext__status {
  white-space: nowrap;
}
.${namespace}-richtext__mono {
  font-family: var(--${namespace}-mono);
  color: var(--${namespace}-primary);
}
.${namespace}-richtext__tip {
  color: var(--${namespace}-text-light);
  font-size: 11px;
}

/* ── 轻提示 ── */
.${namespace}-richtext__toast {
  position: fixed;
  left: 50%;
  bottom: 24px;
  transform: translateX(-50%);
  background: var(--${namespace}-primary-dark);
  color: var(--${namespace}-bg);
  padding: 6px 14px;
  border-radius: var(--${namespace}-radius-sm);
  font-size: 12px;
  z-index: 300;
  box-shadow: var(--${namespace}-shadow-md);
}
</style>