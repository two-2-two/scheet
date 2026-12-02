<!doctype html>
<html lang="uk">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">
<link rel="icon" href="favicon.svg" type="image/svg+xml">
<style>:root{color-scheme:light;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}body{margin:0;font-family:system-ui,-apple-system,"Segoe UI",Roboto,sans-serif;font-size:14px}img{max-width:100%}[hidden]{display:none!important}</style>
</head>
<body>
<title>Токарка ЧПУ УІС</title>
<meta name="claude:viewport-fit-sides" content="cover">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Space+Grotesk:wght@500;600;700&display=swap">
<style>
/* Layout: dark navy sidebar with orders | main pane: toolbar + sticky Gantt board (left part columns, right day timeline, machine-load rows С1/С2 on top) */
:root{
  --bg:#ffffff; --bg2:#f5f7fa; --bg3:#eef1f6; --fg:#1d2533; --mut:#6b7587; --line:#e3e7ee; --line2:#d3d9e3;
  --side:#18212f; --side2:#222d3e; --side-fg:#dfe5ef; --side-mut:#8792a6;
  --accent:#2f6fde; --accent-soft:#e6eefc;
  --m1:#5ea65f; --m1-fg:#ffffff; --m1-edge:#4b8d4c;
  --m2:#cfe2f8; --m2-fg:#1e4f8c; --m2-edge:#7fb0e6;
  --mc:#f6c77d; --mc-fg:#6b4205; --mc-edge:#e0a446;
  --ms:#ddd0f6; --ms-fg:#43307a; --ms-edge:#9a80d8;
  --weekend:#f6f7f9; --today:#eaf2fd; --today-line:#2f6fde;
  --over:#e06666; --over-soft:#fbe3e3; --over-fg:#a32020;
  --done:#d9ead3; --done-fg:#2f6b2a; --full-soft:#e4f2df;
  --warn-soft:#fdf6dc; --warn-line:#efd98a;
  --shadow:0 10px 30px rgba(20,30,50,.18);
  --font:'Inter',system-ui,-apple-system,'Segoe UI',Roboto,sans-serif;
  --display:'Space Grotesk','Inter',system-ui,sans-serif;
}
@media (prefers-color-scheme: dark){:root:not([data-theme="light"]){
  --bg:#141a24; --bg2:#19202c; --bg3:#202838; --fg:#e4e9f1; --mut:#8e99ad; --line:#263042; --line2:#303b50;
  --side:#0d121a; --side2:#18202d; --side-fg:#dfe5ef; --side-mut:#7d889c;
  --accent:#6b9bf0; --accent-soft:#1f2d48;
  --m1:#4f9a52; --m1-fg:#ffffff; --m1-edge:#6fbb70;
  --m2:#24446b; --m2-fg:#cfe2fb; --m2-edge:#4a7cb8;
  --mc:#8a5a14; --mc-fg:#ffe7c2; --mc-edge:#c28a33;
  --ms:#41336a; --ms-fg:#e4dbff; --ms-edge:#8169c9;
  --weekend:#18202b; --today:#1b2a42; --today-line:#6b9bf0;
  --over:#d65c5c; --over-soft:#43232a; --over-fg:#ffb3b3;
  --done:#24402a; --done-fg:#a9dca0; --full-soft:#203826;
  --warn-soft:#3a3320; --warn-line:#6a5a2a;
  --shadow:0 10px 30px rgba(0,0,0,.5); color-scheme:dark;
}}
:root[data-theme="dark"]{
  --bg:#141a24; --bg2:#19202c; --bg3:#202838; --fg:#e4e9f1; --mut:#8e99ad; --line:#263042; --line2:#303b50;
  --side:#0d121a; --side2:#18202d; --side-fg:#dfe5ef; --side-mut:#7d889c;
  --accent:#6b9bf0; --accent-soft:#1f2d48;
  --m1:#4f9a52; --m1-fg:#ffffff; --m1-edge:#6fbb70;
  --m2:#24446b; --m2-fg:#cfe2fb; --m2-edge:#4a7cb8;
  --mc:#8a5a14; --mc-fg:#ffe7c2; --mc-edge:#c28a33;
  --ms:#41336a; --ms-fg:#e4dbff; --ms-edge:#8169c9;
  --weekend:#18202b; --today:#1b2a42; --today-line:#6b9bf0;
  --over:#d65c5c; --over-soft:#43232a; --over-fg:#ffb3b3;
  --done:#24402a; --done-fg:#a9dca0; --full-soft:#203826;
  --warn-soft:#3a3320; --warn-line:#6a5a2a;
  --shadow:0 10px 30px rgba(0,0,0,.5); color-scheme:dark;
}
html,body{height:100%}
body{background:var(--bg);color:var(--fg);font-family:var(--font);font-size:13px;overflow:hidden}
*{box-sizing:border-box}
button,input,select{font:inherit;color:inherit}
button{cursor:pointer}
:focus-visible{outline:2px solid var(--accent);outline-offset:1px}
.app{display:grid;grid-template-columns:236px minmax(0,1fr);height:100%}

