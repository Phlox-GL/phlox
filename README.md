
Phlox in calcit-js
----

> Pixi.js DSL in Calcit with hot code swapping, inspired by Virtual DOMs. Currently only a small subset of Pixi.js features is supported.

Previews http://r.tiye.me/Phlox-GL/phlox/ .

Browse `calcit.cirru` online in <a href="https://repo.calcit-lang.org/calcit-viewer/?repo=Phlox-GL/phlox" target="_blank" rel="noopener noreferrer">Calcit Viewer</a>.

### 0.14.0 使用者影响

升级至 Calcit **`>=0.80.6`**（本地配对 `@calcit/procs` **0.80.7**），引入基于名义 Trait 的多态接口与本地状态 Hook，并保持全部既有 Phlox API 100% 向后兼容：

- **`phlox.schema/PhloxTransformable`**（已为 `PhloxElement` 实现）：支持链式不可变变换方法 `.at`、`.with-position`、`.with-alpha`、`.with-rotation`、`.with-scale`，可直接用 `-> (circle ...) (.at 120 80) (.with-alpha 0.8)` 组合图元。
- **`phlox.schema/PhloxPlugin`**（`.ui`）与 `render-plugin`：统一交互式画布 Hook 与自定义插件的视图投影契约（对象安全，支持 `:where` 单态化及 `dyn:box` 异构集合）。
- **`phlox.hooks`**：新增类型化本地状态槽 `PhloxStateSlot<S>`（实现 `PhloxStateSlotOps`：`.get` / `.cursor` / `.set!` / `.update!` / `.reset!`）、`make-state-slot`、`use-state`、`use-number`、`use-toggle`、`use-point`、`use-string`、`bind-states-op`、`dispatch-state!`，以及名义选项构建器 `SliderOptions`（实现 `Emptyable` 与 `.with-*` 链式方法）、`slider-options`、`SliderHook`（实现 `PhloxPlugin`）与 `use-slider`。

### 0.13.0 使用者影响

`PathOp` 新增 `:begin-fill`，接收数字颜色和透明度，用于构造类型化填充路径。直接穷尽匹配 `PathOp` 的调用方需要增加此分支；原 `g :begin-fill` 行为不变。

### 0.12.0 使用者影响

`PathOp` 新增无参数的 `:end-fill` 和包含连接、端点样式的 `:line-style-with`。后者使用具名 `LineJoin` / `LineCap`，支持渲染器已有的连接和端点选项。直接穷尽匹配 `PathOp` 的调用方需要增加对应分支；既有 `g` 和 `:line-style` 的行为保持。

### 0.11.0 使用者影响

`PathOp` 新增三次贝塞尔变体，直接穷尽匹配该枚举的调用方需要增加 `:bezier-to` 分支。`path-graphics-with` 支持保留角度、旋转等原有 graphics 属性并传入类型化路径；`ops` 参数覆盖同名属性。既有 `path-graphics` 和 `g` 接口保持。请重新安装依赖并生成 JS。

### 当前工具链与使用者影响

0.13.20 配对 Calcit CLI / `@calcit/procs` **0.79.0**、Touch Control **0.0.68**、Pointed Prompt **0.0.56** 和 JS-FFI **0.2.55**；上述依赖均已发布正式标签。已发布 0.13.8 配对 Calcit 0.61.0，0.13.7 配对 Calcit 0.60.1，0.13.0 继续配对 Calcit 0.45.1、Touch Control 0.0.45、Pointed Prompt 0.0.32 和 JS-FFI 0.2.24。旋转滑块在未提供标签时保持无文字，有标签时正常显示，避免启动时报错。升级后重新安装依赖、生成 JS 并刷新。无参数的 `close-path`、`end-fill`、`begin-hole`、`end-hole` 可直接通过 `g` 使用。

`phlox.keyboard/wrap-event` 的 Map 值改为 `KeyboardEventValue` union：原始 DOM 事件、String、Number 或 Bool。`handle-event` 用泛型保留调用方传入的 Map 值类型；字段与运行行为不变，直接使用这些函数的调用方可按实际类型处理值。

`PathOp :directed-arc-radians` 接收圆心、半径、起止弧度及逆时针标志；已有 `:arc` 和 `:directed-arc` 仍接收角度。直接穷尽匹配 `PathOp` 的调用方需要处理新增变体。

