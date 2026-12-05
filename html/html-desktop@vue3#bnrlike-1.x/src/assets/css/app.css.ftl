/**
 * BNR Design System
 * 基于 ccb-premise.html 提取，前缀统一为 ${namespace}-
 * ─────────────────────────────────────────────
 * 目录
 *  1. Reset & Base
 *  2. Design Tokens (CSS Variables)
 *  3. Layout — Shell / Main / Sidebar / Content
 *  4. Topbar
 *  5. Breadcrumb
 *  6. Object Header
 *  7. Tabs
 *  8. Panel
 *  9. Field View  (只读字段网格)
 * 10. Form Grid   (编辑表单)
 * 11. Buttons
 * 12. Badge / Tag
 * 13. Table
 * 14. Alert Bar
 * 15. Status Bar
 * 16. Timeline
 * 17. Map Placeholder
 * 18. Tooltip Mark
 * ─────────────────────────────────────────────
 */

/* ══════════════════════════════════════════════
   1. Reset & Base
   ══════════════════════════════════════════════ */
*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

html, body {
  height: 100%;
  font-family: var(--${namespace}-font);
  font-size: 12px;
  color: var(--${namespace}-text);
  background: var(--${namespace}-bg-page);
  overflow: hidden;
}

/* ══════════════════════════════════════════════
   2. Design Tokens
   ══════════════════════════════════════════════ */
:root {

  /* -- Primary (blue) -- */
  --${namespace}-primary:          #1a4f8a;
  --${namespace}-primary-dark:     #15407a;
  --${namespace}-primary-bg:       #e8edf5;
  --${namespace}-primary-border:   #d0d8e8;
  --${namespace}-primary-hover:    #d0e0f5;

  /* -- Success (green) -- */
  --${namespace}-success:          #1e8449;
  --${namespace}-success-dark:     #196f3d;
  --${namespace}-success-bg:       #e6f5e6;
  --${namespace}-success-border:   #8cc88c;

  /* -- Danger (red) -- */
  --${namespace}-danger:           #c0392b;
  --${namespace}-danger-dark:      #a93226;
  --${namespace}-danger-bg:        #fcecea;
  --${namespace}-danger-border:    #f0a0a0;

  /* -- Warning (orange) -- */
  --${namespace}-warning:          #d46b08;
  --${namespace}-warning-bg:       #fef3e6;
  --${namespace}-warning-border:   #e8b87a;

  /* -- Purple -- */
  --${namespace}-purple:           #6c3483;
  --${namespace}-purple-bg:        #f5eef8;
  --${namespace}-purple-border:    #c39bd3;

  /* -- Teal -- */
  --${namespace}-teal:             #0e6655;
  --${namespace}-teal-bg:          #d1f2eb;
  --${namespace}-teal-border:      #a2d9ce;

  /* -- Neutral text -- */
  --${namespace}-text:             #1c2833;
  --${namespace}-text-muted:       #5d6d7e;
  --${namespace}-text-light:       #909eac;
  --${namespace}-text-disabled:    #c8d0d8;

  /* -- Neutral surface -- */
  --${namespace}-border:           #c8c8c8;
  --${namespace}-border-light:     #e4e8f0;
  --${namespace}-bg:               #ffffff;
  --${namespace}-bg-page:          #f0f2f5;
  --${namespace}-bg-hover:         #e8edf5;

  /* -- Accent -- */
  --${namespace}-gold:             #ffd700;
  --${namespace}-gold-dark:        #DAA520;

  /* -- Typography -- */
  --${namespace}-font:   "Microsoft YaHei", "微软雅黑", SimSun, sans-serif;
  --${namespace}-mono:   Consolas, "Courier New", monospace;

  /* -- Spacing -- */
  --${namespace}-sp-xs:  4px;
  --${namespace}-sp-sm:  6px;
  --${namespace}-sp-md:  8px;
  --${namespace}-sp-lg:  14px;

  /* -- Radius -- */
  --${namespace}-radius-sm: 2px;
  --${namespace}-radius-md: 4px;

  /* -- Shadow -- */
  --${namespace}-shadow-inset: inset 0 1px 2px rgba(28,40,51,0.06);
  --${namespace}-shadow-sm: 0 1px 3px rgba(28,40,51,0.05), 0 1px 2px rgba(28,40,51,0.03);
  --${namespace}-shadow-md: 0 4px 12px rgba(21,64,122,0.06);

  --${namespace}-p: #1a4f8a; --${namespace}-pd: #15407a; --${namespace}-ph: #d0e0f5;
  --${namespace}-pb: #e8edf5; --${namespace}-pbd: #d0d8e8;
  --${namespace}-bl: #e4e8f0; --${namespace}-bd: #c8c8c8; --${namespace}-bg: #fff; --${namespace}-bgp: #f0f2f5;
  --${namespace}-t: #1c2833; --${namespace}-tm: #5d6d7e; --${namespace}-tl: #909eac;
  --${namespace}-rb: #fcecea; --${namespace}-ob: #fef3e6;
}

/* ══════════════════════════════════════════════
   3. Layout
   ══════════════════════════════════════════════ */

/* Shell — full-viewport column flex container */
.${namespace}-shell {
  display: flex;
  flex-direction: column;
  height: 100vh;
}

/* Main — horizontal flex row below topbar */
.${namespace}-main {
  display: flex;
  flex: 1;
  min-height: 0;
  overflow: hidden;
}

/* Sidebar */
.${namespace}-sidebar {
  width: 168px;
  background: var(--${namespace}-bg);
  border-right: 1px solid #ddd;
  overflow-y: auto;
  flex-shrink: 0;
}

.${namespace}-divider {
  height: 8px;
}

.${namespace}-toolbar { 
  flex-shrink:0; 
  display:flex; 
  align-items:center; 
  gap:8px; 
  padding:8px 14px; 
  background:#fff;
  border-bottom:1px solid #d9d9d9; 
}

.${namespace}-toolbar > .${namespace}-dp,
.${namespace}-toolbar > .${namespace}-dd,
.${namespace}-toolbar > .${namespace}-input,
.${namespace}-toolbar > .${namespace}-select {
  flex: 0 0 140px;
  min-width: 100px;
}

.${namespace}-nav-section {
  font-size: 10px;
  font-weight: bold;
  color: var(--${namespace}-text-light);
  text-transform: uppercase;
  letter-spacing: .06em;
  padding: 7px 10px 2px;
  background: var(--${namespace}-bg-page);
}

.${namespace}-nav-item {
  padding: 6px 8px 6px 16px;
  font-size: 12px;
  cursor: pointer;
  border-bottom: 1px solid #f5f5f5;
  color: #444;
  display: flex;
  align-items: center;
  justify-content: space-between;
}
.${namespace}-nav-item:hover { background: var(--${namespace}-primary-bg); color: var(--${namespace}-primary); }
.${namespace}-nav-item.${namespace}-active {
  background: var(--${namespace}-primary-hover);
  color: var(--${namespace}-primary);
  font-weight: bold;
  border-left: 3px solid var(--${namespace}-primary);
  padding-left: 13px;
}

/* Content area */
.${namespace}-content {
  flex: 1;
  min-height: 0;
  overflow: hidden;
  display: flex;
  flex-direction: column;
}

/* Page scroll area */
.${namespace}-page {
  flex: 1;
  min-height: 0;
  overflow: hidden;
  display: flex;
  flex-direction: column;
  background: var(--${namespace}-bg-page);
}
.${namespace}-page.${namespace}-hidden { display: none; }

/* Page body — scrollable content area inside ${namespace}-page */
.${namespace}-page-body {
  flex: 1;
  overflow-y: auto;
  min-height: 0;
  padding: var(--${namespace}-sp-md);
  display: flex;
  flex-direction: column;
  gap: 7px;
}

.${namespace}-page-inner {
  padding: var(--${namespace}-sp-md);
  display: flex;
  flex-direction: column;
  gap: 7px;
}

/* ══════════════════════════════════════════════
   4. Topbar
   ══════════════════════════════════════════════ */