/* Sidebar */
.side{background:var(--side);color:var(--side-fg);display:flex;flex-direction:column;min-height:0;overflow:auto;padding-left:env(safe-area-inset-left,0px)}
.brand{display:flex;align-items:center;gap:10px;padding:16px 16px 14px}
.logo{width:30px;height:30px;border-radius:7px;background:linear-gradient(135deg,#e2473f,#b8241d);display:grid;place-items:center;flex:none}
.logo svg{width:18px;height:18px}
.brand b{font-family:var(--display);font-size:16px;letter-spacing:.02em;display:block;line-height:1.1}
.brand small{color:var(--side-mut);font-size:10px;letter-spacing:.12em;text-transform:uppercase}
.nav{display:flex;flex-direction:column;gap:2px;padding:4px 10px}
.nav button{display:flex;align-items:center;gap:10px;background:none;border:0;border-radius:7px;padding:8px 10px;text-align:left;color:var(--side-fg)}
.nav button:hover{background:var(--side2)}
.nav button.on{background:var(--side2);box-shadow:inset 2px 0 0 var(--accent)}
.nav svg{width:16px;height:16px;opacity:.8;flex:none}
.sec-title{display:flex;align-items:center;justify-content:space-between;padding:18px 18px 6px;color:var(--side-mut);font-size:11px;letter-spacing:.12em;text-transform:uppercase}
.sec-title button{background:none;border:0;color:var(--side-fg);font-size:18px;line-height:1;padding:0 4px;border-radius:4px}
.sec-title button:hover{background:var(--side2)}
.olist{display:flex;flex-direction:column;gap:4px;padding:2px 10px 10px}
.oitem{display:flex;align-items:center;gap:10px;background:var(--side2);border:0;border-radius:8px;padding:8px 10px;text-align:left;color:var(--side-fg);width:100%}
.oitem.off{background:transparent;color:var(--side-mut)}
.oitem:hover{filter:brightness(1.15)}
.chk{width:16px;height:16px;border-radius:4px;border:1.5px solid var(--side-mut);display:grid;place-items:center;flex:none}
.oitem:not(.off) .chk{background:#4fa851;border-color:#4fa851}
.chk svg{width:11px;height:11px;display:none}
.oitem:not(.off) .chk svg{display:block}
.oitem .on2{min-width:0;flex:1;display:flex;flex-direction:column}
.oitem b{display:block;font-weight:600;font-size:12.5px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.oitem small{color:var(--side-mut);font-size:11px}
.oitem .bar{display:block;height:3px;border-radius:2px;background:rgba(255,255,255,.08);margin-top:5px;overflow:hidden}
.oitem .bar i{display:block;height:100%;background:#4fa851}
.side-foot{margin-top:auto;padding:12px 18px 16px;color:var(--side-mut);font-size:11px;line-height:1.5;border-top:1px solid rgba(255,255,255,.06)}

/* Main */
.main{display:flex;flex-direction:column;min-width:0;min-height:0}
.top{display:flex;align-items:center;gap:12px;padding-block:12px 8px;padding-left:max(16px,env(safe-area-inset-left,0px));padding-right:max(16px,env(safe-area-inset-right,0px))}
.top h1{font-family:var(--display);font-size:20px;font-weight:600;margin:0;text-wrap:balance;flex:1;min-width:0}
.menu-btn{display:none;background:var(--bg3);border:0;border-radius:7px;width:34px;height:34px;place-items:center}
.status{display:flex;align-items:center;gap:6px;color:var(--mut);font-size:12px;white-space:nowrap}
.status i{width:8px;height:8px;border-radius:50%;background:#4fa851}
.status.busy i{background:#e0a446}
.status.err i{background:var(--over)}
.status.ro i{background:var(--mut)}
.toolbar{display:flex;flex-wrap:wrap;align-items:center;gap:8px;padding-block:6px 8px;padding-left:max(16px,env(safe-area-inset-left,0px));padding-right:max(16px,env(safe-area-inset-right,0px))}
.btn{background:var(--bg);border:1px solid var(--line2);border-radius:7px;padding:6px 10px;font-size:12px;white-space:nowrap;display:inline-flex;align-items:center;gap:6px}
.btn:hover{background:var(--bg2)}
.btn.pri{background:var(--accent);border-color:var(--accent);color:#fff}
.btn.pri:hover{filter:brightness(1.08)}
.btn.danger{color:var(--over-fg);border-color:var(--over)}
.btn.danger.armed{background:var(--over);color:#fff}
.btn:disabled{opacity:.5;cursor:default}
.range{font-weight:600;font-variant-numeric:tabular-nums;padding:6px 6px;white-space:nowrap}
.sel{border:1px solid var(--line2);border-radius:7px;padding:5px 8px;background:var(--bg);font-size:12px}
.search{border:1px solid var(--line2);border-radius:7px;padding:6px 10px;background:var(--bg);font-size:12px;width:180px;max-width:100%}
.grow{flex:1}
.legend{display:flex;flex-wrap:wrap;align-items:center;gap:14px;font-size:11.5px;color:var(--mut);padding-block:0 8px;padding-left:max(16px,env(safe-area-inset-left,0px));padding-right:max(16px,env(safe-area-inset-right,0px))}
.legend span{display:inline-flex;align-items:center;gap:6px}
.sw{width:14px;height:10px;border-radius:3px;display:inline-block}
.banner{display:flex;align-items:center;gap:12px;background:var(--warn-soft);border-block:1px solid var(--warn-line);padding-block:8px;padding-left:max(16px,env(safe-area-inset-left,0px));padding-right:max(16px,env(safe-area-inset-right,0px));font-size:12.5px}
.banner p{margin:0;flex:1;min-width:0}

/* Board */
.board{flex:1;min-height:0;overflow:auto;position:relative;border-top:1px solid var(--line);background:var(--bg)}
.canvas{position:relative}
.hd{position:sticky;top:0;z-index:6;display:flex;background:var(--bg);border-bottom:1px solid var(--line2)}
.corner{position:sticky;left:0;z-index:7;background:var(--bg);border-right:1px solid var(--line2);flex:none;display:flex;flex-direction:column}
.corner .ttl{height:74px;display:flex;align-items:flex-end;gap:0;padding:0 0 6px;font-size:10px;letter-spacing:.08em;text-transform:uppercase;color:var(--mut);border-bottom:1px solid var(--line)}
.corner .ttl span{padding:0 6px}
.corner .ttl .t-plan{width:96px;flex:none;text-align:right;padding:0 8px 0 2px;font-size:9.5px;letter-spacing:0;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.ldl{height:26px;display:flex;align-items:center;gap:8px;padding:0 10px;border-bottom:1px solid var(--line);font-size:12px}
.ldl b{font-weight:600}
.ldl small{color:var(--mut);margin-left:auto;font-variant-numeric:tabular-nums}
.tlh{position:relative;flex:none}
.hrow{position:relative;border-bottom:1px solid var(--line)}
.mcell,.wcell,.dcell,.lcell{position:absolute;top:0;bottom:0;display:flex;align-items:center;justify-content:center;overflow:hidden;white-space:nowrap}
.mcell{justify-content:flex-start;padding-left:10px;font-size:11px;font-weight:600;border-left:1px solid var(--line2);background:var(--bg3);color:var(--fg)}
.mcell.odd{background:var(--warn-soft)}
.wcell{font-size:10px;color:var(--mut);border-left:1px solid var(--line)}
.dcell{flex-direction:column;gap:0;font-variant-numeric:tabular-nums;border-left:1px solid var(--line);line-height:1.15}
.dcell small{font-size:9px;color:var(--mut);letter-spacing:.04em}
.dcell b{font-size:12.5px;font-weight:500}
.dcell.we{background:var(--weekend)}
.dcell.we b,.dcell.we small{color:var(--mut);opacity:.75}
.dcell.td{background:var(--today);box-shadow:inset 0 -3px 0 var(--today-line)}
.dcell.td b{font-weight:700;color:var(--today-line)}
.lcell{font-size:10px;font-variant-numeric:tabular-nums;border-left:1px solid var(--line);color:var(--mut);cursor:pointer;flex-direction:column}
.lcell:hover{outline:1px solid var(--accent);outline-offset:-1px;z-index:1}
.lcell.we{background:var(--weekend)}
.lcell.td{background:var(--today)}
.lcell.ok{color:var(--fg)}
.lcell.full{background:var(--full-soft);color:var(--done-fg);font-weight:600}
.lcell.over{background:var(--over-soft);color:var(--over-fg);font-weight:700}
.lcell i{position:absolute;left:2px;right:2px;bottom:2px;height:3px;border-radius:2px;background:var(--line)}
.lcell i u{display:block;height:100%;border-radius:2px;background:var(--m1)}
.lcell.l2 i u{background:var(--m2-edge)}
.lcell.over i u{background:var(--over)}
.body{position:relative}
.stripes{position:absolute;top:0;bottom:0;z-index:0;pointer-events:none}
.stripes div{position:absolute;top:0;bottom:0}
.stripes .we{background:var(--weekend)}
.stripes .td{background:var(--today);border-left:2px solid var(--today-line)}
.row{display:flex;position:relative;z-index:1}
.lc{position:sticky;left:0;z-index:3;background:var(--bg);border-right:1px solid var(--line2);flex:none;display:flex;align-items:center}
.tl{position:relative;flex:none;border-bottom:1px solid var(--line)}
.row.part .tl{cursor:cell}
.row.ro .tl{cursor:default}
.grp .lc{background:var(--bg2);border-bottom:1px solid var(--line);gap:6px;padding:0 6px 0 4px}
.grp .tl{background:color-mix(in srgb,var(--bg2) 55%,transparent)}
.grp .chev{background:none;border:0;width:22px;height:22px;border-radius:5px;display:grid;place-items:center;color:var(--mut)}
.grp .chev:hover{background:var(--bg3)}
.grp .chev svg{width:12px;height:12px;transition:transform .15s}
.grp.closed .chev svg{transform:rotate(-90deg)}
.grp .gname{background:none;border:0;padding:2px 4px;border-radius:5px;font-weight:700;font-size:13px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;min-width:0;text-align:left}
.grp .gname:hover{background:var(--bg3)}
.badge{background:var(--bg3);color:var(--mut);border-radius:9px;padding:1px 7px;font-size:10.5px;font-variant-numeric:tabular-nums;flex:none}
.grp .gsum{margin-left:auto;font-size:11px;color:var(--mut);white-space:nowrap;font-variant-numeric:tabular-nums}
.grp .add{background:var(--bg);border:1px solid var(--line2);width:22px;height:22px;border-radius:5px;display:grid;place-items:center;flex:none;font-size:15px;line-height:1}
.grp .add:hover{border-color:var(--accent);color:var(--accent)}
.part .lc{border-bottom:1px solid var(--line)}
.part.done .lc{background:var(--done)}
.c-num{width:28px;flex:none;text-align:center;color:var(--mut);font-size:10.5px;font-variant-numeric:tabular-nums}
.c-name{flex:1;min-width:0;background:none;border:0;padding:3px 4px;text-align:left;border-radius:5px;display:flex;flex-direction:column;line-height:1.2}
.c-name:hover{background:var(--bg3)}
.c-name .t{font-size:12px;font-weight:500;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.c-name .s{font-size:10.5px;color:var(--mut);white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.c-qty{width:62px;flex:none;text-align:center;font-variant-numeric:tabular-nums;font-size:11.5px;line-height:1.2}
.c-qty small{display:block;font-size:9.5px;color:var(--mut)}
.c-qty .pill{display:inline-block;background:var(--m1);color:var(--m1-fg);border-radius:4px;padding:0 5px;font-weight:600}
.c-hrs{width:96px;flex:none;align-self:stretch;display:flex;flex-direction:column;justify-content:center;align-items:flex-end;padding:0 8px;font-variant-numeric:tabular-nums;line-height:1.2;border-left:1px solid var(--line)}
.c-hrs .a{font-size:11.5px;white-space:nowrap}
.c-hrs .b{white-space:nowrap;overflow:hidden;text-overflow:ellipsis;max-width:100%}
.c-hrs.st{box-shadow:inset 3px 0 0 var(--ms-edge)}
.c-hrs .a .u{font-size:10px;color:var(--mut);margin-left:2px}
.c-hrs .a b{font-weight:600}
.c-hrs .b{font-size:10px;color:var(--mut)}
.c-hrs.over{background:var(--over-soft);color:var(--over-fg)}
.c-hrs.over .b{color:var(--over-fg)}
.c-hrs.full{background:var(--full-soft);color:var(--done-fg)}
.c-hrs.full .b{color:var(--done-fg)}
.c-hrs.ext{align-items:center;color:var(--mut);font-size:11px}
.ext-chip{font-size:10px;border:1px solid var(--line2);border-radius:9px;padding:0 6px;color:var(--mut)}
.blk{position:absolute;top:5px;bottom:5px;display:flex;align-items:center;justify-content:center;font-size:11px;font-weight:600;font-variant-numeric:tabular-nums;border-radius:6px;cursor:grab;user-select:none;touch-action:none;white-space:nowrap;overflow:hidden;z-index:2}
.blk.m1{background:var(--m1);color:var(--m1-fg);border:1px solid var(--m1-edge)}
.blk.m2{background:var(--m2);color:var(--m2-fg);border:1px solid var(--m2-edge)}
.blk.mc{background:var(--mc);color:var(--mc-fg);border:1px solid var(--mc-edge)}
.blk.ms{background:var(--ms);color:var(--ms-fg);border:1px solid var(--ms-edge)}
.blk.fact{flex-direction:column;line-height:1.05;gap:0}
.blk .fx{font-size:8.5px;font-weight:700;opacity:.95;pointer-events:none}
.blk .fx::before{content:"✓";margin-right:1px}
.factrow{display:flex;gap:6px;align-items:center;flex-wrap:wrap;border-top:1px solid var(--line);padding-top:10px}
.factrow label{font-size:11.5px;color:var(--mut);flex:1 1 100%}
.factrow input{width:72px;border:1px solid var(--line2);border-radius:7px;padding:6px 8px;background:var(--bg);font-variant-numeric:tabular-nums}
.blk .u{font-weight:500;font-size:9.5px;opacity:.75;margin-left:2px}
.blk.jl{border-top-left-radius:0;border-bottom-left-radius:0;border-left-color:rgba(255,255,255,.35)}
.blk.jr{border-top-right-radius:0;border-bottom-right-radius:0;border-right-width:0}
.blk.past{opacity:.72}
.blk.drag{cursor:grabbing;box-shadow:0 3px 10px rgba(20,40,70,.28);filter:brightness(.97);z-index:5}
.board.dragging,.board.dragging *{cursor:grabbing!important;user-select:none}
.board.resizing,.board.resizing *{cursor:ew-resize!important;user-select:none}
.rh{position:absolute;right:0;top:0;bottom:0;width:7px;cursor:ew-resize;background:rgba(255,255,255,.22)}
.rh:hover{background:rgba(255,255,255,.65)}
.blk.m2 .rh,.blk.mc .rh{background:rgba(0,0,0,.08)}
.blk.m2 .rh:hover,.blk.mc .rh:hover{background:rgba(0,0,0,.2)}
.blk.bad{background:var(--over);color:#fff;border-color:var(--over)}
.row.ro .blk{cursor:pointer}
.empty{padding:40px max(16px,env(safe-area-inset-right,0px)) 40px max(16px,env(safe-area-inset-left,0px));max-width:620px;line-height:1.55;color:var(--mut)}
.empty h2{font-family:var(--display);color:var(--fg);font-size:18px;margin:0 0 6px}
.empty .acts{display:flex;flex-wrap:wrap;gap:8px;margin-top:14px}
.foot{display:flex;flex-wrap:wrap;gap:4px 16px;justify-content:space-between;font-size:11px;color:var(--mut);border-top:1px solid var(--line);padding-block:6px calc(6px + env(safe-area-inset-bottom,0px));padding-left:max(16px,env(safe-area-inset-left,0px));padding-right:max(16px,env(safe-area-inset-right,0px))}

/* Nodes, overload line, login */
.node .lc{background:var(--bg);border-bottom:1px solid var(--line);gap:6px;padding:0 6px 0 18px}
.node .chev{background:none;border:0;width:20px;height:20px;border-radius:5px;display:grid;place-items:center;color:var(--mut)}
.node .chev:hover{background:var(--bg3)}
.node .chev svg{width:11px;height:11px;transition:transform .15s}
.node.closed .chev svg{transform:rotate(-90deg)}
.node .nname{background:none;border:0;padding:2px 4px;border-radius:5px;font-weight:600;font-size:12.5px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;min-width:0;text-align:left;display:flex;align-items:center;gap:6px}
.node .nname:hover{background:var(--bg3)}
.node .nname svg{width:13px;height:13px;color:var(--mut);flex:none}
.node .gsum{margin-left:auto;font-size:11px;color:var(--mut);white-space:nowrap;font-variant-numeric:tabular-nums}
.node .more,.node .add{width:20px;height:20px}
.node .add{background:var(--bg);border:1px solid var(--line2);border-radius:5px;display:grid;place-items:center;flex:none;font-size:14px;line-height:1}
.node .add:hover{border-color:var(--accent);color:var(--accent)}
.node .more{background:none;border:0;border-radius:5px;display:grid;place-items:center;color:var(--mut);flex:none;font-size:15px;line-height:1}
.node .more:hover{background:var(--bg3);color:var(--fg)}
.node .tl{background:transparent}
.part.in-node .c-num{width:40px;padding-left:12px}
.blk.ovr{box-shadow:inset 0 3px 0 var(--over)}
.blk.ovr.m2,.blk.ovr.mc{color:var(--over-fg)}
.blk.ovr.m1{color:#fff}
.login{position:fixed;inset:0;z-index:90;background:var(--bg2);display:grid;place-items:center;padding:max(16px,env(safe-area-inset-top,0px)) max(16px,env(safe-area-inset-right,0px)) 16px max(16px,env(safe-area-inset-left,0px))}
.login form{background:var(--bg);border:1px solid var(--line);border-radius:14px;box-shadow:var(--shadow);width:360px;max-width:100%;padding:26px;display:flex;flex-direction:column;gap:14px}
.login h2{font-family:var(--display);margin:0;font-size:20px}
.login p{margin:0;color:var(--mut);line-height:1.5}
.login label{display:flex;flex-direction:column;gap:5px;font-size:11.5px;color:var(--mut)}
.login input{border:1px solid var(--line2);border-radius:8px;padding:9px 11px;background:var(--bg);font-size:14px;color:var(--fg)}
.login .err{color:var(--over-fg);font-size:12.5px;min-height:1em}
.login .brand2{display:flex;align-items:center;gap:10px}
.acc{display:grid;grid-template-columns:minmax(0,1fr) auto auto;gap:8px;align-items:center;padding:8px 10px;border:1px solid var(--line);border-radius:9px}
.acc .who{min-width:0;display:flex;flex-direction:column}
.acc .who b{font-weight:600;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.acc .who small{color:var(--mut);font-size:11px}
.acc select{border:1px solid var(--line2);border-radius:7px;padding:5px 6px;background:var(--bg);font-size:12px}
.acc .acts{display:flex;gap:4px;grid-column:1/-1;flex-wrap:wrap}
.acc .acts input{border:1px solid var(--line2);border-radius:7px;padding:5px 8px;background:var(--bg);font-size:12px;width:170px;max-width:100%}
.addacc{display:grid;grid-template-columns:minmax(0,1.4fr) minmax(0,1fr) auto auto;gap:8px;align-items:end}
.addacc label{display:flex;flex-direction:column;gap:4px;font-size:11px;color:var(--mut);min-width:0}
.addacc input,.addacc select{border:1px solid var(--line2);border-radius:7px;padding:7px 9px;background:var(--bg);font-size:13px;color:var(--fg);min-width:0;width:100%}
.note{background:var(--bg2);border-radius:9px;padding:10px 12px;font-size:12px;color:var(--mut);line-height:1.5}
.whoami{display:flex;align-items:center;gap:8px;margin-bottom:8px;color:var(--side-fg);font-size:12px}
.whoami span{flex:1;min-width:0;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
.whoami button{background:var(--side2);border:0;color:var(--side-fg);border-radius:6px;padding:3px 8px;font-size:11px}
@media (max-width:820px){.addacc{grid-template-columns:1fr 1fr}}

/* Order menu, archive, users */
.grp .more{background:none;border:0;width:22px;height:22px;border-radius:5px;display:grid;place-items:center;color:var(--mut);flex:none;font-size:16px;line-height:1;letter-spacing:1px}
.grp .more:hover{background:var(--bg3);color:var(--fg)}
.menu{display:flex;flex-direction:column;gap:2px}
.menu button{background:none;border:0;text-align:left;padding:8px 10px;border-radius:6px;font-size:12.5px;display:flex;align-items:center;gap:8px}
.menu button:hover{background:var(--bg2)}
.menu button.del{color:var(--over-fg)}
.menu button.del.armed{background:var(--over);color:#fff}
.sec-title .arch-t{font-size:11px;padding:0}
[hidden]{display:none!important}
.arch-t{background:none;border:0;color:var(--side-mut);font-size:11px;letter-spacing:.12em;text-transform:uppercase;padding:0;display:flex;align-items:center;gap:6px}
.arch-t:hover{color:var(--side-fg)}
.arch-nav{display:flex;align-items:center;gap:10px;background:none;border:0;border-radius:7px;padding:8px 10px;margin:4px 10px 0;text-align:left;color:var(--side-fg);width:calc(100% - 20px)}
.arch-nav:hover,.arch-nav[aria-expanded="true"]{background:var(--side2)}
.arch-nav svg{width:16px;height:16px;opacity:.8;flex:none}
.arch-nav span{flex:1}
.arch-nav .cnt{flex:none;background:var(--side2);color:var(--side-mut);border-radius:9px;padding:1px 7px;font-size:11px;font-variant-numeric:tabular-nums}
.arch-nav[aria-expanded="true"] .cnt{background:var(--side)}
.aitem{display:flex;flex-wrap:wrap;align-items:center;gap:6px;padding:8px 10px;border-radius:8px;background:rgba(255,255,255,.03);color:var(--side-fg);font-size:12px}
.aitem .an{flex:1 1 100%;min-width:0;display:flex;flex-direction:column}
.aitem .an b{font-weight:600;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.aitem .an small{color:var(--side-mut);font-size:10.5px}
.aitem button{flex:1 1 auto;font-size:10.5px;padding:4px 6px;white-space:nowrap}
.aempty{color:var(--side-mut);font-size:11.5px;padding:4px 10px 8px;line-height:1.45}
.aitem button{background:var(--side2);border:0;color:var(--side-fg);border-radius:6px;padding:3px 7px;font-size:11px}
.aitem button:hover{filter:brightness(1.25)}
.aitem button.del.armed{background:#c0392b;color:#fff}
.roles{display:grid;grid-template-columns:auto 1fr auto;gap:0;border:1px solid var(--line);border-radius:9px;overflow:hidden;font-size:12.5px}
.roles>div{padding:8px 10px;border-top:1px solid var(--line)}
.roles>div:nth-child(-n+3){border-top:0;background:var(--bg2);font-size:10.5px;color:var(--mut);text-transform:uppercase;letter-spacing:.06em}
.roles b{font-weight:600}
.lvl{font-size:11px;border:1px solid var(--line2);border-radius:9px;padding:1px 8px;white-space:nowrap;color:var(--mut)}
.mlist{display:flex;flex-direction:column;gap:6px}
.mrow{display:flex;align-items:center;gap:10px;padding:8px 10px;border:1px solid var(--line);border-radius:9px}
.mrow img{width:28px;height:28px;border-radius:50%;flex:none}
.mrow .who{flex:1;min-width:0;display:flex;flex-direction:column}
.mrow .who b{font-weight:600;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.mrow .who small{color:var(--mut);white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.mrow .seen{font-size:11px;color:var(--mut);white-space:nowrap;font-variant-numeric:tabular-nums}
.steps{margin:0;padding-left:20px;line-height:1.6;color:var(--fg)}
.me-role{display:inline-flex;align-items:center;gap:8px;background:var(--accent-soft);color:var(--accent);border-radius:8px;padding:6px 10px;font-weight:600;font-size:12.5px;align-self:flex-start}

/* Day popover */
.pop.dp{width:340px;padding:0;gap:0;overflow:hidden}
.dp-head{display:flex;align-items:flex-start;gap:10px;padding:14px 14px 10px}
.dp-head>div{flex:1;min-width:0;display:flex;flex-direction:column;gap:2px}
.dp-head b{font-family:var(--display);font-size:15px;font-weight:600}
.dp-head span{color:var(--mut);font-size:11.5px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.dp-x{background:none;border:0;width:26px;height:26px;border-radius:7px;color:var(--mut);font-size:18px;line-height:1;display:grid;place-items:center;flex:none}
.dp-x:hover{background:var(--bg3);color:var(--fg)}
.dp-stats{display:grid;grid-template-columns:repeat(3,1fr);gap:6px;padding:0 14px 12px}
.dp-stats>div{background:var(--bg2);border-radius:9px;padding:7px 9px;font-size:10.5px;color:var(--mut);display:flex;flex-direction:column;gap:1px;font-variant-numeric:tabular-nums}
.dp-stats b{color:var(--fg);font-size:15px;font-weight:600}
.dp-stats b small{font-size:10.5px;font-weight:500;color:var(--mut);margin-left:2px}
.dp-stats .rem{background:var(--accent-soft)}
.dp-stats .rem b{color:var(--accent)}
.dp-stats .rem.ok{background:var(--full-soft)}
.dp-stats .rem.ok b{color:var(--done-fg)}
.dp-stats .rem.bad{background:var(--over-soft)}
.dp-stats .rem.bad b{color:var(--over-fg)}
.dp-body{display:flex;flex-direction:column;gap:12px;padding:12px 14px;border-top:1px solid var(--line)}
.dp-l{display:block;font-size:10.5px;letter-spacing:.06em;text-transform:uppercase;color:var(--mut);margin-bottom:6px}
.dp-in{display:flex;align-items:center;gap:8px;flex-wrap:wrap}
.step{display:flex;align-items:center;border:1px solid var(--line2);border-radius:9px;overflow:hidden;background:var(--bg)}
.step button{background:var(--bg2);border:0;width:30px;height:36px;font-size:16px;color:var(--mut)}
.step button:hover{color:var(--fg);background:var(--bg3)}
.step input{width:64px;height:36px;border:0;border-inline:1px solid var(--line2);text-align:center;font-size:15px;font-weight:600;background:var(--bg);color:var(--fg);font-variant-numeric:tabular-nums;-moz-appearance:textfield}
.step input::-webkit-outer-spin-button,.step input::-webkit-inner-spin-button{-webkit-appearance:none;margin:0}
.dp-unit{color:var(--mut);font-size:12px}
.dp-chips{display:flex;gap:6px;flex-wrap:wrap;margin-top:8px}
.dp-chips .chip{display:inline-flex;align-items:baseline;gap:4px}
.dp-chips .chip b{font-weight:600}
.dp-chips .chip.acc{border-color:var(--accent);color:var(--accent);background:var(--accent-soft)}
.dp-fact{background:var(--full-soft);border-radius:10px;padding:10px 12px;display:flex;flex-direction:column;gap:8px}
.dp-fact .dp-l{margin:0;color:var(--done-fg)}
.dp-fact .row3{display:flex;align-items:center;gap:10px}
.dp-fact .step input{width:56px}
.dp-fact .prog{flex:1;min-width:0;display:flex;flex-direction:column;gap:4px;font-size:11px;color:var(--mut);font-variant-numeric:tabular-nums}
.dp-fact .bar{height:6px;border-radius:3px;background:color-mix(in srgb,var(--done-fg) 18%,transparent);overflow:hidden}
.dp-fact .bar i{display:block;height:100%;background:var(--m1);border-radius:3px}
.dp-note{font-size:11px;color:var(--mut);line-height:1.4;margin:0}
.dp-foot{display:flex;align-items:center;gap:8px;padding:10px 14px 14px}
.dp-foot .pri{padding:8px 16px}
.dp-foot .ico{background:none;border:1px solid var(--line2);border-radius:7px;width:34px;height:33px;display:grid;place-items:center;color:var(--over-fg)}
.dp-foot .ico:hover{background:var(--over-soft);border-color:var(--over)}
.dp-foot .ico svg{width:15px;height:15px}
.dp-link{margin-left:auto;background:none;border:0;color:var(--accent);font-size:12px;font-weight:500;display:inline-flex;align-items:center;gap:5px;padding:6px 4px;border-radius:6px}
.dp-link:hover{background:var(--accent-soft)}
.dp-link svg{width:14px;height:14px}

/* Machine colours */
.colors{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:8px}
.crow{display:flex;align-items:center;gap:10px;border:1px solid var(--line);border-radius:9px;padding:8px 10px;min-width:0}
.crow input[type=color]{width:34px;height:28px;border:1px solid var(--line2);border-radius:7px;padding:2px;background:var(--bg);cursor:pointer;flex:none}
.crow .cn{flex:1;min-width:0;display:flex;flex-direction:column;font-size:12.5px;color:var(--fg)}
.crow .cn small{color:var(--mut);font-size:10.5px}
.crow .pv{flex:none;min-width:34px;height:22px;border-radius:5px;display:grid;place-items:center;font-size:11px;font-weight:600;border:1px solid;padding:0 6px}
.lnk{background:none;border:0;color:var(--accent);font-size:11px;padding:2px 4px;border-radius:5px}
.lnk:hover{background:var(--accent-soft)}
@media (max-width:820px){.colors{grid-template-columns:1fr}}

/* Confirm dialog */
.cfm{position:fixed;inset:0;z-index:85;background:rgba(10,15,25,.5);display:grid;place-items:center;padding:16px max(16px,env(safe-area-inset-right,0px)) 16px max(16px,env(safe-area-inset-left,0px));animation:hovIn .12s ease-out}
.cfm .box{background:var(--bg);border:1px solid var(--line2);border-radius:12px;box-shadow:var(--shadow);width:400px;max-width:100%;padding:20px;display:flex;flex-direction:column;gap:12px}
.cfm h3{margin:0;font-family:var(--display);font-size:17px;font-weight:600}
.cfm p{margin:0;color:var(--mut);line-height:1.5}
.cfm .row2{display:flex;gap:8px;justify-content:flex-end;flex-wrap:wrap;margin-top:4px}

/* Popover & modal */
.pop{position:fixed;z-index:50;background:var(--bg);border:1px solid var(--line2);border-radius:10px;box-shadow:var(--shadow);width:330px;max-width:calc(100vw - 24px);padding:12px;display:flex;flex-direction:column;gap:10px}
.pop h3{margin:0;font-size:13px;font-weight:600;display:flex;gap:8px;align-items:baseline}
.pop h3 small{color:var(--mut);font-weight:400;font-size:11.5px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;min-width:0}
.pop .info{display:grid;grid-template-columns:repeat(3,1fr);gap:6px;font-size:11px;color:var(--mut);font-variant-numeric:tabular-nums}
.pop .info b{display:block;color:var(--fg);font-size:13px;font-weight:600}
.seg{display:flex;border:1px solid var(--line2);border-radius:8px;overflow:hidden}
.seg button{flex:1;border:0;background:var(--bg);padding:7px 0;font-weight:600;font-size:12px;border-left:1px solid var(--line2)}
.seg button:first-child{border-left:0}
.seg button.on.m1{background:var(--m1);color:var(--m1-fg)}
.seg button.on.m2{background:var(--m2);color:var(--m2-fg)}
.seg button.on.mc{background:var(--mc);color:var(--mc-fg)}
.seg button.on.ms{background:var(--ms);color:var(--ms-fg)}
.seg button small{display:block;font-weight:400;font-size:10px;opacity:.8;font-variant-numeric:tabular-nums}
.hrs-in{display:flex;gap:6px;align-items:center;flex-wrap:wrap}
.hrs-in input{width:72px;border:1px solid var(--line2);border-radius:7px;padding:6px 8px;background:var(--bg);font-variant-numeric:tabular-nums}
.chip{border:1px solid var(--line2);background:var(--bg2);border-radius:12px;padding:3px 9px;font-size:11.5px;font-variant-numeric:tabular-nums}
.chip:hover{border-color:var(--accent)}
.pop .acts{display:flex;gap:6px;flex-wrap:wrap}
.pop .hint{font-size:11px;color:var(--mut);margin:0;line-height:1.4}
.ovl{position:fixed;inset:0;z-index:60;background:rgba(10,15,25,.45);display:flex;align-items:flex-start;justify-content:center;overflow:auto;padding:max(24px,env(safe-area-inset-top,0px)) max(16px,env(safe-area-inset-right,0px)) 24px max(16px,env(safe-area-inset-left,0px))}
.modal{background:var(--bg);border-radius:12px;box-shadow:var(--shadow);width:560px;max-width:100%;padding:20px;display:flex;flex-direction:column;gap:14px;margin-top:4vh}
.modal h2{font-family:var(--display);font-size:18px;margin:0;font-weight:600}
.modal p{margin:0;color:var(--mut);line-height:1.5}
.fgrid{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:12px 10px;align-items:end}
.fgrid label{display:flex;flex-direction:column;justify-content:flex-end;gap:5px;font-size:11px;color:var(--mut);min-width:0}
.fgrid label>span{white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.fgrid .sep{grid-column:1/-1;height:1px;background:var(--line);margin:2px 0}
.fgrid label.w2{grid-column:span 2}
.fgrid label.w4{grid-column:1/-1}
.fgrid input,.fgrid select,.fgrid textarea{height:36px;border:1px solid var(--line2);border-radius:7px;padding:0 9px;background:var(--bg);font-size:13px;color:var(--fg);min-width:0;width:100%;font-family:inherit}
.calc{display:grid;grid-template-columns:repeat(4,1fr);gap:8px;background:var(--bg2);border-radius:9px;padding:10px 12px;font-variant-numeric:tabular-nums}
.calc div{font-size:10.5px;color:var(--mut);letter-spacing:.02em}
.calc b{display:block;font-size:15px;color:var(--fg);font-weight:600}
.calc .over b{color:var(--over-fg)}
.calc .full b{color:var(--done-fg)}
.mfoot{display:flex;gap:8px;flex-wrap:wrap;align-items:center}
.drop{border:1.5px dashed var(--line2);border-radius:10px;padding:16px;text-align:center;color:var(--mut)}
.drop.hot{border-color:var(--accent);background:var(--accent-soft)}
.log{font-size:12px;background:var(--bg2);border-radius:8px;padding:10px;white-space:pre-wrap;max-height:180px;overflow:auto;font-variant-numeric:tabular-nums}
.toast{position:fixed;left:50%;bottom:calc(20px + env(safe-area-inset-bottom,0px));transform:translateX(-50%);background:var(--fg);color:var(--bg);padding:8px 14px;border-radius:8px;font-size:12.5px;z-index:80;box-shadow:var(--shadow)}
.scrim{display:none}

@media (max-width:820px){
  .app{grid-template-columns:minmax(0,1fr)}
  .side{position:fixed;inset:0 auto 0 0;width:260px;z-index:40;transform:translateX(-100%);transition:transform .2s}
  .app.nav-open .side{transform:none}
  .app.nav-open .scrim{display:block;position:fixed;inset:0;z-index:39;background:rgba(10,15,25,.4)}
  .menu-btn{display:grid}
  .search{width:130px}
  .c-qty{display:none}
  .fgrid{grid-template-columns:repeat(2,minmax(0,1fr))}
  .fgrid label.w2{grid-column:span 2}
  .calc{grid-template-columns:repeat(2,1fr)}
}
.hov{position:absolute;top:4px;bottom:4px;border-radius:6px;background:color-mix(in srgb,var(--accent) 9%,transparent);box-shadow:inset 0 0 0 1px color-mix(in srgb,var(--accent) 22%,transparent);display:grid;place-items:center;color:var(--accent);pointer-events:none;z-index:1;animation:hovIn .18s ease-out}
.hov svg{width:13px;height:13px;animation:hovPlus .22s ease-out}
.dcell.hl b{color:var(--accent)}
.dcell.hl{box-shadow:inset 0 -2px 0 color-mix(in srgb,var(--accent) 45%,transparent)}
@keyframes hovIn{from{opacity:0}to{opacity:1}}
@keyframes hovPlus{from{opacity:0;transform:scale(.4) rotate(-90deg)}to{opacity:1;transform:none}}
@media (prefers-reduced-motion:reduce){*{transition:none!important;animation:none!important}}
</style>

<div class="app" id="app">
  <aside class="side" id="side">
    <div class="brand">
      <div class="logo"><svg viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2"><circle cx="12" cy="12" r="3"/><path d="M12 2v4M12 18v4M2 12h4M18 12h4M5 5l2.8 2.8M16.2 16.2 19 19M5 19l2.8-2.8M16.2 7.8 19 5"/></svg></div>
      <div><b>ТОКАРКА ЧПУ</b><small>Планування · УІС</small></div>
    </div>
    <nav class="nav">
      <button class="on" id="navPlan"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="4" width="18" height="17" rx="2"/><path d="M3 9h18M8 2v4M16 2v4"/></svg>Планування</button>
      <button id="navImport"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 3v12M7 10l5 5 5-5M4 21h16"/></svg>Імпорт і експорт</button>
      <button id="navUsers"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="9" cy="8" r="3.5"/><path d="M2.5 20c.8-3.6 3.4-5.5 6.5-5.5s5.7 1.9 6.5 5.5"/><path d="M16 4.5a3.5 3.5 0 0 1 0 7M18 14.8c1.9.7 3.1 2.4 3.5 5.2"/></svg>Користувачі</button>
    <button id="navSettings"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="3"/><path d="M19.4 15a1.7 1.7 0 0 0 .3 1.8l.1.1a2 2 0 1 1-2.8 2.8l-.1-.1a1.7 1.7 0 0 0-1.8-.3 1.7 1.7 0 0 0-1 1.5V21a2 2 0 0 1-4 0v-.1a1.7 1.7 0 0 0-1.1-1.5 1.7 1.7 0 0 0-1.8.3l-.1.1a2 2 0 1 1-2.8-2.8l.1-.1a1.7 1.7 0 0 0 .3-1.8 1.7 1.7 0 0 0-1.5-1H3a2 2 0 0 1 0-4h.1a1.7 1.7 0 0 0 1.5-1.1 1.7 1.7 0 0 0-.3-1.8l-.1-.1a2 2 0 1 1 2.8-2.8l.1.1a1.7 1.7 0 0 0 1.8.3H9a1.7 1.7 0 0 0 1-1.5V3a2 2 0 0 1 4 0v.1a1.7 1.7 0 0 0 1 1.5 1.7 1.7 0 0 0 1.8-.3l.1-.1a2 2 0 1 1 2.8 2.8l-.1.1a1.7 1.7 0 0 0-.3 1.8V9a1.7 1.7 0 0 0 1.5 1H21a2 2 0 0 1 0 4h-.1a1.7 1.7 0 0 0-1.5 1z"/></svg>Налаштування</button>
    </nav>
    <div class="sec-title"><span>Замовлення</span><button id="addOrder" title="Нове замовлення" aria-label="Нове замовлення">+</button></div>
    <div class="olist" id="olist"></div>
    <button class="arch-nav" id="archToggle" aria-expanded="false"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="4" width="18" height="4" rx="1"/><path d="M5 8v11a1 1 0 0 0 1 1h12a1 1 0 0 0 1-1V8M10 12h4"/></svg><span id="archLbl">Показати архів</span><span class="cnt" id="archCnt">0</span></button>
    <div class="olist" id="alist" hidden></div>
    <div class="side-foot" id="sideFoot">Клік по замовленню — показати або сховати його на дошці.</div>
  </aside>
  <div class="scrim" id="scrim"></div>
  <main class="main">
    <div class="top">
      <button class="menu-btn" id="menuBtn" aria-label="Меню"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M3 6h18M3 12h18M3 18h18"/></svg></button>
      <h1 id="title">Планування токарки ЧПУ</h1>
      <div class="status" id="status"><i></i><span>Завантаження…</span></div>
    </div>
    <div class="toolbar">
      <button class="btn" id="prev" aria-label="Попередні тижні">‹</button>
      <span class="range" id="rangeLbl"></span>
      <button class="btn" id="next" aria-label="Наступні тижні">›</button>
      <button class="btn" id="todayBtn">Сьогодні</button>
      <button class="btn" id="monthBtn">Поточний місяць</button>
      <span class="grow"></span>
      <input class="search" id="search" type="search" placeholder="Пошук: назва, креслення">
      <select class="sel" id="weeksSel" aria-label="Період">
        <option value="4">4 тижні</option><option value="8">8 тижнів</option><option value="13">13 тижнів</option><option value="26">26 тижнів</option>
      </select>
      <select class="sel" id="widthSel" aria-label="Ширина днів">
        <option value="narrow">Вузько</option><option value="norm">Нормально</option><option value="wide">Широко</option>
      </select>
    </div>
    <div class="legend">
      <span><i class="sw" style="background:var(--m1)"></i>С1 — станок 1</span>
      <span><i class="sw" style="background:var(--m2);border:1px solid var(--m2-edge)"></i>С2 — станок 2</span>
      <span><i class="sw" style="background:var(--mc);border:1px solid var(--mc-edge)"></i>СС — обидва (навпіл)</span>
      <span><i class="sw" style="background:var(--ms);border:1px solid var(--ms-edge)"></i>Сторожук — штуки</span>
      <span class="grow"></span>
      <span><i class="sw" style="background:var(--done)"></i>Виконано</span>
      <span><i class="sw" style="background:var(--full-soft);border:1px solid var(--m1)"></i>Розплановано 100%</span>
      <span><i class="sw" style="background:var(--over)"></i>Перевантаження</span>
      <span><i class="sw" style="background:var(--today);border-left:2px solid var(--today-line)"></i>Сьогодні</span>
    </div>
    <div class="banner" id="banner" hidden>
      <p>Демонстраційні дані. Імпортуйте вашу Google Таблицю (CSV), і приклад буде замінено.</p>
      <button class="btn" id="bannerImport">Імпорт</button>
      <button class="btn danger" id="bannerClear">Очистити приклад</button>
    </div>
    <div class="board" id="board"><div class="empty"><h2>Завантаження даних…</h2></div></div>
    <div class="foot"><span>Клік по дню — години і станок · перетягування блоку — перенести · правий край — тривалість · Esc — скасувати · клік по С1/С2 вгорі — потужність дня</span><span id="todayLbl"></span></div>
  </main>
</div>

<script>
// ===== helpers (shared with demo seed) =====
// DEMO-START
function pad(n){return String(n).padStart(2,'0')}
function iso(d){return d.getFullYear()+'-'+pad(d.getMonth()+1)+'-'+pad(d.getDate())}
function fromIso(s){const a=s.split('-').map(Number);return new Date(a[0],a[1]-1,a[2],12)}
function addDays(d,n){const x=new Date(d.getFullYear(),d.getMonth(),d.getDate(),12);x.setDate(x.getDate()+n);return x}
function mondayOf(d){const x=new Date(d.getFullYear(),d.getMonth(),d.getDate(),12);return addDays(x,-((x.getDay()+6)%7))}
function isWeekend(d){const w=d.getDay();return w===0||w===6}
function makeDemo(today){
  const mon=mondayOf(today);
  const orders=[
    {id:'demo-o1',name:'Депо 4',sort:1},
    {id:'demo-o2',name:'Депо 6',sort:2},
    {id:'demo-o3',name:'ПВ 144',sort:3}
  ];
  // [order, drawing, position, name, plan, fact, prev, setup, norm, exec, schedule: [dayOffsetFromMonday, machine, hours]]
  const rows=[
    ['demo-o1','УІС.301.12.004','1','Вал приводний',40,40,0,90,14,'UIS',[[-7,'С1',11.1]]],
    ['demo-o1','УІС.301.12.007','2','Втулка напрямна',120,35,0,60,6.5,'UIS',[[-3,'С2',8],[0,'С2',4]]],
    ['demo-o1','УІС.301.14.001','3','Фланець опорний',24,0,0,120,32,'UIS',[[2,'С1',11],[3,'С1',3.6]]],
    ['demo-o1','УІС.301.14.010','4','Палець шарнірний',300,0,60,45,3.2,'UIS',[[7,'СС',11]]],
    ['demo-o1','УІС.301.15.002','5','Гайка спеціальна М36',200,0,0,40,4,'Сторожук',[]],
    ['demo-o2','УІС.402.03.001','1','Шків ведений',16,0,0,150,48,'UIS',[[1,'С1',11],[2,'СС',4.7]]],
    ['demo-o2','УІС.402.03.006','2','Корпус підшипника',30,0,0,180,38,'UIS',[[8,'С1',11],[9,'С1',11]]],
    ['demo-o2','УІС.402.05.012','3','Вісь ролика',80,0,0,60,9,'UIS',[[4,'С2',9],[7,'С2',4.3]]],
    ['demo-o3','ПВ144.01.002','1','Штуцер прохідний',150,0,0,50,5.5,'UIS',[[10,'С2',11],[11,'С2',3]]],
    ['demo-o3','ПВ144.01.009','2','Кільце ущільнювальне',400,0,0,30,1.8,'UIS',[]],
    ['demo-o3','ПВ144.02.004','3','Ступиця',12,0,0,200,55,'UIS',[[14,'С1',11],[15,'С1',2]]]
  ];
  const parts=rows.map((r,i)=>{
    const sch={};
    r[10].forEach(s=>{sch[iso(addDays(mon,s[0]))]={m:s[1],h:s[2]};});
    return {id:'demo-p'+(i+1),orderId:r[0],sort:i+1,drawing:r[1],position:r[2],name:r[3],qtyPlan:r[4],qtyFact:r[5],qtyPrev:r[6],setupMin:r[7],normMin:r[8],executor:r[9],note:'',schedule:sch,demo:true};
  });
  orders.forEach(o=>o.demo=true);
  const nodes=[
    {id:'demo-n1',orderId:'demo-o1',name:'Конвеєр магістральний',sort:1,demo:true},
    {id:'demo-n2',orderId:'demo-o1',name:'Конвеєр вузький',sort:2,demo:true},
    {id:'demo-n3',orderId:'demo-o2',name:'Привідна станція',sort:1,demo:true},
    {id:'demo-n4',orderId:'demo-o3',name:'Рольганг гравітаційний',sort:1,demo:true}
  ];
  const nodeOf=['demo-n1','demo-n1','demo-n1','demo-n2','demo-n2','demo-n3','demo-n3','demo-n3','demo-n4','demo-n4','demo-n4'];
  parts.forEach((p,i)=>{p.nodeId=nodeOf[i]});
  return {orders,nodes,parts,settings:{shift:11,cap:{},demo:true,allowance:2}};
}
// DEMO-END

// ===== constants & calc (ported from the Google Sheets script) =====
const DOW=['НД','ПН','ВТ','СР','ЧТ','ПТ','СБ'];
const DOW_LONG=['Нд','Пн','Вт','Ср','Чт','Пт','Сб'];
const MONTHS=['Січень','Лютий','Березень','Квітень','Травень','Червень','Липень','Серпень','Вересень','Жовтень','Листопад','Грудень'];
const MONTHS_GEN=['січ.','лют.','бер.','квіт.','трав.','черв.','лип.','серп.','вер.','жовт.','лист.','груд.'];
const MCLS={'С1':'m1','С2':'m2','СС':'mc','СТ':'ms'};
const WIDTHS={narrow:30,norm:40,wide:54};
const LW_DESKTOP=380, LW_PHONE=230;

function num(v){if(typeof v==='number')return isNaN(v)?0:v;if(v===''||v==null)return 0;const n=parseFloat(String(v).replace(',','.').replace(/[^0-9.\-]/g,''));return isNaN(n)?0:n}
function ceil1(n){if(!n||n<=0)return 0;return Math.ceil(n*10-1e-9)/10}
function r2(n){return Math.round(n*100)/100}
function fmt(n){return String(Math.round(n*100)/100).replace('.',',')}
function esc(s){return String(s==null?'':s).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]))}
function isoWeek(d){const t=new Date(Date.UTC(d.getFullYear(),d.getMonth(),d.getDate()));const dn=(t.getUTCDay()+6)%7;t.setUTCDate(t.getUTCDate()-dn+3);const f=new Date(Date.UTC(t.getUTCFullYear(),0,4));return 1+Math.round(((t-f)/864e5-3+((f.getUTCDay()+6)%7))/7)}
function ddmm(d){return pad(d.getDate())+'.'+pad(d.getMonth()+1)}
function normMachine(m){const s=String(m||'').trim().toUpperCase().replace(/C/g,'С').replace(/T/g,'Т');if(s==='СТОРОЖУК')return 'СТ';return MCLS[s]?s:null}

function globalAllowance(){const v=S.settings&&S.settings.allowance;return v===''||v==null?2:num(v)}
function allowanceOf(p){return p.allowancePct===''||p.allowancePct==null?globalAllowance():num(p.allowancePct)}
function calcPart(p,shift){
  const plan=num(p.qtyPlan),factManual=num(p.qtyFact),prev=num(p.qtyPrev),setup=num(p.setupMin),norm=num(p.normMin);
  const hasPlan=plan>0;
  const toPlan=Math.max(0,plan-prev);
  let totalMin=0,totalH=0;
  const pct=allowanceOf(p);
  if(hasPlan&&toPlan>0){totalMin=r2((toPlan*norm+setup)*(1+pct/100));totalH=r2(totalMin/60)}
  let planned=0,stQty=0,factDays=0;
  for(const e of Object.values(p.schedule||{})){if(!e)continue;factDays+=num(e.f);if(normMachine(e.m)==='СТ')stQty+=num(e.q);else planned+=num(e.h)}
  planned=r2(planned);const fact=factManual+factDays;const factAll=fact;
  const T=ceil1(totalH),P=ceil1(planned);
  const diff=Math.round((T-P)*10)/10;
  const days=diff>0?ceil1(diff/(shift||11)):0;
  const done=hasPlan&&factAll>=plan;
  const ext=String(p.executor||'').toLowerCase().includes('сторожук');
  let state='normal';
  if(P>T)state='over';else if(hasPlan&&P===T)state='full';
  return {pct,plan,fact,factManual,factDays,stQty,factAll,prev,hasPlan,toPlan,totalMin,totalH,T,P,diff,days,done,ext,state};
}

// ===== blocks & drag (logic ported from UIS PLAN: moveBlock / shiftTask / resizeTask / changeBlock) =====
function diffDays(a,b){return Math.round((fromIso(a)-fromIso(b))/864e5)}
function onlyWeekendBetween(a,b){let x=addDays(fromIso(a),1);while(iso(x)<b){if(!isWeekend(x))return false;x=addDays(x,1)}return true}
// A block = run of days on the same machine; gaps of weekend days only do not break it.
function blocksOf(sch){
  const out=[];
  Object.keys(sch||{}).sort().forEach(d=>{const m=normMachine(sch[d].m)||'?';const last=out[out.length-1];
    if(last&&last.m===m&&onlyWeekendBetween(last.days[last.days.length-1],d))last.days.push(d);else out.push({m,days:[d]})});
  return out;
}
function nextWork(d,dir){while(isWeekend(d))d=addDays(d,dir);return d}
// Place a block's entries from newStart. Without weekend entries the block keeps its count of working days and skips Sat/Sun.
function placeBlock(items,newStart,dir){
  const hasWe=items.some(x=>isWeekend(fromIso(x.d)));
  if(hasWe){const off=diffDays(newStart,items[0].d);return items.map(x=>({d:iso(addDays(fromIso(x.d),off)),e:x.e}))}
  let cur=nextWork(fromIso(newStart),dir||1);
  return items.map((x,i)=>{if(i>0)cur=nextWork(addDays(cur,1),1);return {d:iso(cur),e:x.e}});
}
function dragSchedule(sch,day,delta,kind){
  sch=sch||{};const bl=blocksOf(sch);const bi=bl.findIndex(b=>b.days.includes(day));
  if(bi<0||!delta)return {sch,days:bi<0?[]:bl[bi].days};
  const placed=bl.map(b=>b.days.map(d=>({d,e:sch[d]})));
  const B=placed[bi];const last=B[B.length-1];
  if(kind==='move'){placed[bi]=placeBlock(B,iso(addDays(fromIso(B[0].d),delta)),delta<0?-1:1)}
  else{
    const newEnd=iso(addDays(fromIso(last.d),delta));
    if(delta<0){let keep=B.filter(x=>x.d<=newEnd);if(!keep.length)keep=[B[0]];placed[bi]=keep}
    else{const add=[];for(let x=addDays(fromIso(last.d),1);iso(x)<=newEnd;x=addDays(x,1))if(!isWeekend(x))add.push({d:iso(x),e:{...last.e}});placed[bi]=B.concat(add)}
  }
  const end=a=>a[a.length-1].d;
  // Never overlap the previous block of this part…
  if(bi>0&&placed[bi][0].d<=end(placed[bi-1]))placed[bi]=placeBlock(placed[bi],iso(addDays(fromIso(end(placed[bi-1])),1)),1);
  // …and push the following blocks forward when they collide.
  for(let i=bi+1;i<placed.length;i++){if(placed[i][0].d>end(placed[i-1]))break;placed[i]=placeBlock(placed[i],iso(addDays(fromIso(end(placed[i-1])),1)),1)}
  const out={};placed.forEach(a=>a.forEach(x=>{out[x.d]=x.e}));
  return {sch:out,days:placed[bi].map(x=>x.d)};
}

// ===== state =====
const TODAY=new Date();const TODAY_ISO=iso(TODAY);
const S={orders:{},nodes:{},accounts:{},pWrite:true,pAdmin:false,isOwner:false,appRole:null,me:null,needLogin:false,authReady:false,parts:{},settings:{shift:11,cap:{}},mode:'loading',canWrite:true,isAdmin:false,members:{},uid:null,user:null,archOpen:false,loaded:false,
  start:addDays(mondayOf(TODAY),-7),weeks:13,width:'norm',q:'',hidden:new Set(),collapsed:new Set(),err:null};
function lsGet(k,d){try{const v=localStorage.getItem('tokarka:'+k);return v==null?d:JSON.parse(v)}catch(e){return d}}
function lsSet(k,v){try{localStorage.setItem('tokarka:'+k,JSON.stringify(v))}catch(e){}}
S.weeks=lsGet('weeks',13);S.width=lsGet('width','norm');
S.hidden=new Set(lsGet('hidden',[]));S.collapsed=new Set(lsGet('collapsed',[]));

const $=id=>document.getElementById(id);
function shift(){return num(S.settings.shift)||11}
function ordersSorted(){return Object.values(S.orders).sort((a,b)=>(a.sort||0)-(b.sort||0)||String(a.name).localeCompare(b.name))}
function nodesOf(oid){return Object.values(S.nodes).filter(n=>n.orderId===oid).sort((a,b)=>(a.sort||0)-(b.sort||0)||String(a.name).localeCompare(b.name))}
function partsOf(oid){return Object.values(S.parts).filter(p=>p.orderId===oid).sort((a,b)=>(a.sort||0)-(b.sort||0))}
function orphanParts(){return Object.values(S.parts).filter(p=>!S.orders[p.orderId])}
function capOf(dIso,m){
  const c=S.settings.cap&&S.settings.cap[dIso];
  const k=m==='С1'?'s1':'s2';
  if(c&&c[k]!=null&&c[k]!=='')return num(c[k]);
  return isWeekend(fromIso(dIso))?0:shift();
}
function loadMap(excludePartId,excludeDay){
  const L={};
  for(const p of Object.values(S.parts)){
    const o=S.orders[p.orderId];if(o&&o.archived)continue;
    for(const [d,e] of Object.entries(p.schedule||{})){
      if(p.id===excludePartId&&d===excludeDay)continue;
      const m=normMachine(e.m);if(!m||m==='СТ')continue;
      const h=num(e.h);const o=L[d]||(L[d]={s1:0,s2:0});
      if(m==='С1')o.s1+=h;else if(m==='С2')o.s2+=h;else{o.s1+=h/2;o.s2+=h/2}
    }
  }
  return L;
}

// ===== own server (self-hosted mode) =====
async function api(method,url,body){
  const r=await fetch(url,{method,credentials:'same-origin',cache:'no-store',headers:{'Content-Type':'application/json','X-Tokarka':'1'},body:body!==undefined?JSON.stringify(body):undefined});
  let j=null;try{j=await r.json()}catch(e){}
  if(!r.ok){const err=new Error((j&&j.error)||('HTTP '+r.status));err.status=r.status;err.body=j;throw err}
  return j;
}
let ES=null;
async function startServer(){
  S.mode='server';
  let me;
  try{me=await api('GET','api/me')}
  catch(e){
    if(e.status===401){S.me=null;S.appRole=null;S.needLogin=true;S.setup=!!(e.body&&e.body.setup);S.authReady=true;S.loaded=true;render();return}
    if(e.status===404||e.status===405){startLocal();return}   // звичайний хостинг без сервера → локальна копія
    S.err='Сервер недоступний';S.authReady=true;setStatus();render();setTimeout(startServer,5000);return;
  }
  S.me=me.user;S.appRole=me.user.role;S.needLogin=false;S.setup=false;S.authReady=true;
  await loadServerData();
  if(me.live==='poll')startPolling(me.pollMs);else openEvents();
  if(S.appRole==='admin')loadUsers();
}
async function loadServerData(){
  try{
    applyFull(await api('GET','api/data'));S.loaded=true;S.err=null;
  }catch(e){if(e.status===401){S.needLogin=true}else S.err='Не вдалося завантажити дані'}
  render();
}
function applyFull(d){
  const withIds=o=>{const r={};Object.entries(o||{}).forEach(([id,v])=>{r[id]={...v,id}});return r};
  S.orders=withIds(d.docs.orders);S.nodes=withIds(d.docs.nodes);S.parts=withIds(d.docs.parts);
  S.settings=Object.assign({shift:11,cap:{}},(d.docs.settings||{}).main||{});
  S.rev=d.rev;S.epoch=d.epoch;
}
function applyChange(c){
  const path=c.coll+'/'+c.id;const qq=queues.get(path);
  if(qq&&(qq.running||qq.next!==undefined))return false;          // свою незбережену зміну не перетираємо
  if(c.coll==='settings'){if(c.id==='main')S.settings=Object.assign({shift:11,cap:{}},c.data||{})}
  else if(S[c.coll]){if(c.data===null)delete S[c.coll][c.id];else S[c.coll][c.id]={...c.data,id:c.id}}
  return true;
}
let pollT=null,pollBusy=false,pollVis=false;
function startPolling(ms){
  clearInterval(pollT);
  const tick=async()=>{
    if(pollBusy||document.hidden||S.needLogin||S.mode!=='server')return;
    pollBusy=true;
    try{
      const d=await api('GET','api/data?since='+(S.rev||0)+'&epoch='+encodeURIComponent(S.epoch||''));
      if(S.err==='Немає зв’язку з сервером'){S.err=null;setStatus()}
      if(d.docs){applyFull(d);render()}
      else{let ch=false;d.changes.forEach(c=>{if(applyChange(c))ch=true});S.rev=d.rev;if(ch)scheduleRender(()=>render())}
    }catch(e){if(e.status===401){S.needLogin=true;S.me=null;S.appRole=null;render()}else{S.err='Немає зв’язку з сервером';setStatus()}}
    finally{pollBusy=false}
  };
  pollT=setInterval(tick,Math.max(1500,ms||3000));
  if(!pollVis){pollVis=true;document.addEventListener('visibilitychange',()=>{if(!document.hidden&&pollT)tick()})}
}
function openEvents(){
  if(ES)ES.close();
  ES=new EventSource('api/events');
  ES.addEventListener('hello',e=>{const d=JSON.parse(e.data);if(S.err==='Немає зв’язку з сервером'){S.err=null;setStatus()}if(S.rev!=null&&d.rev!==S.rev)loadServerData()});
  ES.addEventListener('change',e=>{
    const c=JSON.parse(e.data);S.rev=c.rev;
    if(applyChange(c))scheduleRender(()=>render());
  });
  ES.addEventListener('reload',()=>loadServerData());
  ES.onerror=()=>{if(ES.readyState===2){setTimeout(openEvents,3000)}S.err='Немає зв’язку з сервером';setStatus()};
}
async function loadUsers(){
  try{const d=await api('GET','api/users');const o={};d.users.forEach(u=>{o[u.id]=u});S.accounts=o}catch(e){}
  if(usersOpen)fillUsers();
}
function downloadText(name,text,type){
  const a=document.createElement('a');a.href=URL.createObjectURL(new Blob([text],{type:type||'text/plain;charset=utf-8'}));a.download=name;
  document.body.appendChild(a);a.click();setTimeout(()=>{URL.revokeObjectURL(a.href);a.remove()},1000);
}

// ===== permissions =====
function perms(){
  if(S.mode==='local'){S.canWrite=true;S.isAdmin=true;return}
  if(S.appRole){S.canWrite=S.pWrite&&S.appRole!=='reader';S.isAdmin=S.pWrite&&S.appRole==='admin'}
  else{S.canWrite=S.pWrite&&!S.needLogin;S.isAdmin=S.pAdmin&&!S.needLogin}
}

// ===== persistence =====
let DB=null;const queues=new Map();let pendingCount=0;
function setStatus(){
  const el=$('status');let cls='',txt='';
  if(S.mode==='loading'){cls='busy';txt='Завантаження…'}
  else if(S.err){cls='err';txt=S.err}
  else if(S.mode==='local'){cls='ro';txt='Локальна копія (лише цей браузер)'}
  else if(!S.canWrite){cls='ro';txt='Лише перегляд'}
  else if(pendingCount>0){cls='busy';txt='Зберігаю…'}
  else {txt='Збережено'}
  el.className='status '+cls;el.querySelector('span').textContent=txt;
}
function writeDoc(path,data){ // data=null → delete
  if(S.mode==='local'){saveLocal();return}
  if(!DB&&S.mode!=='server')return;
  let q=queues.get(path);if(!q){q={running:false,next:undefined};queues.set(path,q)}
  q.next=data;
  if(q.running)return;
  q.running=true;pendingCount++;setStatus();
  (async()=>{
    while(q.next!==undefined){
      const job=q.next;q.next=undefined;
      try{
        if(S.mode==='server'){const [c,id]=path.split('/');await api(job===null?'DELETE':'PUT','api/docs/'+c+'/'+encodeURIComponent(id),job===null?undefined:job)}
        else if(job===null)await DB.doc(path).delete();else await DB.doc(path).set(job);
        S.err=null;
      }
      catch(e){
        if(S.mode==='server'){
          if(e.status===401){S.needLogin=true;S.me=null;S.appRole=null;render()}
          else if(e.status===403){toast(e.message||'Недостатньо прав');loadServerData()}
          else if(!e.status||e.status>=500){await new Promise(r=>setTimeout(r,1500+Math.random()*1000));if(q.next===undefined)q.next=job;S.err='Немає зв’язку з сервером'}
          else{S.err='Помилка збереження';toast(e.message)}
          continue;
        }
        if(e&&e.code==='invalid_argument'&&!S.wroteOnce){S.pWrite=false;perms();render();toast('Немає прав на зміну даних — режим перегляду')}
        else if(e&&e.code==='quota_exceeded'){S.err='Сховище заповнене';toast('Сховище заповнене: видаліть старі замовлення')}
        else if(e&&e.code==='unavailable'){await new Promise(r=>setTimeout(r,800+Math.random()*800));if(q.next===undefined)q.next=job}
        else {S.err='Помилка збереження';console.error(e)}
      }
      S.wroteOnce=S.wroteOnce||!S.err;
    }
    q.running=false;pendingCount--;setStatus();
  })();
}
function clean(o){const c={...o};delete c.id;return c}
function putOrder(o){S.orders[o.id]=o;writeDoc('orders/'+o.id,clean(o))}
function putPart(p){S.parts[p.id]=p;writeDoc('parts/'+p.id,clean(p))}
function delOrder(id){delete S.orders[id];writeDoc('orders/'+id,null)}
function delPart(id){delete S.parts[id];writeDoc('parts/'+id,null)}
function putNode(n){S.nodes[n.id]=n;writeDoc('nodes/'+n.id,clean(n))}
function delNode(id){delete S.nodes[id];writeDoc('nodes/'+id,null)}
function putAccount(a){S.accounts[a.id]=a;writeDoc('accounts/'+a.id,clean(a))}
function delAccount(id){delete S.accounts[id];writeDoc('accounts/'+id,null)}
function putSettings(){writeDoc('settings/main',{...S.settings})}
function newId(p){return p+Date.now().toString(36)+Math.random().toString(36).slice(2,7)}
function saveLocal(){lsSet('data',{orders:S.orders,nodes:S.nodes,parts:S.parts,settings:S.settings})}

function startLocal(){
  S.mode='local';
  const d=lsGet('data',null);
  if(d&&d.orders){S.orders=d.orders;S.nodes=d.nodes||{};S.parts=d.parts||{};S.settings=Object.assign({shift:11,cap:{}},d.settings)}
  else {const dm=makeDemo(TODAY);dm.orders.forEach(o=>S.orders[o.id]=o);dm.nodes.forEach(n=>S.nodes[n.id]=n);dm.parts.forEach(p=>S.parts[p.id]=p);S.settings=dm.settings}
  S.authReady=true;perms();
  S.loaded=true;setStatus();render();
}
function startDb(db,user){
  DB=db;S.mode='db';S.user=user;
  let got={o:false,p:false,s:false,n:false};
  const timer=setTimeout(()=>{if(!S.loaded){S.err='Немає зв’язку з базою';setStatus()}},10000);
  const ready=()=>{if(got.o&&got.p&&got.s&&got.n&&!S.loaded){S.loaded=true;clearTimeout(timer);S.err=null;setStatus()}render()};
  const fail=e=>{clearTimeout(timer);S.err=e&&e.code==='revoked'?'Доступ закрито':'Помилка з’єднання';setStatus()};
  const coll=(name,key,flag)=>db.collection(name).onSnapshot(snap=>{const o={};snap.docs.forEach(d=>{o[d.id]={...d.data(),id:d.id}});S[key]=o;got[flag]=true;scheduleRender(ready)},fail);
  coll('orders','orders','o');coll('parts','parts','p');coll('nodes','nodes','n');
  db.doc('settings/main').onSnapshot(snap=>{S.settings=Object.assign({shift:11,cap:{}},snap.exists?snap.data():{});got.s=true;scheduleRender(ready)},fail);
  let accGot=false,ownGot=false;
  const auth=()=>{if(!accGot||!ownGot)return;S.authReady=true;checkSession();perms();render()};
  db.collection('accounts').onSnapshot(snap=>{const o={};snap.docs.forEach(d=>{o[d.id]={...d.data(),id:d.id}});S.accounts=o;accGot=true;auth();if(usersOpen)fillUsers()},()=>{accGot=true;auth()});
  if(user){
    Promise.all([user.isOwner().catch(()=>false),user.canEdit().catch(()=>false),user.can?user.can('data.write').catch(()=>null):null]).then(([own,edit,w])=>{
      S.isOwner=!!own;S.pAdmin=!!edit;if(w===false)S.pWrite=false;ownGot=true;auth()});
  }else{ownGot=true;auth()}
}
let rq=0;function scheduleRender(fn){if(rq)return;rq=requestAnimationFrame(()=>{rq=0;fn()})}

// ===== rendering =====
function dayList(){const n=S.weeks*7;const a=[];for(let i=0;i<n;i++)a.push(addDays(S.start,i));return a}
function LW(){return window.innerWidth<=820?LW_PHONE:LW_DESKTOP}
function activeOrders(){return ordersSorted().filter(o=>!o.archived)}
function archivedOrders(){return ordersSorted().filter(o=>o.archived)}
function visibleOrders(){return activeOrders().filter(o=>!S.hidden.has(o.id))}
function matchQ(p){if(!S.q)return true;const q=S.q.toLowerCase();return [p.name,p.drawing,p.position,p.note].some(v=>String(v||'').toLowerCase().includes(q))}

function render(){
  perms();renderLogin();applyColors();
  const real=S.parts;let dragDays=null;
  if(S.drag&&S.parts[S.drag.pid]){const p=S.parts[S.drag.pid];const r=dragSchedule(p.schedule,S.drag.day,S.drag.delta,S.drag.kind);dragDays=new Set(r.days);if(S.drag.delta)S.parts={...real,[p.id]:{...p,schedule:r.sch}}}
  try{renderInner(dragDays)}finally{S.parts=real}
}
function renderInner(dragDays){
  setStatus();renderSide();
  const days=dayList();const DW=WIDTHS[S.width]||40;const lw=LW();const N=days.length;const W=N*DW;
  const first=days[0],last=days[N-1];
  $('rangeLbl').textContent=first.getDate()+' '+MONTHS_GEN[first.getMonth()]+' '+first.getFullYear()+' — '+last.getDate()+' '+MONTHS_GEN[last.getMonth()]+' '+last.getFullYear();
  $('todayLbl').textContent='Сьогодні: '+DOW_LONG[TODAY.getDay()]+', '+TODAY.getDate()+' '+MONTHS_GEN[TODAY.getMonth()]+' '+TODAY.getFullYear();
  $('weeksSel').value=String(S.weeks);$('widthSel').value=S.width;
  const vis=visibleOrders();
  const nAct=activeOrders().length;$('title').textContent=S.loaded?('Вибрано замовлень: '+vis.length+(nAct!==vis.length?' з '+nAct:'')):'Планування токарки ЧПУ';
  $('banner').hidden=!(S.loaded&&S.settings.demo&&Object.values(S.parts).some(p=>p.demo));
  $('bannerClear').hidden=!S.isAdmin;$('bannerImport').hidden=!S.isAdmin;
  const board=$('board');
  if(!S.loaded||!S.authReady){board.innerHTML='<div class="empty"><h2>Завантаження даних…</h2><p>Підключаюся до спільної бази планування.</p></div>';return}
  if(S.needLogin){board.innerHTML='';return}
  if(!Object.keys(S.orders).length&&!Object.keys(S.parts).length){
    board.innerHTML='<div class="empty"><h2>Ще немає жодного замовлення</h2><p>Імпортуйте аркуш «Планування токарки ЧПУ УІС» з Google Таблиць (Файл → Завантажити → CSV) або створіть перше замовлення вручну.</p>'+(S.canWrite?'<div class="acts">'+(S.isAdmin?'<button class="btn pri" data-act="import">Імпорт з Google Таблиць</button>':'')+'<button class="btn" data-act="new-order">Нове замовлення</button>'+(S.isAdmin?'<button class="btn" data-act="demo">Показати приклад</button>':'')+'</div>':'')+'</div>';
    return;
  }
  const idx={};days.forEach((d,i)=>idx[iso(d)]=i);
  const load=loadMap();
  const h=[];
  // header
  h.push('<div class="canvas" style="width:'+(lw+W)+'px">');
  h.push('<div class="hd"><div class="corner" style="width:'+lw+'px"><div class="ttl"><span style="width:28px"></span><span style="flex:1">Виріб</span>'+(lw>300?'<span style="width:62px;text-align:center">план / факт</span>':'')+'<span class="t-plan">розплановано</span></div>');
  // load totals in range
  h.push('<div class="ldl"><span class="sw" style="background:var(--m1)"></span><b>С1</b> Станок 1</div>');
  h.push('<div class="ldl"><span class="sw" style="background:var(--m2);border:1px solid var(--m2-edge)"></span><b>С2</b> Станок 2</div></div>');
  h.push('<div class="tlh" style="width:'+W+'px">');
  // months
  h.push('<div class="hrow" style="height:22px">');
  let ms=0,mcount=0;
  for(let i=1;i<=N;i++){
    if(i===N||days[i].getMonth()!==days[ms].getMonth()){
      const d=days[ms];const w=(i-ms)*DW;
      h.push('<div class="mcell'+(mcount%2?' odd':'')+'" style="left:'+(ms*DW)+'px;width:'+w+'px">'+(w>60?MONTHS[d.getMonth()]+' '+d.getFullYear():'')+'</div>');
      ms=i;mcount++;
    }
  }
  h.push('</div><div class="hrow" style="height:18px">');
  for(let i=0;i<N;i+=7){h.push('<div class="wcell" style="left:'+(i*DW)+'px;width:'+(7*DW)+'px">тиждень '+isoWeek(days[i])+'</div>')}
  h.push('</div><div class="hrow" style="height:34px">');
  days.forEach((d,i)=>{const k=iso(d);const cls=(isWeekend(d)?' we':'')+(k===TODAY_ISO?' td':'');
    h.push('<div class="dcell'+cls+'" data-day="'+k+'" style="left:'+(i*DW)+'px;width:'+DW+'px"><small>'+DOW[d.getDay()]+'</small><b>'+d.getDate()+'</b></div>')});
  h.push('</div>');
  ['С1','С2'].forEach((m,mi)=>{
    h.push('<div class="hrow" style="height:26px">');
    days.forEach((d,i)=>{const k=iso(d);const l=load[k]||{s1:0,s2:0};const sum=ceil1(mi?l.s2:l.s1);const cap=capOf(k,m);
      let cls='lcell'+(mi?' l2':'')+(isWeekend(d)?' we':'')+(k===TODAY_ISO?' td':'');
      if(sum>cap)cls+=' over';else if(sum>0&&sum===cap)cls+=' full';else if(sum>0)cls+=' ok';
      const show=(sum>0||cap>0);
      const txt=show?(DW>=40?fmt(sum)+'/'+fmt(cap):fmt(sum)):'';
      const pct=cap>0?Math.min(100,sum/cap*100):(sum>0?100:0);
      h.push('<div class="'+cls+'" data-load="'+m+'" data-day="'+k+'" title="'+m+' · '+ddmm(d)+': '+fmt(sum)+' з '+fmt(cap)+' год" style="left:'+(i*DW)+'px;width:'+DW+'px">'+txt+(show?'<i><u style="width:'+pct+'%"></u></i>':'')+'</div>')});
    h.push('</div>');
  });
  h.push('</div></div>');
  // body
  h.push('<div class="body">');
  h.push('<div class="stripes" style="left:'+lw+'px;width:'+W+'px">');
  days.forEach((d,i)=>{const k=iso(d);if(k===TODAY_ISO)h.push('<div class="td" style="left:'+(i*DW)+'px;width:'+DW+'px"></div>');else if(isWeekend(d))h.push('<div class="we" style="left:'+(i*DW)+'px;width:'+DW+'px"></div>')});
  h.push('</div>');
  const grid='background-image:linear-gradient(to right,var(--line) 1px,transparent 1px);background-size:'+DW+'px 100%';
  const groups=vis.map(o=>({o,parts:partsOf(o.id)}));
  const orph=orphanParts();if(orph.length)groups.push({o:{id:'__none',name:'Без замовлення'},parts:orph});
  const sh=shift();
  groups.forEach(g=>{
    const ps=g.parts.filter(matchQ);
    if(S.q&&!ps.length)return;
    const closed=S.collapsed.has(g.o.id)&&!S.q;
    let rem=0,tot=0;g.parts.forEach(p=>{const c=calcPart(p,sh);if(!c.ext){rem+=Math.max(0,c.diff);tot+=c.T}});
    h.push('<div class="row grp'+(closed?' closed':'')+'" style="height:30px"><div class="lc" style="width:'+lw+'px"><button class="chev" data-act="toggle" data-oid="'+esc(g.o.id)+'" aria-label="Згорнути"><svg viewBox="0 0 12 12" fill="none" stroke="currentColor" stroke-width="2"><path d="M2 4l4 4 4-4"/></svg></button><button class="gname" data-act="edit-order" data-oid="'+esc(g.o.id)+'">'+esc(g.o.name)+'</button><span class="badge">'+g.parts.length+'</span><span class="gsum" title="Нерозплановано / всього годин">'+(rem>0?'ще '+fmt(ceil1(rem))+' з '+fmt(ceil1(tot))+' год':(tot>0?'усе розплановано':''))+'</span>'+(S.canWrite&&g.o.id!=='__none'?'<button class="more" data-act="order-menu" data-oid="'+esc(g.o.id)+'" title="Архів або видалення" aria-label="Дії із замовленням">⋯</button>':'')+(S.canWrite&&g.o.id!=='__none'?'<button class="add" data-act="add-node" data-oid="'+esc(g.o.id)+'" title="Додати вузол" aria-label="Додати вузол">+</button>':'')+'</div><div class="tl" style="width:'+W+'px"></div></div>');
    if(closed)return;
    const partRow=(p,pi,inNode)=>{
      const c=calcPart(p,sh);
      h.push('<div class="row part'+(c.done?' done':'')+(inNode?' in-node':'')+(S.canWrite?'':' ro')+'" style="height:38px"><div class="lc" style="width:'+lw+'px">');
      h.push('<span class="c-num">'+pad(pi+1)+'</span>');
      const sub=[p.drawing,p.position?'поз. '+p.position:''].filter(Boolean).join(' · ');
      h.push('<button class="c-name" data-act="edit-part" data-pid="'+esc(p.id)+'" title="'+esc(p.name+(p.note?' — '+p.note:''))+'"><span class="t">'+esc(p.name||'Без назви')+'</span><span class="s">'+esc(sub||'—')+'</span></button>');
      if(lw>300)h.push('<span class="c-qty">'+(c.done?'<span class="pill">'+fmt(c.plan)+'/'+fmt(c.factAll)+'</span>':(c.hasPlan?fmt(c.plan):'—')+'/'+fmt(c.factAll))+(c.prev>0?'<small>раніше '+fmt(c.prev)+'</small>':'')+'</span>');
      if(c.ext){const q=c.stQty,st=c.hasPlan&&q>c.plan?' over':(c.hasPlan&&q===c.plan?' full':'');
        const bt=!c.hasPlan?'Сторожук':(q>c.plan?'перевант. '+fmt(q-c.plan)+' шт':(q===c.plan?'розплановано':'ще '+fmt(c.plan-q)+' шт'));
        h.push('<span class="c-hrs st'+st+'" title="Сторожук: потрібно '+fmt(c.plan)+' шт, розплановано '+fmt(q)+' шт"><span class="a"><b>'+(c.hasPlan?fmt(c.plan):'—')+'</b> / '+fmt(q)+'<span class="u">шт</span></span><span class="b">'+bt+'</span></span>')}
      else if(!c.hasPlan&&c.P===0&&!c.stQty){h.push('<span class="c-hrs"><span class="a">—</span></span>')}
      else{
        const st=c.state==='over'?' over':(c.state==='full'?' full':'');
        const b=c.state==='over'?'перевант. '+fmt(-c.diff):(c.diff>0?'ще '+fmt(c.diff)+' · '+fmt(c.days)+' дн':'розплановано');
        h.push('<span class="c-hrs'+st+'" title="Загальний час '+fmt(c.totalMin)+' хв (+'+fmt(c.pct)+'%)"><span class="a"><b>'+fmt(c.T)+'</b> / '+fmt(c.P)+'</span><span class="b">'+b+'</span></span>');
      }
      h.push('</div><div class="tl" data-pid="'+esc(p.id)+'" style="width:'+W+'px;'+grid+'">');
      const sch=p.schedule||{};
      const ends=new Set(blocksOf(sch).map(b=>b.days[b.days.length-1]));
      const dragging=dragDays&&S.drag.pid===p.id;
      for(const [k,e] of Object.entries(sch)){
        const i=idx[k];if(i==null)continue;
        const m=normMachine(e.m);
        const prevK=iso(addDays(fromIso(k),-1)),nextK=iso(addDays(fromIso(k),1));
        const jl=sch[prevK]&&normMachine(sch[prevK].m)===m&&idx[prevK]!=null;
        const jr=sch[nextK]&&normMachine(sch[nextK].m)===m&&idx[nextK]!=null;
        const left=i*DW+(jl?0:2),width=DW-(jl?0:2)-(jr?0:2);
        const ld=load[k];const ov=ld&&((m==='С1'&&ceil1(ld.s1)>capOf(k,'С1'))||(m==='С2'&&ceil1(ld.s2)>capOf(k,'С2'))||(m==='СС'&&(ceil1(ld.s1)>capOf(k,'С1')||ceil1(ld.s2)>capOf(k,'С2'))));
        const fx=num(e.f);
        const cls='blk '+(m?MCLS[m]:'bad')+(ov?' ovr':'')+(fx>0?' fact':'')+(jl?' jl':'')+(jr?' jr':'')+(k<TODAY_ISO&&!dragging?' past':'')+(dragging&&dragDays.has(k)?' drag':'');
        h.push('<div class="'+cls+'" data-pid="'+esc(p.id)+'" data-day="'+k+'" style="left:'+left+'px;width:'+width+'px" title="'+esc((m==='СТ'?'Сторожук · '+fmt(num(e.q))+' шт':(m||'?')+' · '+fmt(num(e.h))+' год')+' · '+ddmm(fromIso(k))+(fx>0?' · виготовлено '+fmt(fx)+' шт':'')+(ov?' · Перевантаження станка':'')+'\nКлік — редагувати. Перетягування — перенести блок.')+'">'+(DW>=38&&m==='СС'?'<small style="font-weight:500;opacity:.75;margin-right:2px">СС</small>':'')+(fx>0?'<span>':'')+(m==='СТ'?fmt(num(e.q))+(DW>=40?'<span class="u">шт</span>':''):fmt(num(e.h)))+(fx>0?'</span><span class="fx">'+fmt(fx)+'</span>':'')+(S.canWrite&&ends.has(k)?'<span class="rh" title="Потягніть, щоб змінити тривалість"></span>':'')+'</div>');
      }
      h.push('</div></div>');
        };
    const loose=ps.filter(p=>!p.nodeId||!S.nodes[p.nodeId]);
    loose.forEach((p,i)=>partRow(p,i,false));
    nodesOf(g.o.id).forEach(n=>{
      const nps=ps.filter(p=>p.nodeId===n.id);
      if(S.q&&!nps.length)return;
      const nAll=g.parts.filter(p=>p.nodeId===n.id);
      const nClosed=S.collapsed.has(n.id)&&!S.q;
      let nrem=0;nAll.forEach(p=>{const c=calcPart(p,sh);if(!c.ext)nrem+=Math.max(0,c.diff)});
      h.push('<div class="row node'+(nClosed?' closed':'')+'" style="height:30px"><div class="lc" style="width:'+lw+'px"><button class="chev" data-act="toggle" data-oid="'+esc(n.id)+'" aria-label="Згорнути вузол"><svg viewBox="0 0 12 12" fill="none" stroke="currentColor" stroke-width="2"><path d="M2 4l4 4 4-4"/></svg></button><button class="nname" data-act="edit-node" data-nid="'+esc(n.id)+'" title="Вузол: '+esc(n.name)+'"><svg viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.5"><rect x="2" y="2" width="5" height="5" rx="1"/><rect x="9" y="9" width="5" height="5" rx="1"/><path d="M4.5 7v4.5H9"/></svg>'+esc(n.name)+'</button><span class="badge">'+nAll.length+'</span><span class="gsum">'+(nrem>0?'ще '+fmt(ceil1(nrem))+' год':'')+'</span>'+(S.canWrite?'<button class="more" data-act="node-menu" data-nid="'+esc(n.id)+'" aria-label="Дії з вузлом" title="Дії з вузлом">⋯</button><button class="add" data-act="add-part" data-oid="'+esc(g.o.id)+'" data-nid="'+esc(n.id)+'" title="Додати деталь у вузол" aria-label="Додати деталь у вузол">+</button>':'')+'</div><div class="tl" style="width:'+W+'px"></div></div>');
      if(nClosed)return;
      nps.forEach((p,i)=>partRow(p,i,true));
      if(!nps.length&&!S.q)h.push('<div class="row" style="height:28px"><div class="lc" style="width:'+lw+'px;padding-left:46px;color:var(--mut);font-size:11.5px;border-bottom:1px solid var(--line)">'+(S.canWrite?'У вузлі ще немає деталей. Натисніть «+» у рядку вузла.':'У вузлі немає деталей.')+'</div><div class="tl" style="width:'+W+'px"></div></div>');
    });
    if(!ps.length&&!nodesOf(g.o.id).length)h.push('<div class="row" style="height:30px"><div class="lc" style="width:'+lw+'px;padding-left:34px;color:var(--mut);font-size:11.5px;border-bottom:1px solid var(--line)">'+(S.canWrite?'Немає вузлів. Натисніть «+», щоб додати вузол.':'Немає деталей.')+'</div><div class="tl" style="width:'+W+'px"></div></div>');
  });
  if(!groups.length)h.push('<div class="empty"><h2>Жодне замовлення не вибрано</h2><p>Увімкніть замовлення в бічній панелі зліва.</p></div>');
  h.push('</div></div>');
  board.innerHTML=h.join('');
}

function renderSide(){
  const sh=shift();const list=activeOrders();
  const h=['<button class="oitem'+(S.hidden.size?' off':'')+'" data-act="all"><span class="chk"><svg viewBox="0 0 12 12" fill="none" stroke="#fff" stroke-width="2"><path d="M2 6l3 3 5-6"/></svg></span><span class="on2"><b>Усі замовлення</b><small>'+list.length+' замовл. · '+Object.keys(S.parts).length+' деталей</small></span></button>'];
  list.forEach(o=>{
    const ps=partsOf(o.id);let T=0,P=0,done=0;
    ps.forEach(p=>{const c=calcPart(p,sh);if(c.done)done++;if(!c.ext){T+=c.T;P+=Math.min(c.P,c.T)}});
    const pct=T>0?Math.round(P/T*100):0;
    h.push('<button class="oitem'+(S.hidden.has(o.id)?' off':'')+'" data-act="toggle-vis" data-oid="'+esc(o.id)+'" title="Розплановано '+pct+'%"><span class="chk"><svg viewBox="0 0 12 12" fill="none" stroke="#fff" stroke-width="2"><path d="M2 6l3 3 5-6"/></svg></span><span class="on2"><b>'+esc(o.name)+'</b><small>'+ps.length+' дет. · виконано '+done+' · план '+pct+'%</small><span class="bar"><i style="width:'+pct+'%"></i></span></span></button>');
  });
  $('olist').innerHTML=h.join('');
  const arch=archivedOrders();
  $('alist').hidden=!S.archOpen;
  $('archLbl').textContent=S.archOpen?'Сховати архів':'Показати архів';$('archCnt').textContent=String(arch.length);$('archToggle').setAttribute('aria-expanded',String(S.archOpen));
  $('alist').innerHTML=arch.length?arch.map(o=>'<div class="aitem"><span class="an"><b title="'+esc(o.name)+'">'+esc(o.name)+'</b><small>'+partsOf(o.id).length+' дет.'+(o.archivedAt?' · видалено '+ddmm(fromIso(o.archivedAt)):'')+'</small></span>'+(S.canWrite?'<button data-act="restore" data-oid="'+esc(o.id)+'">Повернути</button>':'')+(S.isAdmin?'<button class="del" data-act="arch-del" data-oid="'+esc(o.id)+'">Видалити назавжди</button>':'')+'</div>').join(''):'<div class="aempty">Архів порожній. Видалені замовлення потрапляють сюди, звідси їх можна повернути.</div>';
  $('addOrder').hidden=!S.canWrite;
  const sf=$('sideFoot');sf.innerHTML='';
  if(S.me&&S.me.email){const w=document.createElement('div');w.className='whoami';const sp=document.createElement('span');sp.textContent=S.me.email+' · '+(ROLE_UA[S.appRole]||'');w.appendChild(sp);const lb=document.createElement('button');lb.textContent='Вийти';lb.addEventListener('click',logout);w.appendChild(lb);sf.appendChild(w)}
  const ft=document.createElement('div');sf.appendChild(ft);
  ft.textContent=S.mode==='server'?'Дані зберігаються на сервері й оновлюються в усіх одночасно.':S.mode==='local'?'Дані зберігаються лише в цьому браузері. Опублікований сайт зберігає їх у спільній базі.':'Клік по замовленню — показати або сховати його на дошці.';
}

// ===== popovers =====
let pop=null;
function closePop(){if(pop){pop.remove();pop=null}}
function openPop(html,x,y){
  closePop();pop=document.createElement('div');pop.className='pop';pop.innerHTML=html;document.body.appendChild(pop);
  const r=pop.getBoundingClientRect();const vw=window.innerWidth,vh=window.innerHeight;
  let left=Math.min(x+8,vw-r.width-12);left=Math.max(12,left);
  let top=y+12;if(top+r.height>vh-12)top=Math.max(12,y-r.height-12);
  pop.style.left=left+'px';pop.style.top=top+'px';
  return pop;
}
function dayPop(pid,day,x,y){
  const p=S.parts[pid];if(!p)return;
  const sh=shift();const c=calcPart(p,sh);const ex=(p.schedule||{})[day];const exM=ex?normMachine(ex.m):null;
  const L=loadMap(pid,day)[day]||{s1:0,s2:0};
  const d=fromIso(day);
  const free1=Math.max(0,capOf(day,'С1')-L.s1),free2=Math.max(0,capOf(day,'С2')-L.s2);
  let m=exM||(c.ext?'СТ':(free1>=free2||free2===0?'С1':'С2'));
  const remH=Math.max(0,r2(c.T-c.P+(ex&&exM!=='СТ'?num(ex.h):0)));
  const remQ=Math.max(0,c.plan-c.stQty+(ex&&exM==='СТ'?num(ex.q):0));
  const ro=!S.canWrite;
  const MONTHS_LONG=['січня','лютого','березня','квітня','травня','червня','липня','серпня','вересня','жовтня','листопада','грудня'];
  const sub=[p.name,p.position?'поз. '+p.position:''].filter(Boolean).join(' · ');
  const head='<div class="dp-head"><div><b>'+DOW_LONG[d.getDay()]+', '+d.getDate()+' '+MONTHS_LONG[d.getMonth()]+'</b><span title="'+esc(sub)+'">'+esc(sub)+'</span></div><button class="dp-x" aria-label="Закрити">×</button></div>';
  const stats=st=>{
    if(st){const r=c.plan-c.stQty;return '<div>Потрібно<b>'+(c.hasPlan?fmt(c.plan):'—')+'<small>шт</small></b></div><div>Заплановано<b>'+fmt(c.stQty)+'<small>шт</small></b></div><div class="rem'+(r<0?' bad':r===0&&c.hasPlan?' ok':'')+'">'+(r<0?'Перевант.':'Залишок')+'<b>'+fmt(Math.abs(r))+'<small>шт</small></b></div>'}
    return '<div>Потрібно<b>'+fmt(c.T)+'<small>год</small></b></div><div>Заплановано<b>'+fmt(c.P)+'<small>год</small></b></div><div class="rem'+(c.diff<0?' bad':c.diff===0&&c.hasPlan?' ok':'')+'">'+(c.diff<0?'Перевант.':'Залишок')+'<b>'+fmt(Math.abs(c.diff))+'<small>год</small></b></div>'};
  const pctF=c.hasPlan?Math.min(100,c.fact/c.plan*100):0;
  if(ro){const el=openPop(head+'<div class="dp-stats">'+stats(exM==='СТ'||(!ex&&c.ext))+'</div><div class="dp-body"><p class="dp-note">'+(ex?(exM==='СТ'?'Сторожук · '+fmt(num(ex.q))+' шт':esc(ex.m)+' · '+fmt(num(ex.h))+' год')+(num(ex.f)>0?' · виготовлено '+fmt(num(ex.f))+' шт':''):'На цей день нічого не заплановано.')+'</p></div>',x,y);
    el.classList.add('dp');el.querySelector('.dp-x').addEventListener('click',closePop);return}
  const labels={'С1':'вільно '+fmt(free1),'С2':'вільно '+fmt(free2),'СС':'навпіл','СТ':'штуки'};
  const el=openPop(head+
    '<div class="dp-stats" id="pinfo"></div>'+
    '<div class="dp-body">'+
      '<div><span class="dp-l">Станок</span><div class="seg" id="pm">'+['С1','С2','СС','СТ'].map(k=>'<button data-m="'+k+'" class="'+MCLS[k]+(k===m?' on':'')+'">'+(k==='СТ'?'Сторожук':k)+'<small>'+labels[k]+'</small></button>').join('')+'</div></div>'+
      '<div id="pin"></div>'+
      '<div class="dp-fact"><label class="dp-l" for="pf">Факт за день</label><div class="row3"><div class="step"><button type="button" data-fs="-1" aria-label="Менше">−</button><input id="pf" type="number" min="0" step="1" value="'+(ex&&num(ex.f)>0?num(ex.f):'')+'" placeholder="0"><button type="button" data-fs="1" aria-label="Більше">+</button></div><span class="dp-unit">шт</span>'+
        (c.hasPlan?'<div class="prog"><span>усього '+fmt(c.fact)+' з '+fmt(c.plan)+' шт</span><div class="bar"><i style="width:'+pctF+'%"></i></div></div>':'')+'</div></div>'+
    '</div>'+
    '<div class="dp-foot"><button class="btn pri" id="pSave">Зберегти</button>'+(ex?'<button class="ico" id="pDel" title="Видалити цей день" aria-label="Видалити цей день"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 7h16M10 11v6M14 11v6M6 7l1 13h10l1-13M9 7V4h6v3"/></svg></button>':'')+
      '<button class="dp-link" id="pAuto" title="Заповнити вільну потужність вибраного станка з цієї дати, поки деталь не буде розпланована повністю"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 12h12M12 6l6 6-6 6M20 5v14"/></svg>Розподілити залишок</button></div>',x,y);
  el.classList.add('dp');
  el.querySelector('.dp-x').addEventListener('click',closePop);
  let input=null;
  const paint=()=>{
    const st=m==='СТ';
    el.querySelector('#pinfo').innerHTML=stats(st);
    let val,chips=[];
    if(st){val=ex&&exM==='СТ'?num(ex.q):(remQ||'');if(remQ>0)chips.push({v:remQ,t:'+ залишок',n:fmt(Math.max(0,c.plan-c.stQty)),acc:true})}
    else{val=ex&&exM!=='СТ'?num(ex.h):(remH>0?Math.min(remH,m==='С1'?(free1||sh):m==='С2'?(free2||sh):sh):sh);
      chips.push({v:sh,t:'зміна',n:fmt(sh)},{v:sh/2,t:'½ зміни',n:fmt(sh/2)});
      if(c.diff>0)chips.push({v:remH,t:'+ залишок',n:fmt(c.diff),acc:true,title:'Поставити '+fmt(remH)+' год, щоб розпланувати деталь повністю'})}
    const keep=input&&input.dataset.unit===(st?'q':'h')?input.value:null;
    el.querySelector('#pin').innerHTML='<span class="dp-l">'+(st?'Отримати від Сторожука':'Години на цей день')+'</span><div class="dp-in"><div class="step"><button type="button" data-hs="-1" aria-label="Менше">−</button><input id="ph" type="number" min="0" step="'+(st?1:0.5)+'" value="'+(keep!=null?keep:(st?val:r2(val)))+'" aria-label="'+(st?'Кількість, шт':'Години')+'" data-unit="'+(st?'q':'h')+'"><button type="button" data-hs="1" aria-label="Більше">+</button></div><span class="dp-unit">'+(st?'шт':'год')+'</span></div>'+
      (chips.length?'<div class="dp-chips">'+chips.map(ch=>'<button class="chip'+(ch.acc?' acc':'')+'" data-h="'+ch.v+'"'+(ch.title?' title="'+esc(ch.title)+'"':'')+'>'+ch.t+'<b>'+ch.n+'</b></button>').join('')+'</div>':'')+
      (st?'<p class="dp-note" style="margin-top:8px">Скільки штук плануєте отримати цього дня. Рахується в колонці «розплановано».</p>':'');
    input=el.querySelector('#ph');
    el.querySelectorAll('#pin .chip').forEach(b=>b.addEventListener('click',()=>{input.value=st?Math.round(+b.dataset.h):r2(+b.dataset.h);input.focus()}));
    el.querySelectorAll('#pin [data-hs]').forEach(b=>b.addEventListener('click',()=>{const stp=st?1:0.5;input.value=Math.max(0,r2(num(input.value)+(+b.dataset.hs)*stp))}));
    input.addEventListener('keydown',e=>{if(e.key==='Enter')save()});
    el.querySelector('#pAuto').hidden=st;
    input.focus();input.select();
  };
  const save=()=>{const np={...p,schedule:{...(p.schedule||{})}};const fv=Math.max(0,Math.round(num(el.querySelector('#pf').value)));
    if(m==='СТ'){const q=Math.round(num(input.value));if(q>0||fv>0){np.schedule[day]={m:'СТ',q};if(fv>0)np.schedule[day].f=fv}else delete np.schedule[day]}
    else{const hv=r2(num(input.value));if(hv>0||fv>0){np.schedule[day]={m,h:hv};if(fv>0)np.schedule[day].f=fv}else delete np.schedule[day]}
    putPart(np);closePop();render()};
  paint();
  el.querySelectorAll('[data-fs]').forEach(b=>b.addEventListener('click',()=>{const f=el.querySelector('#pf');f.value=Math.max(0,Math.round(num(f.value))+(+b.dataset.fs))}));
  el.querySelector('#pm').addEventListener('click',e=>{const b=e.target.closest('button');if(!b)return;m=b.dataset.m;el.querySelectorAll('#pm button').forEach(x=>x.classList.toggle('on',x===b));paint()});
  el.querySelector('#pSave').addEventListener('click',save);
  el.querySelector('#pf').addEventListener('keydown',e=>{if(e.key==='Enter')save()});
  const del=el.querySelector('#pDel');if(del)del.addEventListener('click',()=>{const np={...p,schedule:{...(p.schedule||{})}};delete np.schedule[day];putPart(np);closePop();render()});
  el.querySelector('#pAuto').addEventListener('click',()=>{const n=autoFill(pid,day,m);closePop();render();toast(n?('Розподілено на '+n+' дн.'):'Немає вільної потужності або все вже розплановано')});
}
function autoFill(pid,startDay,m){
  if(m==='СТ')return 0;
  const p=S.parts[pid];const c=calcPart(p,shift());let rem=r2(c.T-c.P);if(rem<=0)return 0;
  const L=loadMap();const sch={...(p.schedule||{})};let n=0;let d=fromIso(startDay);
  for(let i=0;i<400&&rem>0.05;i++,d=addDays(d,1)){
    const k=iso(d);if(sch[k])continue;
    const l=L[k]||{s1:0,s2:0};
    let free;
    if(m==='С1')free=capOf(k,'С1')-l.s1;else if(m==='С2')free=capOf(k,'С2')-l.s2;else free=2*Math.min(capOf(k,'С1')-l.s1,capOf(k,'С2')-l.s2);
    free=Math.floor(free*10+1e-9)/10;if(free<=0)continue;
    const hv=r2(Math.min(free,rem));sch[k]={m,h:hv};rem=r2(rem-hv);n++;
  }
  if(n)putPart({...p,schedule:sch});
  return n;
}
function capPop(m,day,x,y){
  const d=fromIso(day);const k=m==='С1'?'s1':'s2';const cur=capOf(day,m);const custom=S.settings.cap&&S.settings.cap[day]&&S.settings.cap[day][k]!=null;
  const L=loadMap()[day]||{s1:0,s2:0};const sum=ceil1(m==='С1'?L.s1:L.s2);
  // who is on this machine this day
  const who=[];for(const p of Object.values(S.parts)){const e=(p.schedule||{})[day];if(!e)continue;const mm=normMachine(e.m);if(mm===m||mm==='СС')who.push(esc(p.name)+' — '+(mm==='СС'?fmt(num(e.h)/2)+' (СС)':fmt(num(e.h))))}
  const ro=!S.canWrite;
  const html='<h3>'+m+' · '+DOW_LONG[d.getDay()]+', '+ddmm(d)+' <small>'+fmt(sum)+' з '+fmt(cur)+' год</small></h3>'+
    (who.length?'<p class="hint">'+who.join('<br>')+'</p>':'<p class="hint">На цей день станок вільний.</p>')+
    (ro?'':'<div class="hrs-in"><span style="color:var(--mut)">Потужність</span><input id="cv" type="number" min="0" step="0.5" value="'+cur+'"><span style="color:var(--mut)">год</span>'+[0,shift(),shift()*2].map(v=>'<button class="chip" data-h="'+v+'">'+fmt(v)+'</button>').join('')+'</div>'+
    '<div class="acts"><button class="btn pri" id="cSave">Зберегти</button>'+(custom?'<button class="btn" id="cReset">За замовчуванням</button>':'')+'</div><p class="hint">За замовчуванням: будні — '+fmt(shift())+' год (тривалість зміни), вихідні — 0.</p>');
  const el=openPop(html,x,y);if(ro)return;
  const input=el.querySelector('#cv');input.focus();input.select();
  el.querySelectorAll('.chip').forEach(b=>b.addEventListener('click',()=>{input.value=b.dataset.h;input.focus()}));
  const save=()=>{const cap={...(S.settings.cap||{})};cap[day]={...(cap[day]||{}),[k]:num(input.value)};S.settings={...S.settings,cap};putSettings();closePop();render()};
  el.querySelector('#cSave').addEventListener('click',save);input.addEventListener('keydown',e=>{if(e.key==='Enter')save()});
  const rs=el.querySelector('#cReset');if(rs)rs.addEventListener('click',()=>{const cap={...(S.settings.cap||{})};const o={...(cap[day]||{})};delete o[k];if(Object.keys(o).length)cap[day]=o;else delete cap[day];S.settings={...S.settings,cap};putSettings();closePop();render()});
}

// ===== nodes =====
function nodeModal(nid,orderId){
  const isNew=!nid;const n=isNew?{id:newId('n'),orderId,name:'',sort:Math.max(0,...nodesOf(orderId).map(x=>x.sort||0))+1}:{...S.nodes[nid]};
  const ro=!S.canWrite;const o=S.orders[n.orderId];
  const el=openModal('<h2>'+(isNew?'Новий вузол':esc(n.name))+'</h2><p>Замовлення: '+esc(o?o.name:'')+'. Вузол сам не плануємо, у ньому лежать деталі для токарки.</p>'+
    '<div class="fgrid"><label class="w4">Назва вузла (наприклад «Конвеєр магістральний»)<input id="f_nname" type="text" value="'+esc(n.name)+'"'+(ro?' disabled':'')+'></label></div>'+
    '<div class="mfoot">'+(ro?'':'<button class="btn pri" id="mSave">'+(isNew?'Створити':'Зберегти')+'</button>')+'<button class="btn" id="mClose">'+(ro?'Закрити':'Скасувати')+'</button><span class="grow"></span>'+(!isNew&&!ro?'<button class="btn" id="mUp">↑</button><button class="btn" id="mDown">↓</button>':'')+'</div>');
  el.querySelector('#mClose').addEventListener('click',closeModal);if(ro)return;
  const inp=el.querySelector('#f_nname');setTimeout(()=>inp.focus(),0);
  const save=()=>{const name=inp.value.trim();if(!name){inp.focus();return}putNode({...n,name});S.collapsed.delete(n.orderId);closeModal();render();if(isNew)toast('Вузол створено. Додайте в нього деталі кнопкою «+».')};
  el.querySelector('#mSave').addEventListener('click',save);inp.addEventListener('keydown',e=>{if(e.key==='Enter')save()});
  if(!isNew){const move=dir=>{const l=nodesOf(n.orderId);const i=l.findIndex(x=>x.id===n.id);const j=i+dir;if(j<0||j>=l.length)return;[l[i],l[j]]=[l[j],l[i]];l.forEach((x,k)=>{if(x.sort!==k+1)putNode({...x,sort:k+1})});render()};
    el.querySelector('#mUp').addEventListener('click',()=>move(-1));el.querySelector('#mDown').addEventListener('click',()=>move(1))}
}
function nodeMenu(nid,x,y){
  const n=S.nodes[nid];if(!n)return;const cnt=Object.values(S.parts).filter(p=>p.nodeId===nid).length;
  const el=openPop('<h3>'+esc(n.name)+' <small>'+cnt+' дет.</small></h3><div class="menu">'+
    '<button data-m="add">Додати деталь</button><button data-m="edit">Перейменувати</button>'+
    '<button class="del" data-m="del">Видалити вузол</button></div><p class="hint">Під час видалення вузла його деталі залишаються в замовленні без вузла.</p>',x,y);
  el.addEventListener('click',e=>{const b=e.target.closest('[data-m]');if(!b)return;
    if(b.dataset.m==='add'){closePop();partModal(null,n.orderId,nid)}
    else if(b.dataset.m==='edit'){closePop();nodeModal(nid)}
    else if(b.dataset.m==='del'){closePop();confirmBox('Видалити вузол «'+n.name+'»?','Вузол буде видалено, а його деталі ('+cnt+') залишаться в замовленні без вузла разом із графіком.','Видалити вузол',()=>{
      Object.values(S.parts).filter(p=>p.nodeId===nid).forEach(p=>putPart({...p,nodeId:''}));delNode(nid);render();toast('Вузол видалено')})}});
}

// ===== archive =====
function confirmBox(title,text,okLabel,onOk,kind){
  const old=document.querySelector('.cfm');if(old)old.remove();
  const w=document.createElement('div');w.className='cfm';w.setAttribute('role','alertdialog');w.setAttribute('aria-modal','true');
  w.innerHTML='<div class="box"><h3></h3><p></p><div class="row2"><button class="btn" data-c="no">Скасувати</button><button class="btn '+(kind==='primary'?'pri':'danger armed')+'" data-c="ok"></button></div></div>';
  w.querySelector('h3').textContent=title;w.querySelector('p').textContent=text;w.querySelector('[data-c="ok"]').textContent=okLabel;
  const close=()=>{w.remove();document.removeEventListener('keydown',key,true)};
  const key=e=>{if(e.key==='Escape'){e.stopPropagation();close()}};
  document.addEventListener('keydown',key,true);
  w.addEventListener('mousedown',e=>{if(e.target===w)close()});
  w.querySelector('[data-c="no"]').addEventListener('click',close);
  w.querySelector('[data-c="ok"]').addEventListener('click',()=>{close();onOk()});
  document.body.appendChild(w);w.querySelector('[data-c="no"]').focus();
}
function askArchive(oid){const o=S.orders[oid];if(!o)return;closePop();
  const n=partsOf(oid).length;
  confirmBox('Видалити замовлення «'+o.name+'»?','Замовлення ('+n+' дет.) зникне з дошки і з завантаження станків та потрапить в архів. Повернути його можна через «Показати архів» у бічній панелі.','Видалити в архів',()=>archiveOrder(oid));
}
function archiveOrder(oid){const o=S.orders[oid];if(!o)return;putOrder({...o,archived:true,archivedAt:TODAY_ISO});closePop();closeModal();render();toast('«'+o.name+'» видалено в архів. Повернути можна в «Показати архів».')}
function deleteOrder(oid){partsOf(oid).forEach(p=>delPart(p.id));nodesOf(oid).forEach(n=>delNode(n.id));delOrder(oid);closePop();closeModal();render()}
function orderMenu(oid,x,y){
  const o=S.orders[oid];if(!o)return;
  const el=openPop('<h3>'+esc(o.name)+' <small>'+partsOf(oid).length+' дет.</small></h3><div class="menu">'+
    '<button data-m="node">Додати вузол</button><button data-m="part">Додати деталь без вузла</button><button data-m="edit">Перейменувати</button>'+
    '<button class="del" data-m="arch">Видалити (в архів)</button></div>'+
    '<p class="hint">Видалене замовлення потрапляє в архів і зникає з дошки та з завантаження станків. Повернути або видалити назавжди можна в бічній панелі, кнопка «Показати архів».</p>',x,y);
  el.addEventListener('click',e=>{const b=e.target.closest('[data-m]');if(!b)return;
    if(b.dataset.m==='node'){closePop();nodeModal(null,oid)}
    else if(b.dataset.m==='part'){closePop();partModal(null,oid,'')}
    else if(b.dataset.m==='edit'){closePop();orderModal(oid)}
    else if(b.dataset.m==='arch')askArchive(oid);
});
}

// ===== modals =====
let ovl=null;
function closeModal(){usersOpen=false;if(ovl){ovl.remove();ovl=null;applyColors()}}
function openModal(html){closeModal();closePop();ovl=document.createElement('div');ovl.className='ovl';ovl.innerHTML='<div class="modal" role="dialog" aria-modal="true">'+html+'</div>';document.body.appendChild(ovl);ovl.addEventListener('mousedown',e=>{if(e.target===ovl)closeModal()});return ovl.firstChild}
function armed(btn,fn,o){btn.addEventListener('click',e=>{e.preventDefault();const t=typeof o==='function'?o():(o||{});confirmBox(t.title||'Підтвердіть дію',t.text||'Цю дію не можна скасувати.',t.ok||btn.textContent,fn,t.kind)})}

function partModal(pid,orderId,nodeId){
  const isNew=!pid;const sh=shift();
  const p=isNew?{id:newId('p'),orderId,nodeId:nodeId||'',allowancePct:'',sort:Math.max(0,...partsOf(orderId).map(x=>x.sort||0))+1,name:'',drawing:'',position:'',qtyPlan:'',qtyFact:'',qtyPrev:'',setupMin:'',normMin:'',executor:'UIS',note:'',schedule:{}}:{...S.parts[pid]};
  const ro=!S.canWrite;const dis=ro?' disabled':'';
  const f=(k,label,cls,type)=>'<label class="'+(cls||'')+'"><span>'+label+'</span><input id="f_'+k+'" '+(type==='num'?'type="text" inputmode="decimal"':'type="text"')+' value="'+esc(p[k])+'"'+dis+'></label>';
  const el=openModal('<h2>'+(isNew?'Нова деталь':esc(p.name||'Деталь'))+'</h2>'+
    '<div class="fgrid">'+f('name','Найменування','w4')+
    f('drawing','Креслення','w2')+f('position','Позиція')+
    '<label><span>Виконавець</span><select id="f_executor"'+dis+'><option value="UIS">UIS</option><option value="Сторожук">Сторожук</option></select></label>'+
    '<label class="w2"><span>Замовлення</span><select id="f_orderId"'+dis+'>'+ordersSorted().map(o=>'<option value="'+esc(o.id)+'">'+esc(o.name)+'</option>').join('')+'</select></label>'+
    '<label class="w2"><span>Вузол</span><select id="f_nodeId"'+dis+'></select></label>'+
    '<div class="sep"></div>'+
    f('qtyPlan','План, шт','','num')+f('qtyFact','Факт вручну, шт','','num')+f('qtyPrev','Виготовлено раніше','','num')+
    '<label><span>Запас часу, %</span><input id="f_allowancePct" type="text" inputmode="decimal" value="'+esc(p.allowancePct==null?'':p.allowancePct)+'" placeholder="'+fmt(globalAllowance())+' (загальний)"'+dis+'></label>'+
    f('setupMin','Налагодження, хв','w2','num')+f('normMin','Норма часу ЧПУ, хв/шт','w2','num')+
    '<label class="w4"><span>Примітка</span><input id="f_note" type="text" value="'+esc(p.note)+'"'+dis+'></label></div>'+
    '<div class="calc" id="calc"></div>'+
    '<div class="mfoot">'+(ro?'':'<button class="btn pri" id="mSave">'+(isNew?'Додати':'Зберегти')+'</button>')+'<button class="btn" id="mClose">'+(ro?'Закрити':'Скасувати')+'</button><span class="grow"></span>'+(!isNew&&!ro?'<button class="btn" id="mUp" title="Вище">↑</button><button class="btn" id="mDown" title="Нижче">↓</button><button class="btn" id="mClear">Очистити графік</button><button class="btn danger" id="mDel">Видалити</button>':'')+'</div>');
  el.querySelector('#f_executor').value=String(p.executor||'').toLowerCase().includes('сторожук')?'Сторожук':'UIS';
  el.querySelector('#f_orderId').value=p.orderId;
  const fillNodes=()=>{const oid=el.querySelector('#f_orderId').value;const sel=el.querySelector('#f_nodeId');const cur=sel.value||p.nodeId||'';
    sel.innerHTML='<option value="">— без вузла —</option>'+nodesOf(oid).map(n=>'<option value="'+esc(n.id)+'">'+esc(n.name)+'</option>').join('');
    sel.value=nodesOf(oid).some(n=>n.id===cur)?cur:''};
  fillNodes();el.querySelector('#f_orderId').addEventListener('change',()=>{el.querySelector('#f_nodeId').value='';fillNodes()});
  const read=()=>{const q={...p};['name','drawing','position','note','executor','orderId','nodeId'].forEach(k=>q[k]=el.querySelector('#f_'+k).value.trim());['qtyPlan','qtyFact','qtyPrev','setupMin','normMin','allowancePct'].forEach(k=>{const v=el.querySelector('#f_'+k).value.trim();q[k]=v===''?'':num(v)});return q};
  const upd=()=>{const c=calcPart(read(),sh);const st=c.state==='over'?'over':c.state==='full'?'full':'';
    el.querySelector('#calc').innerHTML='<div>Загальний час +'+fmt(c.pct)+'%<b>'+fmt(c.totalMin)+' хв</b></div><div>Загальний час<b>'+fmt(c.T)+' год</b></div><div class="'+st+'">Розплановано<b>'+fmt(c.P)+' год</b></div><div class="'+st+'">'+(c.diff<0?'Перевантажено':'Потреба днів')+'<b>'+(c.diff<0?fmt(-c.diff)+' год':fmt(c.days)+' ('+fmt(Math.max(0,c.diff))+' год)')+'</b></div>'+(c.factDays>0?'<div style="grid-column:1/-1">Факт усього: <b style="display:inline;font-size:13px">'+fmt(c.fact)+' шт</b> = вручну '+fmt(c.factManual)+' + по днях '+fmt(c.factDays)+'</div>':'')};
  el.addEventListener('input',upd);upd();
  el.querySelector('#mClose').addEventListener('click',closeModal);
  if(ro)return;
  setTimeout(()=>el.querySelector('#f_name').focus(),0);
  el.querySelector('#mSave').addEventListener('click',()=>{const q=read();if(!q.name){el.querySelector('#f_name').focus();toast('Вкажіть найменування');return}putPart(q);closeModal();render();toast(isNew?'Деталь додано':'Збережено')});
  if(!isNew){
    armed(el.querySelector('#mDel'),()=>{delPart(p.id);closeModal();render();toast('Деталь видалено')},()=>({title:'Видалити деталь «'+(p.name||'без назви')+'»?',text:'Деталь разом з усім графіком і фактом по днях буде видалено безповоротно. Цю дію не можна скасувати.',ok:'Видалити деталь'}));
    armed(el.querySelector('#mClear'),()=>{putPart({...read(),schedule:{}});closeModal();render();toast('Графік деталі очищено')},()=>({title:'Очистити графік «'+(p.name||'деталі')+'»?',text:'Усі заплановані дні цієї деталі ('+Object.keys(p.schedule||{}).length+') і факт по днях буде видалено з календаря. Сама деталь залишиться.',ok:'Очистити графік'}));
    const move=dir=>{const sib=partsOf(p.orderId);const i=sib.findIndex(x=>x.id===p.id);const j=i+dir;if(j<0||j>=sib.length)return;
      sib.forEach((x,n)=>{x._s=n+1});const a=sib[i],b=sib[j];[a._s,b._s]=[b._s,a._s];sib.forEach(x=>{if(x.sort!==x._s){const y={...x,sort:x._s};delete y._s;putPart(y)}else delete x._s});render()};
    el.querySelector('#mUp').addEventListener('click',()=>move(-1));el.querySelector('#mDown').addEventListener('click',()=>move(1));
  }
}
function orderModal(oid){
  const isNew=!oid;const o=isNew?{id:newId('o'),name:'',sort:Math.max(0,...Object.values(S.orders).map(x=>x.sort||0))+1}:{...S.orders[oid]};
  const ro=!S.canWrite||oid==='__none';
  const n=isNew?0:partsOf(oid).length;
  const el=openModal('<h2>'+(isNew?'Нове замовлення':esc(o.name))+'</h2>'+
    '<div class="fgrid"><label class="w4">Назва групи (наприклад «Депо 4», «ПВ 144»)<input id="f_oname" type="text" value="'+esc(o.name)+'"'+(ro?' disabled':'')+'></label></div>'+
    (isNew?'':'<p>Деталей у замовленні: '+n+'.</p>')+
    '<div class="mfoot">'+(ro?'':'<button class="btn pri" id="mSave">'+(isNew?'Створити':'Зберегти')+'</button>')+'<button class="btn" id="mClose">'+(ro?'Закрити':'Скасувати')+'</button><span class="grow"></span>'+(!isNew&&!ro?'<button class="btn" id="mUp">↑</button><button class="btn" id="mDown">↓</button><button class="btn danger" id="mArch">Видалити (в архів)</button>':'')+'</div>');
  el.querySelector('#mClose').addEventListener('click',closeModal);
  if(ro)return;
  const inp=el.querySelector('#f_oname');setTimeout(()=>inp.focus(),0);
  const save=()=>{const name=inp.value.trim();if(!name){inp.focus();return}putOrder({...o,name});if(isNew)S.hidden.delete(o.id);closeModal();render()};
  el.querySelector('#mSave').addEventListener('click',save);inp.addEventListener('keydown',e=>{if(e.key==='Enter')save()});
  if(!isNew){
    el.querySelector('#mArch').addEventListener('click',()=>askArchive(oid));
    const move=dir=>{const l=activeOrders();const i=l.findIndex(x=>x.id===oid);const j=i+dir;if(j<0||j>=l.length)return;[l[i],l[j]]=[l[j],l[i]];l.forEach((x,n)=>{if(x.sort!==n+1)putOrder({...x,sort:n+1})});render()};
    el.querySelector('#mUp').addEventListener('click',()=>move(-1));el.querySelector('#mDown').addEventListener('click',()=>move(1));
  }
}
const MCOL=[['m1','С1','Станок 1','11'],['m2','С2','Станок 2','11'],['mc','СС','Обидва станки','СС'],['ms','Сторожук','Штуки','200']];
function hexOk(h){return /^#[0-9a-f]{6}$/i.test(String(h||''))}
function hexRgb(h){return [1,3,5].map(i=>parseInt(h.slice(i,i+2),16))}
function rgbHex(a){return '#'+a.map(v=>Math.max(0,Math.min(255,Math.round(v))).toString(16).padStart(2,'0')).join('')}
function textOn(h){const [r,g,b]=hexRgb(h).map(v=>{v/=255;return v<=.03928?v/12.92:Math.pow((v+.055)/1.055,2.4)});return (.2126*r+.7152*g+.0722*b)>.42?'#1d2533':'#ffffff'}
function shade(h,k){return rgbHex(hexRgb(h).map(v=>v*(1-k)))}
function applyColors(cols){
  const c=cols||(S.settings&&S.settings.colors)||{};const st=document.documentElement.style;
  MCOL.forEach(([k])=>{if(hexOk(c[k])){st.setProperty('--'+k,c[k]);st.setProperty('--'+k+'-fg',textOn(c[k]));st.setProperty('--'+k+'-edge',shade(c[k],.22))}
    else{st.removeProperty('--'+k);st.removeProperty('--'+k+'-fg');st.removeProperty('--'+k+'-edge')}});
}
function cssColor(k){const v=getComputedStyle(document.documentElement).getPropertyValue('--'+k).trim();return hexOk(v)?v:'#888888'}
function settingsModal(){
  const ro=!S.isAdmin;
  const el=openModal('<h2>Налаштування</h2><div class="fgrid"><label class="w2">Тривалість зміни, год (клітинка B4)<input id="f_shift" type="text" inputmode="decimal" value="'+esc(shift())+'"'+(ro?' disabled':'')+'></label><label class="w2">Запас часу для всіх деталей, %<input id="f_allow" type="text" inputmode="decimal" value="'+esc(globalAllowance())+'"'+(ro?' disabled':'')+'></label></div>'+
    '<p>Від тривалості зміни залежить «Потреба днів» і потужність станка у будні за замовчуванням. Потужність окремого дня змінюється кліком по рядку С1 або С2 над календарем.</p>'+
    '<p>Розрахунок як у вашому скрипті: (план − виготовлено раніше) × норма + налагодження, плюс запас часу. Запас можна змінити тут для всіх деталей або окремо в картці деталі. Години округлюються до десятих у більшу сторону. Запис СС ділить години навпіл між станками.</p>'+
    '<div><span class="dp-l">Кольори в календарі</span><div class="colors">'+MCOL.map(([k,n,sub,ex])=>'<label class="crow"><input type="color" id="c_'+k+'" value="'+cssColor(k)+'"'+(ro?' disabled':'')+' aria-label="Колір '+n+'"><span class="cn">'+n+'<small>'+sub+'</small></span><span class="pv" id="pv_'+k+'" style="background:var(--'+k+');color:var(--'+k+'-fg);border-color:var(--'+k+'-edge)">'+ex+'</span>'+(ro?'':'<button type="button" class="lnk" data-reset="'+k+'" title="Повернути стандартний колір">скинути</button>')+'</label>').join('')+'</div></div>'+
    '<div class="mfoot">'+(ro?'':'<button class="btn pri" id="mSave">Зберегти</button>')+'<button class="btn" id="mClose">Закрити</button></div>');
  el.querySelector('#mClose').addEventListener('click',closeModal);
  if(ro)return;
  const tmp={...((S.settings&&S.settings.colors)||{})};
  MCOL.forEach(([k])=>{const inp=el.querySelector('#c_'+k);inp.addEventListener('input',()=>{tmp[k]=inp.value;applyColors(tmp)})});
  el.querySelectorAll('[data-reset]').forEach(b=>b.addEventListener('click',e=>{e.preventDefault();const k=b.dataset.reset;delete tmp[k];applyColors(tmp);el.querySelector('#c_'+k).value=cssColor(k)}));
  el.querySelector('#mSave').addEventListener('click',()=>{const v=num(el.querySelector('#f_shift').value);if(v<=0){toast('Вкажіть кількість годин більше 0');return}const al=num(el.querySelector('#f_allow').value);if(al<0||al>100){toast('Запас часу — від 0 до 100%');return}S.settings={...S.settings,shift:v,allowance:al,colors:tmp};putSettings();closeModal();render();toast('Збережено')});
}

// ===== accounts & login =====
const ROLE_UA={admin:'Адміністратор',editor:'Редактор',reader:'Читач'};
function accKey(email){return String(email||'').trim().toLowerCase().replace(/[^a-z0-9_\-.~:@+]/g,'_').slice(0,190)}
function hex(buf){return [...new Uint8Array(buf)].map(b=>b.toString(16).padStart(2,'0')).join('')}
async function hashPw(pw,saltHex){
  const salt=new Uint8Array(saltHex.match(/../g).map(h=>parseInt(h,16)));
  const key=await crypto.subtle.importKey('raw',new TextEncoder().encode(pw),'PBKDF2',false,['deriveBits']);
  return hex(await crypto.subtle.deriveBits({name:'PBKDF2',hash:'SHA-256',salt,iterations:210000},key,256));
}
function newSalt(){const a=new Uint8Array(16);crypto.getRandomValues(a);return hex(a)}
function checkSession(){
  const n=Object.keys(S.accounts).length;
  if(S.isOwner){S.appRole='admin';S.needLogin=false;S.me={owner:true};return}
  if(!n){S.appRole=null;S.needLogin=false;S.me=null;return}
  const ses=lsGet('session',null);const a=ses&&S.accounts[ses.id];
  if(a&&a.hash===ses.token){S.appRole=a.role||'reader';S.needLogin=false;S.me={id:a.id,email:a.email}}
  else{S.appRole=null;S.needLogin=true;S.me=null}
}
function renderLogin(){
  let el=document.getElementById('login');
  if(!S.needLogin){if(el)el.remove();return}
  if(el)return;
  el=document.createElement('div');el.className='login';el.id='login';
  el.innerHTML='<form id="loginForm" autocomplete="on"><div class="brand2"><div class="logo"><svg viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2" width="18" height="18"><circle cx="12" cy="12" r="3"/><path d="M12 2v4M12 18v4M2 12h4M18 12h4"/></svg></div><h2>Токарка ЧПУ</h2></div>'+
    (S.setup?'<p><b style="color:var(--fg)">Перший запуск.</b> Створіть обліковий запис адміністратора. Інших користувачів потім додасте на сторінці «Користувачі».</p>':'<p>Увійдіть, щоб відкрити планування. Обліковий запис видає адміністратор.</p>')+
    '<label>Пошта<input id="lgEmail" type="email" autocomplete="username" required></label>'+
    '<label>Пароль'+(S.setup?' (не менше 8 символів)':'')+'<input id="lgPw" type="password" autocomplete="'+(S.setup?'new-password':'current-password')+'" required'+(S.setup?' minlength="8"':'')+'></label>'+
    '<div class="err" id="lgErr" role="alert"></div><button class="btn pri" type="submit" id="lgBtn" style="justify-content:center;padding:9px">'+(S.setup?'Створити адміністратора':'Увійти')+'</button></form>';
  document.body.appendChild(el);
  setTimeout(()=>{const i=document.getElementById('lgEmail');if(i)i.focus()},0);
  el.querySelector('form').addEventListener('submit',async e=>{
    e.preventDefault();const btn=el.querySelector('#lgBtn'),err=el.querySelector('#lgErr');
    const email=el.querySelector('#lgEmail').value,pw=el.querySelector('#lgPw').value;
    if(S.mode==='server'){btn.disabled=true;err.textContent='';
      try{await api('POST',S.setup?'api/setup':'api/login',{email,password:pw});el.remove();await startServer();toast('Вітаємо, '+(S.me?S.me.email:email))}
      catch(ex){err.textContent=ex.message||'Не вдалося увійти'}finally{btn.disabled=false}
      return}
    const a=S.accounts[accKey(email)];btn.disabled=true;err.textContent='';
    try{
      if(!a||!a.salt){err.textContent='Невірна пошта або пароль.';return}
      const h=await hashPw(pw,a.salt);
      if(h!==a.hash){err.textContent='Невірна пошта або пароль.';return}
      lsSet('session',{id:a.id,token:h});
      checkSession();perms();render();toast('Вітаємо, '+a.email);
      if(S.pWrite)writeDoc('accounts/'+a.id,{...clean(a),lastLogin:TODAY_ISO});
    }finally{btn.disabled=false}
  });
}
function logout(){
  if(S.mode==='server'){api('POST','api/logout').catch(()=>{}).finally(()=>{if(ES){ES.close();ES=null}clearInterval(pollT);pollT=null;S.me=null;S.appRole=null;S.needLogin=true;S.setup=false;S.orders={};S.nodes={};S.parts={};S.accounts={};render()});return}
  lsSet('session',null);checkSession();perms();render()}

// ===== users & roles =====
let usersOpen=false;
function myRole(){return S.isAdmin?'Адміністратор':(S.canWrite?'Редактор':'Читач')}
function usersModal(){
  const adm=S.isAdmin;
  const el=openModal('<h2>Користувачі</h2>'+
    '<div class="me-role">Ваша роль: '+myRole()+(S.me&&S.me.email?' · '+esc(S.me.email):'')+'</div>'+
    '<div class="roles"><div>Роль</div><div>Що може</div><div></div>'+
    '<div><b>Адміністратор</b></div><div>Усе: імпорт, налаштування, видалення, керування користувачами</div><div></div>'+
    '<div><b>Редактор</b></div><div>Планує дні, переносить блоки, додає вузли, деталі й замовлення, архівує</div><div></div>'+
    '<div><b>Читач</b></div><div>Лише переглядає, нічого не змінює</div><div></div></div>'+
    (adm?'<div><p style="margin-bottom:8px"><b style="color:var(--fg)">Додати користувача</b></p><form class="addacc" id="addAcc"><label>Пошта<input id="naEmail" type="email" required autocomplete="off"></label><label>Пароль<input id="naPw" type="text" required minlength="6" autocomplete="new-password"></label><label>Роль<select id="naRole"><option value="editor">Редактор</option><option value="reader">Читач</option><option value="admin">Адміністратор</option></select></label><button class="btn pri" type="submit">Додати</button></form></div>':'')+
    '<div><p style="margin-bottom:8px"><b style="color:var(--fg)">Користувачі</b></p><div class="mlist" id="mlist"></div></div>'+
    (adm&&S.mode==='server'?'<div class="note">Паролі зберігаються на сервері як хеш і перевіряються сервером. Роль теж перевіряє сервер: читач не зможе нічого змінити навіть в обхід сторінки. Після зміни пароля людину буде розлогінено на інших пристроях.</div>':'')+
    (adm&&S.mode!=='server'?'<div class="note">Після додавання першого користувача вхід за паролем стане обов’язковим для всіх, крім власника сайту. Паролі зберігаються не відкритим текстом, а як хеш. Щоб колега взагалі міг відкрити посилання, сайт має бути доступний йому: один раз у меню «Поділитися» відкрийте доступ за посиланням для вашої організації з рівнем Contributor (для читачів достатньо Viewer).</div>':'')+
    '<div class="mfoot"><span class="grow"></span><button class="btn" id="mClose">Закрити</button></div>');
  usersOpen=true;
  el.querySelector('#mClose').addEventListener('click',closeModal);
  const f=el.querySelector('#addAcc');
  if(f)f.addEventListener('submit',async e=>{e.preventDefault();
    const email=el.querySelector('#naEmail').value.trim(),pw=el.querySelector('#naPw').value,role=el.querySelector('#naRole').value;
    if(S.mode==='server'){try{await api('POST','api/users',{email,password:pw,role});f.reset();await loadUsers();toast('Користувача додано: '+email)}catch(ex){toast(ex.message)}return}
    const id=accKey(email);if(!id){toast('Вкажіть пошту');return}
    if(pw.length<6){toast('Пароль має бути не коротший за 6 символів');return}
    if(S.accounts[id]){toast('Такий користувач уже є');return}
    const salt=newSalt();const hash=await hashPw(pw,salt);
    putAccount({id,email,role,salt,hash,created:TODAY_ISO});
    f.reset();fillUsers();toast('Користувача додано: '+email);
  });
  fillUsers();
  if(S.mode==='server')loadUsers();
}
function fillUsers(){
  const box=document.getElementById('mlist');if(!box){usersOpen=false;return}
  const adm=S.isAdmin;const list=Object.values(S.accounts).sort((a,b)=>String(a.email).localeCompare(String(b.email)));
  box.innerHTML='';
  if(!list.length){const p=document.createElement('p');p.textContent=adm?'Поки немає жодного користувача. Додайте першого вище.':'Користувачів ще не додано.';box.appendChild(p);return}
  list.forEach(a=>{
    const row=document.createElement('div');row.className='acc';
    const who=document.createElement('div');who.className='who';const b=document.createElement('b');b.textContent=a.email+(S.me&&S.me.id===a.id?' (ви)':'');who.appendChild(b);
    const sm=document.createElement('small');sm.textContent=a.lastLogin?('останній вхід '+ddmm(fromIso(a.lastLogin))):'ще не входив(ла)';who.appendChild(sm);row.appendChild(who);
    if(adm){
      const sel=document.createElement('select');sel.setAttribute('aria-label','Роль '+a.email);
      Object.entries(ROLE_UA).forEach(([k,v])=>{const o=document.createElement('option');o.value=k;o.textContent=v;sel.appendChild(o)});
      sel.value=a.role||'reader';sel.addEventListener('change',async()=>{if(S.mode==='server'){try{await api('PATCH','api/users/'+encodeURIComponent(a.id),{role:sel.value});toast('Роль змінено: '+ROLE_UA[sel.value])}catch(ex){toast(ex.message);sel.value=a.role}loadUsers();return}putAccount({...a,role:sel.value});toast('Роль змінено: '+ROLE_UA[sel.value])});row.appendChild(sel);
      const del=document.createElement('button');del.className='btn danger';del.textContent='Видалити';row.appendChild(del);
      armed(del,async()=>{if(S.mode==='server'){try{await api('DELETE','api/users/'+encodeURIComponent(a.id));toast('Користувача видалено')}catch(ex){toast(ex.message)}loadUsers();return}delAccount(a.id);fillUsers();toast('Користувача видалено')},{title:'Видалити користувача '+a.email+'?',text:'Ця людина більше не зможе увійти на сайт за своїм паролем.',ok:'Видалити користувача'});
      const acts=document.createElement('div');acts.className='acts';
      const pw=document.createElement('input');pw.type='text';pw.placeholder='Новий пароль';pw.autocomplete='new-password';pw.setAttribute('aria-label','Новий пароль для '+a.email);
      const pb=document.createElement('button');pb.className='btn';pb.textContent='Змінити пароль';
      pb.addEventListener('click',async()=>{if(pw.value.length<6){toast('Пароль має бути не коротший за 6 символів');return}
        if(S.mode==='server'){try{await api('PATCH','api/users/'+encodeURIComponent(a.id),{password:pw.value});pw.value='';toast('Пароль змінено')}catch(ex){toast(ex.message)}return}const salt=newSalt();putAccount({...a,salt,hash:await hashPw(pw.value,salt)});pw.value='';toast('Пароль змінено')});
      acts.appendChild(pw);acts.appendChild(pb);row.appendChild(acts);
    }else{const l=document.createElement('span');l.className='lvl';l.textContent=ROLE_UA[a.role]||'Читач';row.appendChild(l);row.appendChild(document.createElement('span'))}
    box.appendChild(row);
  });
}

// ===== CSV import / export =====
function parseCSV(text){
  const rows=[];let row=[],f='',q=false;
  const sep=(()=>{const line=text.split('\n')[0]||'';const c=(line.match(/,/g)||[]).length,s=(line.match(/;/g)||[]).length,t=(line.match(/\t/g)||[]).length;return t>c&&t>s?'\t':(s>c?';':',')})();
  for(let i=0;i<text.length;i++){const ch=text[i];
    if(q){if(ch==='"'){if(text[i+1]==='"'){f+='"';i++}else q=false}else f+=ch}
    else if(ch==='"')q=true;else if(ch===sep){row.push(f);f=''}else if(ch==='\n'){row.push(f);rows.push(row);row=[];f=''}else if(ch!=='\r')f+=ch}
  if(f!==''||row.length){row.push(f);rows.push(row)}
  return rows;
}
function parseEntry(v){
  const s=String(v||'').trim().replace(',','.');if(!s)return null;
  const st=s.match(/^(?:СТ|Ст|ст|сторожук|Сторожук|СТОРОЖУК)\s*:?\s*(\d+)\s*(?:шт\.?)?$/);
  if(st)return {m:'СТ',q:parseInt(st[1],10)||0};
  const m=s.match(/^([СсCc](?:[12]|[СсCc]))\s*:?\s*(\d+(?:\.\d+)?)$/);
  if(!m)return {bad:true,raw:String(v)};
  return {m:normMachine(m[1]),h:parseFloat(m[2])||0};
}
function importSheet(rows,firstYear){
  const log=[];
  let hr=rows.findIndex(r=>r.some(c=>String(c).toLowerCase().includes('креслення')));
  if(hr<0)throw new Error('Не знайдено рядок заголовків (стовпець «Креслення»). Перевірте, що це CSV саме аркуша планування.');
  const H=rows[hr].map(c=>String(c).trim().toLowerCase());
  const map={drawing:1,position:2,name:3,plan:5,fact:6,prev:7,setup:8,norm:9,exec:17,note:18,start:19};
  let nameFound=false;
  H.forEach((h,i)=>{
    if(h.includes('креслення'))map.drawing=i;else if(h.includes('позиція'))map.position=i;
    else if(h.includes('план')&&h.includes('к-сть'))map.plan=i;else if(h.includes('факт')&&h.includes('к-сть'))map.fact=i;
    else if(h.includes('раніше'))map.prev=i;else if(h.includes('налагодження'))map.setup=i;else if(h.includes('норма часу'))map.norm=i;
    else if(h.includes('uis')||h.includes('сторожук'))map.exec=i;else if(h.includes('примітка')){map.note=i;map.start=i+1}
    else if(!nameFound&&(h.includes('наймен')||h.includes('назва')||h.includes('деталь')||h.includes('виріб'))){map.name=i;nameFound=true}
  });
  // dates: row 5 = header-3 in the sheet layout; fall back to scanning rows above header
  let dr=hr-3;const looksDate=r=>r&&r.slice(map.start).filter(c=>/^\d{1,2}[.,\/]\d{1,2}/.test(String(c).trim())).length>2;
  if(!looksDate(rows[dr])){dr=-1;for(let i=hr-1;i>=0;i--)if(looksDate(rows[i])){dr=i;break}}
  if(dr<0)throw new Error('Не знайдено рядок із датами над заголовками.');
  const dates={};let prev=null;
  rows[dr].forEach((c,i)=>{if(i<map.start)return;const m=String(c).replace(/\(.*?\)/g,'').trim().match(/^(\d{1,2})[.,\/](\d{1,2})(?:[.,\/](\d{2,4}))?$/);if(!m)return;
    const day=+m[1],mon=+m[2]-1;let y=prev?prev.y:firstYear;if(m[3]){y=+m[3];if(y<100)y+=2000}else if(prev&&mon<prev.mon)y++;
    prev={y,mon};dates[i]=iso(new Date(y,mon,day,12))});
  const nd=Object.keys(dates).length;
  // shift duration (B4) and capacities (rows 6/7)
  let sh=num(rows[3]&&rows[3][1]);if(!(sh>0))sh=11;
  const cap={};
  [[dr+1,'s1'],[dr+2,'s2']].forEach(([ri,k])=>{const r=rows[ri];if(!r)return;Object.entries(dates).forEach(([ci,d])=>{const v=String(r[ci]||'').trim();if(!v)return;const c=v.includes('/')?num(v.split('/')[1]):num(v);const def=isWeekend(fromIso(d))?0:sh;if(c!==def){(cap[d]=cap[d]||{})[k]=c}})});
  const orders=[],parts=[];let cur=null,bad=0;
  const g=(r,i)=>String(r[i]==null?'':r[i]).trim();
  for(let ri=hr+1;ri<rows.length;ri++){
    const r=rows[ri];if(!r||!r.some(c=>String(c).trim()))continue;
    const a=g(r,0);
    const isHead=a&&!g(r,map.drawing)&&!g(r,map.position)&&!g(r,map.plan)&&!g(r,map.setup)&&!g(r,map.norm);
    if(isHead){cur={id:newId('o'),name:a,sort:orders.length+1};orders.push(cur);continue}
    const nm=g(r,map.name)||g(r,map.drawing);
    if(!nm&&!g(r,map.plan))continue;
    if(!cur){cur={id:newId('o'),name:'Без групи',sort:orders.length+1};orders.push(cur)}
    const sch={};
    Object.entries(dates).forEach(([ci,d])=>{const e=parseEntry(r[ci]);if(!e)return;if(e.bad){bad++;log.push('Рядок '+(ri+1)+', '+ddmm(fromIso(d))+': «'+e.raw+'» — не формат С1/С2/СС, пропущено');return}if(e.m==='СТ'){if(e.q>0)sch[d]={m:'СТ',q:e.q}}else if(e.h>0)sch[d]={m:e.m,h:e.h}});
    const ex=g(r,map.exec).toLowerCase();
    const nv=v=>v===''?'':num(v);
    parts.push({id:newId('p'),orderId:cur.id,sort:parts.filter(p=>p.orderId===cur.id).length+1,name:nm,drawing:g(r,map.drawing),position:g(r,map.position),
      qtyPlan:nv(g(r,map.plan)),qtyFact:nv(g(r,map.fact)),qtyPrev:nv(g(r,map.prev)),setupMin:nv(g(r,map.setup)),normMin:nv(g(r,map.norm)),
      executor:ex.includes('сторожук')?'Сторожук':'UIS',note:g(r,map.note),schedule:sch});
  }
  log.unshift('Знайдено: замовлень '+orders.length+', деталей '+parts.length+', днів у календарі '+nd+', тривалість зміни '+fmt(sh)+' год'+(bad?', помилкових клітинок '+bad:'')+'.');
  return {orders,parts,settings:{shift:sh,cap},log};
}
async function replaceAll(data){
  const ops=[];
  Object.keys(S.parts).forEach(id=>ops.push(()=>delPart(id)));
  Object.keys(S.orders).forEach(id=>ops.push(()=>delOrder(id)));
  Object.keys(S.nodes).forEach(id=>ops.push(()=>delNode(id)));
  ops.forEach(f=>f());
  data.orders.forEach(o=>putOrder(o));
  (data.nodes||[]).forEach(n=>putNode(n));
  data.parts.forEach(p=>putPart(p));
  S.settings={shift:data.settings.shift||11,cap:data.settings.cap||{},demo:!!data.settings.demo,allowance:S.settings.allowance!=null?S.settings.allowance:2};putSettings();
  S.hidden=new Set();lsSet('hidden',[]);
  render();
}
function importModal(){
  const adm=S.isAdmin;
  const el=openModal('<h2>Імпорт і експорт</h2>'+
    '<p>У Google Таблицях відкрийте аркуш «Планування токарки ЧПУ УІС» і виберіть <b>Файл → Завантажити → CSV (поточний аркуш)</b>. Потім перетягніть файл сюди. Структуру беру як у скрипті: дати в 5-му рядку, С1/С2 у 6–7-му, заголовки у 8-му, деталі з 9-го.</p>'+
    (adm?'<div class="fgrid"><label>Рік першої дати<input id="f_year" type="text" inputmode="numeric" value="'+(TODAY.getMonth()<3?TODAY.getFullYear()-1:TODAY.getFullYear())+'"></label></div>'+
    '<label class="drop" id="drop"><input id="f_file" type="file" accept=".csv,.tsv,text/csv,text/plain" hidden>Перетягніть CSV сюди або <u>виберіть файл</u></label>'+
    '<div class="log" id="ilog" hidden></div>':'<p>Імпорт доступний лише адміністратору. Експорт можна зробити нижче.</p>')+
    '<div class="mfoot">'+(adm?'<button class="btn pri" id="iApply" disabled>Замінити всі дані імпортом</button>':'')+'<button class="btn" id="iExport">Експорт CSV для Google Таблиць</button>'+(adm&&S.mode==='server'?'<button class="btn" id="iBackup">Резервна копія (JSON)</button><label class="btn" for="iRestoreFile" style="cursor:pointer">Відновити з копії<input id="iRestoreFile" type="file" accept=".json,application/json" hidden></label>':'')+'<span class="grow"></span><button class="btn" id="mClose">Закрити</button></div>');
  el.querySelector('#mClose').addEventListener('click',closeModal);
  el.querySelector('#iExport').addEventListener('click',exportCSV);
  const bk=el.querySelector('#iBackup');if(bk)bk.addEventListener('click',()=>{const a=document.createElement('a');a.href='api/backup';a.download='';document.body.appendChild(a);a.click();a.remove()});
  const rf=el.querySelector('#iRestoreFile');if(rf)rf.addEventListener('change',()=>{const file=rf.files[0];if(!file)return;const fr=new FileReader();fr.onload=()=>{let data;try{data=JSON.parse(String(fr.result))}catch(e){toast('Це не JSON-файл резервної копії');return}
    const d=data.docs||data;const n=Object.keys(d.parts||{}).length,o=Object.keys(d.orders||{}).length;
    confirmBox('Відновити дані з копії?','Усі поточні замовлення, вузли, деталі й налаштування буде замінено даними з файлу «'+file.name+'» ('+o+' замовл., '+n+' дет.). Користувачі й паролі не зміняться.','Відновити',async()=>{try{const r=await api('POST','api/restore',data);closeModal();await loadServerData();toast('Відновлено: '+r.docs+' записів')}catch(e){toast(e.message)}})};fr.readAsText(file,'utf-8');rf.value=''});
  if(!adm)return;
  let parsed=null;const logEl=el.querySelector('#ilog'),apply=el.querySelector('#iApply'),drop=el.querySelector('#drop');
  const handle=file=>{if(!file)return;const fr=new FileReader();fr.onload=()=>{try{parsed=importSheet(parseCSV(String(fr.result)),num(el.querySelector('#f_year').value)||TODAY.getFullYear());logEl.hidden=false;logEl.textContent=parsed.log.slice(0,40).join('\n')+(parsed.log.length>40?'\n…ще '+(parsed.log.length-40):'');apply.disabled=!parsed.parts.length}catch(e){parsed=null;logEl.hidden=false;logEl.textContent=e.message;apply.disabled=true}};fr.readAsText(file,'utf-8')};
  el.querySelector('#f_file').addEventListener('change',e=>handle(e.target.files[0]));
  drop.addEventListener('dragover',e=>{e.preventDefault();drop.classList.add('hot')});
  drop.addEventListener('dragleave',()=>drop.classList.remove('hot'));
  drop.addEventListener('drop',e=>{e.preventDefault();drop.classList.remove('hot');handle(e.dataTransfer.files[0])});
  armed(apply,()=>{if(!parsed)return;replaceAll(parsed);closeModal();toast('Імпортовано: '+parsed.parts.length+' деталей')},()=>({title:'Замінити всі дані імпортом?',text:'Усі поточні замовлення, вузли й деталі буде замінено даними з файлу ('+(parsed?parsed.parts.length:0)+' деталей). Цю дію не можна скасувати.',ok:'Замінити дані'}));
}
function csvCell(v){const s=String(v==null?'':v);return /[",\n;]/.test(s)?'"'+s.replace(/"/g,'""')+'"':s}
async function exportCSV(){
  const sh=shift();
  const all=Object.values(S.parts);let min=null,max=null;all.forEach(p=>Object.keys(p.schedule||{}).forEach(d=>{if(!min||d<min)min=d;if(!max||d>max)max=d}));
  const days=[];if(min){for(let d=fromIso(min);iso(d)<=max;d=addDays(d,1))days.push(d)}
  const L=loadMap();const pre=19;const blank=n=>Array(n).fill('');
  const rows=[['Планування токарки ЧПУ УІС'],[],[],['Тривалість зміни',fmt(sh)],
    blank(pre).concat(days.map(ddmm)),
    blank(pre).concat(days.map(d=>{const k=iso(d);return fmt(ceil1((L[k]||{}).s1||0))+'/'+fmt(capOf(k,'С1'))})),
    blank(pre).concat(days.map(d=>{const k=iso(d);return fmt(ceil1((L[k]||{}).s2||0))+'/'+fmt(capOf(k,'С2'))})),
    ['№','Креслення','Позиція','Найменування','','К-сть, шт. план','К-сть факт шт.','Виготовлено раніше','Налагодження, хв','Норма часу ЧПУ, хв','','','Загальний час, хв +2%','Загальний час, год','Розплановано','Різниця','Потреба днів','UIS / Сторожук','Примітка'].concat(days.map(()=>''))];
  const groups=ordersSorted().map(o=>({o,ps:partsOf(o.id)}));const orph=orphanParts();if(orph.length)groups.push({o:{name:'Без замовлення'},ps:orph});
  groups.forEach(g=>{rows.push([g.o.name]);g.ps.forEach((p,i)=>{const c=calcPart(p,sh);
    rows.push([i+1,p.drawing,p.position,p.name,'',p.qtyPlan,p.qtyFact,p.qtyPrev,p.setupMin,p.normMin,'','',c.hasPlan?fmt(c.totalMin):'',c.hasPlan?fmt(c.totalH):'',c.ext?'-':fmt(c.T)+'/'+fmt(c.P),c.ext?'-':fmt(c.diff),c.ext?'-':fmt(c.days),p.executor,p.note].concat(days.map(d=>{const e=(p.schedule||{})[iso(d)];return e?(normMachine(e.m)==='СТ'?'СТ '+fmt(num(e.q))+' шт':e.m+' '+fmt(num(e.h))):''})))})});
  const text='﻿'+rows.map(r=>r.map(csvCell).join(',')).join('\r\n');
  const name='tokarka-plan-'+TODAY_ISO+'.csv';
  try{const dl=window.claude&&window.claude.use?await window.claude.use('downloads'):null;
    if(!dl){downloadText(name,text,'text/csv;charset=utf-8');toast('Файл збережено');return}
    await dl.save({filename:name,data:text});toast('Файл збережено')}
  catch(e){toast(e&&e.code==='declined'?'Збереження скасовано':'Не вдалося зберегти файл')}
}

// ===== toast =====
let tt=null;function toast(msg){let t=document.querySelector('.toast');if(!t){t=document.createElement('div');t.className='toast';t.setAttribute('role','status');document.body.appendChild(t)}t.textContent=msg;clearTimeout(tt);tt=setTimeout(()=>t.remove(),2600)}

// ===== events =====
const board=$('board');
let suppressClick=false;
// Hover hint on empty day cells (like the «+» in UIS PLAN): faint cell highlight + «+» that fades/rotates in.
let hov=null,hovKey='',hovHead=null;
function hideHov(){if(hov){hov.remove();hov=null}hovKey='';if(hovHead){hovHead.classList.remove('hl');hovHead=null}}
board.addEventListener('pointermove',e=>{
  if(S.drag||!S.canWrite||e.pointerType==='touch'){hideHov();return}
  const tl=e.target.closest('.tl[data-pid]');
  if(!tl||e.target.closest('.blk')){hideHov();return}
  const DW=WIDTHS[S.width]||40;const r=tl.getBoundingClientRect();const i=Math.floor((e.clientX-r.left)/DW);
  if(i<0||i>=S.weeks*7){hideHov();return}
  const day=iso(addDays(S.start,i));const p=S.parts[tl.dataset.pid];
  if(!p||(p.schedule||{})[day]){hideHov();return}
  const key=p.id+'|'+day;if(key===hovKey&&hov&&hov.isConnected)return;
  hideHov();hovKey=key;
  hov=document.createElement('div');hov.className='hov';hov.style.left=(i*DW+2)+'px';hov.style.width=(DW-4)+'px';
  hov.innerHTML='<svg viewBox="0 0 12 12" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round"><path d="M6 2v8M2 6h8"/></svg>';
  tl.appendChild(hov);
  hovHead=board.querySelector('.dcell[data-day="'+day+'"]');if(hovHead)hovHead.classList.add('hl');
});
board.addEventListener('pointerleave',hideHov);
board.addEventListener('pointerdown',hideHov);

board.addEventListener('pointerdown',e=>{
  const b=e.target.closest('.blk');if(!b||!S.canWrite||e.button!==0)return;
  e.preventDefault();closePop();
  const kind=e.target.closest('.rh')?'end':'move';
  S.drag={pid:b.dataset.pid,day:b.dataset.day,kind,x0:e.clientX,scroll0:board.scrollLeft,delta:0,moved:false};
  board.setPointerCapture(e.pointerId);
  board.classList.add(kind==='end'?'resizing':'dragging');
});
board.addEventListener('pointermove',e=>{
  const d=S.drag;if(!d)return;
  const DW=WIDTHS[S.width]||40;const dx=e.clientX-d.x0+board.scrollLeft-d.scroll0;
  if(!d.moved&&Math.abs(dx)<4)return;d.moved=true;
  const delta=Math.round(dx/DW);if(delta===d.delta)return;
  d.delta=delta;render();
});
function endDrag(e,cancel){
  const d=S.drag;if(!d)return;S.drag=null;board.classList.remove('dragging','resizing');
  try{if(e.pointerId!=null)board.releasePointerCapture(e.pointerId)}catch(_){}
  suppressClick=true;setTimeout(()=>{suppressClick=false},0);
  if(cancel){render();return}
  if(!d.moved){render();dayPop(d.pid,d.day,e.clientX,e.clientY);return}
  const p=S.parts[d.pid];const r=dragSchedule(p.schedule,d.day,d.delta,d.kind);
  if(!d.delta||JSON.stringify(r.sch)===JSON.stringify(p.schedule||{})){render();return}
  putPart({...p,schedule:r.sch});render();
  const first=r.days[0],last=r.days[r.days.length-1];
  toast(d.kind==='end'?'Тривалість: '+r.days.length+' дн. (до '+ddmm(fromIso(last))+')':'Перенесено: '+ddmm(fromIso(first))+(first!==last?' — '+ddmm(fromIso(last)):''));
}
board.addEventListener('pointerup',e=>endDrag(e,false));
board.addEventListener('pointercancel',e=>endDrag(e,true));
document.addEventListener('keydown',e=>{if(e.key==='Escape'&&S.drag)endDrag(e,true)},true);
board.addEventListener('click',e=>{
  if(suppressClick)return;
  const a=e.target.closest('[data-act]');
  if(a){const act=a.dataset.act,oid=a.dataset.oid;
    if(act==='toggle'){S.collapsed.has(oid)?S.collapsed.delete(oid):S.collapsed.add(oid);lsSet('collapsed',[...S.collapsed]);render()}
    else if(act==='edit-order'){if(oid!=='__none')orderModal(oid)}
    else if(act==='order-menu'){const r=a.getBoundingClientRect();orderMenu(oid,r.left,r.bottom)}
    else if(act==='add-part')partModal(null,oid,a.dataset.nid||'');
    else if(act==='add-node')nodeModal(null,oid);
    else if(act==='edit-node')nodeModal(a.dataset.nid);
    else if(act==='node-menu'){const r=a.getBoundingClientRect();nodeMenu(a.dataset.nid,r.left,r.bottom)}
    else if(act==='edit-part')partModal(a.dataset.pid);
    else if(act==='import')importModal();
    else if(act==='new-order')orderModal(null);
    else if(act==='demo'){replaceAll(makeDemo(TODAY))}
    return}
  if(e.target.closest('.blk'))return;
  const lc=e.target.closest('.lcell');if(lc){capPop(lc.dataset.load,lc.dataset.day,e.clientX,e.clientY);return}
  const tl=e.target.closest('.tl[data-pid]');
  if(tl){const DW=WIDTHS[S.width]||40;const r=tl.getBoundingClientRect();const i=Math.floor((e.clientX-r.left)/DW);const d=iso(addDays(S.start,i));
    if(!S.canWrite&&!(S.parts[tl.dataset.pid].schedule||{})[d])return;dayPop(tl.dataset.pid,d,e.clientX,e.clientY)}
});
document.addEventListener('mousedown',e=>{if(pop&&!pop.contains(e.target)&&!e.target.closest('.blk,.tl,.lcell,.more'))closePop()});
document.addEventListener('keydown',e=>{if(e.key==='Escape'){if(pop)closePop();else closeModal()}});
board.addEventListener('scroll',()=>closePop(),{passive:true});

$('archToggle').addEventListener('click',()=>{S.archOpen=!S.archOpen;renderSide()});
$('alist').addEventListener('click',e=>{const b=e.target.closest('[data-act]');if(!b)return;const o=S.orders[b.dataset.oid];if(!o)return;
  const n=partsOf(o.id).length;
  if(b.dataset.act==='restore')confirmBox('Повернути замовлення «'+o.name+'»?','Замовлення ('+n+' дет.) повернеться на дошку з усіма вузлами, деталями і графіком та знову враховуватиметься в завантаженні станків.','Повернути',()=>{
    const x=S.orders[o.id];if(!x)return;const r={...x};delete r.archived;delete r.archivedAt;putOrder(r);S.hidden.delete(o.id);lsSet('hidden',[...S.hidden]);render();toast('«'+o.name+'» повернуто з архіву')},'primary');
  else if(b.dataset.act==='arch-del')confirmBox('Видалити «'+o.name+'» назавжди?','Замовлення разом з усіма вузлами, деталями ('+n+') і графіком буде видалено безповоротно. Цю дію не можна скасувати.','Видалити назавжди',()=>{deleteOrder(o.id);toast('Замовлення видалено назавжди')});
});
$('olist').addEventListener('click',e=>{const b=e.target.closest('[data-act]');if(!b)return;
  if(b.dataset.act==='all'){if(S.hidden.size)S.hidden=new Set();else S.hidden=new Set(activeOrders().map(o=>o.id))}
  else{const id=b.dataset.oid;S.hidden.has(id)?S.hidden.delete(id):S.hidden.add(id)}
  lsSet('hidden',[...S.hidden]);render()});
$('addOrder').addEventListener('click',()=>orderModal(null));
$('navImport').addEventListener('click',()=>{$('app').classList.remove('nav-open');importModal()});
$('navUsers').addEventListener('click',()=>{$('app').classList.remove('nav-open');usersModal()});
$('navSettings').addEventListener('click',()=>{$('app').classList.remove('nav-open');settingsModal()});
$('navPlan').addEventListener('click',()=>$('app').classList.remove('nav-open'));
$('menuBtn').addEventListener('click',()=>$('app').classList.toggle('nav-open'));
$('scrim').addEventListener('click',()=>$('app').classList.remove('nav-open'));
$('bannerImport').addEventListener('click',importModal);
armed($('bannerClear'),()=>{if(!S.isAdmin)return;Object.values(S.parts).filter(p=>p.demo).forEach(p=>delPart(p.id));Object.values(S.orders).filter(o=>o.demo).forEach(o=>delOrder(o.id));Object.values(S.nodes).filter(n=>n.demo).forEach(n=>delNode(n.id));S.settings={...S.settings,demo:false};putSettings();render();toast('Приклад видалено')},{title:'Очистити приклад?',text:'Демонстраційні замовлення, вузли й деталі буде видалено. Ваші власні дані не зачіпаються.',ok:'Очистити приклад'});
const shiftView=w=>{S.start=addDays(S.start,w*7);render()};
$('prev').addEventListener('click',()=>shiftView(-2));
$('next').addEventListener('click',()=>shiftView(2));
$('todayBtn').addEventListener('click',()=>{S.start=addDays(mondayOf(TODAY),-7);render();board.scrollLeft=0});
$('monthBtn').addEventListener('click',()=>{S.start=mondayOf(new Date(TODAY.getFullYear(),TODAY.getMonth(),1,12));render();board.scrollLeft=0});
$('weeksSel').addEventListener('change',e=>{S.weeks=+e.target.value;lsSet('weeks',S.weeks);render()});
$('widthSel').addEventListener('change',e=>{S.width=e.target.value;lsSet('width',S.width);render()});
let st=null;$('search').addEventListener('input',e=>{clearTimeout(st);st=setTimeout(()=>{S.q=e.target.value.trim();render()},150)});
let rw=window.innerWidth;window.addEventListener('resize',()=>{if((rw<=820)!==(window.innerWidth<=820)){rw=window.innerWidth;render()}});

// ===== boot =====
render();
if(window.claude&&typeof window.claude.use==='function'){
  Promise.all([window.claude.use('db'),window.claude.use('user')]).then(([db,user])=>{if(db)startDb(db,user);else startLocal()}).catch(()=>startLocal());
}else if(/^https?:$/.test(location.protocol))startServer();
else startLocal();
</script>

</body>
</html>