渲染差分的内部 `phlox.util.lcs` 现在使用 `LcsState<K>` 和 `ChildChange<K>`。直接调用内部差分工具时，用 `(lcs-state-0)` 初始化并按结构体字段读取结果。

`render!` 的根节点参数是具名 `PhloxElement`。用 `container` 或其他 Phlox 构造函数生成根节点。升级后请完整刷新页面，以重新初始化渲染器持有的根节点状态。

各图元渲染函数返回明确的 `PixiDisplayHost`，绘制入口也使用该宿主类型。绘图和事件属性按实际 `Option` 形状传递。列表首尾读取保留泛型元素类型，缩放仍用 `Scale` union 校验单值和双轴列表。

CI 的 Circling Tree 消费者夹具使用 0.44.0 的固定提交，临时迁移至 0.62.0-alpha.5 并链接本地 Phlox 候选。

### 历史 0.9.2 使用者影响

配对正式 Calcit CLI / `@calcit/procs` 0.35.1、Touch Control 0.0.38、Pointed Prompt 0.0.26 与 JS-FFI 0.2.13。升级时重新解析完整依赖图并生成 JS。

直接构造 `PhloxElement` 时，名称须为 Tag，子节点须使用原来的成对列表。通过 `create-element` 和 `create-list` 构造的组件已采用这个形状。props、子项 payload 和混合 key 仍保留开放合同。

### 历史 0.9.1 配对

CLI / `@calcit/procs` 继续配对正式 **0.34.2**。依赖图同步到已发布的 Touch Control
**0.0.37**、Pointed Prompt **0.0.25**、JS-FFI **0.2.10**；消费者需整图同步并重新生成 JS。
0.9.0 已发布；本候选须等待验收和正式 tag 后再作为发布依赖使用。