.${namespace}-topbar {
  background: linear-gradient(90deg, #0d3a6e 0%, var(--${namespace}-primary) 60%, #1a5f9a 100%);
  color: #fff;
  height: 42px;
  display: flex;
  align-items: center;
  padding: 0 var(--${namespace}-lg, 14px);
  flex-shrink: 0;
  border-bottom: 2px solid var(--${namespace}-gold);
}

.${namespace}-logo {
  font-size: 14px;
  font-weight: bold;
  letter-spacing: 1px;
  padding-right: 14px;
  border-right: 1px solid rgba(255,255,255,.25);
  margin-right: 12px;
  white-space: nowrap;
  flex-shrink: 0;
}
.${namespace}-logo em { color: var(--${namespace}-gold); font-style: normal; }

/* Top navigation item */
.${namespace}-tnav {
  padding: 0 10px;
  height: 42px;
  display: flex;
  align-items: center;
  font-size: 12px;
  cursor: pointer;
  color: rgba(255,255,255,.85);
  border-bottom: 2px solid transparent;
  white-space: nowrap;
}
.${namespace}-tnav:hover { background: rgba(255,255,255,.1); }
.${namespace}-tnav.${namespace}-active {
  background: rgba(255,255,255,.15);
  border-bottom-color: var(--${namespace}-gold);
}

/* Topbar right slot */
.${namespace}-topbar-right {
  margin-left: auto;
  display: flex;
  align-items: center;
  gap: 12px;
  font-size: 11px;
  color: rgba(255,255,255,.8);
  flex-shrink: 0;
}
.${namespace}-topbar-right span { cursor: pointer; }
.${namespace}-topbar-right span:hover { color: #fff; }

/* Clock / monospace chip in topbar */
.${namespace}-clock {
  background: rgba(0,0,0,.2);
  padding: 2px 8px;
  font-family: var(--${namespace}-mono);
  letter-spacing: .5px;
}

/* ══════════════════════════════════════════════
   5. Breadcrumb
   ══════════════════════════════════════════════ */
.${namespace}-breadcrumb {
  background: var(--${namespace}-bg);
  padding: 0 var(--${namespace}-lg, 14px);
  height: 28px;
  display: flex;
  align-items: center;
  gap: 5px;
  font-size: 12px;
  color: var(--${namespace}-text-light);
  border-bottom: 1px solid var(--${namespace}-border-light);
  flex-shrink: 0;
}
.${namespace}-breadcrumb a { color: var(--${namespace}-primary); cursor: pointer; }
.${namespace}-breadcrumb a:hover { text-decoration: underline; }

/* ── 记录导航 (上一条 / 下一条) ── */
.${namespace}-record-nav {
  margin-left: auto;
  display: flex;
  align-items: center;
  gap: 0;
  flex-shrink: 0;
}

.${namespace}-rn-btn {
  display: inline-flex;
  align-items: center;
  gap: 3px;
  height: 22px;
  padding: 0 8px;
  border: 1px solid var(--${namespace}-border-light);
  background: var(--${namespace}-bg);
  color: var(--${namespace}-text-muted);
  font-size: 11px;
  font-family: var(--${namespace}-font);
  cursor: pointer;
  white-space: nowrap;
  transition: all 0.18s ease;
}

.${namespace}-rn-btn:first-of-type {
  border-radius: var(--${namespace}-radius-sm) 0 0 var(--${namespace}-radius-sm);
}

.${namespace}-rn-btn:last-of-type {
  border-radius: 0 var(--${namespace}-radius-sm) var(--${namespace}-radius-sm) 0;
}

.${namespace}-rn-btn:hover:not(:disabled) {
  color: var(--${namespace}-primary);
  background: var(--${namespace}-primary-bg);
  border-color: var(--${namespace}-primary-border);
  z-index: 1;
}

.${namespace}-rn-btn:active:not(:disabled) {
  background: var(--${namespace}-primary-hover);
}

.${namespace}-rn-btn:disabled {
  opacity: 0.35;
  cursor: not-allowed;
  background: #fafbfc;
}

.${namespace}-rn-arrow {
  font-size: 9px;
  transition: transform 0.18s ease;
  opacity: 0.65;
}

.${namespace}-rn-btn:hover:not(:disabled) .${namespace}-rn-arrow {
  opacity: 1;
}

.${namespace}-rn-arrow--left  { margin-right: 1px; }
.${namespace}-rn-arrow--right { margin-left: 1px; }

.${namespace}-rn-btn:hover:not(:disabled) .${namespace}-rn-arrow--left  { transform: translateX(-1.5px); }
.${namespace}-rn-btn:hover:not(:disabled) .${namespace}-rn-arrow--right { transform: translateX(1.5px); }

.${namespace}-rn-idx {
  display: flex;
  align-items: center;
  justify-content: center;
  height: 22px;
  min-width: 40px;
  padding: 0 6px;
  font-size: 11px;
  font-family: var(--${namespace}-mono);
  color: var(--${namespace}-text-muted);
  background: #fafbfc;
  border-top: 1px solid var(--${namespace}-border-light);
  border-bottom: 1px solid var(--${namespace}-border-light);
  user-select: none;
}

/* ══════════════════════════════════════════════
   6. Object Header
   ══════════════════════════════════════════════ */
.${namespace}-obj-head {
  background: linear-gradient(180deg, var(--${namespace}-primary-bg) 0%, #dce7f5 100%);
  border-bottom: 1px solid var(--${namespace}-primary-border);
  padding: 8px var(--${namespace}-lg, 14px);
  display: flex;
  align-items: center;
  gap: 14px;
  flex-shrink: 0;
}

.${namespace}-obj-icon {
  width: 38px;
  height: 38px;
  border-radius: var(--${namespace}-radius-md);
  background: var(--${namespace}-primary);
  color: var(--${namespace}-gold);
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 18px;
  font-weight: bold;
  flex-shrink: 0;
  border: 1px solid var(--${namespace}-primary-dark);
}

.${namespace}-obj-title {
  font-size: 16px;
  font-weight: bold;
  color: var(--${namespace}-primary);
  letter-spacing: .5px;
}
.${namespace}-obj-id {
  font-family: var(--${namespace}-mono);
  font-size: 13px;
  color: var(--${namespace}-primary-dark);
  font-weight: bold;
  margin-top: 2px;
}
.${namespace}-obj-meta {
  font-size: 11px;
  color: var(--${namespace}-text-muted);
  margin-top: 2px;
  display: flex;
  gap: 10px;
  flex-wrap: wrap;
}
.${namespace}-obj-meta span { display: flex; align-items: center; gap: 3px; }

.${namespace}-obj-status {
  margin-left: auto;
  display: flex;
  flex-direction: column;
  align-items: flex-end;
  gap: 5px;
  flex-shrink: 0;
}
.${namespace}-obj-actions { display: flex; gap: 5px; align-items: center; }

/* Status chips */
.${namespace}-status-chip {
  padding: 3px 12px;
  font-size: 12px;
  font-weight: bold;
  border: 1px solid;
  border-radius: var(--${namespace}-radius-sm);
  text-align: center;
  min-width: 64px;
}
.${namespace}-status-active   { background: var(--${namespace}-success-bg);  color: var(--${namespace}-success);  border-color: var(--${namespace}-success-border); }
.${namespace}-status-inactive { background: #f5f5f5; color: #888; border-color: #ccc; }
.${namespace}-status-pending  { background: var(--${namespace}-warning-bg);  color: var(--${namespace}-warning);  border-color: var(--${namespace}-warning-border); }

/* ══════════════════════════════════════════════
   7. Tabs
   ══════════════════════════════════════════════ */
.${namespace}-tabs {
  display: flex;
  background: var(--${namespace}-bg);
  border-bottom: 2px solid var(--${namespace}-primary);
  flex-shrink: 0;
}
.${namespace}-tab {
  padding: 6px 14px;
  font-size: 12px;
  cursor: pointer;
  color: #555;
  border-right: 1px solid #eee;
  display: flex;
  align-items: center;
  gap: 4px;
  white-space: nowrap;
}
.${namespace}-tab:hover { background: var(--${namespace}-primary-bg); color: var(--${namespace}-primary); }
.${namespace}-tab.${namespace}-active { background: var(--${namespace}-primary); color: #fff; font-weight: bold; }

/* Badge inside tab (count pill) */
.${namespace}-tab-badge {
  background: var(--${namespace}-primary);
  color: #fff;
  font-size: 10px;
  padding: 0 4px;
  border-radius: 8px;
  margin-left: 2px;
}
.${namespace}-tab.${namespace}-active .${namespace}-tab-badge { background: rgba(255,255,255,.3); }

/* Right-aligned slot in tabs row */
.${namespace}-tabs-right {
  margin-left: auto;
  padding: 4px 10px;
  display: flex;
  gap: 5px;
  align-items: center;
  flex-shrink: 0;
}

.${namespace}-tabs-content {
  flex: 1;
  min-height: 0;
  overflow: hidden;
  display: flex;
  flex-direction: column;
}

.${namespace}-tabs-content > div {
  flex: 1;
  min-height: 0;
  display: flex;
  flex-direction: column;
  overflow-y: auto;
}

/* ══════════════════════════════════════════════
   8. Panel
   ══════════════════════════════════════════════ */
.${namespace}-panel {
  background: var(--${namespace}-bg);
  border: 1px solid #d9d9d9;
}

/* Panel header */
.${namespace}-panel-head {
  background: var(--${namespace}-primary-bg);
  color: var(--${namespace}-primary);
  padding: 5px 10px;
  font-size: 12px;
  font-weight: bold;
  <#--  border-bottom: 1px solid var(--${namespace}-primary-border);  -->
  display: flex;
  align-items: center;
  gap: 5px;
}
/* Left accent bar via pseudo-element */
.${namespace}-panel-head::before {
  content: '';
  width: 3px;
  height: 12px;
  background: var(--${namespace}-primary);
  display: inline-block;
  flex-shrink: 0;
}

/* Color variants */
.${namespace}-panel-head--warning {
  background: var(--${namespace}-warning-bg);
  color: var(--${namespace}-warning);
  border-bottom-color: var(--${namespace}-warning-border);
}
.${namespace}-panel-head--warning::before { background: var(--${namespace}-warning); }

.${namespace}-panel-head--success {
  background: var(--${namespace}-success-bg);
  color: var(--${namespace}-success);
  border-bottom-color: var(--${namespace}-success-border);
}
.${namespace}-panel-head--success::before { background: var(--${namespace}-success); }

.${namespace}-panel-head--danger {
  background: var(--${namespace}-danger-bg);
  color: var(--${namespace}-danger);
  border-bottom-color: var(--${namespace}-danger-border);
}
.${namespace}-panel-head--danger::before { background: var(--${namespace}-danger); }

/* Right-aligned actions slot inside panel header */
.${namespace}-panel-head-right {
  margin-left: auto;
  display: flex;
  gap: 4px;
  align-items: center;
  font-weight: normal;
}

/* ══════════════════════════════════════════════
   9. Field View  (只读字段网格)
   ══════════════════════════════════════════════ */
.${namespace}-fview {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 0;
  border-top: 1px solid var(--${namespace}-border-light);
}
.${namespace}-fview--1 { grid-template-columns: repeat(1, 1fr); }
.${namespace}-fview--2 { grid-template-columns: repeat(2, 1fr); }
.${namespace}-fview--3 { grid-template-columns: repeat(3, 1fr); }
.${namespace}-fview--6 { grid-template-columns: repeat(6, 1fr); }

.${namespace}-fv {
  display: flex;
  <#--  border-bottom: 1px solid var(--${namespace}-border-light);
  border-right:  1px solid var(--${namespace}-border-light);  -->
  min-height: 30px;
}
/* Remove right border on last column of each row */
.${namespace}-fview    > .${namespace}-fv:nth-child(4n) { border-right: none; }
.${namespace}-fview--1 > .${namespace}-fv:nth-child(1n) { border-right: none; }
.${namespace}-fview--2 > .${namespace}-fv:nth-child(2n) { border-right: none; }
.${namespace}-fview--3 > .${namespace}-fv:nth-child(3n) { border-right: none; }
.${namespace}-fview--6 > .${namespace}-fv:nth-child(6n) { border-right: none; }

/* Column span helpers */
.${namespace}-fv--span2 { grid-column: span 2; }
.${namespace}-fv--span3 { grid-column: span 3; }
.${namespace}-fv--span4 { grid-column: span 4; border-right: none; }

.${namespace}-fv-label {
  width: 90px;
  flex-shrink: 0;
  background: var(--${namespace}-primary-bg);
  color: var(--${namespace}-text-muted);
  font-size: 11px;
  padding: 5px 8px;
  border-right: 1px solid var(--${namespace}-primary-border);
  display: flex;
  align-items: center;
  line-height: 1.4;
  height: 100%;
}
.${namespace}-fv-val {
  flex: 1;
  padding: 5px 8px;
  font-size: 12px;
  color: var(--${namespace}-text);
  display: flex;
  align-items: center;
  min-width: 0;
  word-break: break-all;
  line-height: 1.4;
}
.${namespace}-fv-val--mono    { font-family: var(--${namespace}-mono); }
.${namespace}-fv-val--bold    { font-weight: bold; color: var(--${namespace}-primary); }
.${namespace}-fv-val--success { color: var(--${namespace}-success); font-weight: bold; }
.${namespace}-fv-val--danger  { color: var(--${namespace}-danger);  font-weight: bold; }
.${namespace}-fv-val--link    { color: var(--${namespace}-primary); cursor: pointer; text-decoration: underline; }

/* ── 文件列表容器（移除居中，靠左自适应排列） ── */
.${namespace}-fv-val--files {
  display: flex;
  flex-direction: column;
  align-items: flex-start !important; /* 彻底去除居中，靠左对齐 */
  gap: 3px;
  width: 100%;
}

/* ── 文件项胶囊（去除 align-items: center） ──── */
.${namespace}-fv-file-item {
  display: inline-flex;
  gap: 6px;
  padding: 2px 8px;
  background: var(--${namespace}-bg-page, #f4f6f9);
  border: 1px solid var(--${namespace}-border-light, #e4e8f0);
  border-radius: var(--${namespace}-radius-sm, 2px);
  color: var(--${namespace}-text, #1c2833);
  text-decoration: none;
  font-size: 11px;
  height: 22px;
  line-height: 18px; /* 替代居中，保证文字基线垂直居中 */
  box-sizing: border-box;
  max-width: 100%;
  transition: all 0.15s ease;
}
.${namespace}-fv-file-item:hover {
  background: var(--${namespace}-primary-bg, #e8edf5);
  border-color: var(--${namespace}-primary-border, #d0d8e8);
  color: var(--${namespace}-primary, #1a4f8a);
}
.${namespace}-fv-file-icon {
  font-size: 12px;
  line-height: 18px;
}
.${namespace}-fv-file-name {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  line-height: 18px;
}
.${namespace}-fv-file-size {
  font-size: 10px;
  color: var(--${namespace}-text-muted, #5d6d7e);
  line-height: 18px;
}
.${namespace}-fv-file-down {
  font-size: 11px;
  font-weight: bold;
  color: var(--${namespace}-primary, #1a4f8a);
  margin-left: 2px;
  line-height: 18px;
}

/* ── 顶部对齐控制 ────────────────────────────── */
.${namespace}-fv--top {
  align-items: flex-start !important;
}
.${namespace}-fv-label--top {
  align-items: flex-start;
  padding-top: 6px;
  line-height: 1.2;
}

/* ── 空值灰色占位符 ──────────────────────────── */
.${namespace}-fv-empty {
  color: var(--${namespace}-text-light, #909eac);
}

/* ── 预格式化长文本 ──────────────────────────── */
.${namespace}-fv-val--pre {
  white-space: pre-wrap;
  word-break: break-all;
  line-height: 1.5;
}

/* ── 媒体网格容器（图片与视频） ──────────────── */
.${namespace}-fv-val--media {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
  align-items: center;
}

/* ── 图片小缩略图（紧凑精致，点击新标签看原图） ── */
.${namespace}-fv-img-box {
  width: 64px;
  height: 64px;
  border: 1px solid var(--${namespace}-border, #c8c8c8);
  border-radius: var(--${namespace}-radius-sm, 2px);
  overflow: hidden;
  display: block;
  background: var(--${namespace}-bg-page, #f4f6f9);
  transition: border-color 0.15s, box-shadow 0.15s;
  flex-shrink: 0;
}
.${namespace}-fv-img-box:hover {
  border-color: var(--${namespace}-primary, #1a4f8a);
  box-shadow: 0 1px 4px rgba(0, 0, 0, 0.12);
}
.${namespace}-fv-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  display: block;
}

/* ── 视频缩略图播放卡片 ──────────────────────── */
.${namespace}-fv-vid-box {
  width: 120px;
  aspect-ratio: 16 / 9;
  border: 1px solid var(--${namespace}-border, #c8c8c8);
  border-radius: var(--${namespace}-radius-sm, 2px);
  overflow: hidden;
  background: #000;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}
.${namespace}-fv-vid {
  width: 100%;
  height: 100%;
  object-fit: contain;
  display: block;
  outline: none;
}

/* ── 文件列表（高密度紧凑下载胶囊） ─────────── */
.${namespace}-fv-val--files {
  display: flex;
  flex-direction: column;
  gap: 3px;
  width: 100%;
}
.${namespace}-fv-file-item {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  padding: 2px 8px;
  background: var(--${namespace}-bg-page, #f4f6f9);
  border: 1px solid var(--${namespace}-border-light, #e4e8f0);
  border-radius: var(--${namespace}-radius-sm, 2px);
  color: var(--${namespace}-text, #1c2833);
  text-decoration: none;
  font-size: 11px;
  height: 22px;
  box-sizing: border-box;
  max-width: 100%;
  transition: all 0.15s ease;
}
.${namespace}-fv-file-item:hover {
  background: var(--${namespace}-primary-bg, #e8edf5);
  border-color: var(--${namespace}-primary-border, #d0d8e8);
  color: var(--${namespace}-primary, #1a4f8a);
}
.${namespace}-fv-file-icon {
  font-size: 12px;
  line-height: 1;
}
.${namespace}-fv-file-name {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}
.${namespace}-fv-file-size {
  font-size: 10px;
  color: var(--${namespace}-text-muted, #5d6d7e);
}
.${namespace}-fv-file-down {
  font-size: 11px;
  font-weight: bold;
  color: var(--${namespace}-primary, #1a4f8a);
  margin-left: 2px;
}

/* ══════════════════════════════════════════════
   10. Form Grid  (编辑表单)
   ══════════════════════════════════════════════ */
.${namespace}-form {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 4px 8px;
  padding: 7px 10px;
  flex-shrink: 0;
}
.${namespace}-form--1 { grid-template-columns: repeat(1, 1fr); }
.${namespace}-form--2 { grid-template-columns: repeat(2, 1fr); }
.${namespace}-form--3 { grid-template-columns: repeat(3, 1fr); }

/* Field row */
.${namespace}-field {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 12px;
  min-width: 0;
}

/* Column span helpers */
.${namespace}-field--span2 { grid-column: span 2; }
.${namespace}-field--span3 { grid-column: span 3; }
.${namespace}-field--span4 { grid-column: span 4; }

/* Label */
.${namespace}-field-label {
  width: 80px;
  /*text-align: right;*/
  color: var(--${namespace}-text-muted);
  flex-shrink: 0;
  white-space: nowrap;
}
.${namespace}-field-label--w1 { width: 92px; }
.${namespace}-field-label--w2 { width: 108px; }

/* Required marker */
.${namespace}-field-label--required::before { content: "* "; color: var(--${namespace}-danger); }

.${namespace}-field--top {
  align-items: flex-start; /* 容器项顶部对齐 */
}

.${namespace}-field-label--top {
  align-self: flex-start;
  /* padding-top: 6px; */
}

/* Inputs */
.${namespace}-input,
.${namespace}-select,
.${namespace}-textarea {
  flex: 1;
  height: 22px;
  border: 1px solid var(--${namespace}-border);
  font-size: 12px;
  font-family: var(--${namespace}-font);
  padding: 0 5px;
  background: var(--${namespace}-bg);
  color: var(--${namespace}-text);
  outline: none;
  min-width: 80px;
}
.${namespace}-input:focus,
.${namespace}-select:focus,
.${namespace}-textarea:focus  { border-color: var(--${namespace}-primary); box-shadow: 0 0 0 2px rgba(26,79,138,.08); }

.${namespace}-input--readonly { background: #f5f7fa; color: var(--${namespace}-text-muted); }
.${namespace}-input--mono     { font-family: var(--${namespace}-mono); }
.${namespace}-input--error,
.${namespace}-select--error   { border-color: var(--${namespace}-danger) !important; background: var(--${namespace}-danger-bg); }

.${namespace}-field-unit {
  font-size: 10px; 
  color: rgb(144, 158, 172); 
  margin-left: 4px;
}

.${namespace}-textarea {
  height: auto;
  padding: 3px 5px;
  resize: vertical;
}

.${namespace}-input::placeholder,
.${namespace}-textarea::placeholder {
  color: var(--${namespace}-text-light);
  opacity: 1;
}

/* 含 textarea 的 field 行：顶部对齐，label 加小 margin */
.${namespace}-field:has(.${namespace}-textarea) {
  align-items: flex-start;
}
.${namespace}-field:has(.${namespace}-textarea) .${namespace}-field-label {
  margin-top: 4px;
}

/* Form section subheading */
.${namespace}-form-section {
  grid-column: 1 / -1;
  font-size: 11px;
  font-weight: bold;
  color: var(--${namespace}-primary);
  padding: 2px 0 1px 6px;
  border-left: 2px solid var(--${namespace}-primary);
  margin: 3px 0 1px;
}

/* Form divider */
.${namespace}-form-divider {
  grid-column: 1 / -1;
  border: none;
  border-top: 1px dashed var(--${namespace}-border-light);
  margin: 2px 0;
}

/* Edit mode hint bar (orange strip above form) */
.${namespace}-edit-bar {
  background: var(--${namespace}-warning-bg);
  border-bottom: 1px solid var(--${namespace}-warning-border);
  padding: 5px 10px;
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 11px;
  color: var(--${namespace}-warning);
}
.${namespace}-edit-bar::before { content: "✏"; margin-right: 2px; }

/* 只要 page-body 内包含 form-footer，去掉底部 padding，避免 sticky 贴底时底部留出 8px 缝隙 */
.${namespace}-page-body:has(.${namespace}-form-footer) {
  padding-bottom: 0;
}

.${namespace}-form-footer {
  position: sticky;
  bottom: 0;
  margin-top: auto;
  box-sizing: border-box;

  z-index: 10;
  padding: 8px 14px;
  background: var(--${namespace}-bg);
  border-top: 2px solid var(--${namespace}-primary);
  display: flex;
  align-items: center;
  height: 42px;
  flex-shrink: 0;
}

/* 当 form-footer 位于 page-body 内部时，抵消左右 8px 内边距使底栏全宽贴边 */
.${namespace}-page-body .${namespace}-form-footer {
  margin-left: calc(-1 * var(--${namespace}-sp-md));
  margin-right: calc(-1 * var(--${namespace}-sp-md));
}

.${namespace}-dialog-body > .${namespace}-page-body,
.${namespace}-drawer-body > .${namespace}-page-body {
  min-height: 100%;
  overflow-y: visible;        /* 滚动由外层 dialog-body / drawer-body 处理 */
}

/* ══════════════════════════════════════════════
   11. Buttons
   ══════════════════════════════════════════════ */

.${namespace}-btns {
  width: 100%; 
  display: flex; 
  justify-content: 
  flex-end; gap: 8px;
}

.${namespace}-btn {
  height: 24px;
  padding: 0 9px;
  font-size: 12px;
  font-family: var(--${namespace}-font);
  border: 1px solid;
  cursor: pointer;
  display: inline-flex;
  align-items: center;
  gap: 3px;
  white-space: nowrap;
  border-radius: var(--${namespace}-radius-sm);
}
.${namespace}-btn:disabled { opacity: .5; cursor: not-allowed; }

/* Variants */
.${namespace}-btn--primary {
  background: var(--${namespace}-primary);
  color: #fff;
  border-color: var(--${namespace}-primary);
}
.${namespace}-btn--primary:hover { background: var(--${namespace}-primary-dark); }

.${namespace}-btn--success {
  background: var(--${namespace}-success);
  color: #fff;
  border-color: var(--${namespace}-success);
}
.${namespace}-btn--success:hover { background: var(--${namespace}-success-dark); }

.${namespace}-btn--warning {
  background: var(--${namespace}-warning);
  color: #fff;
  border-color: var(--${namespace}-warning);
}
.${namespace}-btn--warning:hover { background: #b85c06; }

.${namespace}-btn--danger {
  background: var(--${namespace}-danger);
  color: #fff;
  border-color: var(--${namespace}-danger);
}
.${namespace}-btn--danger:hover { background: var(--${namespace}-danger-dark); }

.${namespace}-btn--default {
  background: var(--${namespace}-bg);
  color: #333;
  border-color: var(--${namespace}-border);
}
.${namespace}-btn--default:hover { background: #f5f5f5; }

.${namespace}-btn--purple {
  background: var(--${namespace}-purple);
  color: #fff;
  border-color: var(--${namespace}-purple);
}

/* Sizes */
.${namespace}-btn--sm { height: 20px; padding: 0 6px; font-size: 11px; }
.${namespace}-btn--lg { height: 28px; padding: 0 14px; font-size: 12px; font-weight: bold; }

.${namespace}-btn-gap {
  margin-left: 6px;
}

/* ══════════════════════════════════════════════
   12. Badge / Tag
   ══════════════════════════════════════════════ */
.${namespace}-tag {
  display: inline-block;
  padding: 1px 5px;
  font-size: 10px;
  border-radius: var(--${namespace}-radius-sm);
  border: 1px solid;
  white-space: nowrap;
}

.${namespace}-tag--success { background: var(--${namespace}-success-bg); color: #1a6b1a;  border-color: var(--${namespace}-success-border); }
.${namespace}-tag--danger  { background: var(--${namespace}-danger-bg);  color: #922b21;  border-color: var(--${namespace}-danger-border);  }
.${namespace}-tag--warning { background: var(--${namespace}-warning-bg); color: #8a4800;  border-color: var(--${namespace}-warning-border); }
.${namespace}-tag--primary { background: var(--${namespace}-primary-bg); color: #154360;  border-color: var(--${namespace}-primary-border); }
.${namespace}-tag--neutral { background: #f0f0f0;               color: #555;     border-color: #c8c8c8; }
.${namespace}-tag--purple  { background: var(--${namespace}-purple-bg);  color: #4a235a;  border-color: var(--${namespace}-purple-border);  }
.${namespace}-tag--teal    { background: var(--${namespace}-teal-bg);    color: #0e6655;  border-color: var(--${namespace}-teal-border);    }

/* ══════════════════════════════════════════════
   13. Table
   ══════════════════════════════════════════════ */
.${namespace}-page-table {
  flex: 1 1 0%;
  min-height: 0;
  display: flex;
  flex-direction: column;
  overflow: hidden;
}
.${namespace}-list-area {
  flex: 1;
  min-height: 0;
  display: flex;
  flex-direction: column;
  overflow: hidden;
}
.${namespace}-table-container {
  flex: 1;
  min-height: 0;
  overflow: auto;
}
.${namespace}-pagination {
  flex-shrink: 0;
}
.${namespace}-drawer-closed {
  display: none;
}

.${namespace}-table {
  width: 100%;
  border-collapse: collapse;
  font-size: 12px;
  table-layout: fixed;
}
.${namespace}-table thead th {
  position: sticky;
  top: 0;
  z-index: 2;
  padding: 5px 6px;
  font-weight: bold;
  color: var(--${namespace}-primary);
  border: 1px solid var(--${namespace}-primary-border);
  text-align: center;
  background: var(--${namespace}-primary-bg);
  white-space: nowrap;
}
.${namespace}-table tbody td {
  padding: 4px 6px;
  border: 1px solid var(--${namespace}-border-light);
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}
.${namespace}-table tbody tr:nth-child(even) { background: #f7fafc; }
.${namespace}-table tbody tr:hover           { background: #ddeeff; }
.${namespace}-table tbody tr.${namespace}-row-selected { background: #cce0ff; }

/* Cell alignment helpers */
.${namespace}-cell-center { text-align: center; }
.${namespace}-cell-right  { text-align: right; font-family: var(--${namespace}-mono); }

/* ══════════════════════════════════════════════
   14. Alert Bar
   ══════════════════════════════════════════════ */
.${namespace}-alert {
  padding: 4px 12px;
  font-size: 11px;
  display: flex;
  align-items: center;
  gap: 6px;
  flex-shrink: 0;
  border-bottom: 1px solid;
}
.${namespace}-alert--warning {
  background: var(--${namespace}-warning-bg);
  color: var(--${namespace}-warning);
  border-color: var(--${namespace}-warning-border);
}
.${namespace}-alert--danger {
  background: var(--${namespace}-danger-bg);
  color: var(--${namespace}-danger);
  border-color: var(--${namespace}-danger-border);
}
.${namespace}-alert--success {
  background: var(--${namespace}-success-bg);
  color: var(--${namespace}-success);
  border-color: var(--${namespace}-success-border);
}

/* ══════════════════════════════════════════════
   15. Status Bar  (bottom of shell)
   ══════════════════════════════════════════════ */
.${namespace}-statusbar {
  background: var(--${namespace}-primary-bg);
  border-top: 1px solid var(--${namespace}-primary-border);
  padding: 2px 12px;
  font-size: 11px;
  color: var(--${namespace}-text-muted);
  display: flex;
  gap: 14px;
  align-items: center;
  flex-shrink: 0;
}
.${namespace}-status-dot {
  width: 6px;
  height: 6px;
  border-radius: 50%;
  display: inline-block;
  margin-right: 3px;
  vertical-align: middle;
}

/* ══════════════════════════════════════════════
   16. Timeline
   ══════════════════════════════════════════════ */
.${namespace}-timeline { padding: 8px 12px; }

.${namespace}-tl-item {
  display: flex;
  gap: 10px;
  position: relative;
  padding-bottom: 10px;
}
/* Vertical connector line */
.${namespace}-tl-item::before {
  content: '';
  position: absolute;
  left: 6px;
  top: 16px;
  bottom: 0;
  width: 1px;
  background: var(--${namespace}-primary-border);
}
.${namespace}-tl-item:last-child::before { display: none; }

.${namespace}-tl-dot {
  width: 14px;
  height: 14px;
  border-radius: 50%;
  border: 2px solid #fff;
  flex-shrink: 0;
  margin-top: 2px;
  position: relative;
  z-index: 1;
}
.${namespace}-tl-dot--primary { background: var(--${namespace}-primary); }
.${namespace}-tl-dot--success { background: var(--${namespace}-success); }
.${namespace}-tl-dot--danger  { background: var(--${namespace}-danger);  }
.${namespace}-tl-dot--warning { background: var(--${namespace}-warning); }
.${namespace}-tl-dot--neutral { background: #aaa; }

.${namespace}-tl-body  { flex: 1; min-width: 0; }
.${namespace}-tl-head  { display: flex; align-items: baseline; gap: 8px; margin-bottom: 2px; }
.${namespace}-tl-title { font-size: 12px; font-weight: bold; }
.${namespace}-tl-by    { font-size: 11px; color: var(--${namespace}-text-light); }
.${namespace}-tl-time  { font-size: 11px; color: var(--${namespace}-text-light); flex-shrink: 0; white-space: nowrap; font-family: var(--${namespace}-mono); }
.${namespace}-tl-desc  { font-size: 11px; color: var(--${namespace}-text-muted); line-height: 1.7; }

/* ══════════════════════════════════════════════
   17. Map Placeholder
   ══════════════════════════════════════════════ */
.${namespace}-map-placeholder {
  background: linear-gradient(135deg, #e8f0fa 0%, #d5e5f0 40%, #c8dce8 100%);
  border: 1px solid var(--${namespace}-primary-border);
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 8px;
  color: var(--${namespace}-primary);
  font-size: 12px;
  position: relative;
  overflow: hidden;
}
/* Grid overlay */
.${namespace}-map-placeholder::before {
  content: '';
  position: absolute;
  inset: 0;
  background:
    repeating-linear-gradient(0deg, transparent, transparent 30px, rgba(26,79,138,.04) 30px, rgba(26,79,138,.04) 31px),
    repeating-linear-gradient(90deg, transparent, transparent 30px, rgba(26,79,138,.04) 30px, rgba(26,79,138,.04) 31px);
}
.${namespace}-map-pin-icon  { font-size: 28px; position: relative; z-index: 1; }
.${namespace}-map-addr      { font-weight: bold; position: relative; z-index: 1; color: var(--${namespace}-primary-dark); }
.${namespace}-map-pin-dot {
  width: 12px;
  height: 12px;
  border-radius: 50%;
  background: var(--${namespace}-danger);
  border: 2px solid #fff;
  box-shadow: 0 0 0 3px rgba(192,57,43,.3);
  position: absolute;
  top: 40%;
  left: 60%;
  z-index: 2;
}

/* ══════════════════════════════════════════════
   18. Tooltip Mark
   ══════════════════════════════════════════════ */
.${namespace}-tooltip-mark {
  display: inline-block;
  width: 14px;
  height: 14px;
  border-radius: 50%;
  background: var(--${namespace}-primary);
  color: #fff;
  font-size: 9px;
  font-weight: bold;
  text-align: center;
  line-height: 14px;
  cursor: help;
  margin-left: 3px;
  flex-shrink: 0;
}

/* ══════════════════════════════════════════════
   19. Switch 切换开关组件 (BNR 高密度工单风格)
   ══════════════════════════════════════════════ */

/* 开关外层容器：高度 22px，与 .${namespace}-input 基准线严格对齐 */
.${namespace}-switch {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  height: 22px;
  cursor: pointer;
  user-select: none;
  vertical-align: middle;
}

/* 隐藏原生 Checkbox */
.${namespace}-switch-input {
  position: absolute;
  opacity: 0;
  width: 0;
  height: 0;
  margin: 0;
  pointer-events: none;
}

/* 轨道 (Track)：高密度紧凑跑道胶囊 */
.${namespace}-switch-track {
  position: relative;
  display: inline-block;
  width: 34px;
  height: 16px;
  background-color: #d8dce2;
  border: 1px solid var(--${namespace}-border, #c8c8c8);
  border-radius: 8px;
  transition: background-color 0.18s ease, border-color 0.18s ease;
  flex-shrink: 0;
  box-sizing: border-box;
}

/* 滑块 (Thumb)：纯白实体圆扣 + 微弱阴影 */
.${namespace}-switch-track::after {
  content: "";
  position: absolute;
  top: 1px;
  left: 1px;
  width: 12px;
  height: 12px;
  background-color: #ffffff;
  border-radius: 50%;
  box-shadow: 0 1px 2px rgba(0, 0, 0, 0.2);
  transition: transform 0.18s cubic-bezier(0.4, 0, 0.2, 1);
}

/* ── 激活状态 (Checked / 默认系统深蓝) ── */
.${namespace}-switch-input:checked + .${namespace}-switch-track {
  background-color: var(--${namespace}-primary, #1a4f8a);
  border-color: var(--${namespace}-primary-dark, #15407a);
}

.${namespace}-switch-input:checked + .${namespace}-switch-track::after {
  transform: translateX(18px);
}

/* ── 键盘焦点与悬停状态 ── */
.${namespace}-switch:hover .${namespace}-switch-track {
  border-color: var(--${namespace}-primary, #1a4f8a);
}

.${namespace}-switch-input:focus-visible + .${namespace}-switch-track {
  box-shadow: 0 0 0 2px rgba(26, 79, 138, 0.2);
}

/* ── 禁用状态 (Disabled) ── */
.${namespace}-switch.is-disabled,
.${namespace}-switch-input:disabled + .${namespace}-switch-track {
  opacity: 0.45;
  cursor: not-allowed;
  background-color: #e4e8f0;
  border-color: #c8d0d8;
}

.${namespace}-switch-input:disabled ~ .${namespace}-switch-label {
  color: var(--${namespace}-text-disabled, #c8d0d8);
  cursor: not-allowed;
}

/* ── 右侧状态文本标签 ── */
.${namespace}-switch-label {
  font-size: 12px;
  color: var(--${namespace}-text, #1c2833);
  line-height: 22px;
  font-family: var(--${namespace}-font);
}

/* ── 变体 1: 成功绿变体 (--success) ── */
.${namespace}-switch--success .${namespace}-switch-input:checked + .${namespace}-switch-track {
  background-color: var(--${namespace}-success, #1e8449);
  border-color: var(--${namespace}-success-dark, #196f3d);
}

/* ── 变体 2: 超紧凑微型尺寸 (--sm，适合表格内部或 20px 行高) ── */
.${namespace}-switch--sm {
  height: 20px;
}
.${namespace}-switch--sm .${namespace}-switch-track {
  width: 28px;
  height: 14px;
  border-radius: 7px;
}
.${namespace}-switch--sm .${namespace}-switch-track::after {
  width: 10px;
  height: 10px;
  top: 1px;
  left: 1px;
}
.${namespace}-switch--sm .${namespace}-switch-input:checked + .${namespace}-switch-track::after {
  transform: translateX(14px);
}
.${namespace}-switch--sm .${namespace}-switch-label {
  font-size: 11px;
}

/* OfficialForm                          */
/* Namespace: ${namespace}-of            */
/* 国企公文表单：红头立项审批单               */
/* 所有颜色均通过 BNR Design System 变量引用 */

/* ══════════════════════════════════════════════
   1. Root
   ══════════════════════════════════════════════ */
.${namespace}-of {
  font-family: "SimSun", "Microsoft YaHei", sans-serif;
  font-size: 12px;
  color: var(--${namespace}-text);
}

/* ══════════════════════════════════════════════
   2. Toolbar
   ══════════════════════════════════════════════ */
.${namespace}-of__toolbar {
  background-color: var(--${namespace}-bg-page);
  border: 1px solid var(--${namespace}-text-light);
  padding: 4px 10px;
  margin-bottom: 8px;
  display: flex;
  gap: 5px;
  max-width: 930px;
  margin-left: auto;
  margin-right: auto;
}

/* ══════════════════════════════════════════════
   3. Buttons
   ══════════════════════════════════════════════ */
.${namespace}-of__btn {
  font-size: 12px;
  padding: 2px 8px;
  background: var(--${namespace}-bg);
  border: 1px solid var(--${namespace}-text-light);
  cursor: pointer;
}

.${namespace}-of__btn:hover {
  background-color: var(--${namespace}-primary-bg);
  border-color: var(--${namespace}-primary);
}

/* -- submit variant -- */
.${namespace}-of__btn--submit {
  color: var(--${namespace}-danger);
  font-weight: bold;
}

/* -- add row -- */
.${namespace}-of__btn--add {
  font-size: 11px;
  padding: 1px 8px;
  background: var(--${namespace}-bg);
  border: 1px dashed var(--${namespace}-primary);
  color: var(--${namespace}-primary);
  cursor: pointer;
}

.${namespace}-of__btn--add:hover {
  background: var(--${namespace}-primary-bg);
}

/* -- delete row -- */
.${namespace}-of__btn--del {
  font-size: 11px;
  padding: 0 4px;
  background: var(--${namespace}-bg);
  border: 1px solid var(--${namespace}-border);
  color: var(--${namespace}-danger);
  cursor: pointer;
}

.${namespace}-of__btn--del:hover {
  background: var(--${namespace}-danger-bg);
  border-color: var(--${namespace}-danger);
}

/* ══════════════════════════════════════════════
   4. Container — 表单主容器
   ══════════════════════════════════════════════ */
.${namespace}-of__container {
  width: 850px;
  margin: 0 auto;
  background-color: var(--${namespace}-bg);
  border: 1px solid var(--${namespace}-text-muted);
  padding: 30px 40px;
  box-shadow: 2px 2px 5px rgba(0, 0, 0, 0.2);
}

/* ══════════════════════════════════════════════
   5. Header — 红头标题
   ══════════════════════════════════════════════ */
.${namespace}-of__header {
  text-align: center;
  margin-bottom: 20px;
}

.${namespace}-of__header h1 {
  font-family: "KaiTi", "STKaiti", serif;
  font-size: 26px;
  color: var(--${namespace}-danger);
  font-weight: bold;
  margin: 0 0 10px 0;
  letter-spacing: 2px;
}

.${namespace}-of__meta {
  display: flex;
  justify-content: space-between;
  color: var(--${namespace}-text);
  padding: 0 5px;
  font-size: 12px;
}

/* ══════════════════════════════════════════════
   6. Main Table — 主表格
   ══════════════════════════════════════════════ */
.${namespace}-of__table {
  width: 100%;
  border-collapse: collapse;
  border: 2px solid var(--${namespace}-text);
}

.${namespace}-of__table td {
  border: 1px solid var(--${namespace}-text);
  height: 28px;
  padding: 2px 4px;
  vertical-align: middle;
}

/* ══════════════════════════════════════════════
   7. Label — 标签列
   ══════════════════════════════════════════════ */
.${namespace}-of__label {
  background-color: var(--${namespace}-primary-bg);
  font-weight: bold;
  text-align: center;
  width: 13%;
  color: var(--${namespace}-primary);
}

/* -- required marker -- */
.${namespace}-of__required::after {
  content: " *";
  color: var(--${namespace}-danger);
}

/* ══════════════════════════════════════════════
   8. Input / Select — 输入控件
   ══════════════════════════════════════════════ */
.${namespace}-of__input,
.${namespace}-of__select {
  width: 100%;
  height: 24px;
  border: none;
  outline: none;
  padding: 0 4px;
  font-size: 12px;
  box-sizing: border-box;
  background-color: transparent;
}

.${namespace}-of__input:focus,
.${namespace}-of__select:focus,
.${namespace}-of__textarea:focus {
  background-color: var(--${namespace}-warning-bg);
}

/* -- amount variant -- */
.${namespace}-of__input--amount {
  font-weight: bold;
  color: var(--${namespace}-danger);
}

/* ══════════════════════════════════════════════
   9. Readonly state
   ══════════════════════════════════════════════ */
.${namespace}-of__readonly {
  background-color: var(--${namespace}-bg-page);
  color: var(--${namespace}-text-muted);
}

/* ══════════════════════════════════════════════
   10. Textarea — 文本域
   ══════════════════════════════════════════════ */
.${namespace}-of__textarea {
  width: 100%;
  height: 70px;
  border: none;
  outline: none;
  resize: none;
  font-size: 12px;
  font-family: inherit;
  padding: 4px;
  box-sizing: border-box;
  display: block;
  background-color: transparent;
}

/* ══════════════════════════════════════════════
   11. Sub-table — 预算明细 / 嵌套表格
   ══════════════════════════════════════════════ */
.${namespace}-of__sub-table {
  width: 100%;
  border-collapse: collapse;
  margin: 4px 0;
}

.${namespace}-of__sub-table th {
  border: 1px solid var(--${namespace}-text-muted);
  background-color: var(--${namespace}-border-light);
  font-weight: normal;
  font-size: 11px;
  height: 22px;
}

.${namespace}-of__sub-table td {
  border: 1px solid var(--${namespace}-text-muted);
  height: 22px;
  background-color: var(--${namespace}-bg);
}

/* ══════════════════════════════════════════════
   12. Attachments — 附件
   ══════════════════════════════════════════════ */
.${namespace}-of__attach {
  padding: 2px;
}

.${namespace}-of__attach-list {
  margin-top: 4px;
  color: var(--${namespace}-text-muted);
  font-size: 11px;
}

.${namespace}-of__link {
  color: var(--${namespace}-primary);
  text-decoration: none;
}

/* ══════════════════════════════════════════════
   13. Opinion — 审批意见
   ══════════════════════════════════════════════ */
.${namespace}-of__opinion {
  height: 80px;
  position: relative;
}

.${namespace}-of__opinion-sign {
  position: absolute;
  right: 15px;
  bottom: 5px;
  text-align: right;
  color: var(--${namespace}-text-muted);
}

.${namespace}-of__opinion-sign span {
  display: inline-block;
  width: 100px;
  border-bottom: 1px solid var(--${namespace}-text);
  text-align: center;
}

/* ══════════════════════════════════════════════════════════════════
   BNR Letter Form Component — .${namespace}-lt (纯 CSS 版本)
   ══════════════════════════════════════════════════════════════════ */

/* 1. 外层容器 */
.${namespace}-lt {
  background: var(--${namespace}-bg-page, #eaeef2);
  padding: 24px 0 60px;
  font-family: var(--${namespace}-font-sans, "Microsoft YaHei", sans-serif);
  color: var(--${namespace}-text, #1c2833);
}

/* 2. 顶部工具栏 */
.${namespace}-lt__toolbar {
  width: 820px;
  margin: 0 auto 16px;
  background: var(--${namespace}-bg, #fff);
  border: 1px solid var(--${namespace}-border, #c8c8c8);
  padding: 6px 14px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  border-radius: 2px;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.06);
}

.${namespace}-lt__toolbar-left,
.${namespace}-lt__toolbar-right {
  display: flex;
  gap: 6px;
  align-items: center;
}

.${namespace}-lt__toolbar-title {
  font-weight: bold;
  color: var(--${namespace}-primary, #1a4f8a);
  margin-right: 8px;
  font-size: 13px;
}

/* 3. 信笺纸张主体 (逼近 A4 竖版比例) */
.${namespace}-lt__paper {
  width: 820px;
  min-height: 1060px;
  margin: 0 auto;
  background: var(--${namespace}-bg, #ffffff);
  padding: 50px 65px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  position: relative;
  display: flex;
  flex-direction: column;
  border-top: 4px solid var(--${namespace}-primary, #1a4f8a);
}

/* 4. 信头 (Letterhead) */
.${namespace}-lt__lh {
  display: flex;
  justify-content: space-between;
  align-items: flex-end;
  padding-bottom: 14px;
  border-bottom: 2px solid var(--${namespace}-primary, #1a4f8a);
  margin-bottom: 28px;
}

.${namespace}-lt__lh-corp {
  display: flex;
  align-items: center;
  gap: 12px;
}

.${namespace}-lt__lh-logo {
  width: 36px;
  height: 36px;
  background: var(--${namespace}-primary, #1a4f8a);
  color: #fff;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: bold;
  font-size: 15px;
  border-radius: 2px;
}

.${namespace}-lt__lh-titles h2 {
  font-size: 18px;
  color: var(--${namespace}-primary, #1a4f8a);
  letter-spacing: 1px;
  line-height: 1.2;
}

.${namespace}-lt__lh-titles p {
  font-size: 10px;
  color: var(--${namespace}-text-light, #909eac);
  text-transform: uppercase;
  letter-spacing: 0.5px;
  margin-top: 3px;
}

.${namespace}-lt__lh-meta {
  text-align: right;
  font-size: 11px;
  color: var(--${namespace}-text-muted, #5d6d7e);
  font-family: var(--${namespace}-mono, Consolas, monospace);
  line-height: 1.8;
}

.${namespace}-lt__lh-meta-item {
  display: flex;
  align-items: center;
  justify-content: flex-end;
}

/* 5. 填空下划线输入项 */
.${namespace}-lt__line-input {
  border: none;
  border-bottom: 1px solid var(--${namespace}-border, #c8c8c8);
  outline: none;
  font-family: inherit;
  font-size: 13px;
  color: var(--${namespace}-text, #1c2833);
  background: transparent;
  padding: 0 4px;
  height: 22px;
  transition: all 0.2s;
}

.${namespace}-lt__line-input:focus {
  border-bottom-color: var(--${namespace}-primary, #1a4f8a);
  background-color: rgba(26, 79, 138, 0.03);
}

.${namespace}-lt__line-input--recipient {
  width: 320px;
  font-weight: bold;
  font-size: 16px;
}

/* 6. 信函内容区与事由 */
.${namespace}-lt__content {
  font-family: var(--${namespace}-font-letter, "FangSong", "仿宋", "STFangsong", serif);
  font-size: 15px;
  line-height: 2.2;
  color: #222;
  flex: 1;
}

.${namespace}-lt__subject {
  text-align: center;
  margin: 10px 0 24px;
}

.${namespace}-lt__subject-inner {
  display: inline-block;
  font-size: 18px;
  font-weight: bold;
  color: var(--${namespace}-text, #1c2833);
  border-bottom: 2px solid var(--${namespace}-primary-border, #d0d8e8);
  padding-bottom: 4px;
  letter-spacing: 1.5px;
}

/* 7. 上款（致送受函人） */
.${namespace}-lt__salutation {
  margin-bottom: 12px;
  font-size: 15px;
  font-weight: bold;
  display: flex;
  align-items: center;
  gap: 4px;
}

.${namespace}-lt__salutation-prefix {
  flex-shrink: 0;
}

.${namespace}-lt__salutation-suffix {
  margin-left: 6px;
  flex-shrink: 0;
}

/* 8. 正文文本域 (带淡灰信笺横线背景) */
.${namespace}-lt__textarea {
  width: 100%;
  min-height: 280px;
  border: none;
  outline: none;
  resize: vertical;
  font-family: var(--${namespace}-font-letter, "FangSong", "仿宋", "STFangsong", serif);
  font-size: 15px;
  color: #222;
  line-height: 32px;
  background-color: transparent;
  padding: 0;
  background-image: repeating-linear-gradient(
    0deg,
    transparent,
    transparent 31px,
    #e8ecf0 31px,
    #e8ecf0 32px
  );
  background-attachment: local;
  box-sizing: border-box;
}

/* 9. 扩展普通字段区 */
.${namespace}-lt__general-fields {
  margin: 16px 0;
}

.${namespace}-lt__general-item {
  display: flex;
  align-items: center;
  gap: 6px;
  margin-bottom: 6px;
}

.${namespace}-lt__general-label {
  color: var(--${namespace}-text-muted, #5d6d7e);
}

/* 10. 结语与祝词 */
.${namespace}-lt__closing {
  margin-top: 16px;
  text-indent: 2em;
  color: var(--${namespace}-text, #1c2833);
}

.${namespace}-lt__wish {
  text-align: right;
  padding-right: 60px;
  margin-top: 6px;
  font-weight: bold;
}

/* 11. 落款与签章区 */
.${namespace}-lt__signoff-wrap {
  margin-top: 40px;
  display: flex;
  justify-content: flex-end;
  position: relative;
}

.${namespace}-lt__signoff {
  width: 300px;
  text-align: left;
  font-size: 14px;
  line-height: 2.2;
  position: relative;
  z-index: 2;
}

.${namespace}-lt__signoff-row {
  display: flex;
  align-items: center;
  gap: 6px;
  margin-bottom: 4px;
}

.${namespace}-lt__signoff-row .${namespace}-lt__line-input {
  flex: 1;
}

.${namespace}-lt__signoff-label {
  flex-shrink: 0;
  color: var(--${namespace}-text-muted, #5d6d7e);
}

/* 12. 真实红印公章 */
.${namespace}-lt__seal {
  position: absolute;
  right: 25px;
  top: -20px;
  width: 105px;
  height: 105px;
  border: 2px solid var(--${namespace}-danger, #c0392b);
  border-radius: 50%;
  color: var(--${namespace}-danger, #c0392b);
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  opacity: 0.82;
  transform: rotate(-12deg);
  user-select: none;
  pointer-events: none;
  z-index: 1;
  box-shadow: inset 0 0 2px rgba(192, 57, 43, 0.3);
}

.${namespace}-lt__seal-star {
  font-size: 20px;
  line-height: 1;
  margin: -2px 0 2px;
}

.${namespace}-lt__seal-corp {
  font-size: 9px;
  font-weight: bold;
  letter-spacing: 0.5px;
  text-align: center;
  line-height: 1.1;
}

.${namespace}-lt__seal-type {
  font-size: 10px;
  font-weight: bold;
  margin-top: 2px;
  letter-spacing: 2px;
}

/* 13. 底部附件与信息栏 */
.${namespace}-lt__footer {
  border-top: 1px dashed var(--${namespace}-border-light, #e4e8f0);
  padding-top: 18px;
  margin-top: 40px;
  font-size: 11px;
  color: var(--${namespace}-text-muted, #5d6d7e);
}

.${namespace}-lt__annex-title {
  font-weight: bold;
  color: var(--${namespace}-text, #1c2833);
  margin-bottom: 6px;
}

.${namespace}-lt__annex-item {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 3px 0;
}

.${namespace}-lt__annex-index {
  color: var(--${namespace}-text-light, #909eac);
}

.${namespace}-lt__bottom-bar {
  margin-top: 24px;
  display: flex;
  justify-content: space-between;
  color: var(--${namespace}-text-light, #909eac);
  font-size: 10px;
  border-top: 1px solid var(--${namespace}-border-light, #e4e8f0);
  padding-top: 8px;
}

/* 14. 打印自适应 (Print Media) */
@media print {
  .${namespace}-lt {
    background: #fff;
    padding: 0;
  }

  .${namespace}-lt__toolbar {
    display: none !important;
  }

  .${namespace}-lt__paper {
    width: 100%;
    border: none;
    box-shadow: none;
    padding: 30px;
  }
}

/* ══════════════════════════════════════════════════════════════════
   BNR KPI Card & Sparkline Component — .${namespace}-kpi
   ══════════════════════════════════════════════════════════════════ */

/* 1. KPI 基础卡片外壳 */
.${namespace}-kpi-card {
  background: var(--${namespace}-bg, #ffffff);
  border: 1px solid var(--${namespace}-border-light, #e4e8f0);
  border-radius: var(--${namespace}-radius-sm, 2px);
  padding: 10px 12px 6px;
  display: flex;
  flex-direction: column;
  position: relative;
  height: 100%;
  box-sizing: border-box;
  transition: border-color 0.18s ease, box-shadow 0.18s ease;
}

.${namespace}-kpi-card:hover {
  border-color: var(--${namespace}-primary-border, #d0d8e8);
  box-shadow: 0 2px 8px rgba(26, 79, 138, 0.08);
}

/* 2. 头部：标题与趋势状态胶囊 */
.${namespace}-kpi-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 4px;
}

.${namespace}-kpi-title {
  font-size: 12px;
  font-weight: bold;
  color: var(--${namespace}-text-muted, #5d6d7e);
  line-height: 1.4;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

/* 3. 主体大数值与单位行 */
.${namespace}-kpi-main {
  display: flex;
  align-items: baseline;
  gap: 4px;
  margin-bottom: 4px;
}

/* 核心数值：等宽无衬线，字号突出 */
.${namespace}-kpi-num {
  font-family: var(--${namespace}-mono, Consolas, "Courier New", monospace);
  font-size: 22px;
  font-weight: bold;
  color: var(--${namespace}-text, #1c2833);
  line-height: 1;
  letter-spacing: -0.5px;
}

/* 单位 */
.${namespace}-kpi-unit {
  font-size: 11px;
  color: var(--${namespace}-text-light, #909eac);
  user-select: none;
}

/* 4. 辅助对比与说明行 */
.${namespace}-kpi-sub {
  font-size: 11px;
  color: var(--${namespace}-text-muted, #5d6d7e);
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 6px;
  line-height: 1.4;
}

/* 目标值小字 */
.${namespace}-kpi-sub-target {
  font-family: var(--${namespace}-mono, Consolas, "Courier New", monospace);
  font-size: 10px;
  color: var(--${namespace}-text-light, #909eac);
  margin-left: auto;
  white-space: nowrap;
}

/* 5. 底部 ECharts Sparkline 微型走势图挂载容器 */
.${namespace}-echart-sparkline {
  width: 100%;
  height: 48px; /* 紧凑微型走势图基准高度 */
  margin-top: auto;
  border-top: 1px dashed var(--${namespace}-border-light, #e4e8f0);
  padding-top: 4px;
  box-sizing: border-box;
  overflow: hidden;
}

/* 6. 可选操作按钮区（下钻/明细按钮） */
.${namespace}-kpi-actions {
  margin-top: 6px;
  display: flex;
  justify-content: flex-end;
  gap: 4px;
  border-top: 1px solid var(--${namespace}-border-light, #e4e8f0);
  padding-top: 4px;
}

/* ══════════════════════════════════════════════
   14. Print — 打印样式
   ══════════════════════════════════════════════ */
@media print {
  .${namespace}-of__toolbar   { display: none; }
  .${namespace}-of__container { box-shadow: none; border: none; padding: 0; }
}

/* ── Row ── */
.${namespace}-row {
  display: flex;
  flex-wrap: wrap;
}

/* ── 基础列 (1-24) ── */
.${namespace}-col-1  { flex: 0 0 4.16666667%; max-width: 4.16666667%; }
.${namespace}-col-2  { flex: 0 0 8.33333333%; max-width: 8.33333333%; }
.${namespace}-col-3  { flex: 0 0 12.5%;       max-width: 12.5%;       }
.${namespace}-col-4  { flex: 0 0 16.66666667%; max-width: 16.66666667%; }
.${namespace}-col-5  { flex: 0 0 20.83333333%; max-width: 20.83333333%; }
.${namespace}-col-6  { flex: 0 0 25%;          max-width: 25%;          }
.${namespace}-col-7  { flex: 0 0 29.16666667%; max-width: 29.16666667%; }
.${namespace}-col-8  { flex: 0 0 33.33333333%; max-width: 33.33333333%; }
.${namespace}-col-9  { flex: 0 0 37.5%;        max-width: 37.5%;        }
.${namespace}-col-10 { flex: 0 0 41.66666667%; max-width: 41.66666667%; }
.${namespace}-col-11 { flex: 0 0 45.83333333%; max-width: 45.83333333%; }
.${namespace}-col-12 { flex: 0 0 50%;          max-width: 50%;          }
.${namespace}-col-13 { flex: 0 0 54.16666667%; max-width: 54.16666667%; }
.${namespace}-col-14 { flex: 0 0 58.33333333%; max-width: 58.33333333%; }
.${namespace}-col-15 { flex: 0 0 62.5%;        max-width: 62.5%;        }
.${namespace}-col-16 { flex: 0 0 66.66666667%; max-width: 66.66666667%; }
.${namespace}-col-17 { flex: 0 0 70.83333333%; max-width: 70.83333333%; }
.${namespace}-col-18 { flex: 0 0 75%;          max-width: 75%;          }
.${namespace}-col-19 { flex: 0 0 79.16666667%; max-width: 79.16666667%; }
.${namespace}-col-20 { flex: 0 0 83.33333333%; max-width: 83.33333333%; }
.${namespace}-col-21 { flex: 0 0 87.5%;        max-width: 87.5%;        }
.${namespace}-col-22 { flex: 0 0 91.66666667%; max-width: 91.66666667%; }
.${namespace}-col-23 { flex: 0 0 95.83333333%; max-width: 95.83333333%; }
.${namespace}-col-24 { flex: 0 0 100%;         max-width: 100%;         }

/* ── 偏移 (1-24) ── */
.${namespace}-col-offset-1  { margin-left: 4.16666667%; }
.${namespace}-col-offset-2  { margin-left: 8.33333333%; }
.${namespace}-col-offset-3  { margin-left: 12.5%;       }
.${namespace}-col-offset-4  { margin-left: 16.66666667%; }
.${namespace}-col-offset-5  { margin-left: 20.83333333%; }
.${namespace}-col-offset-6  { margin-left: 25%;          }
.${namespace}-col-offset-7  { margin-left: 29.16666667%; }
.${namespace}-col-offset-8  { margin-left: 33.33333333%; }
.${namespace}-col-offset-9  { margin-left: 37.5%;        }
.${namespace}-col-offset-10 { margin-left: 41.66666667%; }
.${namespace}-col-offset-11 { margin-left: 45.83333333%; }
.${namespace}-col-offset-12 { margin-left: 50%;          }
.${namespace}-col-offset-13 { margin-left: 54.16666667%; }
.${namespace}-col-offset-14 { margin-left: 58.33333333%; }
.${namespace}-col-offset-15 { margin-left: 62.5%;        }
.${namespace}-col-offset-16 { margin-left: 66.66666667%; }
.${namespace}-col-offset-17 { margin-left: 70.83333333%; }
.${namespace}-col-offset-18 { margin-left: 75%;          }
.${namespace}-col-offset-19 { margin-left: 79.16666667%; }
.${namespace}-col-offset-20 { margin-left: 83.33333333%; }
.${namespace}-col-offset-21 { margin-left: 87.5%;        }
.${namespace}-col-offset-22 { margin-left: 91.66666667%; }
.${namespace}-col-offset-23 { margin-left: 95.83333333%; }
.${namespace}-col-offset-24 { margin-left: 100%;         }

/* ── Gutter ── */
.${namespace}-row--gap    { margin-left: -6px;  margin-right: -6px;  }
.${namespace}-row--gap    > [class*="${namespace}-col-"] { padding-left: 6px;  padding-right: 6px;  }
.${namespace}-row--gap-sm { margin-left: -4px;  margin-right: -4px;  }
.${namespace}-row--gap-sm > [class*="${namespace}-col-"] { padding-left: 4px;  padding-right: 4px;  }
.${namespace}-row--gap-lg { margin-left: -12px; margin-right: -12px; }
.${namespace}-row--gap-lg > [class*="${namespace}-col-"] { padding-left: 12px; padding-right: 12px; }

/* ── 响应式栅格: sm (< 576px) ── */
@media (max-width: 576px) {
  .${namespace}-col-sm-1  { flex: 0 0 4.16666667%; max-width: 4.16666667%; }
  .${namespace}-col-sm-2  { flex: 0 0 8.33333333%; max-width: 8.33333333%; }
  .${namespace}-col-sm-3  { flex: 0 0 12.5%;       max-width: 12.5%;       }
  .${namespace}-col-sm-4  { flex: 0 0 16.66666667%; max-width: 16.66666667%; }
  .${namespace}-col-sm-5  { flex: 0 0 20.83333333%; max-width: 20.83333333%; }
  .${namespace}-col-sm-6  { flex: 0 0 25%;          max-width: 25%;          }
  .${namespace}-col-sm-7  { flex: 0 0 29.16666667%; max-width: 29.16666667%; }
  .${namespace}-col-sm-8  { flex: 0 0 33.33333333%; max-width: 33.33333333%; }
  .${namespace}-col-sm-9  { flex: 0 0 37.5%;        max-width: 37.5%;        }
  .${namespace}-col-sm-10 { flex: 0 0 41.66666667%; max-width: 41.66666667%; }
  .${namespace}-col-sm-11 { flex: 0 0 45.83333333%; max-width: 45.83333333%; }
  .${namespace}-col-sm-12 { flex: 0 0 50%;          max-width: 50%;          }
  .${namespace}-col-sm-13 { flex: 0 0 54.16666667%; max-width: 54.16666667%; }
  .${namespace}-col-sm-14 { flex: 0 0 58.33333333%; max-width: 58.33333333%; }
  .${namespace}-col-sm-15 { flex: 0 0 62.5%;        max-width: 62.5%;        }
  .${namespace}-col-sm-16 { flex: 0 0 66.66666667%; max-width: 66.66666667%; }
  .${namespace}-col-sm-17 { flex: 0 0 70.83333333%; max-width: 70.83333333%; }
  .${namespace}-col-sm-18 { flex: 0 0 75%;          max-width: 75%;          }
  .${namespace}-col-sm-19 { flex: 0 0 79.16666667%; max-width: 79.16666667%; }
  .${namespace}-col-sm-20 { flex: 0 0 83.33333333%; max-width: 83.33333333%; }
  .${namespace}-col-sm-21 { flex: 0 0 87.5%;        max-width: 87.5%;        }
  .${namespace}-col-sm-22 { flex: 0 0 91.66666667%; max-width: 91.66666667%; }
  .${namespace}-col-sm-23 { flex: 0 0 95.83333333%; max-width: 95.83333333%; }
  .${namespace}-col-sm-24 { flex: 0 0 100%;         max-width: 100%;         }
}

/* ── 响应式栅格: md (≥ 768px) ── */
@media (min-width: 768px) {
  .${namespace}-col-md-1  { flex: 0 0 4.16666667%; max-width: 4.16666667%; }
  .${namespace}-col-md-2  { flex: 0 0 8.33333333%; max-width: 8.33333333%; }
  .${namespace}-col-md-3  { flex: 0 0 12.5%;       max-width: 12.5%;       }
  .${namespace}-col-md-4  { flex: 0 0 16.66666667%; max-width: 16.66666667%; }
  .${namespace}-col-md-5  { flex: 0 0 20.83333333%; max-width: 20.83333333%; }
  .${namespace}-col-md-6  { flex: 0 0 25%;          max-width: 25%;          }
  .${namespace}-col-md-7  { flex: 0 0 29.16666667%; max-width: 29.16666667%; }
  .${namespace}-col-md-8  { flex: 0 0 33.33333333%; max-width: 33.33333333%; }
  .${namespace}-col-md-9  { flex: 0 0 37.5%;        max-width: 37.5%;        }
  .${namespace}-col-md-10 { flex: 0 0 41.66666667%; max-width: 41.66666667%; }
  .${namespace}-col-md-11 { flex: 0 0 45.83333333%; max-width: 45.83333333%; }
  .${namespace}-col-md-12 { flex: 0 0 50%;          max-width: 50%;          }
  .${namespace}-col-md-13 { flex: 0 0 54.16666667%; max-width: 54.16666667%; }
  .${namespace}-col-md-14 { flex: 0 0 58.33333333%; max-width: 58.33333333%; }
  .${namespace}-col-md-15 { flex: 0 0 62.5%;        max-width: 62.5%;        }
  .${namespace}-col-md-16 { flex: 0 0 66.66666667%; max-width: 66.66666667%; }
  .${namespace}-col-md-17 { flex: 0 0 70.83333333%; max-width: 70.83333333%; }
  .${namespace}-col-md-18 { flex: 0 0 75%;          max-width: 75%;          }
  .${namespace}-col-md-19 { flex: 0 0 79.16666667%; max-width: 79.16666667%; }
  .${namespace}-col-md-20 { flex: 0 0 83.33333333%; max-width: 83.33333333%; }
  .${namespace}-col-md-21 { flex: 0 0 87.5%;        max-width: 87.5%;        }
  .${namespace}-col-md-22 { flex: 0 0 91.66666667%; max-width: 91.66666667%; }
  .${namespace}-col-md-23 { flex: 0 0 95.83333333%; max-width: 95.83333333%; }
  .${namespace}-col-md-24 { flex: 0 0 100%;         max-width: 100%;         }
}

/* ── 响应式栅格: lg (≥ 992px) ── */
@media (min-width: 992px) {
  .${namespace}-col-lg-1  { flex: 0 0 4.16666667%; max-width: 4.16666667%; }
  .${namespace}-col-lg-2  { flex: 0 0 8.33333333%; max-width: 8.33333333%; }
  .${namespace}-col-lg-3  { flex: 0 0 12.5%;       max-width: 12.5%;       }
  .${namespace}-col-lg-4  { flex: 0 0 16.66666667%; max-width: 16.66666667%; }
  .${namespace}-col-lg-5  { flex: 0 0 20.83333333%; max-width: 20.83333333%; }
  .${namespace}-col-lg-6  { flex: 0 0 25%;          max-width: 25%;          }
  .${namespace}-col-lg-7  { flex: 0 0 29.16666667%; max-width: 29.16666667%; }
  .${namespace}-col-lg-8  { flex: 0 0 33.33333333%; max-width: 33.33333333%; }
  .${namespace}-col-lg-9  { flex: 0 0 37.5%;        max-width: 37.5%;        }
  .${namespace}-col-lg-10 { flex: 0 0 41.66666667%; max-width: 41.66666667%; }
  .${namespace}-col-lg-11 { flex: 0 0 45.83333333%; max-width: 45.83333333%; }
  .${namespace}-col-lg-12 { flex: 0 0 50%;          max-width: 50%;          }
  .${namespace}-col-lg-13 { flex: 0 0 54.16666667%; max-width: 54.16666667%; }
  .${namespace}-col-lg-14 { flex: 0 0 58.33333333%; max-width: 58.33333333%; }
  .${namespace}-col-lg-15 { flex: 0 0 62.5%;        max-width: 62.5%;        }
  .${namespace}-col-lg-16 { flex: 0 0 66.66666667%; max-width: 66.66666667%; }
  .${namespace}-col-lg-17 { flex: 0 0 70.83333333%; max-width: 70.83333333%; }
  .${namespace}-col-lg-18 { flex: 0 0 75%;          max-width: 75%;          }
  .${namespace}-col-lg-19 { flex: 0 0 79.16666667%; max-width: 79.16666667%; }
  .${namespace}-col-lg-20 { flex: 0 0 83.33333333%; max-width: 83.33333333%; }
  .${namespace}-col-lg-21 { flex: 0 0 87.5%;        max-width: 87.5%;        }
  .${namespace}-col-lg-22 { flex: 0 0 91.66666667%; max-width: 91.66666667%; }
  .${namespace}-col-lg-23 { flex: 0 0 95.83333333%; max-width: 95.83333333%; }
  .${namespace}-col-lg-24 { flex: 0 0 100%;         max-width: 100%;         }
}

/* ── 响应式栅格: xl (≥ 1200px) ── */
@media (min-width: 1200px) {
  .${namespace}-col-xl-1  { flex: 0 0 4.16666667%; max-width: 4.16666667%; }
  .${namespace}-col-xl-2  { flex: 0 0 8.33333333%; max-width: 8.33333333%; }
  .${namespace}-col-xl-3  { flex: 0 0 12.5%;       max-width: 12.5%;       }
  .${namespace}-col-xl-4  { flex: 0 0 16.66666667%; max-width: 16.66666667%; }
  .${namespace}-col-xl-5  { flex: 0 0 20.83333333%; max-width: 20.83333333%; }
  .${namespace}-col-xl-6  { flex: 0 0 25%;          max-width: 25%;          }
  .${namespace}-col-xl-7  { flex: 0 0 29.16666667%; max-width: 29.16666667%; }
  .${namespace}-col-xl-8  { flex: 0 0 33.33333333%; max-width: 33.33333333%; }
  .${namespace}-col-xl-9  { flex: 0 0 37.5%;        max-width: 37.5%;        }
  .${namespace}-col-xl-10 { flex: 0 0 41.66666667%; max-width: 41.66666667%; }
  .${namespace}-col-xl-11 { flex: 0 0 45.83333333%; max-width: 45.83333333%; }
  .${namespace}-col-xl-12 { flex: 0 0 50%;          max-width: 50%;          }
  .${namespace}-col-xl-13 { flex: 0 0 54.16666667%; max-width: 54.16666667%; }
  .${namespace}-col-xl-14 { flex: 0 0 58.33333333%; max-width: 58.33333333%; }
  .${namespace}-col-xl-15 { flex: 0 0 62.5%;        max-width: 62.5%;        }
  .${namespace}-col-xl-16 { flex: 0 0 66.66666667%; max-width: 66.66666667%; }
  .${namespace}-col-xl-17 { flex: 0 0 70.83333333%; max-width: 70.83333333%; }
  .${namespace}-col-xl-18 { flex: 0 0 75%;          max-width: 75%;          }
  .${namespace}-col-xl-19 { flex: 0 0 79.16666667%; max-width: 79.16666667%; }
  .${namespace}-col-xl-20 { flex: 0 0 83.33333333%; max-width: 83.33333333%; }
  .${namespace}-col-xl-21 { flex: 0 0 87.5%;        max-width: 87.5%;        }
  .${namespace}-col-xl-22 { flex: 0 0 91.66666667%; max-width: 91.66666667%; }
  .${namespace}-col-xl-23 { flex: 0 0 95.83333333%; max-width: 95.83333333%; }
  .${namespace}-col-xl-24 { flex: 0 0 100%;         max-width: 100%;         }
}

.${namespace}-bpmn-editor {
  --bpmn-bg: #f4f5f8;
  --bpmn-panel: #fff;
  --bpmn-soft: #f6f7fa;
  --bpmn-ink: #171c26;
  --bpmn-mute: #6a7383;
  --bpmn-line: #e5e8ee;
  --bpmn-brand: #2f6bff;
  --bpmn-bi: #fff;
  --bpmn-warn: #c4620a;
  --bpmn-ok: #14804f;
  --bpmn-sh: 0 4px 18px rgba(20, 30, 50, .12);
  display: flex;
  flex-direction: column;
  height: 100%;
  min-height: 600px;
  background: var(--bpmn-bg);
  color: var(--bpmn-ink);
  font: 13px/1.5 system-ui, -apple-system, "PingFang SC", "Microsoft YaHei", sans-serif;
  -webkit-font-smoothing: antialiased;
}
.${namespace}-bpmn-editor button,
.${namespace}-bpmn-editor input,
.${namespace}-bpmn-editor select,
.${namespace}-bpmn-editor textarea {
  font: inherit;
  color: inherit;
}

/* 顶部栏 */
.${namespace}-bpmn-header {
  display: flex;
  align-items: center;
  gap: 10px;
  height: 52px;
  padding: 0 14px;
  background: var(--bpmn-panel);
  border-bottom: 1px solid var(--bpmn-line);
  flex: none;
}
.${namespace}-bpmn-logo {
  width: 28px;
  height: 28px;
  border-radius: 8px;
  background: linear-gradient(135deg, #2f6bff, #7a5cff);
  color: #fff;
  display: grid;
  place-items: center;
  font-size: 15px;
  flex: none;
}
.${namespace}-bpmn-ttl {
  display: flex;
  flex-direction: column;
  min-width: 0;
  line-height: 1.25;
}
.${namespace}-bpmn-title-input {
  border: 1px solid transparent;
  background: transparent;
  font-size: 14px;
  font-weight: 600;
  padding: 1px 6px;
  margin-left: -6px;
  border-radius: 6px;
  width: 200px;
  max-width: 34vw;
  box-sizing: border-box;
}
.${namespace}-bpmn-title-input:hover { border-color: var(--bpmn-line); }
.${namespace}-bpmn-title-input:focus {
  outline: 0;
  border-color: var(--bpmn-brand);
  background: var(--bpmn-bg);
}
.${namespace}-bpmn-saved {
  font-size: 11px;
  color: var(--bpmn-mute);
}
.${namespace}-bpmn-sp { flex: 1; }
.${namespace}-bpmn-group {
  display: flex;
  gap: 2px;
  padding: 0 8px;
  border-left: 1px solid var(--bpmn-line);
}
.${namespace}-bpmn-group:first-of-type { border-left: 0; }
.${namespace}-bpmn-btn,
.${namespace}-bpmn-ib {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  height: 32px;
  padding: 0 10px;
  border: 0;
  border-radius: 8px;
  background: transparent;
  cursor: pointer;
  color: var(--bpmn-ink);
  white-space: nowrap;
}
.${namespace}-bpmn-btn:hover,
.${namespace}-bpmn-ib:hover { background: var(--bpmn-soft); }
.${namespace}-bpmn-btn:focus-visible,
.${namespace}-bpmn-ib:focus-visible,
.${namespace}-bpmn-editor button:focus-visible {
  outline: 2px solid var(--bpmn-brand);
  outline-offset: 1px;
}
.${namespace}-bpmn-btn.pri {
  background: var(--bpmn-brand);
  color: var(--bpmn-bi);
}
.${namespace}-bpmn-btn.pri:hover { filter: brightness(1.08); }

/* 导出下拉菜单 */
.${namespace}-bpmn-rel { position: relative; }
.${namespace}-bpmn-menu {
  position: absolute;
  right: 0;
  top: 38px;
  min-width: 150px;
  background: var(--bpmn-panel);
  border: 1px solid var(--bpmn-line);
  border-radius: 10px;
  box-shadow: var(--bpmn-sh);
  padding: 4px;
  display: none;
  z-index: 50;
}
.${namespace}-bpmn-menu.on { display: block; }
.${namespace}-bpmn-menu button {
  display: block;
  width: 100%;
  text-align: left;
  border: 0;
  background: transparent;
  padding: 7px 10px;
  border-radius: 6px;
  cursor: pointer;
}
.${namespace}-bpmn-menu button:hover { background: var(--bpmn-soft); }

/* 主体与画布区域 */
.${namespace}-bpmn-main {
  flex: 1;
  min-height: 0;
  display: flex;
}
.${namespace}-bpmn-stage {
  flex: 1;
  min-width: 0;
  position: relative;
}
.${namespace}-bpmn-canvas {
  position: absolute;
  inset: 0;
  background: #fbfbfd;
  background-image: radial-gradient(#d3d8e1 1px, transparent 1px);
  background-size: 20px 20px;
}
.${namespace}-bpmn-zoom {
  position: absolute;
  right: 16px;
  bottom: 16px;
  display: flex;
  align-items: center;
  background: var(--bpmn-panel);
  border: 1px solid var(--bpmn-line);
  border-radius: 10px;
  box-shadow: var(--bpmn-sh);
  padding: 2px;
  z-index: 5;
}
.${namespace}-bpmn-zoom .${namespace}-bpmn-ib {
  height: 30px;
  padding: 0 8px;
}
.${namespace}-bpmn-zp {
  min-width: 48px;
  justify-content: center;
  font-variant-numeric: tabular-nums;
}
.${namespace}-bpmn-hint {
  position: absolute;
  left: 50%;
  bottom: 16px;
  transform: translateX(-50%);
  background: var(--bpmn-panel);
  color: var(--bpmn-mute);
  border: 1px solid var(--bpmn-line);
  border-radius: 20px;
  padding: 4px 14px;
  font-size: 12px;
  box-shadow: var(--bpmn-sh);
  pointer-events: none;
  white-space: nowrap;
}

/* bpmn-js 画布内置组件美化 */
.${namespace}-bpmn-editor .djs-palette {
  left: 16px !important;
  top: 16px !important;
  border: 1px solid var(--bpmn-line) !important;
  border-radius: 12px;
  box-shadow: var(--bpmn-sh);
  background: var(--bpmn-panel) !important;
}
.${namespace}-bpmn-editor .djs-palette .entry:hover,
.${namespace}-bpmn-editor .djs-palette .highlighted-entry {
  color: var(--bpmn-brand) !important;
}
.${namespace}-bpmn-editor .djs-context-pad .entry { border-radius: 6px; }
.${namespace}-bpmn-editor .djs-context-pad .entry:hover { background: #eaf0ff; }
.${namespace}-bpmn-editor .djs-popup {
  border-radius: 10px;
  box-shadow: 0 8px 28px rgba(20, 30, 50, .2);
  border: 1px solid var(--bpmn-line);
}
.${namespace}-bpmn-editor .djs-element.selected .djs-outline {
  stroke: var(--bpmn-brand);
  fill: rgba(47, 107, 255, .06);
}

/* 右侧属性 / 检查 / XML 面板 */
.${namespace}-bpmn-aside {
  width: 320px;
  background: var(--bpmn-panel);
  border-left: 1px solid var(--bpmn-line);
  display: flex;
  flex-direction: column;
  min-height: 0;
  flex: none;
}
.${namespace}-bpmn-tabs {
  display: flex;
  gap: 2px;
  padding: 6px 8px 0;
  border-bottom: 1px solid var(--bpmn-line);
}
.${namespace}-bpmn-tabs button {
  flex: 1;
  border: 0;
  background: transparent;
  padding: 8px 4px;
  color: var(--bpmn-mute);
  cursor: pointer;
  border-bottom: 2px solid transparent;
  font-weight: 500;
}
.${namespace}-bpmn-tabs button.on {
  color: var(--bpmn-brand);
  border-color: var(--bpmn-brand);
}
.${namespace}-bpmn-tab-bd {
  display: inline-block;
  min-width: 16px;
  margin-left: 4px;
  padding: 0 5px;
  border-radius: 8px;
  background: var(--bpmn-warn);
  color: #fff;
  font-size: 11px;
  font-style: normal;
}
.${namespace}-bpmn-pane {
  flex: 1;
  overflow: auto;
  padding: 14px;
}

/* 元素头部标识 */
.${namespace}-bpmn-eh {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 12px;
}
.${namespace}-bpmn-eh code {
  font-size: 11px;
  color: var(--bpmn-mute);
  background: var(--bpmn-soft);
  padding: 1px 6px;
  border-radius: 5px;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}
.${namespace}-bpmn-bd {
  font-size: 12px;
  font-weight: 600;
  padding: 2px 9px;
  border-radius: 12px;
  white-space: nowrap;
}
.${namespace}-bpmn-bd.c-ev { background: #e2f6ea; color: #14804f; }
.${namespace}-bpmn-bd.c-tk { background: #e4edff; color: #2455d6; }
.${namespace}-bpmn-bd.c-gw { background: #fff0d9; color: #a85a00; }
.${namespace}-bpmn-bd.c-fl { background: #eceef2; color: #4a5363; }
.${namespace}-bpmn-bd.c-pr { background: #efe8ff; color: #6240c4; }

/* 表单分段与控件 */
.${namespace}-bpmn-sec {
  border-top: 1px solid var(--bpmn-line);
  padding: 12px 0 2px;
}
.${namespace}-bpmn-sec:first-of-type {
  border-top: 0;
  padding-top: 0;
}
.${namespace}-bpmn-sec h4 {
  margin: 0 0 8px;
  font-size: 11px;
  letter-spacing: .06em;
  color: var(--bpmn-mute);
  font-weight: 600;
}
.${namespace}-bpmn-field {
  display: block;
  margin-bottom: 10px;
}
.${namespace}-bpmn-fl {
  display: block;
  font-size: 12px;
  color: var(--bpmn-mute);
  margin-bottom: 3px;
}
.${namespace}-bpmn-field input:not([type="checkbox"]):not([type="color"]),
.${namespace}-bpmn-field select,
.${namespace}-bpmn-field textarea {
  width: 100%;
  box-sizing: border-box;
  background: var(--bpmn-panel);
  border: 1px solid var(--bpmn-line);
  border-radius: 8px;
  padding: 6px 9px;
}
.${namespace}-bpmn-field input:not([type="checkbox"]):not([type="color"]):focus,
.${namespace}-bpmn-field select:focus,
.${namespace}-bpmn-field textarea:focus {
  outline: 0;
  border-color: var(--bpmn-brand);
  box-shadow: 0 0 0 3px color-mix(in srgb, var(--bpmn-brand) 22%, transparent);
}
.${namespace}-bpmn-field textarea {
  resize: vertical;
  min-height: 70px;
}

/* 开关控件 */
.${namespace}-bpmn-tg {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 4px 0 10px;
  cursor: pointer;
}
.${namespace}-bpmn-tg input { display: none; }
.${namespace}-bpmn-tg i {
  width: 34px;
  height: 20px;
  border-radius: 10px;
  background: var(--bpmn-line);
  position: relative;
  transition: .15s;
}
.${namespace}-bpmn-tg i:after {
  content: "";
  position: absolute;
  top: 2px;
  left: 2px;
  width: 16px;
  height: 16px;
  border-radius: 50%;
  background: #fff;
  transition: .15s;
  box-shadow: 0 1px 2px rgba(0, 0, 0, .3);
}
.${namespace}-bpmn-tg input:checked + i { background: var(--bpmn-brand); }
.${namespace}-bpmn-tg input:checked + i:after { left: 16px; }

/* 色板与取色器 */
.${namespace}-bpmn-swatches {
  display: flex;
  gap: 9px;
  margin-bottom: 10px;
}
.${namespace}-bpmn-swatches i {
  width: 24px;
  height: 24px;
  border-radius: 50%;
  cursor: pointer;
  border: 2px solid var(--bpmn-line);
  box-sizing: border-box;
  display: inline-block;
}
.${namespace}-bpmn-swatches i:hover { transform: scale(1.12); }
.${namespace}-bpmn-cp {
  display: flex;
  gap: 10px;
  margin-bottom: 10px;
}
.${namespace}-bpmn-cp label {
  flex: 1;
  display: flex;
  align-items: center;
  gap: 8px;
  color: var(--bpmn-mute);
  font-size: 12px;
}
.${namespace}-bpmn-cp input[type="color"] {
  width: 100%;
  height: 30px;
  padding: 2px;
  border: 1px solid var(--bpmn-line);
  border-radius: 8px;
  background: var(--bpmn-panel);
  cursor: pointer;
}

/* 对齐分布与删除按钮 */
.${namespace}-bpmn-ag {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 6px;
}
.${namespace}-bpmn-ag2 {
  margin-top: 6px;
  grid-template-columns: repeat(2, 1fr);
}
.${namespace}-bpmn-sb {
  padding: 6px 4px;
  border: 1px solid var(--bpmn-line);
  background: var(--bpmn-panel);
  border-radius: 8px;
  cursor: pointer;
}
.${namespace}-bpmn-sb:hover {
  border-color: var(--bpmn-brand);
  color: var(--bpmn-brand);
}
.${namespace}-bpmn-dng {
  width: 100%;
  margin: 12px 0 4px;
  padding: 7px;
  border: 1px solid color-mix(in srgb, #d33 40%, var(--bpmn-line));
  color: #d33;
  background: transparent;
  border-radius: 8px;
  cursor: pointer;
}
.${namespace}-bpmn-dng:hover {
  background: color-mix(in srgb, #d33 10%, transparent);
}

/* 流程检查与空状态 */
.${namespace}-bpmn-tip,
.${namespace}-bpmn-empty {
  color: var(--bpmn-mute);
  font-size: 12px;
  margin: 0 0 10px;
}
.${namespace}-bpmn-issue {
  display: flex;
  gap: 8px;
  align-items: flex-start;
  width: 100%;
  text-align: left;
  border: 0;
  background: transparent;
  padding: 8px;
  border-radius: 8px;
  cursor: pointer;
  color: var(--bpmn-ink);
}
.${namespace}-bpmn-issue:hover { background: var(--bpmn-soft); }
.${namespace}-bpmn-dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  margin-top: 6px;
  flex: none;
  background: var(--bpmn-warn);
}
.${namespace}-bpmn-dot.e { background: #d33; }
.${namespace}-bpmn-ok {
  padding: 14px;
  border-radius: 10px;
  background: color-mix(in srgb, var(--bpmn-ok) 12%, transparent);
  color: var(--bpmn-ok);
  font-size: 13px;
}

/* XML 编辑页 */
.${namespace}-bpmn-xmlp {
  display: flex;
  flex-direction: column;
}
.${namespace}-bpmn-xml {
  height: calc(100% - 92px);
  min-height: 200px;
  width: 100%;
  box-sizing: border-box;
  font: 12px/1.5 ui-monospace, Menlo, Consolas, monospace;
  white-space: pre;
  resize: none;
  background: var(--bpmn-panel);
  border: 1px solid var(--bpmn-line);
  border-radius: 8px;
  padding: 6px 9px;
}
.${namespace}-bpmn-xml:focus {
  outline: 0;
  border-color: var(--bpmn-brand);
  box-shadow: 0 0 0 3px color-mix(in srgb, var(--bpmn-brand) 22%, transparent);
}
.${namespace}-bpmn-xml-actions {
  display: flex;
  gap: 6px;
  margin-top: 10px;
}
.${namespace}-bpmn-sbtn {
  padding: 6px 12px;
  border: 1px solid var(--bpmn-line);
  background: var(--bpmn-panel);
  border-radius: 8px;
  cursor: pointer;
}
.${namespace}-bpmn-sbtn:hover { background: var(--bpmn-soft); }
.${namespace}-bpmn-sbtn.pri {
  background: var(--bpmn-brand);
  border-color: var(--bpmn-brand);
  color: var(--bpmn-bi);
}
.${namespace}-bpmn-sbtn.pri:hover { filter: brightness(1.08); }

/* 提示 Toast */
.${namespace}-bpmn-toast {
  position: fixed;
  left: 50%;
  bottom: 64px;
  transform: translateX(-50%);
  background: var(--bpmn-ink);
  color: var(--bpmn-bg);
  padding: 7px 16px;
  border-radius: 10px;
  opacity: 0;
  transition: .2s;
  pointer-events: none;
  z-index: 99;
}
.${namespace}-bpmn-toast.on { opacity: 1; }

.${namespace}-rich-editor {
  --rich-bg: #f4f6f9;
  --rich-panel: #fff;
  --rich-ink: #1c2430;
  --rich-mute: #6b7685;
  --rich-line: #e1e5eb;
  --rich-brand: #2f6fed;
  --rich-bi: #fff;
  display: flex;
  flex-direction: column;
  height: 100%;
  min-height: 520px;
  background: var(--rich-panel);
  border: 1px solid var(--rich-line);
  border-radius: 8px;
  overflow: hidden;
  color: var(--rich-ink);
  font: 14px/1.5 system-ui, -apple-system, "PingFang SC", "Microsoft YaHei", sans-serif;
}
.${namespace}-rich-header {
  display: flex; flex-wrap: wrap; align-items: center; gap: 8px 12px;
  padding: 8px 12px; background: var(--rich-panel); border-bottom: 1px solid var(--rich-line);
}
.${namespace}-rich-title { font-size: 15px; margin: 0 4px 0 0; white-space: nowrap; }
.${namespace}-rich-group { display: flex; gap: 4px; padding-right: 10px; border-right: 1px solid var(--rich-line); }
.${namespace}-rich-group:last-of-type { border: 0; }
.${namespace}-rich-btn {
  display: inline-flex; align-items: center; font: inherit; color: var(--rich-ink);
  background: transparent; border: 1px solid var(--rich-line); border-radius: 6px;
  padding: 4px 10px; cursor: pointer; white-space: nowrap;
}
.${namespace}-rich-btn:hover { border-color: var(--rich-brand); color: var(--rich-brand); }
.${namespace}-rich-btn.pri { background: var(--rich-brand); border-color: var(--rich-brand); color: var(--rich-bi); }
.${namespace}-rich-stats { margin-left: auto; font-size: 12px; color: var(--rich-mute); white-space: nowrap; }
.${namespace}-rich-body { flex: 1; min-height: 0; display: flex; flex-direction: column; background: var(--rich-panel); }
.${namespace}-rich-quill-wrap { flex: 1; min-height: 0; display: flex; flex-direction: column; }
.${namespace}-rich-quill-wrap .ql-toolbar.ql-snow {
  border: 0; border-bottom: 1px solid var(--rich-line); background: var(--rich-bg);
}
.${namespace}-rich-quill-wrap .ql-container.ql-snow {
  border: 0; flex: 1; min-height: 0; overflow: auto; font-size: 15px;
}
.${namespace}-rich-quill-wrap .ql-editor { min-height: 360px; padding: 18px 24px; line-height: 1.75; }
.${namespace}-rich-preview {
  flex: 1; overflow: auto; padding: 20px 28px; background: var(--rich-panel); line-height: 1.75;
}
.${namespace}-rich-source { flex: 1; display: flex; flex-direction: column; padding: 12px; gap: 10px; background: var(--rich-bg); }
.${namespace}-rich-textarea {
  flex: 1; width: 100%; box-sizing: border-box; min-height: 360px;
  font: 13px/1.5 ui-monospace, Menlo, monospace; color: var(--rich-ink);
  background: var(--rich-panel); border: 1px solid var(--rich-line); border-radius: 6px;
  padding: 10px 12px; resize: none;
}
.${namespace}-rich-source-actions { display: flex; justify-content: flex-end; gap: 8px; }
.${namespace}-rich-toast {
  position: fixed; left: 50%; bottom: 20px; transform: translateX(-50%);
  background: var(--rich-ink); color: var(--rich-bg); padding: 6px 14px;
  border-radius: 8px; opacity: 0; transition: .2s; pointer-events: none; z-index: 99;
}
.${namespace}-rich-toast.on { opacity: 1; }


<#include "/$/tile.css.ftl">