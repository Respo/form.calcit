
Respo Form
----

在线浏览源码：<a href="https://repo.calcit-lang.org/calcit-viewer/?repo=Respo/form.calcit" target="_blank" rel="noopener noreferrer">Calcit Viewer</a>

### 使用者影响

模块 **0.1.0** 基于 Respo **0.21.0**（多态 `respo.hooks` 架构）、Respo UI **0.17.0**、Reel **0.12.0** 与 Alerts **0.15.0**。

`form.core/use-form` 与 `FormPlugin` 现已完全构建于 `respo.hooks/use-state`（`StateSlot`）与多态状态派发契约之上：
- 宿主应用在根部通过 `reel.typed/bind-reel-states` 或 `respo.hooks/bind-states-op` 绑定一次状态构造器后，`use-form`、`comp-form` 与 `:select-popup` 菜单均可多态派发任意宿主应用自身的 `Op`（不再硬编码绑定 `form.types/Op`）。
- `FormPlugin` 实现 `respo.hooks/RespoPlugin`（`.ui`）与 `form.core/FormPluginOps`（`.values`、`.cursor`、`.get-field`、`.set-field!`、`.reset!`），同时 100% 兼容原有 `FormPluginTrait`（`.render`、`.reset`、`form.core/form-plugin-get`）。
- `:select-popup` 基于 Alerts **0.15.0** 的具名 `modal-menu-options`（`.with-title` / `.with-items` / `.with-on-result`）与 `use-modal-menu` + `.ui`。

### Demo 存档恢复失败

无法解析或不符合store形状时，保留原 `Ignored_invalid_saved_state` HUD，但该会话
不启用60秒定时保存和离页保存，后续编辑也不自动保存，避免默认状态覆盖原文。
修复为有效存档后仍须重新启动，或在无存档状态重新启动，才恢复自动保存；同一失败会话不会因外部修复存档而重新注册保存。没有新增清空/修复按钮。
无存档或恢复成功时保留原60秒周期、离页保存、key和序列化格式。
坏存档保护的历史验收见 [#18](https://github.com/Respo/form.calcit/issues/18)。

### 公开边界

字段名为 Tag，值和自定义 renderer 载荷可异构。renderer 和修改函数的参数顺序及回调合同沿用，
计数器先检查数值再递增。保留完整 strict、原 Node 回归和零 unsafe、dynamic-method、deprecated 门禁。

Demo http://repo.respo-mvc.org/form.calcit/ .

### Hooks plugin API

to define form items:

```cirru
ns app.form $ :require
  form.schema :refer $ FormItem FormOption FormOptions
  respo.core :refer $ div <>
  respo-ui.core :refer $ hsl

def form-items $ []
  FormItem (:type :input) (:name :name) (:label |Name)
    :required? $ Some true
    :placeholder $ Some "|a name"
    :options None
    :render None
  FormItem (:type :input) (:name :place) (:label |Place)
    :required? None
    :placeholder $ Some "|a place"
    :options None
    :render None
  FormItem (:type :select-popup) (:name :kind) (:label |Kind)
    :required? None
    :placeholder $ Some "|Nothing selected"
    :render None
    :options $ Some $ []
      FormOption (:value :a) (:title |A)
      FormOption (:value :b) (:title |B)
  FormItem (:type :custom) (:name :custom) (:label |Counter)
    :required? None
    :placeholder None
    :options None
    :render $ Some $ fn (value item modify-form! state)
      hint-fn $ Fn Dynamic form.schema/FormItem
        Fn
          Fn Dynamic $ -> Unit
          Map Tag Dynamic
          -> Unit
        Map Tag Dynamic
        -> respo.schema/Element
      div
        {}
          :style $ {} (:cursor :pointer) (:padding "\"0px 8px")
            :background-color $ hsl 0 0 90
          :on-click $ fn (e d!)
            hint-fn $ Fn (Map Tag Dynamic)
              Fn Dynamic $ -> Unit
              -> Unit
            modify-form! d! $ {}
              :name $ :name item
              :value $ let
                  counter $ or value 0
                if (number? counter) (inc counter) (raise |invalid-counter-value)
        <> $ str $ or value 0
```

to use APIs:

```cirru.no-check
;; bind root states once at container root (works with any host app Op)
let
    states $ bind-reel-states reel $ fn (cursor data)
      AppOp :states cursor data
    form-plugin $ use-form (>> states :profile) items

;; render Component via RespoPlugin (.ui), or Element via legacy .render
.ui form-plugin
.render form-plugin

;; read all form values or a single field
.values form-plugin
.get-field form-plugin :name

;; update a single field or reset form state polymorphically
.set-field! form-plugin :name |Alice d!
.reset! form-plugin d!
.reset! form-plugin d! $ Some $ {} (:name "|specified name")
```

### Component style API

With buttons inside the component:

```cirru.no-check
comp-form (>> states :form-example) form-items ({})
  fn (form) (println |form form)
  FormOptions $ :on-cancel $ Some
    fn () $ println |cancel
```

### Workflow

Current source: formal Calcit / `@calcit/procs` 0.32.1, Node.js 24, Yarn 4.18.0.
Only `calcit.cirru` and `deps.cirru` are maintained; retired snapshots are forbidden in CI.

```sh
caps --strict --ci
yarn install --immutable
caps verify --toolchain
calcit calcit.cirru --check-only --all-defs
calcit fix --workflow strict --verify
calcit calcit.cirru js
yarn vite build
mode=dev node --test scripts/form-regression.test.mjs
```

CI uploads only frontend `dist` assets to COS, uses an absolute CDN base URL,
and verifies public resources with cos-upload-action v1.2.0. PR asset paths use
`pr/<number>/<run-id>/<attempt>/`; each PR has its own queue, separate from the production queue.
The production prefix and original server rsync source/destination are unchanged.
Public upload verification uses the action's existing `public-base-url`, without
an additional checker. Missing PR credentials do not prove upload succeeded.

Actions 使用与原SHA对应的精确正式tag，接受可移动tag风险。不新增脚本、concurrently
或compiler fix规则。源码只维护calcit.cirru/deps.cirru，旧tag内容保持。

https://github.com/calcit-lang/respo-calcit-workflow

### License

MIT