本次修复 Demo 单/多行输入：`:initial` 传实际文本，避免把 Option 枚举交给 String 解码器（[#99](https://github.com/Phlox-GL/phlox/issues/99)）。
公开类型、控件默认值、几何公式和 HUD 保持；Pixi.js 仍为 7.x；
npm `@quamolit/touch-control` 0.0.13 仅提供 CSS，与 Calcit 模块的版本独立。
原有测试、完整 strict、100 unresolved 上限和真实 Circling Tree 源码夹具均保留。
夹具固定到 Circling Tree 的 0.43 迁移提交 afea586，并明确使用本地未发布 Phlox 候选，不冒充 Caps 已发布依赖。

从旧 0.8.0 升级还需注意 0.9.0 的既有行为：裸 nil 与 Option :none 的 prop 按缺省处理，
Option :some v 保留显式值；移除 alpha/angle/rotation 会复位为 1/0/0。
Scale 为 Number / List Number，保留列表 first/last 和空列表默认值，不要求列表恰好两个元素；
DrawMode 为 Tag / Number。非法 scale 由受检解码拒绝并记录 unknown scale。
Pointed Prompt 的提交路径检查实际 DOM value；缺失或非 String 的值仍报错。

既有 88 处 unsafe 与开放宿主/状态边界尚未清零；图形操作 `g` 的 List Dynamic 合同见
[#97](https://github.com/Phlox-GL/phlox/issues/97)，不以伪泛型或含 Dynamic 的 union 隐藏。
重绘后的静态标签可见性风险（IAB 与普通 Chrome 均有观察）按 [#71](https://github.com/Phlox-GL/phlox/issues/71) 跟踪；
Circling Tree 的 Chord shuffle TODO 按该项目 #60 跟踪，不属于本轮修复。
验收结果以精确提交的 CI 和实际交互为准，不沿用历史版本的验收结论。

只维护 calcit.cirru / deps.cirru，不提交 js-out 或临时迁移脚本。
开发分别运行 `yarn dev` 和 `calcit calcit.cirru js -w`。

### 前端 COS/CDN 部署

COS Action 1.2.0 使用原 public-base-url 和内置 verify。PR 前端资源按仓库/PR/run/attempt 隔离，不部署生产；fork 不上传，同仓缺少 secrets 时保持原提示/跳过策略。原生产 COS/rsync 路径、SSH host key 和队列门禁不变，合并会触发 Demo 部署，不表示允许合并或部署下游业务项目。项目源码未变不代表所有消费者、浏览器或平台已验收；结果以精确提交 CI 和实际交互为准。

### Usage

`render!` to add canvas to `<body/>`:

```cirru
ns app.main
  :require
    phlox.core :refer $ hslx render! rect text

defn comp-demo ()
  rect
    {}
      :position $ [] 800 40
      :size $ [] 60 34
      :fill $ hslx 40 80 80
      :on $ {}
        :pointertap $ fn (e d!) (d! (:: :demo))
    text $ {}
      :text "|Demo"
      :position $ [] 808 44
      :style $ {}
        :fill (hslx 120 80 20)
        :font-size 18
        :font-family "|Josefin Sans"

defn dispatch! (op)
  println op
  &unit

defn main ()
  render! (comp-demo) dispatch! ({})

defn reload! ()
  render! (comp-demo) dispatch! $ {} (:swap? true)
```

Notice that Phlox uses `:pointertap` instead of `:click` for touch screen support.

### Global keyboard events

Phlox supports a naive global event system for listening to keyboard events from elements:

```cirru
:on-keyboard $ {}
  :down $ fn (e dispatch!)
  :press $ fn (e dispatch!)
  :up $ fn (e dispatch!)
```

Phlox currently uses Pixi.js 7.x. Pointer handlers receive `(event dispatch!)`; `dispatch!` receives one operation, for example `(:: :demo)` or `(:: :states cursor data)`.

### Spec

Add a container:

```cirru
{}
  :position $ [] 1 1
  :pivot $ [] 0 0
  :rotation 0
  :alpha 1
  :on $ {}
    :pointertap (fn ())
  :on-keyboard $ {}
    :down (fn ())
```

Draw a circle:

```cirru
{}
  :position $ [] 1 1
  :radius 1
  :line-style $ {}
    :width 2
    :color 0x000001
    :alpha 1
  :fill 0x000001
  :on $ {}
    :pointertap (fn ())
  :alpha 1
  :on-keyboard $ {}
    :down (fn ())
```

Draw a rectangle:

```cirru
{}
  :position $ [] 1 2
  :size $ [] 1 1
  :line-style $ {}
    :width 2
    :color 0x000001
    :alpha 1
  :fill 0x000001
  :on $ {}
    :pointertap (fn ())
  :radius 1
  :rotation 1
  :pivot $ [] 1 2
  :alpha 1
  :on-keyboard $ {}
    :down (fn ())
```

Draw text:

```cirru
{}
  :text "demo"
  :position $ [] 1 1
  :pivot $ [] 0 0
  :rotation 0
  :alpha 1
  :style $ {}
    :fill "|red"
    :font-size 14
    :font-family "|Hind"
  :on-keyboard $ {}
    :down (fn ())
```

> `:align :center` is handled via special logic, need deeper investigation.

Draw graphics(use `phlox.core/g` for validations):

```cirru
{}
  :ops $ []
    g :move-to $ [] 1 1
    g :line-to $ [] 2 2
    g :line-style $ {}
    g :begin-fill $ {} (:color "red")
    g :end-fill nil
    g :close-path nil
    g :arc-to $ {} (:p1 $ [] 200 200) (:p2 $ [] 240 180) (:radius 90)
    g :arc $ {} (:center $ [] 260 120) (:radius 40) (:angle $ [] 70 60) (:anticlockwise? false)
    g :bezier-to $ {} (:p1 $ [] 400 500) (:p2 $ [] 300 200) (:to-p $ 600 300)
    g :quadratic-to $ {} (:p1 $ [] 400 100) (:to-p $ [] 500 400)
  :position $ [] 1 1
  :pivot $ [] 1 2
  :rotation 0
  :alpha 1
  :on $ {}
    :pointertap (fn ())
  :on-keyboard $ {}
    :down (fn ())
```

Notice that Pixi.js takes colors in hex numbers. `phlox.core/hslx` is added for convenience.

### Components

`phlox.comp.button/comp-button` provides a clickable button:

```cirru
comp-button $ {}
  :text "|DEMO BUTTON"
  :position $ [] 100 0
  :align-right? false
  :on $
    :pointertap (fn (e d!) (js/console.log "|pointertap event" e d!))

comp-button $ {}
  :text "|Blue"
  :position $ [] 100 60
  :color (hslx 0 80 70)
  :fill (hslx 200 80 40)

comp-button $ {}
  :text "|Quick pointertap"
  :position $ [] 100 0
  :on-pointertap $ fn (e d!) (js/console.log "|pointertap event" e d!)
```

`phlox.comp.slider/comp-slider` provides a little slider bar of a number, changes on dragging:

```cirru
comp-slider (>> states :c) $ {}
  :value (:c state)
  :unit 10
  :min 1
  :max 10
  :round? true
  :position $ [] 20 120
  :fill (hslx 50 90 70)
  :color (hslx 200 90 30)
  :on-change $ fn (value d!) (d! cursor (assoc state :c value))
```

Also `comp-slider-point` is a minimal version for `comp-slider`, it does not accept `:title`s.

`comp-spin-slider` support change value via touch and spin:

```cirru
comp-spin-slider (>> states :c) $ {}
  :value (:c state)
  :unit 10
  :min 1
  :max 10
  :position $ [] 20 120
  :fill (hslx 50 90 70)
  :color (hslx 200 90 30)
  :fraction 1
  :on-change $ fn (value d!) (d! cursor (assoc state :c value))
  :on-move $ fn (pos d!) (d! cursor (assoc state :pos pos))
```

`phlox.comp.drag-point/comp-drag-point` provides a point for dragging:

```cirru
comp-drag-point (>> states :p3) $ {}
  :position (:p3 state)
  :unit 0.4
  :title "|DEMO"
  :radius 6
  :fill (hslx 0 90 60)
  :alpha 1
  :color (hslx 0 0 50)
  :hide-text? false
  :on-change $ fn (position d!) (d! cursor (assoc state :p3 position))
```

`phlox.comp.switch/comp-switch` provides a switch button:

```cirru
comp-switch $ {}
  :value (:value state)
  :position $ [] 100 20
  :title "|Custom title"
  :on-change $ fn (value d!) (d! cursor (assoc state :value value))
```

`phlox.comp.messages/comp-messages` for rendering messages:

```cirru
comp-messages $ {}
  :messages (:messages state)
  :position $ [] 16 (- js/window.innerWidth 16)
  :color (hslx 0 0 50)
  :fill (hslx 0 0 30)
  :bottom? false
  :on-pointertap (fn (message d!))
```

`phlox.comp.arrwo/comp-arrow` for arrows:

```cirru
comp-arrow (>> states :demo1)
  {}
    :from $ :from state
    :to $ :to state
    :width 2
    :arm-length 8
    :on-change $ fn (from to d!)
      d! cursor $ assoc state :from from :to to
```

### Polymorphic Hooks & Transformable (`phlox.hooks` & `phlox.schema`)

Fluent immutable transforms on `PhloxElement` via `PhloxTransformable`:

```cirru
->
  circle $ {} (:radius 12) (:fill (hslx 200 80 60))
  .at 120 80
  .with-alpha 0.8
  .with-rotation 0.5
  .with-scale 1.2
```

Typed local state slots and nominal `SliderOptions` + `use-slider` (`PhloxPlugin`):

```cirru
ns app.demo
  :require
    phlox.core :refer $ >> container
    phlox.hooks :refer $ use-number use-toggle use-slider slider-options

defn comp-panel (states)
  let
      gain $ use-number states :gain 40
      slider $ use-slider (>> states :gain-slider)
        -> (slider-options)
          .with-title |Gain
          .with-value (.get gain)
          .with-unit 0.5
          .with-min 0
          .with-max 100
          .with-position $ [] 20 0
          .with-on-change $ fn (v d!)
            .set! gain d! v
    -> (container ({}) (.ui slider))
      .at 100 100
```

### Cursor and states

`>>` for branching states:

```cirru
phlox.core/>> state :a
```

`update-states` for handling states change, used in updater:

```cirru
phlox.cursor/update-states store $ [] cursor op-data
```

### Text input

To interact with text input:

```cirru
phlox.input/request-text! e $ {}
  :placeholder "|text.."
  :initial "|demo"
  :textarea? false
  :style $ {}
  fn (result) (println "|got:" result)
```

### Complex number

`phlox.complex` contains several util functions to work with complex numbers like `[x y]`.

- `add`, adds two complex numbers
- `minus`, adds one to another
- `times`, mutiply two complex numbers
- `rebase`, actualy "divide", renamed since naming collision.
- `divide-by`, divide by scalar number `x`.
- `rand-point`, returns a random `[x y]`, takes 1 or 2 arguments

### Workflow

Workflow https://github.com/Quamolit/phlox-workflow

### License

MIT
