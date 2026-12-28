
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |phlox
  :entries $ {} $ :default
    {} (:init-fn 'phlox.app.main/main!) (:reload-fn 'phlox.app.main/reload!) (:target :browser)
      :modules $ []
  :files $ {}
    'phlox.app.comp.drafts $ %{} 'FileEntry
      :defs $ {} $ 'comp-drafts
        %{} 'CodeEntry
          :code $ quote $ defn comp-drafts (x)
            container
              {}
                :position $ [] 100 100
                :rotation 0
              circle $ {}
                :position $ [] 200 100
                :radius 40
                :line-style $ {} (:width 4)
                  :color $ hslx 0 80 50
                  :alpha 1
                :fill $ hslx 160 80 70
                :on $ {} $ :pointertap
                  fn (event dispatch!)
                    fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
                    dispatch! :add-x None
              rect
                {}
                  :position $ [] 40 40
                  :size $ [] 50 50
                  :line-style $ {} (:width 4)
                    :color $ hslx 0 80 50
                    :alpha 1
                  :fill $ hslx 200 80 80
                  :on $ {} $ :pointertap
                    fn (e dispatch!)
                      fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
                      dispatch! :add-x None
                  :rotation $ + 1 $ * 0.1 x
                  :pivot $ [] 0 0
                text $ {}
                  :text $ str "|Text demo:"
                    + 1 $ * 0.1 x
                    , &newline |pivot $ to-lispy-string
                      {} (:x 100) (:y 100)
                  :style $ {} (:font-family |Menlo) (:font-size 12)
                    :fill $ hslx 200 80 90
                    :align :center
              text $ {}
                :text $ str "|Text demo:" x
                :style $ {} (:font-family |Menlo) (:font-size 12)
                  :fill $ hslx 200 80 $ + 80
                    * 20 $ phlox.core/ffi-random
                  :align :center
                :alpha 1
              create-list :container ({})
                -> (range 20)
                  map $ fn (idx)
                    phlox.core/child-pair idx $ text $ {}
                      :text $ str idx
                      :style $ {} (:font-family "|Helvetica Neue") (:font-weight 300) (:font-size 14)
                        :fill $ hslx 200 10 $ + 40 (* 4 idx)
                      :position $ []
                        + 200 $ * idx 20
                        + 140 $ * idx 10
                      :rotation $ * 0.1 $ + idx x
              graphics $ {}
                :ops $ []
                  g :line-style $ {} (:width 4)
                    :color $ hslx 200 80 80
                    :alpha 1
                  g :begin-fill $ {} $ :color (hslx 0 80 20)
                  g :move-to $ []
                    + (* 20 x) 100
                    , 200
                  g :line-to $ []
                    + (* 20 x) 400
                    , 400
                  g :line-to $ []
                    - 500 $ * 20 x
                    , 300
                  g :close-path
                :rotation 0.1
                :pivot $ [] 0 100
                :alpha 0.5
                :on $ {} $ :pointertap
                  fn (e dispatch!)
                    fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
                    println |clicked
              rect $ {}
                :position $ [] 400 40
                :size $ [] 20 20
                :fill $ hclx 240 100 60
              image $ {} (:url |https://cdn.tiye.me/logo/quamolit.png)
                :size $ [] 100 100
                :position $ [] 400 -100
                :on $ {} $ :pointertap
                  fn (e d!)
                    fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
                    println "|click on image"
          :schema $ quote $ Fn Number (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.app.comp.drafts $ :require
          phlox.core :refer $ g hslx hclx rect circle text container graphics create-list image
    'phlox.app.comp.keyboard $ %{} 'FileEntry
      :defs $ {} $ 'comp-keyboard
        %{} 'CodeEntry
          :code $ quote $ defn comp-keyboard (on? counted)
            let
                kb-events $ if on?
                  {}
                    :down $ phlox.core/on-fn $ fn (e d!) (d! :counted None)
                    :up $ phlox.core/on-fn $ fn (e d!) (println :up)
                  assert-type ({}) (Map Tag phlox.schema/PhloxEventHandler)
              container
                {} $ :position $ [] 120 200
                container
                  {} $ :position $ [] 0 0
                  rect $ {}
                    :position $ [] 0 0
                    :size $ [] 160 40
                    :fill $ hslx 0 0 50
                    :on $ {} $ :pointertap
                      phlox.core/on-fn $ fn (e d!) (d! :toggle-keyboard None)
                  text $ {}
                    :text $ str "|Toggle: " on?
                    :position $ [] 4 8
                    :style $ {} (:font-size 16)
                      :fill $ hslx 0 0 100
                text $ {}
                  :text $ str "|Counted: " counted
                  :position $ [] 20 60
                  :style $ {} (:font-size 16)
                    :fill $ hslx 0 0 100
                  :on-keyboard kb-events
          :schema $ quote $ Fn Bool Number (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.app.comp.keyboard $ :require
          phlox.core :refer $ g hslx rect circle text container graphics create-list
    'phlox.app.comp.slider-demo $ %{} 'FileEntry
      :defs $ {}
        'comp-slider-demo $ %{} 'CodeEntry
          :code $ quote $ defn comp-slider-demo (states)
            let
                cursor $ phlox.util/prop-cursor states
                state $ phlox.util/prop-map-or states :data $ {} (:a 40) (:b 20) (:c 10) (:d 10) (:e 10) (:f 10)
                slot-a $ use-number states :slot-a 40
                slider-a $ use-slider (>> states :a)
                  -> (slider-options)
                    .with-value $ .get slot-a
                    .with-unit 1
                    .with-position $ [] 20 0
                    .with-on-change $ fn (value d!)
                      fn-type $ Fn Number phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
                      .set! slot-a d! value
                slider-b $ use-slider (>> states :b)
                  -> (slider-options)
                    .with-value $ phlox.util/prop-number-or state :b 20
                    .with-title |Refine
                    .with-unit 0.1
                    .with-position $ [] 20 60
                    .with-on-change $ fn (value d!)
                      fn-type $ Fn Number phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
                      d! cursor $ assoc state :b value
              ->
                container ({}) (.ui slider-a) (.ui slider-b)
                  comp-slider (>> states :c)
                    {}
                      :value $ phlox.util/prop state :c
                      :unit 10
                      :position $ [] 20 120
                      :fill $ hslx 50 90 70
                      :color $ hslx 200 90 30
                      :on-change $ phlox.core/on-fn $ fn (value d!)
                        d! cursor $ assoc state :c value
                  comp-slider (>> states :d)
                    {}
                      :value $ phlox.util/prop state :d
                      :position $ [] 20 180
                      :on-change $ phlox.core/on-fn $ fn (value d!)
                        d! cursor $ assoc state :d value
                      :title |Round
                      :round? true
                  comp-slider (>> states :e)
                    {}
                      :value $ phlox.util/prop state :e
                      :position $ [] 20 240
                      :on-change $ phlox.core/on-fn $ fn (value d!)
                        d! cursor $ assoc state :e value
                      :title "|min 10"
                      :min 10
                  comp-slider (>> states :f)
                    {}
                      :value $ phlox.util/prop state :f
                      :position $ [] 20 300
                      :on-change $ phlox.core/on-fn $ fn (value d!)
                        d! cursor $ assoc state :f value
                      :title "|max 10"
                      :max 10
                .at 100 100
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'comp-slider-point-demo $ %{} 'CodeEntry
          :code $ quote $ defn comp-slider-point-demo (states)
            let
                cursor $ phlox.util/prop-cursor states
                state $ phlox.util/prop-map-or states :data $ {} (:a 40) (:b 20) (:c 10) (:d 10) (:e 10) (:f 10)
              container
                {} $ :position $ [] 120 100
                comp-slider-point (>> states :a)
                  {}
                    :value $ phlox.util/prop state :a
                    :unit 1
                    :position $ [] 20 0
                    :on-change $ phlox.core/on-fn $ fn (value d!)
                      d! cursor $ assoc state :a value
                comp-slider-point (>> states :b)
                  {}
                    :value $ phlox.util/prop state :b
                    :unit 0.1
                    :position $ [] 20 60
                    :on-change $ phlox.core/on-fn $ fn (value d!)
                      d! cursor $ assoc state :b value
                comp-slider-point (>> states :c)
                  {}
                    :value $ phlox.util/prop state :c
                    :unit 10
                    :position $ [] 20 120
                    :fill $ hslx 50 90 70
                    :color $ hslx 200 90 30
                    :on-change $ phlox.core/on-fn $ fn (value d!)
                      d! cursor $ assoc state :c value
                comp-slider-point (>> states :d)
                  {}
                    :value $ phlox.util/prop state :d
                    :position $ [] 20 180
                    :on-change $ phlox.core/on-fn $ fn (value d!)
                      d! cursor $ assoc state :d value
                    :round? true
                comp-slider-point (>> states :e)
                  {}
                    :value $ phlox.util/prop state :e
                    :position $ [] 20 240
                    :on-change $ phlox.core/on-fn $ fn (value d!)
                      d! cursor $ assoc state :e value
                    :min 10
                comp-slider-point (>> states :f)
                  {}
                    :value $ phlox.util/prop state :f
                    :position $ [] 20 300
                    :on-change $ phlox.core/on-fn $ fn (value d!)
                      d! cursor $ assoc state :f value
                    :max 10
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'comp-spin-slider-demo $ %{} 'CodeEntry
          :code $ quote $ defn comp-spin-slider-demo (states)
            let
                cursor $ phlox.util/prop-cursor states
                state $ phlox.util/prop-map-or states :data $ {} (:v1 10)
                  :pos $ [] 240 240
              container ({})
                comp-spin-slider (>> states :demo)
                  {}
                    :position $ phlox.util/prop state :pos
                    :value $ phlox.util/prop state :v1
                    :unit 1
                    :min 1
                    :fraction 1
                    :on-change $ phlox.core/on-fn $ fn (v d!)
                      d! cursor $ assoc state :v1 v
                    :on-move $ phlox.core/on-fn $ fn (pos d!)
                      d! cursor $ assoc state :pos pos
                    :label |dgemo
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.app.comp.slider-demo $ :require
          phlox.core :refer $ g hslx rect circle text container graphics create-list >>
          phlox.comp.slider :refer $ comp-slider comp-slider-point comp-spin-slider
          phlox.hooks :refer $ use-slider slider-options use-number
    'phlox.app.container $ %{} 'FileEntry
      :defs $ {}
        'TabField $ %{} 'CodeEntry
          :code $ quote $ defunion TabField Tag String
          :schema $ quote UnionDef
        'comp-arrows-demo $ %{} 'CodeEntry
          :code $ quote $ defn comp-arrows-demo (states)
            let
                cursor $ phlox.util/prop-cursor states
                state $ phlox.util/prop-map-or states :data $ {}
                  :from $ [] 100 100
                  :to $ [] 200 200
              comp-arrow (>> states :demo1)
                {}
                  :from $ phlox.util/prop state :from
                  :to $ phlox.util/prop state :to
                  :width 2
                  :arm-length 8
                  :on-change $ phlox.core/on-fn $ fn (pair d!)
                    match (phlox.util/val->list pair)
                      (:some xs)
                        let
                            from $ .unwrap-or (nth xs 0) ([] 100 100)
                            to $ .unwrap-or (nth xs 1) ([] 200 200)
                          d! cursor $ assoc (assoc state :from from) :to to
                      (:none) &unit
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'comp-buttons $ %{} 'CodeEntry
          :code $ quote $ defn comp-buttons ()
            container
              {} $ :position $ [] 100 100
              comp-button $ {} (:text "|DEMO BUTTON")
                :position $ [] 100 0
                :on $ {} $ :pointertap
                  fn (e d!)
                    fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
                    js/console.log |clicked e d!
                    , &unit
              comp-button $ {} (:text |Blue)
                :position $ [] 100 60
                :color $ hslx 0 80 70
                :fill $ hslx 200 80 40
              comp-button $ {} (:text "|Short hand pointertap")
                :position $ [] 100 120
                :on-pointertap $ fn (e d!)
                  fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
                  println |clicked
          :schema $ quote $ Fn (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'comp-container $ %{} 'CodeEntry
          :code $ quote $ defn comp-container (store)
            let
                states $ phlox.util/prop-map-or store :states $ {}
                tab $ phlox.util/prop-tag-or store :tab :mesh
              group
                {} $ :position $ [] 0 0
                comp-tabs tabs tab
                  {} $ :position $ [] 10 10
                  fn (t d!) (d! :tab t)
                match tab
                  :drafts $ comp-drafts $ phlox.util/prop-number-or store :x 0
                  :grids $ comp-grids
                  :curves $ comp-curves
                  :gradients $ comp-gradients
                  :keyboard $ comp-keyboard (phlox.util/prop-bool-or store :keyboard-on? false) (phlox.util/prop-number-or store :counted 0)
                  :buttons $ comp-buttons
                  :slider $ comp-slider-demo $ >> states :slider
                  :points $ comp-points-demo $ >> states :points
                  :switch $ comp-switch-demo $ >> states :switch
                  :input $ comp-text-input $ >> states :input
                  :messages $ comp-messages-demo $ >> states :messages
                  :slider-point $ comp-slider-point-demo $ >> states :slider-point
                  :spin-slider $ comp-spin-slider-demo $ >> states :spin-slider
                  :arrows $ comp-arrows-demo $ >> states :arrows
                  :shadow $ comp-shadow-demo
                  :mesh $ comp-mesh-demo $ >> states :mesh
                  _ $ text $ {} (:text |Unknown)
                    :style $ {}
                      :fill $ hslx 0 100 80
                      :font-size 12
                      :font-family |Helvetica
                circle $ {}
                  :position $ [] 0 0
                  :radius 10
                  :fill 0xffffff
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'comp-curves $ %{} 'CodeEntry
          :code $ quote $ defn comp-curves ()
            container ({})
              graphics $ {} $ :ops
                []
                  g :line-style $ {} (:width 2)
                    :color $ hslx 200 80 80
                    :alpha 1
                  g :move-to $ [] 0 0
                  g :line-to $ [] 100 200
                  g :arc-to $ {}
                    :p1 $ [] 200 200
                    :p2 $ [] 240 180
                    :radius 90
                  g :line-style $ {} (:width 2)
                    :color $ hslx 0 80 80
                    :join :round
                    :cap :round
                  g :arc $ {}
                    :center $ [] 260 120
                    :radius 40
                    :angle $ [] 90 270
                    :anticlockwise? false
                  g :line-style $ {} (:width 2)
                    :color $ hslx 20 80 40
                    :alpha 1
                  g :arc $ {}
                    :center $ [] 260 120
                    :radius 40
                    :angle $ [] 270 30
                    :anticlockwise? false
                  g :line-style $ {} (:width 2)
                    :color $ hslx 200 80 80
                    :alpha 1
                  g :quadratic-to $ {}
                    :p1 $ [] 400 100
                    :to-p $ [] 500 400
                  g :bezier-to $ {}
                    :p1 $ [] 400 500
                    :p2 $ [] 300 200
                    :to-p $ [] 600 300
                  g :begin-fill $ {}
                    :color $ hslx 200 80 80
                    :alpha 1
                  g :arc $ {}
                    :center $ [] 600 300
                    :radius 20
                    :angle $ [] 0 300
                    :anticlockwise? false
                  g :end-fill
                  ; g :line-to $ [] 400 400
              polyline $ {}
                :style $ {} (:width 4)
                  :color $ hslx 40 100 60
                  :alpha 1
                :position $ [] 300 300
                :points $ -> (range 200)
                  map $ fn (idx)
                    let
                        r $ * 0.4 idx
                        angle $ * 0.1 idx
                      polar-point angle r
              line-segments $ {}
                :style $ {} (:width 2)
                  :color $ hslx 40 100 60
                  :alpha 1
                :position $ [] 500 100
                :segments $ -> (range 10)
                  map $ fn (idx)
                    []
                      [] (+ 10 idx) 20
                      []
                        + (* 8 idx) 10
                        , 80
          :schema $ quote $ Fn (-> phlox.schema/PhloxElement) (:features :js-ffi)
        'comp-gradients $ %{} 'CodeEntry
          :code $ quote $ defn comp-gradients ()
            container ({})
              text $ {} (:text "|long long text")
                :position $ [] 120 160
                :style $ {}
                  :fill $ [] (hslx 0 0 100) (hslx 0 0 40)
                  :fill-gradient-type :v
              text $ {} (:text "|long long text")
                :position $ [] 120 200
                :style $ {}
                  :fill $ [] (hslx 0 0 100) (hslx 0 0 40)
                  :fill-gradient-type :h
              text $ {} (:text "|long long text")
                :position $ [] 120 120
                :style $ {} $ :fill (hslx 20 90 60)
          :schema $ quote $ Fn (-> phlox.schema/PhloxElement) (:features :js-ffi)
        'comp-grids $ %{} 'CodeEntry
          :code $ quote $ defn comp-grids () (echo "|calculating grids")
            container ({})
              create-list :container
                {} $ :position $ [] 200 20
                -> (range 60) (mapcat grid-row)
                  map $ fn (pair)
                    let[] (x y) pair $ phlox.core/child-pair (str x |+ y)
                      rect $ {}
                        :position $ [] (* x 14) (* y 14)
                        :size $ [] 10 10
                        :fill $ hslx 200 80 80
                        :on $ {} $ :pointerover
                          fn (e d!)
                            fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                            println |hover: x y
          :schema $ quote $ Fn (-> phlox.schema/PhloxElement) (:features :io :js-ffi)
        'comp-mesh-demo $ %{} 'CodeEntry
          :code $ quote $ defn comp-mesh-demo (states)
            let
                cursor $ phlox.util/prop-cursor states
                state $ phlox.util/prop-map-or states :data $ {} (:x 0)
                  :base $ [] 109 129
                  :offset $ [] -123 -3
                  :zoom 0.26
                base $ phlox.util/prop-numbers-or state :base $ [] 109 129
                offset $ phlox.util/prop-numbers-or state :offset $ [] 0 0
                uniforms-obj $ js-cast
                  js-object (:uSampler2 sample-texture)
                    :time $ phlox.util/prop-number-or state :x 0
                    :baseX $ .unwrap-or (first base) 0
                    :baseY $ .unwrap-or (last base) 0
                    :zoom $ phlox.util/prop-number-or state :zoom 0.26
                    :offsetX $ .unwrap-or (first offset) 0
                    :offsetY $ .unwrap-or (last offset) 0
                  , 'phlox.schema/PhloxHostObject
              container ({})
                comp-button $ {} (:text |Tick)
                  :position $ [] 200 -40
                  :on-pointertap $ phlox.core/on-fn $ fn (e d!)
                    d! cursor $ assoc state :x $ inc (phlox.util/prop-number-or state :x 0)
                container
                  {} $ :position $ [] 600 400
                  mesh $ {} (:scale 1)
                    :position $ [] 0 0
                    :geometry $ {}
                      :attributes $ []
                        {} (:id |aVertexPosition) (:size 2)
                          :buffer $ [] -400 -400 400 -400 400 400 -400 400
                        {} (:id |aUvs) (:size 2)
                          :buffer $ [] 0 0 1 0 1 1 0 1
                      :index $ [] 0 1 2 0 3 2
                    :shader $ {}
                      :vertex-source $ inline-file |demo.vert
                      :fragment-source $ inline-file |demo.frag
                    :draw-mode :triangles
                    :uniforms uniforms-obj
                  comp-drag-point (>> states :base)
                    {} (:radius 6) (:hide-text? true)
                      :position $ phlox.util/prop state :base
                      :fill $ hslx 200 100 50
                      :on-change $ phlox.core/on-fn $ fn (position d!)
                        d! cursor $ assoc state :base position
                  comp-drag-point (>> states :offset)
                    {} (:radius 6)
                      :fill $ hslx 0 100 50
                      :hide-text? true
                      :position $ phlox.util/prop state :offset
                      :on-change $ phlox.core/on-fn $ fn (position d!)
                        d! cursor $ assoc state :offset position
                comp-slider-point (>> states :zoom)
                  {}
                    :value $ phlox.util/prop state :zoom
                    :min 0.01
                    :position $ [] 300 -40
                    :on-change $ phlox.core/on-fn $ fn (value d!)
                      d! cursor $ assoc state :zoom value
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'comp-messages-demo $ %{} 'CodeEntry
          :code $ quote $ defn comp-messages-demo (states)
            let
                cursor $ phlox.util/prop-cursor states
                state $ phlox.util/prop-map-or states :data $ {}
                  :messages $ []
                  :bottom? false
                gen-id $ js-cast nanoid $ Fn (-> String)
              container ({})
                comp-button $ {} (:text "|Add message")
                  :position $ [] 120 200
                  :on-pointertap $ phlox.core/on-fn $ fn (e d!)
                    let
                        msgs $ phlox.util/prop-list-or state :messages $ []
                        id $ gen-id
                      d! cursor $ assoc state :messages $ conj msgs
                        {} (:id id)
                          :text $ str "|Messages of " id
                comp-switch $ {}
                  :value $ phlox.util/prop state :bottom?
                  :title "|At bottom"
                  :position $ [] 200 280
                  :on-change $ phlox.core/on-fn $ fn (e d!)
                    d! cursor $ assoc state :bottom? $ not (phlox.util/prop-bool-or state :bottom? false)
                comp-messages $ {}
                  :messages $ phlox.util/prop state :messages
                  :bottom? $ phlox.util/prop state :bottom?
                  :on-pointertap $ phlox.core/on-fn $ fn (raw-message d!)
                    let
                        msg-map $ .unwrap-or (phlox.util/val->map raw-message) ({})
                        clicked-id $ phlox.util/prop-string-or msg-map :id |
                        msgs $ phlox.util/prop-list-or state :messages $ []
                      d! cursor $ assoc state :messages $ filter-not msgs
                        fn (raw-item)
                          let
                              item $ .unwrap-or (phlox.util/val->map raw-item) ({})
                            identical? (phlox.util/prop-string-or item :id |) clicked-id
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'comp-points-demo $ %{} 'CodeEntry
          :code $ quote $ defn comp-points-demo (states)
            let
                cursor $ phlox.util/prop-cursor states
                state $ phlox.util/prop-map-or states :data $ {}
                  :p1 $ [] 0 0
                  :p2 $ [] 0 40
                  :p3 $ [] 0 80
                  :p4 $ [] 0 120
                  :p5 $ [] 0 160
              container
                {} $ :position $ [] 160 100
                comp-drag-point (>> states :p1)
                  {}
                    :position $ phlox.util/prop state :p1
                    :on-change $ phlox.core/on-fn $ fn (position d!)
                      d! cursor $ assoc state :p1 position
                comp-drag-point (>> states :p2)
                  {}
                    :position $ phlox.util/prop state :p2
                    :unit 2
                    :on-change $ phlox.core/on-fn $ fn (position d!)
                      d! cursor $ assoc state :p2 position
                comp-drag-point (>> states :p3)
                  {}
                    :position $ phlox.util/prop state :p3
                    :unit 0.4
                    :radius 10
                    :fill $ hslx 0 90 60
                    :color $ hslx 0 0 50
                    :on-change $ phlox.core/on-fn $ fn (position d!)
                      d! cursor $ assoc state :p3 position
                comp-drag-point (>> states :p4)
                  {}
                    :position $ phlox.util/prop state :p4
                    :title |base
                    :alpha 0.6
                    :on-change $ phlox.core/on-fn $ fn (position d!)
                      d! cursor $ assoc state :p4 position
                comp-drag-point (>> states :p5)
                  {}
                    :position $ phlox.util/prop state :p5
                    :hide-text? true
                    :on-change $ phlox.core/on-fn $ fn (position d!)
                      d! cursor $ assoc state :p5 position
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'comp-shadow-demo $ %{} 'CodeEntry
          :code $ quote $ defn comp-shadow-demo ()
            container
              {} $ :position $ canvas-center!
              text $ {} (:text |Shadows)
                :style $ {}
                  :fill $ hslx 200 100 50
                  :font-size 40
                  :font-family "|Josefin Sans"
                :filters $ [] $ [] (js-cast DropShadowFilter 'phlox.schema/PhloxHostObject)
                  {}
                    :color $ hslx 10 90 100
                    :distance 2
                    :rotation 30
                    :alpha 1
                    :quality 4
                    :blur 6
          :schema $ quote $ Fn (-> phlox.schema/PhloxElement) (:features :js-ffi)
        'comp-switch-demo $ %{} 'CodeEntry
          :code $ quote $ defn comp-switch-demo (states)
            let
                cursor $ phlox.util/prop-cursor states
                state $ phlox.util/prop-map-or states :data $ {} (:value false)
              container
                {} $ :position $ [] 120 300
                comp-switch $ {}
                  :value $ phlox.util/prop state :value
                  :position $ [] 0 0
                  :on-change $ phlox.core/on-fn $ fn (value d!)
                    d! cursor $ assoc state :value value
                comp-switch $ {}
                  :value $ phlox.util/prop state :value
                  :position $ [] 100 20
                  :title "|Custom title"
                  :on-change $ phlox.core/on-fn $ fn (value d!)
                    d! cursor $ assoc state :value value
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'comp-text-input $ %{} 'CodeEntry
          :code $ quote $ defn comp-text-input (states)
            let
                cursor $ phlox.util/prop-cursor states
                state $ phlox.util/prop-map-or states :data $ {} (:text "|initial text") (:long-text |long..)
              container ({})
                rect
                  {}
                    :position $ [] 140 110
                    :size $ [] 80 24
                    :fill $ hslx 0 0 20
                    :on $ {} $ :pointertap
                      fn (e d!)
                        fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                        request-text! e
                          {}
                            :initial $ phlox.util/prop-string-or state :text |
                            :style $ {} $ :color |blue
                          fn (result)
                            d! cursor $ assoc state :text result
                            , &unit
                  text $ {}
                    :text $ phlox.util/prop state :text
                    :position $ [] 6 4
                    :style $ {} (:font-size 14)
                      :fill $ hslx 0 0 80
                rect
                  {}
                    :position $ [] 140 180
                    :size $ [] 200 100
                    :fill $ hslx 0 0 20
                    :on $ {} $ :pointertap
                      fn (e d!)
                        fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                        request-text! e
                          {}
                            :initial $ phlox.util/prop-string-or state :long-text |
                            :style $ {} $ :font-family font-code
                            :textarea? true
                          fn (result)
                            d! cursor $ assoc state :long-text result
                            , &unit
                  text $ {}
                    :text $ phlox.util/prop state :long-text
                    :position $ [] 6 4
                    :style $ {} (:font-size 14)
                      :fill $ hslx 0 0 80
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'grid-row $ %{} 'CodeEntry
          :code $ quote $ defn grid-row (x)
            -> (range 40)
              map $ fn (y) ([] x y)
          :schema $ quote $ Fn Number
            -> $ List $ List Number
        'inline-file $ %{} 'CodeEntry
          :code $ quote $ defmacro inline-file (name)
            let
                path $ str |assets/ name
              quasiquote $ include-text ~path
          :schema $ quote $ Macro (Expr String)
            -> $ Expr String
        'load-sample-texture $ %{} 'CodeEntry
          :code $ quote $ defn load-sample-texture ()
            .from
              js-cast PIXI/Texture $ quote phlox.core/PixiTextureClassHost
              , |https://mir-s3-cdn-cf.behance.net/project_modules/max_1200/1a2af589827261.5e022908ed0b1.jpg
          :schema $ quote $ Fn
            -> $ JsNullish JsObject
            :features :js-ffi
        'sample-texture $ %{} 'CodeEntry
          :code $ quote $ def sample-texture (load-sample-texture)
          :schema $ quote $ JsNullish JsObject
        'tabs $ %{} 'CodeEntry
          :code $ quote $ def tabs
            [] ([] :drafts |Drafts) ([] :grids |Grids) ([] :curves |Curves) ([] :gradients |Gradients) ([] :keyboard |Keyboard) ([] :slider |Slider) ([] :buttons |Buttons) ([] :points |Points) ([] :switch |Switch) ([] :input |Input) ([] :messages |Messages) ([] :slider-point "|Slider Point") ([] :spin-slider "|Spin Slider") ([] :arrows |Arrows) ([] :shadow |Shadow) ([] :mesh |Mesh)
          :schema $ quote $ List (Tuple Tag String)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.app.container $ :require
          phlox.core :refer $ g hslx rect circle text container graphics create-list polyline >> line-segments mesh group
          phlox.app.comp.drafts :refer $ comp-drafts
          phlox.app.comp.keyboard :refer $ comp-keyboard
          phlox.comp.button :refer $ comp-button
          phlox.comp.drag-point :refer $ comp-drag-point
          phlox.comp.switch :refer $ comp-switch
          phlox.comp.slider :refer $ comp-slider-point
          phlox.app.comp.slider-demo :refer $ comp-slider-demo comp-slider-point-demo comp-spin-slider-demo
          phlox.input :refer $ request-text!
          phlox.comp.messages :refer $ comp-messages
          |nanoid :refer $ nanoid
          phlox.util.styles :refer $ font-code
          phlox.comp.arrow :refer $ comp-arrow
          phlox.complex :refer $ polar-point
          phlox.util :refer $ canvas-center!
          |@pixi/filter-drop-shadow :refer $ DropShadowFilter
          |pixi.js :as PIXI
          phlox.comp.tabs :refer $ comp-tabs
    'phlox.app.main $ %{} 'FileEntry
      :defs $ {}
        '*store $ %{} 'CodeEntry
          :code $ quote $ defref *store
            {} (:tab :mesh) (:x 0) (:keyboard-on? false) (:counted 0)
              :states $ {}
              :cursor $ []
          :schema $ quote $ Ref (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue)
        'dispatch! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch! (op)
            when
              and dev? $ match op
                (:states _ _) false
                (:op _ _) true
              js/console.log |dispatch! op
            let
                gen-id $ js-cast nanoid $ Fn (-> String)
                op-id $ gen-id
                op-time $ phlox.core/ffi-number $ js/Date.now
              reset! *store $ updater @*store op op-id op-time
              render-app!
              , &unit
          :schema $ quote $ Fn phlox.schema/PhloxOp (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! ()
            if dev? $ calcit.js/load-console-formatter!
            let
                p $ phlox.core/ffi-load-font $ calcit.js/new FontFaceObserver "|Josefin Sans"
                p1 $ js-cast
                  .catch p $ fn (error) (js/console.warn "|Font load failed; using fallback" error) &unit
                  , 'phlox.core/PromiseHost
              .then p1 $ fn (event) (render-app!)
            render-app!
            when true (render-control!) (start-control-loop! 8 on-control-event)
            println "|App Started"
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-phlox-caches!) (render-app!)
                when true $ replace-control-loop! 8 on-control-event
                let
                    hud-ok! $ js-cast hud! $ Fn String String (-> Unit)
                  hud-ok! |ok~ |OK
              let
                  hud-err! $ js-cast hud! $ Fn String (JsNullish JsObject) (-> Unit)
                hud-err! |error build-errors
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry
          :code $ quote $ defn render-app! ()
            render! (comp-container @*store) dispatch! $ {}
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.app.main $ :require (|pixi.js :as PIXI)
          phlox.core :refer $ render! clear-phlox-caches! on-control-event
          phlox.app.container :refer $ comp-container
          phlox.app.schema :as schema
          phlox.config :refer $ dev? mobile?
          |nanoid :refer $ nanoid
          phlox.app.updater :refer $ updater
          |fontfaceobserver-es :default FontFaceObserver
          |./calcit.build-errors :default build-errors
          |bottom-tip :default hud!
          touch-control.core :refer $ render-control! start-control-loop! replace-control-loop!
    'phlox.app.schema $ %{} 'FileEntry
      :defs $ {} $ 'store
        %{} 'CodeEntry
          :code $ quote $ defn store ()
            {} (:tab :mesh) (:x 0) (:keyboard-on? false) (:counted 0)
              :states $ {}
              :cursor $ []
          :schema $ quote $ Fn
            -> $ Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.app.schema
    'phlox.app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry
          :code $ quote $ defn updater (store op op-id op-time)
            match op
              (:states cursor s-opt)
                match s-opt
                  (:some s) (update-states store cursor s)
                  (:none) store
              (:op op-tag data-opt)
                match op-tag
                  :add-x $ let
                      x0 $ phlox.util/prop-number-or store :x 0
                    assoc store :x $ if (> x0 10) 0 $ + x0 1
                  :tab $ match data-opt
                    (:some t) (assoc store :tab t)
                    (:none) store
                  :toggle-keyboard $ assoc store :keyboard-on? $ not (phlox.util/prop-bool-or store :keyboard-on? false)
                  :counted $ assoc store :counted $ inc (phlox.util/prop-number-or store :counted 0)
                  :hydrate-storage $ match data-opt
                    (:some d)
                      .unwrap-or (phlox.util/val->map d) store
                    (:none) store
                  _ $ do (eprintln "|unknown op" op) store
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) phlox.schema/PhloxOp String Number
            -> $ Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
            :features :io
          :tests $ [] $ %{} 'TestEntry (:name |payload-free-demo-operations)
            :code $ quote $ let
                base $ phlox.util/prop-map-or ({}) :states $ {}
                store $ -> base (assoc :x 0) (assoc :keyboard-on? false) (assoc :counted 0)
                toggled $ updater store (phlox.schema/PhloxOp :op :toggle-keyboard None) |test 0
                counted $ updater toggled (phlox.schema/PhloxOp :op :counted None) |test 0
                incremented $ updater counted (phlox.schema/PhloxOp :op :add-x None) |test 0
              assert= (Some true) (phlox.util/prop-bool toggled :keyboard-on?)
              assert= (Some 1) (phlox.util/prop-number counted :counted)
              assert= (Some 1) (phlox.util/prop-number incremented :x)
            :tags $ #{} :unit
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.app.updater $ :require
          phlox.cursor :refer $ update-states
    'phlox.check $ %{} 'FileEntry
      :defs $ {}
        'dev-check $ %{} 'CodeEntry
          :code $ quote $ defmacro dev-check (data rule) (quasiquote &unit)
          :schema $ quote $ Macro (Expr Dynamic) (Expr Dynamic)
            -> $ Expr Unit
        'dev-check-message $ %{} 'CodeEntry
          :code $ quote $ defmacro dev-check-message (message data rule) (quasiquote &unit)
          :schema $ quote $ Macro (Expr Dynamic) (Expr Dynamic) (Expr Dynamic)
            -> $ Expr Unit
        'lilac-circle $ %{} 'CodeEntry
          :code $ quote $ def lilac-circle &unit
          :schema $ quote Unit
        'lilac-color $ %{} 'CodeEntry
          :code $ quote $ def lilac-color &unit
          :schema $ quote Unit
        'lilac-container $ %{} 'CodeEntry
          :code $ quote $ def lilac-container &unit
          :schema $ quote Unit
        'lilac-event-map $ %{} 'CodeEntry
          :code $ quote $ def lilac-event-map &unit
          :schema $ quote Unit
        'lilac-graphics $ %{} 'CodeEntry
          :code $ quote $ def lilac-graphics &unit
          :schema $ quote Unit
        'lilac-line-segments $ %{} 'CodeEntry
          :code $ quote $ def lilac-line-segments &unit
          :schema $ quote Unit
        'lilac-line-style $ %{} 'CodeEntry
          :code $ quote $ def lilac-line-style &unit
          :schema $ quote Unit
        'lilac-point $ %{} 'CodeEntry
          :code $ quote $ def lilac-point &unit
          :schema $ quote Unit
        'lilac-polyline $ %{} 'CodeEntry
          :code $ quote $ def lilac-polyline &unit
          :schema $ quote Unit
        'lilac-rect $ %{} 'CodeEntry
          :code $ quote $ def lilac-rect &unit
          :schema $ quote Unit
        'lilac-text $ %{} 'CodeEntry
          :code $ quote $ def lilac-text &unit
          :schema $ quote Unit
        'lilac-text-style $ %{} 'CodeEntry
          :code $ quote $ def lilac-text-style &unit
          :schema $ quote Unit
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.check
    'phlox.comp.arrow $ %{} 'FileEntry
      :defs $ {} $ 'comp-arrow
        %{} 'CodeEntry
          :code $ quote $ defn comp-arrow (states props)
            let
                color $ phlox.util/prop-number-or props :color $ hslx 0 0 100
                from $ phlox.util/prop-numbers-or props :from $ [] 0 0
                to $ phlox.util/prop-numbers-or props :to $ [] 100 100
                width $ phlox.util/prop-number-or props :width 1
                arg-length $ phlox.util/prop-number-or props :arm-length 10
                on-change $ phlox.util/prop-fn props :on-change
                reversed-vec $ complex/minus from to
                reversed-unit $ complex/divide-by reversed-vec $ vec-length reversed-vec
                arm-left $ complex/times reversed-unit $ [] arg-length (negate arg-length)
                arm-right $ complex/times reversed-unit $ [] arg-length arg-length
              container
                {} $ :position $ [] 0 0
                comp-drag-point (>> states :from)
                  {} (:position from)
                    :fill $ hslx 200 80 20
                    :hide-text? true
                    :on-change $ phlox.core/on-fn $ fn (position d!)
                      match on-change
                        (:some handler)
                          let
                              to-val $ assert-type to phlox.schema/PhloxPropValue
                            handler ([] position to-val) d!
                        (:none)
                          do (js/console.warn "|missing onchange for arrow") &unit
                comp-drag-point (>> states :to)
                  {} (:position to) (:hide-text? true)
                    :fill $ hslx 200 80 20
                    :on-change $ phlox.core/on-fn $ fn (position d!)
                      match on-change
                        (:some handler)
                          let
                              from-val $ assert-type from phlox.schema/PhloxPropValue
                            handler ([] from-val position) d!
                        (:none)
                          do (js/console.warn "|missing onchange for arrow") &unit
                graphics $ {} $ :ops
                  []
                    g :line-style $ {} (:width width) (:color color) (:alpha 1)
                    g :move-to from
                    g :line-to to
                    g :line-to $ complex/add to arm-left
                    g :move-to to
                    g :line-to $ complex/add to arm-right
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (Map Tag phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.comp.arrow $ :require
          phlox.core :refer $ g hslx rect circle text container graphics create-list >>
          phlox.check :refer $ lilac-event-map dev-check
          phlox.complex :as complex
          phlox.comp.drag-point :refer $ comp-drag-point
          phlox.math :refer $ vec-length
    'phlox.comp.button $ %{} 'FileEntry
      :defs $ {}
        'comp-button $ %{} 'CodeEntry
          :code $ quote $ defn comp-button (props) (dev-check props lilac-button)
            let
                button-text $ phlox.util/prop-string-or props :text |BUTTON
                size $ phlox.util/prop-number-or props :font-size 14
                font-family $ phlox.util/prop-string-or props :font-family "|Josefin Sans, sans-serif"
                fill $ phlox.util/prop-number-or props :fill $ hslx 0 0 20
                color $ phlox.util/prop-number-or props :color $ hslx 0 0 100
                position $ phlox.util/prop-numbers-or props :position $ [] 0 0
                width $ + 16 $ measure-text-width! button-text size font-family
                align-right? $ phlox.util/prop-bool-or props :align-right? false
                on-map $ match (phlox.util/prop-map props :on)
                  (:some on) (Some on)
                  (:none)
                    match (phlox.util/prop-fn props :on-pointertap)
                      (:some tap)
                        let
                            m $ assert-type
                              {} $ :pointertap tap
                              Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
                          Some m
                      (:none) None
              container
                {} $ :position $ if align-right?
                  []
                    -
                      .unwrap-or (first position) 0
                      , width
                    .unwrap-or (last position) 0
                  , position
                rect $ {} (:fill fill)
                  :size $ [] width 32
                  :on on-map
                text $ {} (:text button-text)
                  :position $ [] 8 8
                  :style $ {} (:fill color) (:font-size size) (:font-family font-family)
          :schema $ quote $ Fn (Map Tag phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :js-ffi :state)
        'lilac-button $ %{} 'CodeEntry
          :code $ quote $ def lilac-button &unit
          :schema $ quote Unit
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.comp.button $ :require
          phlox.core :refer $ g hslx rect circle text container graphics create-list
          phlox.util :refer $ measure-text-width!
          phlox.check :refer $ lilac-event-map dev-check
    'phlox.comp.drag-point $ %{} 'FileEntry
      :defs $ {}
        'comp-drag-point $ %{} 'CodeEntry
          :code $ quote $ defn comp-drag-point (states props)
            dev-check (phlox.util/prop-cursor states) lilac-cursor
            dev-check props lilac-drag-point
            let
                cursor $ phlox.util/prop-cursor states
                state $ phlox.util/prop-map-or states :data $ {} (:dragging? false)
                  :x0 $ [] 0 0
                unit $ phlox.util/prop-number-or props :unit 1
                radius $ phlox.util/prop-number-or props :radius 8
                color $ phlox.util/prop-number-or props :color $ hslx 0 0 100
                fill $ phlox.util/prop-number-or props :fill $ hslx 0 0 60
                alpha $ phlox.util/prop-number-or props :alpha 1
                on-change $ .unwrap-or (phlox.util/prop-fn props :on-change)
                  fn (pos d!) &unit
                hide-text? $ phlox.util/prop-bool-or props :hide-text? false
                position $ phlox.util/prop-numbers-or props :position $ [] 0 0
                empty-pairs $ assert-type ([])
                  List $ Tuple phlox.schema/PhloxChildKey phlox.schema/PhloxChild
              create-list :container
                {} $ :position position
                concat
                  [] $ phlox.core/child-pair 0 $ circle
                    {} (:radius radius)
                      :position $ [] 0 0
                      :fill fill
                      :alpha alpha
                      :on $ {}
                        :pointerdown $ fn (e d!)
                          fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
                          let
                              x $ -> e phlox.core/ffi-event-data phlox.core/ffi-global phlox.core/ffi-object-x
                              y $ -> e phlox.core/ffi-event-data phlox.core/ffi-global phlox.core/ffi-object-y
                              next-state $ assoc
                                assoc (assoc state :dragging? true) :x0 $ [] x y
                                , :p0 position
                            d! cursor next-state
                        :globalpointermove $ fn (e d!)
                          fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
                          when (phlox.util/prop-bool-or state :dragging? false)
                            let
                                x $ -> e phlox.core/ffi-event-data phlox.core/ffi-global phlox.core/ffi-object-x
                                y $ -> e phlox.core/ffi-event-data phlox.core/ffi-global phlox.core/ffi-object-y
                                x0 $ phlox.util/prop-numbers-or state :x0 $ [] 0 0
                                p0 $ phlox.util/prop-numbers-or state :p0 $ [] 0 0
                              on-change
                                complex/add p0 $ []
                                  * unit $ - x $ .unwrap-or (first x0) 0
                                  * unit $ - y $ .unwrap-or (last x0) 0
                                , d!
                        :pointerup $ fn (e d!)
                          fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
                          d! cursor $ assoc state :dragging? false
                        :pointerupoutside $ fn (e d!)
                          fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
                          d! cursor $ assoc state :dragging? false
                  if hide-text? empty-pairs $ [] $ phlox.core/child-pair 1
                    text $ {}
                      :text $ str "|("
                        &number:format
                          .unwrap-or (first position) 0
                          , 1
                        , "|, "
                          &number:format
                            .unwrap-or (last position) 0
                            , 1
                          , "|)➤" $ str unit
                      :alpha $ * alpha 0.3
                      :position $ [] -20 -16
                      :style $ {} (:fill color) (:font-size 10) (:line-height 10) (:font-family "|Menlo, monospace")
                  if
                    and (not hide-text?)
                      .some? $ phlox.util/prop-string props :title
                    [] $ phlox.core/child-pair 2 $ text
                      {}
                        :text $ phlox.util/prop-string-or props :title |
                        :alpha $ * alpha 0.3
                        :position $ [] -12 6
                        :style $ {} (:fill color) (:font-size 10) (:line-height 10) (:font-family "|Menlo, monospace") (:align :center)
                    , empty-pairs
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (Map Tag phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'lilac-cursor $ %{} 'CodeEntry
          :code $ quote $ def lilac-cursor &unit
          :schema $ quote Unit
        'lilac-drag-point $ %{} 'CodeEntry
          :code $ quote $ def lilac-drag-point &unit
          :schema $ quote Unit
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.comp.drag-point $ :require
          phlox.core :refer $ g hslx rect circle text container graphics create-list
          phlox.check :refer $ lilac-event-map dev-check
          phlox.complex :as complex
    'phlox.comp.messages $ %{} 'FileEntry
      :defs $ {}
        'comp-messages $ %{} 'CodeEntry
          :code $ quote $ defn comp-messages (options) (dev-check options lilac-messages)
            let
                messages $ phlox.util/prop-list-or options :messages $ []
                bottom? $ phlox.util/prop-bool-or options :bottom? false
                base-position $ phlox.util/prop-numbers-or options :position $ if bottom?
                  []
                    -
                      * 0.5 $ phlox.core/ffi-window-width
                      , 16
                    -
                      * 0.5 $ phlox.core/ffi-window-height
                      , 16
                  []
                    -
                      * 0.5 $ phlox.core/ffi-window-width
                      , 16
                    - 16 $ * 0.5 $ phlox.core/ffi-window-width
                on-pointertap $ .unwrap-or (phlox.util/prop-fn options :on-pointertap)
                  fn (x d!)
                    fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                    println "|missing message handler:" x
              create-list :container
                {} $ :position base-position
                -> messages $ map-indexed $ fn (idx raw-message)
                  let
                      message $ .unwrap-or (phlox.util/val->map raw-message) ({})
                      msg-id $ match (phlox.util/prop message :id)
                        (:some v)
                          .unwrap-or (phlox.util/val->child-key v) idx
                        (:none) idx
                    phlox.core/child-pair msg-id $ comp-button $ {}
                      :text $ phlox.util/prop-string-or message :text |
                      :position $ if bottom?
                        [] 0 $ - 8 $ * 40
                          - (count messages) idx
                        [] 0 $ * 40 idx
                      :color $ phlox.util/prop options :color
                      :fill $ phlox.util/prop options :fill
                      :align-right? true
                      :on-pointertap $ fn (e d!)
                        fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                        on-pointertap raw-message d!
          :schema $ quote $ Fn (Map Tag phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'lilac-message-list $ %{} 'CodeEntry
          :code $ quote $ def lilac-message-list &unit
          :schema $ quote Unit
        'lilac-messages $ %{} 'CodeEntry
          :code $ quote $ def lilac-messages &unit
          :schema $ quote Unit
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.comp.messages $ :require
          phlox.core :refer $ g hslx rect circle text container graphics create-list
          phlox.check :refer $ lilac-event-map dev-check lilac-point
          phlox.comp.button :refer $ comp-button
    'phlox.comp.slider $ %{} 'FileEntry
      :defs $ {}
        '*prev-spin-point $ %{} 'CodeEntry
          :code $ quote $ defref *prev-spin-point None
          :schema $ quote $ Ref
            Option $ List Number
        '*spin-pivot $ %{} 'CodeEntry
          :code $ quote $ defref *spin-pivot ([] 0 0)
          :schema $ quote $ Ref (List Number)
        'comp-slider $ %{} 'CodeEntry
          :code $ quote $ defn comp-slider (states props)
            dev-check (phlox.util/prop-cursor states) lilac-cursor
            dev-check props lilac-slider
            let
                value $ phlox.util/prop-number-or props :value 1
                cursor $ phlox.util/prop-cursor states
                state $ phlox.util/prop-map-or states :data $ {} (:v0 value) (:x0 0) (:dragging? false)
                title $ phlox.util/prop-string props :title
                unit $ phlox.util/prop-number-or props :unit 0.1
                fill $ phlox.util/prop-number-or props :fill $ hslx 0 0 30
                color $ phlox.util/prop-number-or props :color $ hslx 0 0 100
                on-change $ phlox.util/prop-fn props :on-change
                rounded? $ phlox.util/prop-bool-or props :round? false
              container
                {} $ :position $ phlox.util/prop-numbers-or props :position ([] 0 0)
                rect
                  {}
                    :size $ [] 120 24
                    :fill fill
                    :on $ {}
                      :pointerdown $ fn (e d!)
                        fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                        let
                            x1 $ -> e phlox.core/ffi-event-data phlox.core/ffi-global phlox.core/ffi-object-x
                          d! cursor $ {} (:dragging? true) (:v0 value) (:x0 x1)
                      :globalpointermove $ fn (e d!)
                        fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                        when (phlox.util/prop-bool-or state :dragging? false)
                          let
                              x2 $ -> e phlox.core/ffi-event-data phlox.core/ffi-global phlox.core/ffi-object-x
                            match on-change
                              (:some handler)
                                let
                                    v0 $ + (phlox.util/prop-number-or state :v0 value)
                                      * unit $ - x2 $ phlox.util/prop-number-or state :x0 0
                                    v1 $ if rounded? (round v0) v0
                                    v2 $ match (phlox.util/prop-number props :max)
                                      (:some mx) (&min mx v1)
                                      (:none) v1
                                    v3 $ match (phlox.util/prop-number props :min)
                                      (:some mn) (&max mn v2)
                                      (:none) v2
                                  handler v3 d!
                              (:none) (js/console.log "|[slider] missing :on-change listener")
                      :pointerup $ fn (e d!)
                        fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                        d! cursor $ {} (:v0 value) (:x0 0) (:dragging? false)
                      :pointerupoutside $ fn (e d!)
                        fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                        d! cursor $ {} (:v0 value) (:x0 0) (:dragging? false)
                  text $ {}
                    :text $ str "|◀ "
                      &number:format value $ if rounded? 0 4
                      , "| ▶"
                    :position $ [] 4 4
                    :style $ {} (:fill color) (:font-size 12) (:font-family "|Menlo, monospace")
                  text $ {}
                    :text $ str
                      match title
                        (:some s) (str s "| ")
                        (:none) |
                      , "|◈ " unit
                    :position $ [] 0 -18
                    :style $ {}
                      :fill $ hslx 0 0 80
                      :font-size 13
                      :font-family "|Arial, sans-serif"
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (Map Tag phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'comp-slider-point $ %{} 'CodeEntry
          :code $ quote $ defn comp-slider-point (states props)
            dev-check (phlox.util/prop-cursor states) lilac-cursor
            dev-check props lilac-slider-point
            let
                value $ phlox.util/prop-number-or props :value 1
                cursor $ phlox.util/prop-cursor states
                state $ phlox.util/prop-map-or states :data $ {} (:v0 value) (:x0 0) (:dragging? false)
                unit $ phlox.util/prop-number-or props :unit 0.1
                fill $ phlox.util/prop-number-or props :fill $ hslx 0 0 30
                color $ phlox.util/prop-number-or props :color $ hslx 0 0 100
                on-change $ phlox.util/prop-fn props :on-change
                rounded? $ phlox.util/prop-bool-or props :round? false
              container
                {} $ :position $ phlox.util/prop-numbers-or props :position ([] 0 0)
                rect
                  {}
                    :size $ [] 16 16
                    :fill fill
                    :radius 4
                    :on $ {}
                      :pointerdown $ fn (e d!)
                        fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                        let
                            x1 $ -> e phlox.core/ffi-event-data phlox.core/ffi-global phlox.core/ffi-object-x
                          d! cursor $ {} (:dragging? true) (:v0 value) (:x0 x1)
                      :globalpointermove $ fn (e d!)
                        fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                        when (phlox.util/prop-bool-or state :dragging? false)
                          let
                              x2 $ -> e phlox.core/ffi-event-data phlox.core/ffi-global phlox.core/ffi-object-x
                            match on-change
                              (:some handler)
                                let
                                    v0 $ + (phlox.util/prop-number-or state :v0 value)
                                      * unit $ - x2 $ phlox.util/prop-number-or state :x0 0
                                    v1 $ if rounded? (round v0) v0
                                    v2 $ match (phlox.util/prop-number props :max)
                                      (:some mx) (&min mx v1)
                                      (:none) v1
                                    v3 $ match (phlox.util/prop-number props :min)
                                      (:some mn) (&max mn v2)
                                      (:none) v2
                                  handler v3 d!
                              (:none) (js/console.log "|[slider] missing :on-change listener")
                      :pointerup $ fn (e d!)
                        fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                        d! cursor $ {} (:v0 value) (:x0 0) (:dragging? false)
                      :pointerupoutside $ fn (e d!)
                        fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                        d! cursor $ {} (:v0 value) (:x0 0) (:dragging? false)
                  text $ {}
                    :text $ str $ &number:format value (if rounded? 0 4)
                    :position $ [] 20 3
                    :style $ {} (:fill color) (:font-size 10) (:font-family "|Menlo, monospace")
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (Map Tag phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'comp-spin-slider $ %{} 'CodeEntry
          :code $ quote $ defn comp-spin-slider (states props)
            let
                cursor $ phlox.util/prop-cursor states
                state $ phlox.util/prop-map-or states :data $ {} (:dragging? false)
                unit $ phlox.util/prop-number-or props :unit 1
                radius $ phlox.util/prop-number-or props :radius 44
                color $ phlox.util/prop-number-or props :color $ hslx 0 0 100
                fill $ phlox.util/prop-number-or props :fill $ hslx 0 0 0
                font-size $ phlox.util/prop-number-or props :font-size $ &* radius 0.44
                alpha $ phlox.util/prop-number-or props :alpha 1
                on-change $ phlox.util/prop-fn props :on-change
                position $ phlox.util/prop-numbers-or props :position $ [] 0 0
                on-move $ .unwrap-or (phlox.util/prop-fn props :on-move)
                  phlox.core/on-fn $ fn (pos d!) &unit
                border-color $ phlox.util/prop-number-or props :border-color $ hslx 240 80 80
                border-width $ phlox.util/prop-number-or props :border-width 4
              container
                {} $ :position $ [] 0 0
                circle $ {} (:radius radius) (:position position) (:fill fill) (:alpha alpha)
                  :line-style $ {} (:color border-color) (:width border-width) (:alpha 1)
                  :on $ {}
                    :pointerdown $ phlox.core/on-fn $ fn (e d!)
                      let
                          x $ -> e phlox.core/ffi-event-data phlox.core/ffi-global phlox.core/ffi-object-x
                          y $ -> e phlox.core/ffi-event-data phlox.core/ffi-global phlox.core/ffi-object-y
                        reset! *spin-pivot $ [] x y
                        reset! *prev-spin-point $ Some $ [] 0 0
                        d! cursor $ assoc state :dragging? true
                    :globalpointermove $ phlox.core/on-fn $ fn (e d!)
                      let
                          x $ -> e phlox.core/ffi-event-data phlox.core/ffi-global phlox.core/ffi-object-x
                          y $ -> e phlox.core/ffi-event-data phlox.core/ffi-global phlox.core/ffi-object-y
                        when (phlox.util/prop-bool-or state :dragging? false)
                          let
                              current-point $ []
                                - x $ .unwrap-or (first @*spin-pivot) 0
                                - y $ .unwrap-or (last @*spin-pivot) 0
                              prev-point @*prev-spin-point
                            if
                              < (vec-length current-point) (&* 0.5 radius)
                              reset! *prev-spin-point None
                              do
                                match prev-point
                                  (:some pp)
                                    let
                                        delta-vec $ rebase current-point pp
                                        delta $ phlox.core/ffi-atan2
                                          .unwrap-or (last delta-vec) 0
                                          .unwrap-or (first delta-vec) 0
                                      match on-change
                                        (:some handler)
                                          handler
                                            bound-x
                                              + (phlox.util/prop-number-or props :value 0) (&* unit delta)
                                              phlox.util/prop-number props :min
                                              phlox.util/prop-number props :max
                                            , d!
                                        (:none) (js/console.warn "|missing :on-change for spin-slider")
                                  (:none) &unit
                                reset! *prev-spin-point $ Some current-point
                        , &unit
                    :pointerup $ phlox.core/on-fn $ fn (e d!) (reset! *prev-spin-point None)
                      d! cursor $ assoc state :dragging? false
                    :pointerupoutside $ phlox.core/on-fn $ fn (e d!) (reset! *prev-spin-point None)
                      d! cursor $ assoc state :dragging? false
                text $ {}
                  :text $ match (phlox.util/prop-number props :value)
                    (:some n)
                      &number:format n $ phlox.util/prop-number-or props :fraction 1
                    (:none) |-
                  :position $ complex/add position $ [] 0 -10
                  :style $ {} (:fill color) (:font-size font-size) (:font-family "|Source code pro, Menlo, Roboto Mono, monospace")
                  :align :center
                container
                  {} $ :position $ [] -0 30
                  comp-drag-point (>> states :move)
                    {} (:position position) (:unit 1) (:radius 8)
                      :fill $ hslx 0 90 50
                      :hide-text? true
                      :alpha 0.5
                      :on-change $ phlox.core/on-fn $ fn (pos d!) (on-move pos d!)
                  match (phlox.util/prop-string props :label)
                    (:some label)
                      text $ {} (:text label) (:alpha 0.8) (:align :center)
                        :position $ complex/add position $ [] 0 -20
                        :style $ {} (:fill color) (:font-size 13) (:font-family "|Josefin Sans, sans-serif")
                    (:none)
                      container $ {}
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (Map Tag phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'lilac-cursor $ %{} 'CodeEntry
          :code $ quote $ def lilac-cursor &unit
          :schema $ quote Unit
        'lilac-slider $ %{} 'CodeEntry
          :code $ quote $ def lilac-slider &unit
          :schema $ quote Unit
        'lilac-slider-point $ %{} 'CodeEntry
          :code $ quote $ def lilac-slider-point &unit
          :schema $ quote Unit
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.comp.slider $ :require
          phlox.core :refer $ g >> hslx rect circle text container graphics create-list
          phlox.check :refer $ lilac-event-map dev-check
          phlox.math :refer $ vec-length bound-x
          phlox.complex :refer $ rebase
          phlox.complex :as complex
          phlox.comp.drag-point :refer $ comp-drag-point
    'phlox.comp.switch $ %{} 'FileEntry
      :defs $ {}
        'comp-switch $ %{} 'CodeEntry
          :code $ quote $ defn comp-switch (props) (dev-check props lilac-switch)
            let
                value $ phlox.util/prop-bool-or props :value false
                on-change $ phlox.util/prop-fn props :on-change
              container
                {} $ :position $ phlox.util/prop-numbers-or props :position ([] 0 0)
                rect $ {}
                  :size $ [] 56 20
                  :fill $ if value (hslx 0 0 92) (hslx 0 0 50)
                  :position $ [] 0 0
                  :radius 3
                  :on $ {} $ :pointertap
                    fn (e d!)
                      fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                      match on-change
                        (:some handler)
                          handler (not value) d!
                        (:none) &unit
                text $ {}
                  :text $ if value |On |Off
                  :position $ if value ([] 8 2) ([] 24 2)
                  :style $ {} (:font-size 14)
                    :fill $ if value (hslx 0 0 50) (hslx 0 0 100)
                    :font-family |Arial
                    :align :right
                    :font-weight 500
                  :alpha $ if value 1 0.4
                text $ {}
                  :text $ phlox.util/prop-string-or props :title |Switch
                  :position $ [] 0 -20
                  :style $ {}
                    :fill $ hslx 0 0 80
                    :font-size 13
                    :font-family "|Arial, sans-serif"
                  :alpha 1
          :schema $ quote $ Fn (Map Tag phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'lilac-switch $ %{} 'CodeEntry
          :code $ quote $ def lilac-switch &unit
          :schema $ quote Unit
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.comp.switch $ :require
          phlox.core :refer $ g hslx rect circle text container graphics create-list
          phlox.check :refer $ lilac-event-map dev-check lilac-point
    'phlox.comp.tabs $ %{} 'FileEntry
      :defs $ {} $ 'comp-tabs
        %{} 'CodeEntry
          :code $ quote $ defn comp-tabs (tabs selected options on-select)
            let
                step $ phlox.util/prop-number-or options :step 36
                position $ phlox.util/prop-numbers-or options :position $ [] 0 0
                font-family $ phlox.util/prop-string-or options :font-family "|Josefin Sans, sans-serif"
              create-list :container ({})
                -> tabs $ map-indexed $ fn (idx info)
                  let[] (tab title) info $ phlox.core/child-pair idx $ container
                    {} $ :position $ complex/add position
                      [] 0 $ * idx step
                    rect $ {}
                      :position $ [] 0 0
                      :size $ [] 100 30
                      :fill $ if (&= selected tab) (hsluvx 180 50 50) (hsluvx 180 50 30)
                      :on $ {} $ :pointertap
                        fn (event d!)
                          fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                          on-select tab d!
                    text $ {} (:text title)
                      :style $ {}
                        :fill $ hslx 200 90 100
                        :font-size 20
                        :font-family font-family
                      :position $ [] 10 2
          :schema $ quote $ Fn
            List $ Tuple Tag String
            , Tag (Map Tag phlox.schema/PhloxPropValue)
              Fn Tag phlox.schema/PhloxDispatch $ -> Unit
              -> phlox.schema/PhloxElement
              :features :io :js-ffi :state
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.comp.tabs $ :require
          phlox.core :refer $ g hslx hsluvx rect circle text container graphics create-list
          phlox.check :refer $ lilac-event-map dev-check lilac-point
          phlox.complex :as complex
    'phlox.complex $ %{} 'FileEntry
      :defs $ {}
        'add $ %{} 'CodeEntry
          :code $ quote $ defn add (p1 p2)
            let[] (a b) p1 $ let[] (x y) p2 $ [] (+ a x) (+ b y)
          :schema $ quote $ Fn (List Number) (List Number)
            -> $ List Number
        'conjugate $ %{} 'CodeEntry
          :code $ quote $ defn conjugate (pair) (update pair 1 negate)
          :schema $ quote $ Fn (List Number)
            -> $ List Number
        'divide-by $ %{} 'CodeEntry
          :code $ quote $ defn divide-by (point x)
            []
              /
                .unwrap-or (first point) 0
                , x
              /
                .unwrap-or (last point) 0
                , x
          :schema $ quote $ Fn (List Number) Number
            -> $ List Number
        'minus $ %{} 'CodeEntry
          :code $ quote $ defn minus (v1 v2)
            let[] (a b) v1 $ let[] (x y) v2 $ [] (- a x) (- b y)
          :schema $ quote $ Fn (List Number) (List Number)
            -> $ List Number
        'polar-point $ %{} 'CodeEntry
          :code $ quote $ defn polar-point (angle r)
            []
              * r $ phlox.core/ffi-cos angle
              * r $ phlox.core/ffi-sin angle
          :schema $ quote $ Fn Number Number
            -> $ List Number
        'rand-point $ %{} 'CodeEntry
          :code $ quote $ defmacro rand-point (n & xs)
            quasiquote $ phlox.complex/rand-point-list ~n $ [] ~@xs
          :schema $ quote $ Macro (Expr Number)
            & $ Expr Number
            -> $ Expr $ List Number
        'rand-point-list $ %{} 'CodeEntry
          :code $ quote $ defn rand-point-list (n xs)
            let
                m0 $ .unwrap-or (first xs) n
              []
                - n $ floor $ * (random) (* 2 n)
                - m0 $ floor $ * (random) (* 2 m0)
          :schema $ quote $ Fn Number (List Number)
            -> $ List Number
            :features :js-ffi
        'rebase $ %{} 'CodeEntry
          :code $ quote $ defn rebase (value base) "|complex number division, renamed since naming collision"
            let[] (x y) value $ let[] (a b) base $ let
                inverted $ / 1 $ + (* a a) (* b b)
              []
                * inverted $ + (* x a) (* y b)
                * inverted $ - (* y a) (* x b)
          :schema $ quote $ Fn (List Number) (List Number)
            -> $ List Number
        'scale $ %{} 'CodeEntry
          :code $ quote $ defn scale (pair v)
            map pair $ fn (x) (* v x)
          :schema $ quote $ Fn (List Number) Number
            -> $ List Number
        'times $ %{} 'CodeEntry
          :code $ quote $ defn times (v1 v2)
            let[] (a b) v1 $ let[] (x y) v2 $ []
              - (* a x) (* b y)
              + (* a y) (* b x)
          :schema $ quote $ Fn (List Number) (List Number)
            -> $ List Number
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.complex $ :require
          js-ffi.browser :refer $ random
    'phlox.config $ %{} 'FileEntry
      :defs $ {}
        'MobileDetectHost $ %{} 'CodeEntry
          :code $ quote $ deftrait MobileDetectHost
            .mobile $ Fn MobileDetectHost $ -> (JsNullish String)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'detect-mobile? $ %{} 'CodeEntry
          :code $ quote $ defn detect-mobile? ()
            js-present? $ .mobile $ js-cast (calcit.js/new mobile-detect js/window.navigator.userAgent) 'phlox.config/MobileDetectHost
          :schema $ quote $ Fn (-> Bool) (:features :js-ffi)
        'dev? $ %{} 'CodeEntry
          :code $ quote $ def dev?
            = |dev $ .unwrap-or (get-env |mode) |release
          :schema $ quote Bool
        'mobile? $ %{} 'CodeEntry
          :code $ quote $ def mobile? (detect-mobile?)
          :schema $ quote Bool
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.config $ :require (|mobile-detect :default mobile-detect)
    'phlox.core $ %{} 'FileEntry
      :defs $ {}
        '*app $ %{} 'CodeEntry
          :code $ quote $ defref *app None
          :schema $ quote $ Ref (Option PixiAppHost)
        '*dispatch-fn $ %{} 'CodeEntry
          :code $ quote $ defref *dispatch-fn
            fn (op)
              fn-type $ Fn schema/PhloxOp (-> Unit) (:features :io :js-ffi :state)
              , &unit
          :schema $ quote $ Ref
            Fn schema/PhloxOp (-> Unit) (:features :io :js-ffi :state)
        '*drag-moving-cache $ %{} 'CodeEntry
          :code $ quote $ defref *drag-moving-cache None
          :schema $ quote $ Ref
            Option $ List Number
        '*events-element $ %{} 'CodeEntry
          :code $ quote $ defref *events-element None
          :schema $ quote $ Ref (Option JsObject)
        '*renderer $ %{} 'CodeEntry
          :code $ quote $ defref *renderer None
          :schema $ quote $ Ref (Option JsObject)
        '*stage-config $ %{} 'CodeEntry
          :code $ quote $ defref *stage-config
            StageConfig :move ([] 0 0) :scale 1
          :schema $ quote $ Ref StageConfig
        '*tree-element $ %{} 'CodeEntry
          :code $ quote $ defref *tree-element None
          :schema $ quote $ Ref (Option schema/PhloxElement)
        '>> $ %{} 'CodeEntry
          :code $ quote $ defn >> (states k)
            let
                parent-cursor $ phlox.util/prop-cursor states
                branch $ match (get states k)
                  (:some v)
                    match v
                      (Map m) m
                      _ $ raise |expected-child-state-map
                  (:none) ({})
              assoc branch :cursor $ conj parent-cursor k
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey
            -> $ Map schema/PhloxChildKey schema/PhloxPropValue
          :tests $ []
            %{} 'TestEntry (:name |missing-branch)
              :code $ quote $ assert= ([] :root :child)
                phlox.util/prop-cursor $ >>
                  assoc
                    phlox.util/prop-map-or ({}) :states $ {}
                    , :cursor $ [] :root
                  , :child
              :tags $ #{} :unit
            %{} 'TestEntry (:name |existing-branch)
              :code $ quote $ let
                  base $ phlox.util/prop-map-or ({}) :states $ {}
                  child $ >>
                    -> base
                      assoc :cursor $ [] :root
                      assoc :child $ assoc base :value 7
                    , :child
                assert= (Some 7) (phlox.util/prop-number child :value)
                assert= ([] :root :child) (phlox.util/prop-cursor child)
              :tags $ #{} :unit
            %{} 'TestEntry (:expect-trap |expected-child-state-map) (:name |rejects-non-map-branch)
              :code $ quote $ >>
                {} $ :child 7
                , :child
            %{} 'TestEntry (:name |numeric-child-state-roundtrip)
              :code $ quote $ let
                  base $ phlox.util/prop-map-or ({}) :states $ {}
                  store $ phlox.cursor/update-states (assoc base :states base) ([] :demo 0 :drag) (assoc base :dragging? true)
                  root $ >> (phlox.util/prop-map-or store :states base) :demo
                  row $ >> root 0
                  drag $ >> row :drag
                assert= ([] :demo 0 :drag) (phlox.util/prop-cursor drag)
                assert= (Some true)
                  phlox.util/prop-bool (phlox.util/prop-map-or drag :data base) :dragging?
              :tags $ #{} :unit
            %{} 'TestEntry (:name |string-child-state-and-numeric-sibling)
              :code $ quote $ let
                  base $ phlox.util/prop-map-or ({}) :states $ {}
                  states $ -> base
                    assoc :cursor $ [] :demo
                    assoc |frequency:0 $ assoc base :data 3
                    assoc 0 $ assoc base :data 8
                  child $ >> states |frequency:0
                assert= ([] :demo |frequency:0) (phlox.util/prop-cursor child)
                assert= (Some 3) (phlox.util/prop-number child :data)
                assert= (Some 8)
                  phlox.util/prop-number (phlox.util/prop-map-or states 0 base) :data
              :tags $ #{} :unit
        'AppendableHost $ %{} 'CodeEntry
          :code $ quote $ deftrait AppendableHost
            .appendChild $ Fn AppendableHost JsObject $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'ArrayPushHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ArrayPushHost
            .push $ Fn ArrayPushHost JsObject $ -> Number
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'CanvasContextHost $ %{} 'CodeEntry
          :code $ quote $ deftrait CanvasContextHost (:font 'String)
            .measureText $ Fn CanvasContextHost String $ -> phlox.core/TextMetricsHost
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :font
          :schema $ quote Trait
        'CanvasHost $ %{} 'CodeEntry
          :code $ quote $ deftrait CanvasHost
            .getContext $ Fn CanvasHost String $ -> JsObject
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'ColorHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ColorHost
            .toNumber $ Fn ColorHost $ -> Number
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'DestroyableHost $ %{} 'CodeEntry
          :code $ quote $ deftrait DestroyableHost
            .destroy $ Fn DestroyableHost $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'DocumentHost $ %{} 'CodeEntry
          :code $ quote $ deftrait DocumentHost (:body 'JsObject)
            .createElement $ Fn DocumentHost String $ -> JsObject
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'DomEventHost $ %{} 'CodeEntry
          :code $ quote $ deftrait DomEventHost (:clientX 'Number) (:clientY 'Number) (:data 'PixiEventDataHost) (:deltaY 'Number) (:key 'String) (:keyCode 'Number) (:ctrlKey 'Bool) (:metaKey 'Bool) (:shiftKey 'Bool)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'EventTargetHost $ %{} 'CodeEntry
          :code $ quote $ deftrait EventTargetHost
            .addEventListener $ Fn EventTargetHost String
              Fn phlox.core/DomEventHost $ -> Unit
              -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'EventTargetWithOptionsHost $ %{} 'CodeEntry
          :code $ quote $ deftrait EventTargetWithOptionsHost
            .addEventListener $ Fn EventTargetWithOptionsHost String
              Fn phlox.core/DomEventHost $ -> Unit
              , JsObject $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'FontFaceObserverHost $ %{} 'CodeEntry
          :code $ quote $ deftrait FontFaceObserverHost
            .load $ Fn FontFaceObserverHost $ -> phlox.core/PromiseHost
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GeometryAttributeHost $ %{} 'CodeEntry
          :code $ quote $ deftrait GeometryAttributeHost
            .addAttribute $ Fn GeometryAttributeHost String JsObject Number $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GeometryIndexHost $ %{} 'CodeEntry
          :code $ quote $ deftrait GeometryIndexHost
            .addIndex $ Fn GeometryIndexHost JsObject $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'HsluvHost $ %{} 'CodeEntry
          :code $ quote $ deftrait HsluvHost (:hsluv_h 'Number) (:hsluv_s 'Number) (:hsluv_l 'Number) (:rgb_r 'Number) (:rgb_g 'Number) (:rgb_b 'Number)
            .hsluvToRgb $ Fn HsluvHost $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :hsluv_h :hsluv_l :hsluv_s
          :schema $ quote Trait
        'JsArrayHost $ %{} 'CodeEntry
          :code $ quote $ deftrait JsArrayHost
            .push $ Fn JsArrayHost JsObject $ -> Number
            .forEach $ Fn JsArrayHost
              Fn JsObject $ -> Unit
              -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'JsEntriesHost $ %{} 'CodeEntry
          :code $ quote $ deftrait JsEntriesHost
            .forEach $ Fn JsEntriesHost
              Fn phlox.core/JsEntryHost $ -> Unit
              -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'JsEntryHost $ %{} 'CodeEntry
          :code $ quote $ deftrait JsEntryHost (:0 'String) (:1 'JsObject)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'JsReflectHost $ %{} 'CodeEntry
          :code $ quote $ deftrait JsReflectHost
            .get $ Fn JsReflectHost JsObject String $ -> JsObject
            .set $ Fn JsReflectHost JsObject String JsObject $ -> Bool
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PhloxWindowHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PhloxWindowHost (:_phloxTree 'PixiAppHost)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :_phloxTree
          :schema $ quote Trait
        'PixiAnchorHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PixiAnchorHost
            .set $ Fn PixiAnchorHost Number $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PixiAnchoredHost $ %{} 'CodeEntry
          :doc "|A Pixi Sprite or Text: a display object that also has an anchor point."
          :code $ quote $ deftrait PixiAnchoredHost (:anchor 'PixiAnchorHost)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PixiAppHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PixiAppHost (:renderer 'PixiRendererHost) (:stage 'PixiDisplayHost) (:ticker 'PixiTickerHost) (:view 'JsObject)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PixiContainerHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PixiContainerHost
            .addChild $ Fn PixiContainerHost phlox.core/PixiDisplayHost $ -> Unit
            .addChildAt $ Fn PixiContainerHost phlox.core/PixiDisplayHost Number $ -> Unit
            .getChildAt $ Fn PixiContainerHost Number $ -> JsObject
            .removeChildAt $ Fn PixiContainerHost Number $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PixiDisplayHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PixiDisplayHost (:alpha 'Number) (:angle 'Number) (:rotation 'Number) (:pivot 'PixiVectorHost) (:position 'PixiVectorHost) (:scale 'PixiVectorHost) (:width 'Number) (:height 'Number) (:eventMode 'String) (:buttonMode 'Bool)
            :filters $ JsNullish JsObject
            .addChild $ Fn PixiDisplayHost phlox.core/PixiDisplayHost $ -> Unit
            .addChildAt $ Fn PixiDisplayHost phlox.core/PixiDisplayHost Number $ -> Unit
            .getChildAt $ Fn PixiDisplayHost Number $ -> phlox.core/PixiDisplayHost
            .removeChildAt $ Fn PixiDisplayHost Number $ -> Unit
            .on $ Fn PixiDisplayHost String
              Fn JsObject $ -> Unit
              -> Unit
            .off $ Fn PixiDisplayHost String $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :alpha :angle :buttonMode :eventMode :filters :height :rotation :width
          :schema $ quote Trait
        'PixiEventDataHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PixiEventDataHost (:global 'PixiVectorHost)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PixiGeometryHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PixiGeometryHost
            .addAttribute $ Fn PixiGeometryHost Dynamic Dynamic Dynamic $ -> Unit
            .addIndex $ Fn PixiGeometryHost Dynamic $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PixiGraphicsHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PixiGraphicsHost
            .clear $ Fn PixiGraphicsHost $ -> Unit
            .beginFill $ Fn PixiGraphicsHost Number Number $ -> Unit
            .endFill $ Fn PixiGraphicsHost $ -> Unit
            .closePath $ Fn PixiGraphicsHost $ -> Unit
            .beginHole $ Fn PixiGraphicsHost $ -> Unit
            .endHole $ Fn PixiGraphicsHost $ -> Unit
            .moveTo $ Fn PixiGraphicsHost Number Number $ -> Unit
            .lineTo $ Fn PixiGraphicsHost Number Number $ -> Unit
            .arc $ Fn PixiGraphicsHost Number Number Number Number Number Bool $ -> Unit
            .arcTo $ Fn PixiGraphicsHost Number Number Number Number Number $ -> Unit
            .bezierCurveTo $ Fn PixiGraphicsHost Number Number Number Number Number Number $ -> Unit
            .quadraticCurveTo $ Fn PixiGraphicsHost Number Number Number Number $ -> Unit
            .drawCircle $ Fn PixiGraphicsHost Number Number Number $ -> Unit
            .drawRect $ Fn PixiGraphicsHost Number Number Number Number $ -> Unit
            .drawRoundedRect $ Fn PixiGraphicsHost Number Number Number Number Number $ -> Unit
            .lineStyle $ Fn PixiGraphicsHost JsObject $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PixiLineCapHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PixiLineCapHost
            :BUTT $ JsNullish JsObject
            :ROUND $ JsNullish JsObject
            :SQUARE $ JsNullish JsObject
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PixiLineJoinHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PixiLineJoinHost
            :BEVEL $ JsNullish JsObject
            :MITER $ JsNullish JsObject
            :ROUND $ JsNullish JsObject
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PixiMeshHost $ %{} 'CodeEntry
          :doc "|A Pixi Mesh: a display object that also carries its shader."
          :code $ quote $ deftrait PixiMeshHost (:geometry 'JsObject) (:shader 'PixiShaderHost)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :geometry :shader
          :schema $ quote Trait
        'PixiPluginsHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PixiPluginsHost (:accessibility 'DestroyableHost)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PixiPointerEventHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PixiPointerEventHost (:global 'PixiVectorHost) (:ctrlKey 'Bool) (:metaKey 'Bool)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PixiRendererHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PixiRendererHost (:plugins 'PixiPluginsHost)
            .render $ Fn PixiRendererHost phlox.core/PixiDisplayHost $ -> Unit
            .resize $ Fn PixiRendererHost Number Number $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PixiScaleHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PixiScaleHost
            .set $ Fn PixiScaleHost Number Number $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PixiShaderClassHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PixiShaderClassHost
            .from $ Fn PixiShaderClassHost String String (JsNullish schema/PhloxHostObject) (-> JsObject)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PixiShaderHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PixiShaderHost (:uniforms 'JsObject)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PixiSpriteClassHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PixiSpriteClassHost
            .from $ Fn PixiSpriteClassHost String $ -> phlox.core/PixiDisplayHost
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PixiTextGradientHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PixiTextGradientHost (:LINEAR_HORIZONTAL 'Number) (:LINEAR_VERTICAL 'Number)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PixiTextureClassHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PixiTextureClassHost
            .from $ Fn PixiTextureClassHost String $ -> (JsNullish JsObject)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PixiTickerClassHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PixiTickerClassHost (:shared 'PixiTickerHost) (:system 'PixiTickerHost)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PixiTickerHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PixiTickerHost
            .stop $ Fn PixiTickerHost $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PixiVectorHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PixiVectorHost (:x 'Number) (:y 'Number)
            .set $ Fn PixiVectorHost Number Number $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :x :y
          :schema $ quote Trait
        'PromiseHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PromiseHost
            .then $ Fn PromiseHost
              Fn JsObject $ -> Unit
              -> JsObject
            .catch $ Fn PromiseHost
              Fn JsObject $ -> Unit
              -> JsObject
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'StageConfig $ %{} 'CodeEntry
          :code $ quote $ defstruct StageConfig
            :move $ List Number
            :scale Number
          :schema $ quote StructDef
        'TextMetricsHost $ %{} 'CodeEntry
          :code $ quote $ deftrait TextMetricsHost (:width 'Number)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'as-host-object $ %{} 'CodeEntry
          :code $ quote $ defn as-host-object (raw) (js-cast raw 'phlox.schema/PhloxHostObject)
          :schema $ quote $ Fn T (-> schema/PhloxHostObject) (:generics T) (:features :js-ffi)
        'as-pixi-anchored $ %{} 'CodeEntry
          :code $ quote $ defn as-pixi-anchored (target) (js-cast target 'phlox.core/PixiAnchoredHost)
          :schema $ quote $ Fn PixiDisplayHost (-> PixiAnchoredHost) (:features :js-ffi)
        'as-pixi-display $ %{} 'CodeEntry
          :code $ quote $ defn as-pixi-display (raw) (js-cast raw 'phlox.core/PixiDisplayHost)
          :schema $ quote $ Fn JsObject (-> PixiDisplayHost) (:features :js-ffi)
        'as-pixi-graphics $ %{} 'CodeEntry
          :code $ quote $ defn as-pixi-graphics (target) (js-cast target 'phlox.core/PixiGraphicsHost)
          :schema $ quote $ Fn PixiDisplayHost (-> PixiGraphicsHost) (:features :js-ffi)
        'child-pair $ %{} 'CodeEntry
          :code $ quote $ defn child-pair (k el)
            assert-type ([] k el) (Tuple schema/PhloxChildKey schema/PhloxChild)
          :schema $ quote $ Fn schema/PhloxChildKey schema/PhloxChild
            -> $ Tuple schema/PhloxChildKey schema/PhloxChild
        'circle $ %{} 'CodeEntry
          :code $ quote $ defmacro circle (props & children)
            quasiquote $ phlox.core/circle-list ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag schema/PhloxPropValue
            & $ Expr schema/PhloxChild
            -> $ Expr schema/PhloxElement
        'circle-list $ %{} 'CodeEntry
          :code $ quote $ defn circle-list (props children) (dev-check props lilac-circle) (create-element :circle props children)
          :schema $ quote $ Fn (Map Tag schema/PhloxPropValue) (List schema/PhloxChild) (-> schema/PhloxElement)
        'clear-phlox-caches! $ %{} 'CodeEntry
          :code $ quote $ defn clear-phlox-caches! () &unit
          :schema $ quote $ Fn (-> Unit)
        'color->number $ %{} 'CodeEntry
          :code $ quote $ defn color->number (raw-color)
            .toNumber $ js-cast raw-color 'phlox.core/ColorHost
          :schema $ quote $ Fn JsObject (-> Number) (:features :js-ffi)
        'container $ %{} 'CodeEntry
          :code $ quote $ defmacro container (props & children)
            quasiquote $ phlox.core/container-list ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag schema/PhloxPropValue
            & $ Expr schema/PhloxChild
            -> $ Expr schema/PhloxElement
        'container-list $ %{} 'CodeEntry
          :code $ quote $ defn container-list (props children) (dev-check props lilac-container) (create-element :container props children)
          :schema $ quote $ Fn (Map Tag schema/PhloxPropValue) (List schema/PhloxChild) (-> schema/PhloxElement)
        'create-element $ %{} 'CodeEntry
          :code $ quote $ defn create-element (tag props children)
            schema/PhloxElement :name tag :props props :children $ phlox.util/index-children children
          :schema $ quote $ Fn Tag (Map Tag schema/PhloxPropValue) (List schema/PhloxChild) (-> schema/PhloxElement)
        'create-list $ %{} 'CodeEntry
          :code $ quote $ defn create-list (tag props children)
            schema/PhloxElement :name tag :props props :children $ phlox.util/filter-children children
          :schema $ quote $ Fn Tag (Map Tag schema/PhloxPropValue)
            List $ Tuple schema/PhloxChildKey schema/PhloxChild
            -> schema/PhloxElement
        'defcomp $ %{} 'CodeEntry
          :code $ quote $ defmacro defcomp (name params & body)
            quasiquote $ defn ~name ~params ~@body
          :schema $ quote $ Macro SyntaxSymbol SyntaxList (& Syntax)
            -> $ Definition Fn
        'ffi-abs $ %{} 'CodeEntry
          :code $ quote $ defn ffi-abs (value)
            js-ffi.contract/expect-number |Math.abs $ js/Math.abs value
          :schema $ quote $ Fn Number (-> Number) (:features :js-ffi)
        'ffi-accessibility $ %{} 'CodeEntry
          :code $ quote $ defn ffi-accessibility (plugins) (plugins :accessibility)
          :schema $ quote $ Fn PixiPluginsHost (-> DestroyableHost) (:features :js-ffi)
        'ffi-add-child $ %{} 'CodeEntry
          :code $ quote $ defn ffi-add-child (parent child) (.addChild parent child) &unit
          :schema $ quote $ Fn PixiContainerHost PixiDisplayHost (-> Unit) (:features :js-ffi)
        'ffi-add-event-listener $ %{} 'CodeEntry
          :code $ quote $ defn ffi-add-event-listener (target event callback) (.addEventListener target event callback) &unit
          :schema $ quote $ Fn EventTargetHost String
            Fn DomEventHost $ -> Unit
            -> Unit
            :features :js-ffi
        'ffi-add-event-listener-options $ %{} 'CodeEntry
          :code $ quote $ defn ffi-add-event-listener-options (target event callback options) (.addEventListener target event callback options) &unit
          :schema $ quote $ Fn EventTargetWithOptionsHost String
            Fn DomEventHost $ -> Unit
            , JsObject (-> Unit) (:features :js-ffi)
        'ffi-anchor $ %{} 'CodeEntry
          :code $ quote $ defn ffi-anchor (target) (target :anchor)
          :schema $ quote $ Fn PixiAnchoredHost (-> PixiAnchorHost) (:features :js-ffi)
        'ffi-append-child $ %{} 'CodeEntry
          :code $ quote $ defn ffi-append-child (parent child)
            .appendChild (js-cast parent AppendableHost) child
            , &unit
          :schema $ quote $ Fn JsObject JsObject (-> Unit) (:features :js-ffi)
        'ffi-atan2 $ %{} 'CodeEntry
          :code $ quote $ defn ffi-atan2 (y x)
            js-ffi.contract/expect-number |Math.atan2 $ js/Math.atan2 y x
          :schema $ quote $ Fn Number Number (-> Number) (:features :js-ffi)
        'ffi-bool $ %{} 'CodeEntry
          :code $ quote $ defn ffi-bool (value) (js-ffi.contract/expect-bool |Phlox.boolean value)
          :schema $ quote $ Fn T (-> Bool) (:generics T) (:features :js-ffi)
        'ffi-cos $ %{} 'CodeEntry
          :code $ quote $ defn ffi-cos (value)
            js-ffi.contract/expect-number |Math.cos $ js/Math.cos value
          :schema $ quote $ Fn Number (-> Number) (:features :js-ffi)
        'ffi-create-element $ %{} 'CodeEntry
          :code $ quote $ defn ffi-create-element (document tag) (.createElement document tag)
          :schema $ quote $ Fn DocumentHost String (-> JsObject) (:features :js-ffi)
        'ffi-destroy $ %{} 'CodeEntry
          :code $ quote $ defn ffi-destroy (target) (.destroy target) &unit
          :schema $ quote $ Fn DestroyableHost (-> Unit) (:features :js-ffi)
        'ffi-document $ %{} 'CodeEntry
          :code $ quote $ defn ffi-document () (js-cast js/document 'phlox.core/DocumentHost)
          :schema $ quote $ Fn (-> DocumentHost) (:features :js-ffi)
        'ffi-document-body $ %{} 'CodeEntry
          :code $ quote $ defn ffi-document-body (document) (document :body)
          :schema $ quote $ Fn DocumentHost (-> JsObject) (:features :js-ffi)
        'ffi-entry-key $ %{} 'CodeEntry
          :code $ quote $ defn ffi-entry-key (entry) (entry :0)
          :schema $ quote $ Fn JsEntryHost (-> String) (:features :js-ffi)
        'ffi-entry-value $ %{} 'CodeEntry
          :code $ quote $ defn ffi-entry-value (entry) (entry :1)
          :schema $ quote $ Fn JsEntryHost (-> JsObject) (:features :js-ffi)
        'ffi-event-client-x $ %{} 'CodeEntry
          :code $ quote $ defn ffi-event-client-x (event) (event :clientX)
          :schema $ quote $ Fn DomEventHost (-> Number) (:features :js-ffi)
        'ffi-event-client-y $ %{} 'CodeEntry
          :code $ quote $ defn ffi-event-client-y (event) (event :clientY)
          :schema $ quote $ Fn DomEventHost (-> Number) (:features :js-ffi)
        'ffi-event-ctrl? $ %{} 'CodeEntry
          :code $ quote $ defn ffi-event-ctrl? (event) (event :ctrlKey)
          :schema $ quote $ Fn DomEventHost (-> Bool) (:features :js-ffi)
        'ffi-event-data $ %{} 'CodeEntry
          :code $ quote $ defn ffi-event-data (event)
            match (phlox.util/val->host event)
              (:some host)
                js-cast (js-ffi.contract/object-field |Pixi.event host |data) 'phlox.core/PixiEventDataHost
              (:none) (raise "|[phlox] expected pointer event host object")
          :schema $ quote $ Fn schema/PhloxPropValue (-> PixiEventDataHost) (:features :js-ffi)
        'ffi-event-delta-y $ %{} 'CodeEntry
          :code $ quote $ defn ffi-event-delta-y (event) (event :deltaY)
          :schema $ quote $ Fn DomEventHost (-> Number) (:features :js-ffi)
        'ffi-event-key $ %{} 'CodeEntry
          :code $ quote $ defn ffi-event-key (event) (event :key)
          :schema $ quote $ Fn DomEventHost (-> String) (:features :js-ffi)
        'ffi-event-key-code $ %{} 'CodeEntry
          :code $ quote $ defn ffi-event-key-code (event) (event :keyCode)
          :schema $ quote $ Fn DomEventHost (-> Number) (:features :js-ffi)
        'ffi-event-meta? $ %{} 'CodeEntry
          :code $ quote $ defn ffi-event-meta? (event) (event :metaKey)
          :schema $ quote $ Fn DomEventHost (-> Bool) (:features :js-ffi)
        'ffi-event-shift? $ %{} 'CodeEntry
          :code $ quote $ defn ffi-event-shift? (event) (event :shiftKey)
          :schema $ quote $ Fn DomEventHost (-> Bool) (:features :js-ffi)
        'ffi-for-each $ %{} 'CodeEntry
          :code $ quote $ defn ffi-for-each (items callback)
            .forEach (js-cast items JsArrayHost) callback
            , &unit
          :schema $ quote $ Fn JsObject
            Fn JsObject $ -> Unit
            -> Unit
            :features :js-ffi
        'ffi-geometry-add-attribute! $ %{} 'CodeEntry
          :code $ quote $ defn ffi-geometry-add-attribute! (target id buffer size)
            .addAttribute (js-cast target GeometryAttributeHost) id buffer size
            , &unit
          :schema $ quote $ Fn JsObject String JsObject Number (-> Unit) (:features :js-ffi)
        'ffi-geometry-add-index! $ %{} 'CodeEntry
          :code $ quote $ defn ffi-geometry-add-index! (target index)
            .addIndex (js-cast target GeometryIndexHost) index
            , &unit
          :schema $ quote $ Fn JsObject JsObject (-> Unit) (:features :js-ffi)
        'ffi-get-context $ %{} 'CodeEntry
          :code $ quote $ defn ffi-get-context (element kind) (.getContext element kind)
          :schema $ quote $ Fn CanvasHost String (-> JsObject) (:features :js-ffi)
        'ffi-global $ %{} 'CodeEntry
          :code $ quote $ defn ffi-global (data) (data :global)
          :schema $ quote $ Fn PixiEventDataHost (-> PixiVectorHost) (:features :js-ffi)
        'ffi-graphics-clear! $ %{} 'CodeEntry
          :code $ quote $ defn ffi-graphics-clear! (target)
            .clear $ as-pixi-graphics target
            , &unit
          :schema $ quote $ Fn PixiDisplayHost (-> Unit) (:features :js-ffi)
        'ffi-load-font $ %{} 'CodeEntry
          :code $ quote $ defn ffi-load-font (font)
            .load $ js-cast font 'phlox.core/FontFaceObserverHost
          :schema $ quote $ Fn JsObject (-> PromiseHost) (:features :js-ffi)
        'ffi-measure-text $ %{} 'CodeEntry
          :code $ quote $ defn ffi-measure-text (context text) (.measureText context text)
          :schema $ quote $ Fn CanvasContextHost String (-> TextMetricsHost) (:features :js-ffi)
        'ffi-nullish? $ %{} 'CodeEntry
          :code $ quote $ defn ffi-nullish? (value) (js-nullish? value)
          :schema $ quote $ Fn T (-> Bool) (:generics T) (:features :js-ffi)
        'ffi-number $ %{} 'CodeEntry
          :code $ quote $ defn ffi-number (value) (js-ffi.contract/expect-number |Phlox.number value)
          :schema $ quote $ Fn T (-> Number) (:generics T) (:features :js-ffi)
        'ffi-object-x $ %{} 'CodeEntry
          :code $ quote $ defn ffi-object-x (value) (value :x)
          :schema $ quote $ Fn PixiVectorHost (-> Number) (:features :js-ffi)
        'ffi-object-y $ %{} 'CodeEntry
          :code $ quote $ defn ffi-object-y (value) (value :y)
          :schema $ quote $ Fn PixiVectorHost (-> Number) (:features :js-ffi)
        'ffi-pivot $ %{} 'CodeEntry
          :code $ quote $ defn ffi-pivot (target) (target :pivot)
          :schema $ quote $ Fn PixiDisplayHost (-> PixiVectorHost) (:features :js-ffi)
        'ffi-plugins $ %{} 'CodeEntry
          :code $ quote $ defn ffi-plugins (renderer) (renderer :plugins)
          :schema $ quote $ Fn PixiRendererHost (-> PixiPluginsHost) (:features :js-ffi)
        'ffi-position $ %{} 'CodeEntry
          :code $ quote $ defn ffi-position (target) (target :position)
          :schema $ quote $ Fn PixiDisplayHost (-> PixiVectorHost) (:features :js-ffi)
        'ffi-push-array! $ %{} 'CodeEntry
          :code $ quote $ defn ffi-push-array! (xs x)
            .push (js-cast xs ArrayPushHost) x
          :schema $ quote $ Fn JsObject JsObject (-> Number) (:features :js-ffi)
        'ffi-random $ %{} 'CodeEntry
          :code $ quote $ defn ffi-random () (browser/random)
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'ffi-render $ %{} 'CodeEntry
          :code $ quote $ defn ffi-render (renderer stage) (.render renderer stage) &unit
          :schema $ quote $ Fn PixiRendererHost PixiDisplayHost (-> Unit) (:features :js-ffi)
        'ffi-renderer $ %{} 'CodeEntry
          :code $ quote $ defn ffi-renderer (app) (app :renderer)
          :schema $ quote $ Fn PixiAppHost (-> PixiRendererHost) (:features :js-ffi)
        'ffi-resize $ %{} 'CodeEntry
          :code $ quote $ defn ffi-resize (renderer width height) (.resize renderer width height) &unit
          :schema $ quote $ Fn PixiRendererHost Number Number (-> Unit) (:features :js-ffi)
        'ffi-scale $ %{} 'CodeEntry
          :code $ quote $ defn ffi-scale (target) (target :scale)
          :schema $ quote $ Fn PixiDisplayHost (-> PixiVectorHost) (:features :js-ffi)
        'ffi-set-anchor! $ %{} 'CodeEntry
          :code $ quote $ defn ffi-set-anchor! (anchor value) (.set anchor value) &unit
          :schema $ quote $ Fn PixiAnchorHost Number (-> Unit) (:features :js-ffi)
        'ffi-set-font! $ %{} 'CodeEntry
          :code $ quote $ defn ffi-set-font! (context font)
            calcit.js/set! (.-font context) font
            , &unit
          :schema $ quote $ Fn CanvasContextHost String (-> Unit) (:features :js-ffi)
        'ffi-set-scale! $ %{} 'CodeEntry
          :code $ quote $ defn ffi-set-scale! (target x y) (.set target x y) &unit
          :schema $ quote $ Fn PixiVectorHost Number Number (-> Unit) (:features :js-ffi)
        'ffi-set-x! $ %{} 'CodeEntry
          :code $ quote $ defn ffi-set-x! (target value)
            .set target value $ target :y
            , &unit
          :schema $ quote $ Fn PixiVectorHost Number (-> Unit) (:features :js-ffi)
        'ffi-set-y! $ %{} 'CodeEntry
          :code $ quote $ defn ffi-set-y! (target value)
            .set target (target :x) value
            , &unit
          :schema $ quote $ Fn PixiVectorHost Number (-> Unit) (:features :js-ffi)
        'ffi-shader $ %{} 'CodeEntry
          :code $ quote $ defn ffi-shader (target) (target :shader)
          :schema $ quote $ Fn PixiMeshHost (-> PixiShaderHost) (:features :js-ffi)
        'ffi-sin $ %{} 'CodeEntry
          :code $ quote $ defn ffi-sin (value)
            js-ffi.contract/expect-number |Math.sin $ js/Math.sin value
          :schema $ quote $ Fn Number (-> Number) (:features :js-ffi)
        'ffi-stage $ %{} 'CodeEntry
          :code $ quote $ defn ffi-stage (app) (app :stage)
          :schema $ quote $ Fn PixiAppHost (-> PixiDisplayHost) (:features :js-ffi)
        'ffi-stop $ %{} 'CodeEntry
          :code $ quote $ defn ffi-stop (target) (.stop target) &unit
          :schema $ quote $ Fn PixiTickerHost (-> Unit) (:features :js-ffi)
        'ffi-text-width $ %{} 'CodeEntry
          :code $ quote $ defn ffi-text-width (metrics) (metrics :width)
          :schema $ quote $ Fn TextMetricsHost (-> Number) (:features :js-ffi)
        'ffi-then $ %{} 'CodeEntry
          :code $ quote $ defn ffi-then (promise callback) (.then promise callback)
          :schema $ quote $ Fn PromiseHost
            Fn JsObject $ -> Unit
            -> JsObject
            :features :js-ffi
        'ffi-ticker $ %{} 'CodeEntry
          :code $ quote $ defn ffi-ticker (app) (app :ticker)
          :schema $ quote $ Fn PixiAppHost (-> PixiTickerHost) (:features :js-ffi)
        'ffi-uniforms $ %{} 'CodeEntry
          :code $ quote $ defn ffi-uniforms (shader) (shader :uniforms)
          :schema $ quote $ Fn PixiShaderHost (-> JsObject) (:features :js-ffi)
        'ffi-view $ %{} 'CodeEntry
          :code $ quote $ defn ffi-view (app) (app :view)
          :schema $ quote $ Fn PixiAppHost (-> JsObject) (:features :js-ffi)
        'ffi-window-height $ %{} 'CodeEntry
          :code $ quote $ defn ffi-window-height ()
            let
                viewport $ browser/viewport
              viewport :height
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'ffi-window-target $ %{} 'CodeEntry
          :code $ quote $ defn ffi-window-target () (js-cast js/window 'phlox.core/EventTargetHost)
          :schema $ quote $ Fn (-> EventTargetHost) (:features :js-ffi)
        'ffi-window-width $ %{} 'CodeEntry
          :code $ quote $ defn ffi-window-width ()
            let
                viewport $ browser/viewport
              viewport :width
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'g $ %{} 'CodeEntry
          :code $ quote $ defmacro g (op & args)
            quasiquote $ phlox.core/g-list ~op $ [] ~@args
          :schema $ quote $ Macro (Expr Tag)
            & $ Expr schema/PhloxPropValue
            -> $ Expr $ List schema/PhloxPropValue
        'g-list $ %{} 'CodeEntry
          :code $ quote $ defn g-list (op args)
            match (first args)
              (:none)
                let
                    op-val $ assert-type op schema/PhloxPropValue
                  [] op-val
              (:some data)
                do
                  match op
                    :move-to $ dev-check-message "|check :move-to" data lilac-point
                    :line-to $ dev-check-message "|check :line-to" data lilac-point
                    :line-style $ dev-check-message "|check :line-style" data lilac-line-style
                    :begin-fill $ dev-check-message "|check :fill" data lilac-begin-fill
                    :end-fill &unit
                    :close-path &unit
                    :arc $ dev-check-message "|check :arc" data lilac-arc
                    :arc-to $ dev-check-message "|check :arc-to" data lilac-arc-to
                    :bezier-to $ dev-check-message "|check :bezier-to" data lilac-bezier-to
                    :quadratic-to $ dev-check-message "|check :quadratic-to" data lilac-quadratic-to
                    :begin-hole &unit
                    :end-hole &unit
                    _ $ js/console.warn "|not supported:" op
                  let
                      op-val $ assert-type op schema/PhloxPropValue
                    [] op-val data
          :schema $ quote $ Fn Tag (List schema/PhloxPropValue)
            -> $ List schema/PhloxPropValue
            :features :js-ffi
        'get-app $ %{} 'CodeEntry
          :doc "|the Pixi application created by render!, fails before the first render"
          :code $ quote $ defn get-app ()
            match @*app
              (:some app) app
              (:none) (raise "|Phlox app not initialized before get-app")
          :schema $ quote $ Fn (-> PixiAppHost) (:features :js-ffi :state)
        'graphics $ %{} 'CodeEntry
          :code $ quote $ defmacro graphics (props & children)
            quasiquote $ phlox.core/graphics-list ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag schema/PhloxPropValue
            & $ Expr schema/PhloxChild
            -> $ Expr schema/PhloxElement
        'graphics-list $ %{} 'CodeEntry
          :code $ quote $ defn graphics-list (props children) (dev-check props lilac-graphics) (create-element :graphics props children)
          :schema $ quote $ Fn (Map Tag schema/PhloxPropValue) (List schema/PhloxChild) (-> schema/PhloxElement)
        'group $ %{} 'CodeEntry
          :code $ quote $ defmacro group (props & children)
            quasiquote $ phlox.core/group-list ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag schema/PhloxPropValue
            & $ Expr schema/PhloxChild
            -> $ Expr schema/PhloxElement
        'group-list $ %{} 'CodeEntry
          :code $ quote $ defn group-list (props children) (dev-check props lilac-container)
            noted "|which is an alias of container" $ create-element :container props children
          :schema $ quote $ Fn (Map Tag schema/PhloxPropValue) (List schema/PhloxChild) (-> schema/PhloxElement)
        'handle-drag-moving $ %{} 'CodeEntry
          :code $ quote $ defn handle-drag-moving (el)
            let
                target $ js-cast el 'phlox.core/EventTargetHost
              ffi-add-event-listener target |mousedown $ fn (event)
                reset! *drag-moving-cache $ Some $ [] (ffi-event-client-x event) (ffi-event-client-y event)
                , &unit
              ffi-add-event-listener target |mouseup $ fn (event) (reset! *drag-moving-cache None) &unit
              ffi-add-event-listener target |mousemove $ fn (event)
                when
                  or (ffi-event-meta? event) (ffi-event-ctrl? event) (ffi-event-shift? event)
                  match @*drag-moving-cache
                    (:none) &unit
                    (:some prev)
                      let
                          current $ [] (ffi-event-client-x event) (ffi-event-client-y event)
                          delta $ complex/minus current prev
                        reset! *drag-moving-cache $ Some current
                        let
                            config @*stage-config
                          reset! *stage-config $ struct-with config $ :move
                            complex/add (:move config) delta
                        render-stage-for-viewer!
                , &unit
              ffi-add-event-listener-options (js-cast el 'phlox.core/EventTargetWithOptionsHost) |wheel
                fn (event)
                  if
                    or (ffi-event-meta? event) (ffi-event-ctrl? event) (ffi-event-shift? event)
                    let
                        dy $ * 0.001 $ ffi-event-delta-y event
                        config @*stage-config
                        scale $ :scale config
                        pointer $ complex/minus
                          [] (ffi-event-client-x event) (ffi-event-client-y event)
                          []
                            * 0.5 $ ffi-window-width
                            * 0.5 $ ffi-window-height
                      when
                        not $ or
                          and (<= scale 0.1)
                            < (ffi-event-delta-y event) 0
                          and (>= scale 4)
                            > (ffi-event-delta-y event) 0
                        let
                            next-scale $ + scale dy
                            scale-ratio $ / next-scale scale
                            move $ :move config
                            next-move $ complex/add pointer $ complex/times (complex/minus move pointer) ([] scale-ratio 0)
                          reset! *stage-config $ struct-with config (:scale next-scale) (:move next-move)
                        render-stage-for-viewer!
                  , &unit
                js-object $ :passive true
          :schema $ quote $ Fn JsObject (-> Unit) (:features :js-ffi :state)
        'hclx $ %{} 'CodeEntry
          :code $ quote $ defn hclx (h c l)
            let
                to-hex $ js-cast hcl_to_hex $ Fn Number Number Number (-> String)
              color->number $ calcit.js/new Color $ to-hex h c l
          :schema $ quote $ Fn Number Number Number (-> Number) (:features :js-ffi)
        'hsluvx $ %{} 'CodeEntry
          :code $ quote $ defn hsluvx (h c l)
            let
                conv $ js-cast (calcit.js/new Hsluv) 'phlox.core/HsluvHost
              calcit.js/set! (.-hsluv_h conv) h
              calcit.js/set! (.-hsluv_s conv) c
              calcit.js/set! (.-hsluv_l conv) l
              .hsluvToRgb conv
              color->number $ calcit.js/new Color $ calcit.js/js-array (conv :rgb_r) (conv :rgb_g) (conv :rgb_b)
          :schema $ quote $ Fn Number Number Number (-> Number) (:features :js-ffi)
        'hslx $ %{} 'CodeEntry
          :code $ quote $ defn hslx (h s l)
            color->number $ calcit.js/new Color $ js-object (:h h) (:s s) (:l l) (:a 1)
          :schema $ quote $ Fn Number Number Number (-> Number) (:features :js-ffi)
        'image $ %{} 'CodeEntry
          :code $ quote $ defmacro image (props & children)
            quasiquote $ phlox.core/image-list ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag schema/PhloxPropValue
            & $ Expr schema/PhloxChild
            -> $ Expr schema/PhloxElement
        'image-list $ %{} 'CodeEntry
          :code $ quote $ defn image-list (props children) (dev-check props lilac-image) (create-element :image props children)
          :schema $ quote $ Fn (Map Tag schema/PhloxPropValue) (List schema/PhloxChild) (-> schema/PhloxElement)
        'init-pixi-app! $ %{} 'CodeEntry
          :code $ quote $ defn init-pixi-app! (options)
            let
                raw-app $ calcit.js/new PIXI/Application $ js-object (:antialias true) (:autoDensity true) (:autoStart false) (:resolution 2)
                  :width $ ffi-window-width
                  :height $ ffi-window-height
                  :backgroundColor $ phlox.util/prop-number-or options :background-color $ hslx 0 0 0
                  :interactive $ phlox.util/prop-bool-or options :interactive true
                  :backgroundAlpha $ phlox.util/prop-number-or options :background-alpha 1
                pixi-app $ js-cast raw-app 'phlox.core/PixiAppHost
                ticker-class $ js-cast PIXI/Ticker 'phlox.core/PixiTickerClassHost
              ffi-stop $ ffi-ticker pixi-app
              ffi-stop $ ticker-class :shared
              ffi-stop $ ticker-class :system
              reset! *app $ Some pixi-app
              let
                  el $ ffi-view pixi-app
                -> (ffi-document) ffi-document-body $ ffi-append-child el
                handle-drag-moving el
              -> pixi-app ffi-renderer ffi-plugins ffi-accessibility $ ffi-destroy
              ffi-add-event-listener (ffi-window-target) |resize $ fn (event)
                -> pixi-app ffi-renderer $ ffi-resize (ffi-window-width) (ffi-window-height)
                render-stage-for-viewer!
              , pixi-app
          :schema $ quote $ Fn (Map Tag schema/PhloxPropValue) (-> PixiAppHost) (:features :js-ffi :state)
        'lilac-arc $ %{} 'CodeEntry
          :code $ quote $ def lilac-arc &unit
          :schema $ quote Unit
        'lilac-arc-to $ %{} 'CodeEntry
          :code $ quote $ def lilac-arc-to &unit
          :schema $ quote Unit
        'lilac-begin-fill $ %{} 'CodeEntry
          :code $ quote $ def lilac-begin-fill &unit
          :schema $ quote Unit
        'lilac-bezier-to $ %{} 'CodeEntry
          :code $ quote $ def lilac-bezier-to &unit
          :schema $ quote Unit
        'lilac-image $ %{} 'CodeEntry
          :code $ quote $ def lilac-image &unit
          :schema $ quote Unit
        'lilac-mesh $ %{} 'CodeEntry
          :code $ quote $ def lilac-mesh &unit
          :schema $ quote Unit
        'lilac-quadratic-to $ %{} 'CodeEntry
          :code $ quote $ def lilac-quadratic-to &unit
          :schema $ quote Unit
        'line-segment->ops $ %{} 'CodeEntry
          :code $ quote $ defn line-segment->ops (pair)
            match pair
              (List pair0)
                match (nth pair0 0)
                  (:some p0)
                    match (nth pair0 1)
                      (:some p1)
                        [] (g :move-to p0) (g :line-to p1)
                      (:none) ([])
                  (:none) ([])
              _ $ []
          :schema $ quote $ Fn schema/PhloxPropValue
            -> $ List $ List schema/PhloxPropValue
            :features :js-ffi
        'line-segments $ %{} 'CodeEntry
          :code $ quote $ defmacro line-segments (props & children)
            quasiquote $ phlox.core/line-segments-list ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag schema/PhloxPropValue
            & $ Expr schema/PhloxChild
            -> $ Expr schema/PhloxElement
        'line-segments-list $ %{} 'CodeEntry
          :code $ quote $ defn line-segments-list (props children) (dev-check props lilac-line-segments)
            let
                line-style $ phlox.util/prop props :style
                segments $ phlox.util/prop-list-or props :segments $ []
                head-ops $ match line-style
                  (:some style)
                    [] $ g :line-style style
                  (:none) ([])
              create-element :graphics
                assoc props :ops $ concat head-ops $ mapcat segments line-segment->ops
                , children
          :schema $ quote $ Fn (Map Tag schema/PhloxPropValue) (List schema/PhloxChild) (-> schema/PhloxElement) (:features :js-ffi)
        'mesh $ %{} 'CodeEntry
          :code $ quote $ defmacro mesh (props & children)
            quasiquote $ phlox.core/mesh-list ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag schema/PhloxPropValue
            & $ Expr schema/PhloxChild
            -> $ Expr schema/PhloxElement
        'mesh-list $ %{} 'CodeEntry
          :code $ quote $ defn mesh-list (props children) (dev-check props lilac-mesh) (create-element :mesh props children)
          :schema $ quote $ Fn (Map Tag schema/PhloxPropValue) (List schema/PhloxChild) (-> schema/PhloxElement)
        'mount-app! $ %{} 'CodeEntry
          :code $ quote $ defn mount-app! (app dispatch!)
            let
                element-tree $ render-element app dispatch!
              .addChild
                ffi-stage $ get-app
                , element-tree
              , &unit
          :schema $ quote $ Fn schema/PhloxElement schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
        'on-control-event $ %{} 'CodeEntry
          :code $ quote $ defn on-control-event (elapsed states delta)
            if (:left-b? states) (reset-stage-config!)
              let
                  move $ :left-move states
                  scales $ :right-move delta
                update-stage-config!
                  map move $ fn (x)
                    * x (ffi-abs x) 0.02
                  nth scales 1
          :schema $ quote $ Fn Number touch-control.core/ControlState touch-control.core/ControlDelta (-> Unit) (:features :js-ffi :state)
        'on-fn $ %{} 'CodeEntry
          :code $ quote $ defn on-fn (f) f
          :schema $ quote $ Fn schema/PhloxEventHandler (-> schema/PhloxEventHandler)
        'path-graphics $ %{} 'CodeEntry
          :code $ quote $ defn path-graphics (position ops)
            path-graphics-with
              {} $ :position position
              , ops
          :schema $ quote $ Fn (List Number) (List schema/PathOp) (-> schema/PhloxElement) (:features :js-ffi)
          :tests $ [] $ %{} 'TestEntry (:name |directed-arc-and-quadratic-payloads)
            :code $ quote $ let
                point $ [] 1 2
                end $ [] 3 4
                angles $ [] 0 1
                radians $ [] -3 2
                shape $ path-graphics point $ [] (schema/PathOp :bezier-to point angles end) (schema/PathOp :quadratic-to point end) (schema/PathOp :directed-arc point 8 angles true) (schema/PathOp :directed-arc point 8 angles false) (schema/PathOp :arc point 8 angles) (schema/PathOp :directed-arc-radians point 8 radians false) (schema/PathOp :directed-arc-radians point 8 radians true)
              assert=
                Some $ []
                  [] :bezier-to $ {} (:p1 point) (:p2 angles) (:to-p end)
                  [] :quadratic-to $ {} (:p1 point) (:to-p end)
                  [] :arc $ {} (:center point) (:radius 8) (:angle angles) (:anticlockwise? true)
                  [] :arc $ {} (:center point) (:radius 8) (:angle angles) (:anticlockwise? false)
                  [] :arc $ {} (:center point) (:radius 8) (:angle angles)
                  [] :arc $ {} (:center point) (:radius 8) (:radian radians) (:anticlockwise? false)
                  [] :arc $ {} (:center point) (:radius 8) (:radian radians) (:anticlockwise? true)
                get (:props shape) :ops
            :tags $ #{} :unit
        'path-graphics-with $ %{} 'CodeEntry
          :doc "|Render typed path operations with the same graphics props as graphics. The ops argument replaces any :ops prop."
          :code $ quote $ defn path-graphics-with (props ops)
            graphics $ assoc props :ops $ map ops
              fn (op)
                match op
                  (:move-to point) (g :move-to point)
                  (:line-to point) (g :line-to point)
                  (:arc center radius angle)
                    g :arc $ {} (:center center) (:radius radius) (:angle angle)
                  (:directed-arc center radius angle anticlockwise?)
                    g :arc $ {} (:center center) (:radius radius) (:angle angle) (:anticlockwise? anticlockwise?)
                  (:directed-arc-radians center radius radians anticlockwise?)
                    g :arc $ {} (:center center) (:radius radius) (:radian radians) (:anticlockwise? anticlockwise?)
                  (:quadratic-to control end)
                    g :quadratic-to $ {} (:p1 control) (:to-p end)
                  (:bezier-to control-1 control-2 end)
                    g :bezier-to $ {} (:p1 control-1) (:p2 control-2) (:to-p end)
                  (:close-path) (g :close-path)
                  (:begin-fill color alpha)
                    g :begin-fill $ {} (:color color) (:alpha alpha)
                  (:end-fill) (g :end-fill)
                  (:line-style color width alpha)
                    g :line-style $ {} (:color color) (:width width) (:alpha alpha)
                  (:line-style-with color width alpha join cap)
                    g :line-style $ {} (:color color) (:width width) (:alpha alpha)
                      :join $ match join
                        (:miter) :miter
                        (:bevel) :bevel
                        (:round) :round
                      :cap $ match cap
                        (:butt) :butt
                        (:round) :round
                        (:square) :square
          :schema $ quote $ Fn (Map Tag schema/PhloxPropValue) (List schema/PathOp) (-> schema/PhloxElement) (:features :js-ffi)
          :tests $ []
            %{} 'TestEntry (:name |preserves-graphics-props)
              :code $ quote $ let
                  shape $ path-graphics-with
                    {} (:angle 45) (:rotation 0.5)
                    [] $ schema/PathOp :move-to $ [] 1 2
                assert= (Some 45)
                  get (:props shape) :angle
                assert= (Some 0.5)
                  get (:props shape) :rotation
                assert=
                  Some $ [] $ [] :move-to ([] 1 2)
                  get (:props shape) :ops
            %{} 'TestEntry (:name |end-fill-order)
              :code $ quote $ let
                  shape $ path-graphics-with ({})
                    []
                      schema/PathOp :move-to $ [] 1 2
                      schema/PathOp :end-fill
                assert=
                  Some $ []
                    [] :move-to $ [] 1 2
                    [] :end-fill
                  get (:props shape) :ops
            %{} 'TestEntry (:name |line-style-with-join-cap)
              :code $ quote $ let
                  shape $ path-graphics-with ({})
                    [] $ schema/PathOp :line-style-with 123 2 0.8 (schema/LineJoin :round) (schema/LineCap :round)
                assert=
                  Some $ [] $ [] :line-style
                    {} (:color 123) (:width 2) (:alpha 0.8) (:join :round) (:cap :round)
                  get (:props shape) :ops
            %{} 'TestEntry (:name |begin-fill-preserves-graphics-ops)
              :code $ quote $ let
                  shape $ path-graphics-with ({})
                    [] (schema/PathOp :begin-fill 16711680 0.8)
                      schema/PathOp :move-to $ [] 1 2
                      schema/PathOp :end-fill
                assert=
                  Some $ []
                    g :begin-fill $ {} (:color 16711680) (:alpha 0.8)
                    g :move-to $ [] 1 2
                    g :end-fill
                  get (:props shape) :ops
              :tags $ #{} :unit
        'polyline $ %{} 'CodeEntry
          :code $ quote $ defmacro polyline (props & children)
            quasiquote $ phlox.core/polyline-list ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag schema/PhloxPropValue
            & $ Expr schema/PhloxChild
            -> $ Expr schema/PhloxElement
        'polyline-list $ %{} 'CodeEntry
          :code $ quote $ defn polyline-list (props children) (dev-check props lilac-polyline)
            let
                line-style $ phlox.util/prop props :style
                points $ phlox.util/prop-list-or props :points $ []
                head-ops $ match line-style
                  (:some style)
                    [] $ g :line-style style
                  (:none) ([])
                move-ops $ match (nth points 0)
                  (:some p0)
                    [] $ g :move-to p0
                  (:none) ([])
                line-ops $ -> points rest $ map
                  fn (p) (g :line-to p)
              create-element :graphics
                assoc props :ops $ concat head-ops move-ops line-ops
                , children
          :schema $ quote $ Fn (Map Tag schema/PhloxPropValue) (List schema/PhloxChild) (-> schema/PhloxElement) (:features :js-ffi)
        'rect $ %{} 'CodeEntry
          :code $ quote $ defmacro rect (props & children)
            quasiquote $ phlox.core/rect-list ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag schema/PhloxPropValue
            & $ Expr schema/PhloxChild
            -> $ Expr schema/PhloxElement
        'rect-list $ %{} 'CodeEntry
          :code $ quote $ defn rect-list (props children) (dev-check props lilac-rect) (create-element :rect props children)
          :schema $ quote $ Fn (Map Tag schema/PhloxPropValue) (List schema/PhloxChild) (-> schema/PhloxElement)
        'render! $ %{} 'CodeEntry
          :code $ quote $ defn render! (expanded-app dispatch! options)
            match @*app
              (:some _app) &unit
              (:none)
                let
                    app $ init-pixi-app! options
                  calcit.js/set!
                    .-_phloxTree $ js-cast js/window 'phlox.core/PhloxWindowHost
                    , app
                  , &unit
            reset! *dispatch-fn dispatch!
            let
                wrap-dispatch $ fn (op data)
                  fn-type $ Fn schema/PhloxDispatchOp schema/PhloxPropValue (-> Unit) (:features :io :js-ffi :state)
                  let
                      opt-data $ match data
                        (Option opt) opt
                        _ $ Some data
                    match op
                      (List cursor)
                        @*dispatch-fn $ schema/PhloxOp :states cursor opt-data
                      (Tag op-tag)
                        @*dispatch-fn $ schema/PhloxOp :op op-tag opt-data
                      (schema/PhloxOp direct-op) (@*dispatch-fn direct-op)
              match @*tree-element
                (:none)
                  do (mount-app! expanded-app wrap-dispatch) (handle-keyboard-events *tree-element wrap-dispatch)
                (:some _) (rerender-app! expanded-app wrap-dispatch options)
              reset! *tree-element $ Some expanded-app
            render-stage-for-viewer!
          :schema $ quote $ Fn schema/PhloxElement
            Fn schema/PhloxOp (-> Unit) (:features :io :js-ffi :state)
            Map Tag schema/PhloxPropValue
            -> Unit
            :features :io :js-ffi :state
        'render-stage-for-viewer! $ %{} 'CodeEntry
          :code $ quote $ defn render-stage-for-viewer! ()
            let
                config @*stage-config
                scale $ :scale config
                move $ :move config
              ffi-set-x!
                ffi-position $ ffi-stage $ get-app
                +
                  * 0.5 $ ffi-number js/window.innerWidth
                  .unwrap-or (nth move 0) 0
              ffi-set-y!
                ffi-position $ ffi-stage $ get-app
                +
                  * 0.5 $ ffi-number js/window.innerHeight
                  .unwrap-or (nth move 1) 0
              -> (get-app) ffi-stage ffi-scale $ ffi-set-scale! scale scale
            -> (get-app) ffi-renderer $ ffi-render $ ffi-stage (get-app)
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
        'rerender-app! $ %{} 'CodeEntry
          :code $ quote $ defn rerender-app! (app dispatch! options) (; js/console.log "|rerender tree" app @*tree-element)
            match @*tree-element
              (:some prev-tree)
                update-children
                  [] $ [] 0 app
                  [] $ [] 0 prev-tree
                  ffi-stage $ get-app
                  , dispatch! options
              (:none)
                raise "|Phlox tree element not initialized before rerender-app!"
          :schema $ quote $ Fn schema/PhloxElement schema/PhloxDispatch (Map Tag schema/PhloxPropValue) (-> Unit) (:features :io :js-ffi :state)
        'reset-stage-config! $ %{} 'CodeEntry
          :code $ quote $ defn reset-stage-config! ()
            let
                config @*stage-config
                move0 $ :move config
                scale0 $ :scale config
              when
                or
                  not= ([] 0 0) move0
                  not= 1 scale0
                let
                    l $ vec-length move0
                    move $ if (< l 4) ([] 0 0)
                      complex/add move0 $ complex/times move0 $ [] (&/ -4 l) 0
                    delta $ - scale0 1
                    scale $ if
                      > 0.01 $ ffi-abs delta
                      , 1 $ + scale0
                        if (> delta 0) -0.01 0.01
                  reset! *stage-config $ StageConfig :move move :scale scale
                render-stage-for-viewer!
              , &unit
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
        'text $ %{} 'CodeEntry
          :code $ quote $ defmacro text (props & children)
            quasiquote $ phlox.core/text-list ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag schema/PhloxPropValue
            & $ Expr schema/PhloxChild
            -> $ Expr schema/PhloxElement
        'text-list $ %{} 'CodeEntry
          :code $ quote $ defn text-list (props children) (dev-check props lilac-text) (create-element :text props children)
          :schema $ quote $ Fn (Map Tag schema/PhloxPropValue) (List schema/PhloxChild) (-> schema/PhloxElement)
        'update-stage-config! $ %{} 'CodeEntry
          :code $ quote $ defn update-stage-config! (move scale-change)
            let
                config @*stage-config
                scale0 $ :scale config
              when
                and
                  or
                    not= ([] 0 0) move
                    not= 0 scale-change
                  not $ and (> scale-change 0) (>= scale0 8)
                let
                    prev $ :move config
                    next-move $ complex/add
                      complex/minus prev $ complex/scale (complex/conjugate move) 0.05
                      complex/scale prev $ / (* 0.01 scale-change) scale0
                    next-scale $ &+ scale0 $ * 0.01 scale-change
                  reset! *stage-config $ StageConfig :move next-move :scale $ &max 0.2 (&min next-scale 8)
                render-stage-for-viewer!
              , &unit
          :schema $ quote $ Fn (List Number) Number (-> Unit) (:features :js-ffi :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.core $ :require (|pixi.js :as PIXI) (phlox.schema :as schema)
          phlox.render :refer $ render-element update-element update-children
          phlox.util :refer $ index-items remove-nil-values detect-func-in-map?
          phlox.check :refer $ dev-check lilac-color lilac-rect lilac-text lilac-container lilac-graphics lilac-point lilac-circle dev-check-message lilac-line-style lilac-polyline lilac-line-segments lilac-event-map
          phlox.keyboard :refer $ handle-keyboard-events
          phlox.complex :as complex
          phlox.math :refer $ vec-length
          |hsluv :refer $ Hsluv
          |pixi.js :refer $ Color
          js-ffi.browser :as browser
          |@quamolit/phlox-utils :refer $ hcl_to_hex
    'phlox.cursor $ %{} 'FileEntry
      :defs $ {}
        'assoc-state-path $ %{} 'CodeEntry
          :code $ quote $ defn assoc-state-path (tree path data)
            match (first path)
              (:none) tree
              (:some k)
                let
                    rest-path $ rest path
                  if (empty? rest-path) (assoc tree k data)
                    let
                        branch $ phlox.util/prop-map-or tree k $ {}
                      assoc tree k $ assoc-state-path branch rest-path data
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (List phlox.schema/PhloxChildKey) phlox.schema/PhloxPropValue
            -> $ Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
        'update-states $ %{} 'CodeEntry
          :code $ quote $ defn update-states (store cursor data)
            assoc store :states $ assoc-state-path
              phlox.util/prop-map-or store :states $ {}
              conj cursor :data
              , data
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (List phlox.schema/PhloxChildKey) phlox.schema/PhloxPropValue
            -> $ Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.cursor
    'phlox.hooks $ %{} 'FileEntry
      :defs $ {}
        'PhloxStateSlot $ %{} 'CodeEntry
          :code $ quote $ defstruct PhloxStateSlot (:generics S)
            :cursor $ List schema/PhloxChildKey
            :value S
            :initial S
            :encode $ Fn S $ -> schema/PhloxPropValue
            :impls PhloxStateSlotOps
          :schema $ quote StructDef
        'PhloxStateSlotOps $ %{} 'CodeEntry
          :code $ quote $ deftrait PhloxStateSlotOps
            .get $ Fn (phlox.hooks/PhloxStateSlot S) (-> S) (:generics S)
            .cursor $ Fn (phlox.hooks/PhloxStateSlot S)
              -> $ List phlox.schema/PhloxChildKey
              :generics S
            .set! $ Fn (phlox.hooks/PhloxStateSlot S) phlox.schema/PhloxDispatch S (-> Unit) (:generics S) (:features :io :js-ffi :state)
            .update! $ Fn (phlox.hooks/PhloxStateSlot S) phlox.schema/PhloxDispatch
              Fn S (-> S) (:features :pass)
              -> Unit
              :generics S
              :features :io :js-ffi :state
            .reset! $ Fn (phlox.hooks/PhloxStateSlot S) phlox.schema/PhloxDispatch (-> Unit) (:generics S) (:features :io :js-ffi :state)
          :schema $ quote Trait
        'PhloxStateSlotOpsImpl $ %{} 'CodeEntry
          :code $ quote $ defimpl PhloxStateSlot PhloxStateSlotOps
            .get $ fn (self)
              fn-type $ Fn (PhloxStateSlot S) (-> S) (:generics S)
              :value self
            .cursor $ fn (self)
              fn-type $ Fn (PhloxStateSlot S)
                -> $ List schema/PhloxChildKey
                :generics S
              :cursor self
            .set! $ fn (self d! next-value)
              fn-type $ Fn (PhloxStateSlot S) schema/PhloxDispatch S (-> Unit) (:generics S) (:features :io :js-ffi :state)
              let
                  enc $ :encode self
                d! (:cursor self) (enc next-value)
            .update! $ fn (self d! f)
              fn-type $ Fn (PhloxStateSlot S) schema/PhloxDispatch
                Fn S (-> S) (:features :pass)
                -> Unit
                :generics S
                :features :io :js-ffi :state
              let
                  enc $ :encode self
                  next-value $ f $ :value self
                d! (:cursor self) (enc next-value)
            .reset! $ fn (self d!)
              fn-type $ Fn (PhloxStateSlot S) schema/PhloxDispatch (-> Unit) (:generics S) (:features :io :js-ffi :state)
              let
                  enc $ :encode self
                d! (:cursor self)
                  enc $ :initial self
          :schema $ quote Impl
        'SliderHook $ %{} 'CodeEntry
          :code $ quote $ defstruct SliderHook (:element schema/PhloxElement) (:value Number)
            :cursor $ List schema/PhloxChildKey
            :impls schema/PhloxPlugin
          :schema $ quote StructDef
          :tests $ [] $ %{} 'TestEntry (:name |plugin-ui-and-transformable)
            :code $ quote $ let
                el $ ->
                  circle $ {} $ :radius 10
                  .at 120 80
                  .with-alpha 0.8
                  .with-rotation 0.5
                  .with-scale 2
                el2 $ -> el
                  .with-position $ [] 10 20
                  .with-scale $ [] 1.5 2
                hook $ SliderHook :element el :value 5 :cursor $ [] :s1
                boxed $ dyn:box hook schema/PhloxPlugin
              assert=
                Some $ [] 120 80
                util/prop-numbers (:props el) :position
              assert= (Some 0.8)
                util/prop-number (:props el) :alpha
              assert= (Some 0.5)
                util/prop-number (:props el) :rotation
              assert= (Some 2)
                util/prop-number (:props el) :scale
              assert=
                Some $ [] 10 20
                util/prop-numbers (:props el2) :position
              assert=
                Some $ [] 1.5 2
                util/prop-numbers (:props el2) :scale
              assert= :circle $ :name $ .ui hook
              assert= :circle $ :name $ schema/render-plugin hook
              assert= :circle $ :name $ .ui boxed
            :tags $ #{} :unit
        'SliderHookPluginImpl $ %{} 'CodeEntry
          :code $ quote $ defimpl SliderHook schema/PhloxPlugin
            .ui $ fn (self)
              fn-type $ Fn SliderHook $ -> schema/PhloxElement
              :element self
          :schema $ quote Impl
        'SliderOptions $ %{} 'CodeEntry
          :code $ quote $ defstruct SliderOptions
            :title $ Option String
            :value Number
            :unit Number
            :min $ Option Number
            :max $ Option Number
            :position $ List Number
            :round? Bool
            :fill $ Option Number
            :color $ Option Number
            :on-change $ Option $ Fn Number schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
            :impls calcit.core/Emptyable SliderOptionsOps
          :schema $ quote StructDef
        'SliderOptionsEmptyableImpl $ %{} 'CodeEntry
          :code $ quote $ defimpl SliderOptions calcit.core/Emptyable
            .empty $ fn (_self)
              fn-type $ Fn SliderOptions $ -> SliderOptions
              slider-options
          :schema $ quote Impl
        'SliderOptionsOps $ %{} 'CodeEntry
          :code $ quote $ deftrait SliderOptionsOps
            .with-title $ Fn Self String $ -> Self
            .with-value $ Fn Self Number $ -> Self
            .with-unit $ Fn Self Number $ -> Self
            .with-min $ Fn Self Number $ -> Self
            .with-max $ Fn Self Number $ -> Self
            .with-position $ Fn Self (List Number) (-> Self)
            .with-round? $ Fn Self Bool $ -> Self
            .with-fill $ Fn Self Number $ -> Self
            .with-color $ Fn Self Number $ -> Self
            .with-on-change $ Fn Self
              Fn Number phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
              -> Self
          :schema $ quote Trait
        'SliderOptionsOpsImpl $ %{} 'CodeEntry
          :code $ quote $ defimpl SliderOptions SliderOptionsOps
            .with-title $ fn (self title)
              fn-type $ Fn SliderOptions String $ -> SliderOptions
              assoc self :title $ Some title
            .with-value $ fn (self value)
              fn-type $ Fn SliderOptions Number $ -> SliderOptions
              assoc self :value value
            .with-unit $ fn (self unit)
              fn-type $ Fn SliderOptions Number $ -> SliderOptions
              assoc self :unit unit
            .with-min $ fn (self v)
              fn-type $ Fn SliderOptions Number $ -> SliderOptions
              assoc self :min $ Some v
            .with-max $ fn (self v)
              fn-type $ Fn SliderOptions Number $ -> SliderOptions
              assoc self :max $ Some v
            .with-position $ fn (self pos)
              fn-type $ Fn SliderOptions (List Number) (-> SliderOptions)
              assoc self :position pos
            .with-round? $ fn (self flag)
              fn-type $ Fn SliderOptions Bool $ -> SliderOptions
              assoc self :round? flag
            .with-fill $ fn (self fill)
              fn-type $ Fn SliderOptions Number $ -> SliderOptions
              assoc self :fill $ Some fill
            .with-color $ fn (self color)
              fn-type $ Fn SliderOptions Number $ -> SliderOptions
              assoc self :color $ Some color
            .with-on-change $ fn (self handler)
              fn-type $ Fn SliderOptions
                Fn Number schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
                -> SliderOptions
              assoc self :on-change $ Some handler
          :schema $ quote Impl
        'bind-states-op $ %{} 'CodeEntry
          :code $ quote $ defn bind-states-op (cursor data)
            schema/PhloxOp :states cursor $ Some data
          :schema $ quote $ Fn (List schema/PhloxChildKey) schema/PhloxPropValue (-> schema/PhloxOp)
        'dispatch-state! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch-state! (d! cursor data) (d! cursor data)
          :schema $ quote $ Fn schema/PhloxDispatch (List schema/PhloxChildKey) schema/PhloxPropValue (-> Unit) (:features :io :js-ffi :state)
        'empty-props $ %{} 'CodeEntry
          :code $ quote $ defn empty-props () ({})
          :schema $ quote $ Fn
            -> $ Map Tag schema/PhloxPropValue
        'empty-states $ %{} 'CodeEntry
          :code $ quote $ defn empty-states () ({})
          :schema $ quote $ Fn
            -> $ Map schema/PhloxChildKey schema/PhloxPropValue
        'make-state-slot $ %{} 'CodeEntry
          :code $ quote $ defn make-state-slot (cursor value initial encode)
            PhloxStateSlot :cursor cursor :value value :initial initial :encode encode
          :schema $ quote $ Fn (List schema/PhloxChildKey) S S
            Fn S $ -> schema/PhloxPropValue
            -> $ PhloxStateSlot S
            :generics S
        'slider-options $ %{} 'CodeEntry
          :code $ quote $ defn slider-options ()
            SliderOptions :title None :value 0 :unit 0.1 :min None :max None :position ([] 0 0) :round? false :fill None :color None :on-change None
          :schema $ quote $ Fn (-> SliderOptions)
          :tests $ [] $ %{} 'TestEntry (:name |emptyable-and-fluent-builders)
            :code $ quote $ let
                opts $ -> (slider-options) (.with-title |Gain) (.with-value 12) (.with-unit 0.5) (.with-min 0) (.with-max 100)
                  .with-position $ [] 40 80
                  .with-round? true
                  .with-fill 0x222222
                  .with-color 0xffffff
                cleared $ .empty opts
                props $ slider-options->props opts
              assert= (Some |Gain) (:title opts)
              assert= 12 $ :value opts
              assert= 0.5 $ :unit opts
              assert= (Some 0) (:min opts)
              assert= (Some 100) (:max opts)
              assert= ([] 40 80) (:position opts)
              assert= true $ :round? opts
              assert= None $ :title cleared
              assert= 0 $ :value cleared
              assert= 0.1 $ :unit cleared
              assert= (Some |Gain) (util/prop-string props :title)
              assert= (Some 12) (util/prop-number props :value)
              assert=
                Some $ [] 40 80
                util/prop-numbers props :position
            :tags $ #{} :unit
        'slider-options->props $ %{} 'CodeEntry
          :code $ quote $ defn slider-options->props (options)
            let
                p0 $ -> (empty-props)
                  assoc :value $ :value options
                  assoc :unit $ :unit options
                  assoc :position $ :position options
                  assoc :round? $ :round? options
                p1 $ match (:title options)
                  (:some s) (assoc p0 :title s)
                  (:none) p0
                p2 $ match (:min options)
                  (:some v) (assoc p1 :min v)
                  (:none) p1
                p3 $ match (:max options)
                  (:some v) (assoc p2 :max v)
                  (:none) p2
                p4 $ match (:fill options)
                  (:some v) (assoc p3 :fill v)
                  (:none) p3
                p5 $ match (:color options)
                  (:some v) (assoc p4 :color v)
                  (:none) p4
              match (:on-change options)
                (:some handler)
                  assoc p5 :on-change $ on-fn $ fn (raw-val d!)
                    fn-type $ Fn schema/PhloxPropValue schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
                    match (util/val->number raw-val)
                      (:some n) (handler n d!)
                      (:none) &unit
                (:none) p5
          :schema $ quote $ Fn SliderOptions
            -> $ Map Tag schema/PhloxPropValue
        'use-number $ %{} 'CodeEntry
          :code $ quote $ defn use-number (states key initial)
            use-state states key initial util/val->number $ fn (v)
              fn-type $ Fn Number $ -> schema/PhloxPropValue
              , v
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey Number
            -> $ PhloxStateSlot Number
          :tests $ [] $ %{} 'TestEntry (:name |typed-slot-and-dispatch)
            :code $ quote $ let
                *store $ ref $ assoc (empty-states) :states (empty-states)
                d! $ fn (op data)
                  fn-type $ Fn schema/PhloxDispatchOp schema/PhloxPropValue (-> Unit) (:features :io :js-ffi :state)
                  match op
                    (List cursor)
                      do
                        reset! *store $ update-states @*store cursor data
                        , &unit
                    _ &unit
                states0 $ util/prop-map-or @*store :states $ empty-states
                n0 $ use-number states0 :count 10
                t0 $ use-toggle states0 :open? false
                p0 $ use-point states0 :pos $ [] 1 2
                op $ bind-states-op (.cursor n0) 42
              assert= 10 $ .get n0
              assert= ([] :count) (.cursor n0)
              assert= false $ .get t0
              assert= ([] 1 2) (.get p0)
              .set! n0 d! 25
              let
                  n1 $ use-number
                    util/prop-map-or @*store :states $ empty-states
                    , :count 10
                assert= 25 $ .get n1
                .update! n1 d! $ fn (x)
                  fn-type $ Fn Number $ -> Number
                  + x 5
              let
                  n2 $ use-number
                    util/prop-map-or @*store :states $ empty-states
                    , :count 10
                assert= 30 $ .get n2
                .reset! n2 d!
              let
                  n3 $ use-number
                    util/prop-map-or @*store :states $ empty-states
                    , :count 10
                assert= 10 $ .get n3
              .update! t0 d! $ fn (b)
                fn-type $ Fn Bool $ -> Bool
                not b
              let
                  t1 $ use-toggle
                    util/prop-map-or @*store :states $ empty-states
                    , :open? false
                assert= true $ .get t1
              dispatch-state! d! (.cursor p0) ([] 3 4)
              let
                  p1 $ use-point
                    util/prop-map-or @*store :states $ empty-states
                    , :pos $ [] 1 2
                assert= ([] 3 4) (.get p1)
              match op
                (:states c v-opt)
                  do
                    assert= ([] :count) c
                    assert= (Some 42)
                      match v-opt
                        (:some raw) (util/val->number raw)
                        (:none) None
                (:op _ _) (raise |unexpected-op)
            :tags $ #{} :unit
        'use-point $ %{} 'CodeEntry
          :code $ quote $ defn use-point (states key initial)
            use-state states key initial util/val->numbers $ fn (v)
              fn-type $ Fn (List Number) (-> schema/PhloxPropValue)
              , v
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey (List Number)
            -> $ PhloxStateSlot $ List Number
        'use-slider $ %{} 'CodeEntry
          :code $ quote $ defn use-slider (states options)
            let
                el $ comp-slider states $ slider-options->props options
              SliderHook :element el :value (:value options) :cursor $ util/prop-cursor states
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) SliderOptions (-> SliderHook) (:features :io :js-ffi :state)
        'use-state $ %{} 'CodeEntry
          :code $ quote $ defn use-state (states key initial decode encode)
            let
                branch $ >> states key
                cursor $ util/prop-cursor branch
                current $ match (util/prop branch :data)
                  (:some raw)
                    match (decode raw)
                      (:some v) v
                      (:none) initial
                  (:none) initial
              make-state-slot cursor current initial encode
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey S
            Fn schema/PhloxPropValue $ -> $ Option S
            Fn S $ -> schema/PhloxPropValue
            -> $ PhloxStateSlot S
            :generics S
        'use-string $ %{} 'CodeEntry
          :code $ quote $ defn use-string (states key initial)
            use-state states key initial util/val->string $ fn (v)
              fn-type $ Fn String $ -> schema/PhloxPropValue
              , v
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey String
            -> $ PhloxStateSlot String
        'use-toggle $ %{} 'CodeEntry
          :code $ quote $ defn use-toggle (states key initial)
            use-state states key initial util/val->bool $ fn (v)
              fn-type $ Fn Bool $ -> schema/PhloxPropValue
              , v
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey Bool
            -> $ PhloxStateSlot Bool
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.hooks $ :require (phlox.schema :as schema)
          phlox.core :refer $ >> on-fn circle container
          phlox.comp.slider :refer $ comp-slider
          phlox.util :as util
          phlox.cursor :refer $ update-states
    'phlox.input $ %{} 'FileEntry
      :defs $ {}
        'lilac-input $ %{} 'CodeEntry
          :code $ quote $ def lilac-input &unit
          :schema $ quote Unit
        'request-text! $ %{} 'CodeEntry
          :code $ quote $ defn request-text! (e options cb) (dev-check options lilac-input)
            prompt-at!
              [] (-> e phlox.core/ffi-event-data phlox.core/ffi-global phlox.core/ffi-object-x) (-> e phlox.core/ffi-event-data phlox.core/ffi-global phlox.core/ffi-object-y)
              , options cb
          :schema $ quote $ Fn phlox.schema/PhloxPropValue (Map Tag phlox.schema/PhloxPropValue)
            Fn String $ -> Unit
            -> Unit
            :features :js-ffi :state
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.input $ :require
          phlox.check :refer $ dev-check
          pointed-prompt.core :refer $ prompt-at!
    'phlox.keyboard $ %{} 'FileEntry
      :defs $ {}
        'KeyboardEventValue $ %{} 'CodeEntry
          :code $ quote $ defunion KeyboardEventValue String Number Bool phlox.schema/PhloxHostObject
          :schema $ quote UnionDef
        'get-value $ %{} 'CodeEntry
          :code $ quote $ defn get-value (*x) @*x
          :schema $ quote $ Fn (Ref T) (-> T) (:generics T) (:features :state)
        'handle-event $ %{} 'CodeEntry
          :code $ quote $ defn handle-event (kind tree event dispatch!)
            match
              phlox.util/prop-map (:props tree) :on-keyboard
              (:some kb-map)
                match (phlox.util/prop-fn kb-map kind)
                  (:some listener) (listener event dispatch!)
                  (:none) &unit
              (:none) &unit
            &doseq
              pair $ :children tree
              let[] (k child) pair $ handle-event kind child event dispatch!
            , &unit
          :schema $ quote $ Fn Tag phlox.schema/PhloxElement (Map Tag phlox.schema/PhloxPropValue) phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
          :tests $ [] $ %{} 'TestEntry (:name |struct-tree-parent-child-keyboard-dispatch)
            :code $ quote $ let
                calls $ ref $ [] :start
                event $ {} $ :key |Enter
                dispatch! $ fn (op data)
                  fn-type $ Fn phlox.schema/PhloxDispatchOp phlox.schema/PhloxPropValue (-> Unit) (:features :io :js-ffi :state)
                  , &unit
                child $ phlox.schema/PhloxElement :name :text :props
                  {} $ :on-keyboard $ {}
                    :down $ fn (e d!)
                      fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                      match (phlox.util/val->map e)
                        (:some m)
                          assert= (Some |Enter) (phlox.util/prop-string m :key)
                        (:none) (raise |expected-event-map)
                      reset! calls $ append @calls :child
                      , &unit
                  , :children $ []
                root $ phlox.schema/PhloxElement :name :group :props
                  {} $ :on-keyboard $ {}
                    :down $ fn (e d!)
                      fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                      match (phlox.util/val->map e)
                        (:some m)
                          assert= (Some |Enter) (phlox.util/prop-string m :key)
                        (:none) (raise |expected-event-map)
                      reset! calls $ append @calls :root
                      , &unit
                  , :children $ [] ([] :child child)
              assert= &unit $ handle-event :down root event dispatch!
              assert= ([] :start :root :child) @calls
            :tags $ #{} :unit
        'handle-keyboard-events $ %{} 'CodeEntry
          :code $ quote $ defn handle-keyboard-events (*tree-element dispatch!)
            let
                target $ phlox.core/ffi-window-target
                handle! $ fn (kind event)
                  fn-type $ Fn Tag phlox.core/DomEventHost $ -> Unit
                  match @*tree-element
                    (:none) &unit
                    (:some tree)
                      handle-event kind tree (wrap-event event) dispatch!
              phlox.core/ffi-add-event-listener target |keydown $ fn (event) (handle! :down event)
              phlox.core/ffi-add-event-listener target |keyup $ fn (event) (handle! :up event)
              phlox.core/ffi-add-event-listener target |keypress $ fn (event) (handle! :press event)
          :schema $ quote $ Fn
            Ref $ Option phlox.schema/PhloxElement
            , phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
        'wrap-event $ %{} 'CodeEntry
          :code $ quote $ defn wrap-event (event)
            {}
              :event $ phlox.core/as-host-object event
              :key $ phlox.core/ffi-event-key event
              :key-code $ phlox.core/ffi-event-key-code event
              :ctrl? $ phlox.core/ffi-event-ctrl? event
              :meta? $ phlox.core/ffi-event-meta? event
              :shift? $ phlox.core/ffi-event-shift? event
          :schema $ quote $ Fn phlox.core/DomEventHost
            -> $ Map Tag KeyboardEventValue
            :features :js-ffi
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.keyboard $ :require
          phlox.util :refer $ element?
    'phlox.math $ %{} 'FileEntry
      :defs $ {}
        'angle->radian $ %{} 'CodeEntry
          :code $ quote $ defn angle->radian (x) (* x radian-ratio)
          :schema $ quote $ Fn Number (-> Number)
        'bound-x $ %{} 'CodeEntry
          :code $ quote $ defn bound-x (x lower higher)
            js-ffi.contract/expect-number |Math.min $ js/Math.min
              .unwrap-or higher $ / 1 0
              js/Math.max
                .unwrap-or lower $ / -1 0
                , x
          :schema $ quote $ Fn Number (Option Number) (Option Number) (-> Number) (:features :js-ffi)
        'ffi-pi $ %{} 'CodeEntry
          :code $ quote $ def ffi-pi 3.141592653589793
          :schema $ quote Number
        'radian-ratio $ %{} 'CodeEntry
          :code $ quote $ def radian-ratio (/ ffi-pi 180)
          :schema $ quote Number
        'vec-length $ %{} 'CodeEntry
          :code $ quote $ defn vec-length (point)
            let[] (x y) point $ js-ffi.contract/expect-number |Math.sqrt $ js/Math.sqrt
              &+ (&* x x) (&* y y)
          :schema $ quote $ Fn (List Number) (-> Number) (:features :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.math
    'phlox.render $ %{} 'FileEntry
      :defs $ {}
        'first-value $ %{} 'CodeEntry
          :code $ quote $ defn first-value (items)
            match (first items)
              (:some x) x
              (:none) (raise "|Expected non-empty list in first-value")
          :schema $ quote $ Fn (List T) (-> T) (:generics T)
        'init-box-size $ %{} 'CodeEntry
          :code $ quote $ defn init-box-size (target size-option)
            match size-option
              (:some size)
                do
                  calcit.js/set! (.-width target)
                    .unwrap-or (nth size 0) 0
                  calcit.js/set! (.-height target)
                    .unwrap-or (nth size 1) 0
              (:none) &unit
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost
            Option $ List Number
            -> Unit
            :features :js-ffi
        'init-fill $ %{} 'CodeEntry
          :code $ quote $ defn init-fill (target color-option)
            let
                g $ phlox.core/as-pixi-graphics target
              .endFill g
              match color-option
                (:some color) (.beginFill g color 1)
                (:none) &unit
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost (Option Number) (-> Unit) (:features :js-ffi)
        'init-filters $ %{} 'CodeEntry
          :code $ quote $ defn init-filters (target filters-option)
            let
                filters $ .unwrap-or filters-option $ []
              if
                not $ empty? filters
                let
                    filters-arr $ calcit.js/js-array
                  &doseq (ft filters)
                    match (phlox.util/val->list ft)
                      (:some xs)
                        if
                          &= 2 $ count xs
                          let[] (raw-ctor options) xs $ match (phlox.util/val->host raw-ctor)
                            (:some ctor)
                              phlox.core/ffi-push-array! filters-arr $ calcit.js/new ctor $ calcit.js/to-js-data options
                            (:none) (js/console.warn "|Unknown filter ctor:" ft)
                          js/console.warn "|Unknown filter:" ft
                      (:none) (js/console.warn "|Unknown filter:" ft)
                  calcit.js/set! (.-filters target) filters-arr
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost
            Option $ List phlox.schema/PhloxPropValue
            -> Unit
            :features :js-ffi
        'init-geometry $ %{} 'CodeEntry
          :code $ quote $ defn init-geometry (data)
            let
                geo $ calcit.js/new PIXI/Geometry
              &doseq
                raw-attr $ phlox.util/prop-list-or data :attributes $ []
                match (phlox.util/val->map raw-attr)
                  (:some attr)
                    phlox.core/ffi-geometry-add-attribute! geo (phlox.util/prop-string-or attr :id |)
                      js-ffi.contract/expect-object |PIXI.Geometry.buffer $ calcit.js/to-js-data $ phlox.util/prop-list-or attr :buffer ([])
                      phlox.util/prop-number-or attr :size 0
                  (:none) &unit
              phlox.core/ffi-geometry-add-index! geo $ js-ffi.contract/expect-object |PIXI.Geometry.index $ calcit.js/to-js-data
                phlox.util/prop-list-or data :index $ []
              , geo
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> JsObject) (:features :js-ffi)
        'init-scale $ %{} 'CodeEntry
          :doc "|Apply an optional `:scale` prop; none leaves the PIXI default."
          :code $ quote $ defn init-scale (target scale-option)
            match scale-option
              (:some scale) (set-scale! target scale)
              (:none) &unit
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost (Option phlox.schema/PhloxPropValue) (-> Unit) (:features :js-ffi)
        'init-shader $ %{} 'CodeEntry
          :code $ quote $ defn init-shader (data uniforms-option)
            let
                vert $ phlox.util/prop-string-or data :vertex-source |
                frag $ phlox.util/prop-string-or data :fragment-source |
                shader-class $ js-cast PIXI/Shader 'phlox.core/PixiShaderClassHost
              match uniforms-option
                (:some uniforms) (.from shader-class vert frag uniforms)
                (:none)
                  .from shader-class vert frag $ assert-type nil $ JsNullish phlox.schema/PhloxHostObject
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (Option phlox.schema/PhloxHostObject) (-> JsObject) (:features :js-ffi)
        'last-value $ %{} 'CodeEntry
          :code $ quote $ defn last-value (items)
            match (last items)
              (:some x) x
              (:none) (raise "|Expected non-empty list in last-value")
          :schema $ quote $ Fn (List T) (-> T) (:generics T)
        'read-draw-mode-alias $ %{} 'CodeEntry
          :doc "|Read a mesh `:draw-mode` prop: a tag alias or a PIXI draw mode number."
          :code $ quote $ defn read-draw-mode-alias (draw-mode)
            match draw-mode
              (Tag alias)
                match alias
                  :line-loop $ Some 0
                  :line-strip $ Some 1
                  :lines $ Some 2
                  :points $ Some 3
                  :triangle-fan $ Some 4
                  :triangle-strip $ Some 5
                  :triangles $ Some 6
                  _ $ do (js/console.warn "|Unknown draw mode:" draw-mode) None
              (Number n) (Some n)
              _ $ do (js/console.warn "|Unknown draw mode:" draw-mode) None
          :schema $ quote $ Fn phlox.schema/PhloxPropValue
            -> $ Option Number
            :features :js-ffi
        'render-children $ %{} 'CodeEntry
          :code $ quote $ defn render-children (target children dispatch!)
            &doseq (pair children)
              let[] (_k child) pair $ .addChild target $ render-element child dispatch!
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost
            List $ Tuple phlox.schema/PhloxChildKey phlox.schema/PhloxElement
            , phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
        'render-circle $ %{} 'CodeEntry
          :code $ quote $ defn render-circle (element dispatch!)
            let
                target $ phlox.core/as-pixi-display $ calcit.js/new PIXI/Graphics
                props $ :props element
              init-fill target $ phlox.util/prop-number props :fill
              init-line-style target $ phlox.util/prop-map props :line-style
              draw-circle target $ phlox.util/prop-number props :radius
              init-events target (phlox.util/prop-map props :on) dispatch!
              init-position target $ phlox.util/prop-numbers props :position
              init-scale target $ phlox.util/prop props :scale
              init-rotation target $ phlox.util/prop-number props :rotation
              init-pivot target $ phlox.util/prop-numbers props :pivot
              init-angle target $ phlox.util/prop-number props :angle
              init-alpha target $ phlox.util/prop-number props :alpha
              init-filters target $ phlox.util/prop-list props :filters
              render-children target (:children element) dispatch!
              , target
          :schema $ quote $ Fn phlox.schema/PhloxElement phlox.schema/PhloxDispatch (-> phlox.core/PixiDisplayHost) (:features :io :js-ffi :state)
        'render-container $ %{} 'CodeEntry
          :code $ quote $ defn render-container (element dispatch!)
            let
                target $ phlox.core/as-pixi-display $ calcit.js/new PIXI/Container
                props $ :props element
              render-children target (:children element) dispatch!
              init-position target $ phlox.util/prop-numbers props :position
              init-scale target $ phlox.util/prop props :scale
              init-rotation target $ phlox.util/prop-number props :rotation
              init-angle target $ phlox.util/prop-number props :angle
              init-pivot target $ phlox.util/prop-numbers props :pivot
              init-alpha target $ phlox.util/prop-number props :alpha
              init-filters target $ phlox.util/prop-list props :filters
              , target
          :schema $ quote $ Fn phlox.schema/PhloxElement phlox.schema/PhloxDispatch (-> phlox.core/PixiDisplayHost) (:features :io :js-ffi :state)
        'render-element $ %{} 'CodeEntry
          :code $ quote $ defn render-element (node dispatch!)
            match (:name node)
              :container $ render-container node dispatch!
              :graphics $ render-graphics node dispatch!
              :circle $ render-circle node dispatch!
              :rect $ render-rect node dispatch!
              :text $ render-text node dispatch!
              :mesh $ render-mesh node dispatch!
              :image $ render-image node dispatch!
              _ $ do
                println "|unknown tag:" $ :name node
                phlox.core/as-pixi-display $ calcit.js/new PIXI/Container
          :schema $ quote $ Fn phlox.schema/PhloxElement phlox.schema/PhloxDispatch (-> phlox.core/PixiDisplayHost) (:features :io :js-ffi :state)
        'render-graphics $ %{} 'CodeEntry
          :code $ quote $ defn render-graphics (element dispatch!)
            let
                target $ phlox.core/as-pixi-display $ calcit.js/new PIXI/Graphics
                props $ :props element
              call-graphics-ops target $ phlox.util/prop-list-or props :ops $ []
              init-rotation target $ phlox.util/prop-number props :rotation
              init-angle target $ phlox.util/prop-number props :angle
              init-pivot target $ phlox.util/prop-numbers props :pivot
              init-position target $ phlox.util/prop-numbers props :position
              init-scale target $ phlox.util/prop props :scale
              init-alpha target $ phlox.util/prop-number props :alpha
              init-events target (phlox.util/prop-map props :on) dispatch!
              init-filters target $ phlox.util/prop-list props :filters
              render-children target (:children element) dispatch!
              , target
          :schema $ quote $ Fn phlox.schema/PhloxElement phlox.schema/PhloxDispatch (-> phlox.core/PixiDisplayHost) (:features :io :js-ffi :state)
        'render-image $ %{} 'CodeEntry
          :code $ quote $ defn render-image (element dispatch!)
            let
                props $ :props element
                target $ .from
                  js-cast PIXI/Sprite $ quote phlox.core/PixiSpriteClassHost
                  phlox.util/prop-string-or props :url |
              init-position target $ phlox.util/prop-numbers props :position
              init-scale target $ phlox.util/prop props :scale
              init-pivot target $ phlox.util/prop-numbers props :pivot
              init-rotation target $ phlox.util/prop-number props :rotation
              init-angle target $ phlox.util/prop-number props :angle
              init-alpha target $ phlox.util/prop-number props :alpha
              init-box-size target $ phlox.util/prop-numbers props :size
              init-events target (phlox.util/prop-map props :on) dispatch!
              init-filters target $ phlox.util/prop-list props :filters
              render-children target (:children element) dispatch!
              , target
          :schema $ quote $ Fn phlox.schema/PhloxElement phlox.schema/PhloxDispatch (-> phlox.core/PixiDisplayHost) (:features :io :js-ffi :state)
        'render-mesh $ %{} 'CodeEntry
          :code $ quote $ defn render-mesh (element dispatch!)
            let
                props $ :props element
                geo $ init-geometry $ phlox.util/prop-map-or props :geometry ({})
                shader $ init-shader
                  phlox.util/prop-map-or props :shader $ {}
                  phlox.util/prop-host props :uniforms
                draw-mode-opt $ match (phlox.util/prop props :draw-mode)
                  (:some mode) (read-draw-mode-alias mode)
                  (:none) None
                target $ match draw-mode-opt
                  (:some n)
                    phlox.core/as-pixi-display $ calcit.js/new PIXI/Mesh geo shader
                      assert-type nil $ JsNullish JsObject
                      , n
                  (:none)
                    phlox.core/as-pixi-display $ calcit.js/new PIXI/Mesh geo shader
              init-position target $ phlox.util/prop-numbers props :position
              init-scale target $ phlox.util/prop props :scale
              init-pivot target $ phlox.util/prop-numbers props :pivot
              init-angle target $ phlox.util/prop-number props :angle
              init-rotation target $ phlox.util/prop-number props :rotation
              init-alpha target $ phlox.util/prop-number props :alpha
              init-events target (phlox.util/prop-map props :on) dispatch!
              if
                &= :center $ phlox.util/prop-tag-or props :align :left
                phlox.core/ffi-set-anchor!
                  phlox.core/ffi-anchor $ phlox.core/as-pixi-anchored target
                  , 0.5
              init-filters target $ phlox.util/prop-list props :filters
              render-children target (:children element) dispatch!
              , target
          :schema $ quote $ Fn phlox.schema/PhloxElement phlox.schema/PhloxDispatch (-> phlox.core/PixiDisplayHost) (:features :io :js-ffi :state)
        'render-rect $ %{} 'CodeEntry
          :code $ quote $ defn render-rect (element dispatch!)
            let
                target $ phlox.core/as-pixi-display $ calcit.js/new PIXI/Graphics
                props $ :props element
              init-fill target $ phlox.util/prop-number props :fill
              init-line-style target $ phlox.util/prop-map props :line-style
              draw-rect target (phlox.util/prop-numbers props :size) (phlox.util/prop-number props :radius)
              init-position target $ phlox.util/prop-numbers props :position
              init-scale target $ phlox.util/prop props :scale
              init-pivot target $ phlox.util/prop-numbers props :pivot
              init-rotation target $ phlox.util/prop-number props :rotation
              init-angle target $ phlox.util/prop-number props :angle
              init-alpha target $ phlox.util/prop-number props :alpha
              init-events target (phlox.util/prop-map props :on) dispatch!
              init-filters target $ phlox.util/prop-list props :filters
              render-children target (:children element) dispatch!
              , target
          :schema $ quote $ Fn phlox.schema/PhloxElement phlox.schema/PhloxDispatch (-> phlox.core/PixiDisplayHost) (:features :io :js-ffi :state)
        'render-text $ %{} 'CodeEntry
          :code $ quote $ defn render-text (element dispatch!)
            let
                props $ :props element
                style $ phlox.util/prop-map-or props :style $ {}
                text-style $ calcit.js/new PIXI/TextStyle $ convert-line-style style
                target $ phlox.core/as-pixi-display $ calcit.js/new PIXI/Text (phlox.util/prop-string-or props :text |) text-style
              init-position target $ phlox.util/prop-numbers props :position
              init-scale target $ phlox.util/prop props :scale
              init-pivot target $ phlox.util/prop-numbers props :pivot
              init-angle target $ phlox.util/prop-number props :angle
              init-rotation target $ phlox.util/prop-number props :rotation
              init-alpha target $ phlox.util/prop-number props :alpha
              if
                &= :center $ phlox.util/prop-tag-or props :align :left
                phlox.core/ffi-set-anchor!
                  phlox.core/ffi-anchor $ phlox.core/as-pixi-anchored target
                  , 0.5
              init-filters target $ phlox.util/prop-list props :filters
              render-children target (:children element) dispatch!
              , target
          :schema $ quote $ Fn phlox.schema/PhloxElement phlox.schema/PhloxDispatch (-> phlox.core/PixiDisplayHost) (:features :io :js-ffi :state)
        'set-scale! $ %{} 'CodeEntry
          :doc "|Set a PIXI scale from a `:scale` prop: one factor for both axes, or `[] x y`."
          :code $ quote $ defn set-scale! (target raw)
            match raw
              (Number n)
                do
                  phlox.core/ffi-set-x! (phlox.core/ffi-scale target) n
                  phlox.core/ffi-set-y! (phlox.core/ffi-scale target) n
              (List xs)
                let
                    nums $ .unwrap-or (phlox.util/val->numbers raw) ([] 1 1)
                  phlox.core/ffi-set-x! (phlox.core/ffi-scale target)
                    .unwrap-or (first nums) 1
                  phlox.core/ffi-set-y! (phlox.core/ffi-scale target)
                    .unwrap-or (last nums) 1
              _ $ js/console.error "|unknown scale:" raw
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost phlox.schema/PhloxPropValue (-> Unit) (:features :js-ffi)
        'update-angle $ %{} 'CodeEntry
          :code $ quote $ defn update-angle (target value-option value-option0)
            when
              not $ &= value-option value-option0
              calcit.js/set! (.-angle target)
                match value-option
                  (:some value) value
                  (:none) 0
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost (Option Number) (Option Number) (-> Unit) (:features :js-ffi)
        'update-box-size $ %{} 'CodeEntry
          :code $ quote $ defn update-box-size (target size-option size-option0)
            if
              not $ &= size-option size-option0
              match size-option
                (:some size)
                  do
                    calcit.js/set! (.-width target)
                      .unwrap-or (nth size 0) 0
                    calcit.js/set! (.-height target)
                      .unwrap-or (nth size 1) 0
                (:none)
                  do
                    calcit.js/set! (.-width target) js/undefined
                    calcit.js/set! (.-height target) js/undefined
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost
            Option $ List Number
            Option $ List Number
            -> Unit
            :features :js-ffi
        'update-children $ %{} 'CodeEntry
          :code $ quote $ defn update-children (children-dict old-children-dict parent-container dispatch! options)
            let
                old-keys $ map old-children-dict $ fn (pair)
                  let[] (k _el) pair k
                new-keys $ map children-dict $ fn (pair)
                  let[] (k _el) pair k
                list-ops $ find-minimal-ops (lcs-state-0) old-keys new-keys
              loop
                  idx 0
                  ops $ :acc list-ops
                  xs children-dict
                  ys old-children-dict
                if (empty? ops) &unit $ let
                    op $ first-value ops
                  match (:kind op)
                    :remains $ let[] (xk xel) (first-value xs)
                      let[] (yk yel) (first-value ys)
                        when dev? $ assert
                          and
                            &= (:key op) xk
                            &= (:key op) yk
                          , "|check key"
                        update-element xel yel parent-container idx dispatch! options
                        recur (inc idx) (rest ops) (rest xs) (rest ys)
                    :add $ let[] (xk xel) (first-value xs)
                      when dev? $ assert "|check key" $ &= (:key op) xk
                      .addChildAt parent-container (render-element xel dispatch!) idx
                      recur (inc idx) (rest ops) (rest xs) ys
                    :remove $ let[] (yk _yel) (first-value ys)
                      when dev? $ assert "|check key" $ &= (:key op) yk
                      .removeChildAt parent-container idx
                      recur idx (rest ops) xs $ rest ys
                    _ $ println "|Unknown op:" op
            , &unit
          :schema $ quote $ Fn
            List $ Tuple phlox.schema/PhloxChildKey phlox.schema/PhloxElement
            List $ Tuple phlox.schema/PhloxChildKey phlox.schema/PhloxElement
            , phlox.core/PixiDisplayHost phlox.schema/PhloxDispatch (Map Tag phlox.schema/PhloxPropValue) (-> Unit) (:features :io :js-ffi :state)
        'update-circle $ %{} 'CodeEntry
          :code $ quote $ defn update-circle (element old-element target dispatch!)
            let
                props $ :props element
                props' $ :props old-element
                radius $ phlox.util/prop-number props :radius
                radius' $ phlox.util/prop-number props' :radius
                line-style $ phlox.util/prop-map props :line-style
                line-style' $ phlox.util/prop-map props' :line-style
                fill $ phlox.util/prop-number props :fill
                fill' $ phlox.util/prop-number props' :fill
              when
                or (not= radius radius') (not= line-style line-style') (not= fill fill')
                phlox.core/ffi-graphics-clear! target
                init-fill target fill
                init-line-style target line-style
                draw-circle target radius
              update-position target (phlox.util/prop-numbers props :position) (phlox.util/prop-numbers props' :position)
              update-scale target (phlox.util/prop props :scale) (phlox.util/prop props' :scale)
              update-alpha target (phlox.util/prop-number props :alpha) (phlox.util/prop-number props' :alpha)
              update-angle target (phlox.util/prop-number props :angle) (phlox.util/prop-number props' :angle)
              update-rotation target (phlox.util/prop-number props :rotation) (phlox.util/prop-number props' :rotation)
              update-pivot target (phlox.util/prop-numbers props :pivot) (phlox.util/prop-numbers props' :pivot)
              update-events target (phlox.util/prop-map props :on) (phlox.util/prop-map props' :on) dispatch!
              update-filters target (phlox.util/prop-list props :filters) (phlox.util/prop-list props' :filters)
          :schema $ quote $ Fn phlox.schema/PhloxElement phlox.schema/PhloxElement phlox.core/PixiDisplayHost phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
        'update-container $ %{} 'CodeEntry
          :code $ quote $ defn update-container (element old-element target)
            let
                props $ :props element
                props' $ :props old-element
              update-position target (phlox.util/prop-numbers props :position) (phlox.util/prop-numbers props' :position)
              update-scale target (phlox.util/prop props :scale) (phlox.util/prop props' :scale)
              update-rotation target (phlox.util/prop-number props :rotation) (phlox.util/prop-number props' :rotation)
              update-angle target (phlox.util/prop-number props :angle) (phlox.util/prop-number props' :angle)
              update-pivot target (phlox.util/prop-numbers props :pivot) (phlox.util/prop-numbers props' :pivot)
              update-alpha target (phlox.util/prop-number props :alpha) (phlox.util/prop-number props' :alpha)
              update-filters target (phlox.util/prop-list props :filters) (phlox.util/prop-list props' :filters)
          :schema $ quote $ Fn phlox.schema/PhloxElement phlox.schema/PhloxElement phlox.core/PixiDisplayHost (-> Unit) (:features :js-ffi)
        'update-draw-mode $ %{} 'CodeEntry
          :code $ quote $ defn update-draw-mode (target draw-mode-option draw-mode-option0)
            when (not= draw-mode-option draw-mode-option0)
              match draw-mode-option
                (:some draw-mode)
                  match (read-draw-mode-alias draw-mode)
                    (:some n)
                      calcit.js/set! (.-drawMode target) n
                    (:none)
                      calcit.js/set! (.-drawMode target) js/undefined
                (:none) (eprintln "|updating draw-mode to nil")
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost (Option phlox.schema/PhloxPropValue) (Option phlox.schema/PhloxPropValue) (-> Unit) (:features :io :js-ffi)
        'update-element $ %{} 'CodeEntry
          :code $ quote $ defn update-element (element old-element parent-element idx dispatch! options)
            if
              &= (:name element) (:name old-element)
              let
                  target $ .getChildAt parent-element idx
                match (:name element)
                  :container $ update-container element old-element target
                  :circle $ update-circle element old-element target dispatch!
                  :rect $ update-rect element old-element target dispatch!
                  :text $ update-text element old-element target
                  :graphics $ update-graphics element old-element target dispatch!
                  :mesh $ update-mesh element old-element target dispatch!
                  :image $ update-image element old-element target dispatch!
                  _ $ eprintln "|not implement yet for updating:" $ :name element
                update-children (:children element) (:children old-element) target dispatch! options
              do (.removeChildAt parent-element idx)
                .addChildAt parent-element (render-element element dispatch!) idx
            , &unit
          :schema $ quote $ Fn phlox.schema/PhloxElement phlox.schema/PhloxElement phlox.core/PixiDisplayHost Number phlox.schema/PhloxDispatch (Map Tag phlox.schema/PhloxPropValue) (-> Unit) (:features :io :js-ffi :state)
        'update-filters $ %{} 'CodeEntry
          :code $ quote $ defn update-filters (target filters-option filters-option0)
            let
                next-filters $ .unwrap-or filters-option $ []
                prev-filters $ .unwrap-or filters-option0 $ []
                filter-opts $ fn (xs)
                  fn-type $ Fn (List phlox.schema/PhloxPropValue)
                    -> $ List $ Option phlox.schema/PhloxPropValue
                  map xs $ fn (ft)
                    match (phlox.util/val->list ft)
                      (:some pair) (last pair)
                      (:none) None
              if
                not= (filter-opts next-filters) (filter-opts prev-filters)
                if (empty? next-filters)
                  calcit.js/set! (.-filters target)
                    assert-type nil $ JsNullish JsObject
                  init-filters target $ Some next-filters
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost
            Option $ List phlox.schema/PhloxPropValue
            Option $ List phlox.schema/PhloxPropValue
            -> Unit
            :features :js-ffi
        'update-geometry $ %{} 'CodeEntry
          :code $ quote $ defn update-geometry (target geo-option geo-option0)
            when
              not $ &= geo-option geo-option0
              match geo-option
                (:some geo)
                  let
                      mesh $ js-cast target 'phlox.core/PixiMeshHost
                    calcit.js/set! (.-geometry mesh) (init-geometry geo)
                (:none) &unit
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost
            Option $ Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
            Option $ Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
            -> Unit
            :features :js-ffi
        'update-graphics $ %{} 'CodeEntry
          :code $ quote $ defn update-graphics (element old-element target dispatch!)
            let
                props $ :props element
                props' $ :props old-element
                ops $ phlox.util/prop-list props :ops
                ops' $ phlox.util/prop-list props' :ops
              when (not= ops ops') (phlox.core/ffi-graphics-clear! target)
                call-graphics-ops target $ .unwrap-or ops $ []
              update-position target (phlox.util/prop-numbers props :position) (phlox.util/prop-numbers props' :position)
              update-scale target (phlox.util/prop props :scale) (phlox.util/prop props' :scale)
              update-rotation target (phlox.util/prop-number props :rotation) (phlox.util/prop-number props' :rotation)
              update-angle target (phlox.util/prop-number props :angle) (phlox.util/prop-number props' :angle)
              update-pivot target (phlox.util/prop-numbers props :pivot) (phlox.util/prop-numbers props' :pivot)
              update-alpha target (phlox.util/prop-number props :alpha) (phlox.util/prop-number props' :alpha)
              update-events target (phlox.util/prop-map props :on) (phlox.util/prop-map props' :on) dispatch!
              update-filters target (phlox.util/prop-list props :filters) (phlox.util/prop-list props' :filters)
          :schema $ quote $ Fn phlox.schema/PhloxElement phlox.schema/PhloxElement phlox.core/PixiDisplayHost phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
        'update-image $ %{} 'CodeEntry
          :code $ quote $ defn update-image (element old-element target dispatch!)
            let
                props $ :props element
                props' $ :props old-element
              when
                not= (phlox.util/prop-string props :url) (phlox.util/prop-string props' :url)
                js/console.warn "|image url changes are not handling in updates"
              update-position target (phlox.util/prop-numbers props :position) (phlox.util/prop-numbers props' :position)
              update-scale target (phlox.util/prop props :scale) (phlox.util/prop props' :scale)
              update-rotation target (phlox.util/prop-number props :rotation) (phlox.util/prop-number props' :rotation)
              update-angle target (phlox.util/prop-number props :angle) (phlox.util/prop-number props' :angle)
              update-pivot target (phlox.util/prop-numbers props :pivot) (phlox.util/prop-numbers props' :pivot)
              update-alpha target (phlox.util/prop-number props :alpha) (phlox.util/prop-number props' :alpha)
              update-box-size target (phlox.util/prop-numbers props :size) (phlox.util/prop-numbers props' :size)
              update-events target (phlox.util/prop-map props :on) (phlox.util/prop-map props' :on) dispatch!
              update-filters target (phlox.util/prop-list props :filters) (phlox.util/prop-list props' :filters)
          :schema $ quote $ Fn phlox.schema/PhloxElement phlox.schema/PhloxElement phlox.core/PixiDisplayHost phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
        'update-mesh $ %{} 'CodeEntry
          :code $ quote $ defn update-mesh (element old-element target dispatch!)
            let
                props $ :props element
                props' $ :props old-element
                uniforms-opt $ phlox.util/prop-host props :uniforms
              update-geometry target (phlox.util/prop-map props :geometry) (phlox.util/prop-map props' :geometry)
              update-shader target (phlox.util/prop-map props :shader) (phlox.util/prop-map props' :shader) uniforms-opt
              update-draw-mode target (phlox.util/prop props :draw-mode) (phlox.util/prop props' :draw-mode)
              let
                  pointer $ -> (js-cast target 'phlox.core/PixiMeshHost) phlox.core/ffi-shader phlox.core/ffi-uniforms
                  entries $ js-cast
                    match uniforms-opt
                      (:some u) (js/Object.entries u)
                      (:none)
                        js/Object.entries $ js-object
                    , 'phlox.core/JsEntriesHost
                .forEach entries $ fn (entry)
                  fn-type $ Fn phlox.core/JsEntryHost $ -> Unit
                  let
                      key $ phlox.core/ffi-entry-key entry
                      value $ phlox.core/ffi-entry-value entry
                    let
                        reflect $ js-cast js/Reflect 'phlox.core/JsReflectHost
                      when
                        not $ identical? value $ .get reflect pointer key
                        .set reflect pointer key value
                        , &unit
                  , &unit
              update-position target (phlox.util/prop-numbers props :position) (phlox.util/prop-numbers props' :position)
              update-scale target (phlox.util/prop props :scale) (phlox.util/prop props' :scale)
              update-rotation target (phlox.util/prop-number props :rotation) (phlox.util/prop-number props' :rotation)
              update-angle target (phlox.util/prop-number props :angle) (phlox.util/prop-number props' :angle)
              update-pivot target (phlox.util/prop-numbers props :pivot) (phlox.util/prop-numbers props' :pivot)
              update-alpha target (phlox.util/prop-number props :alpha) (phlox.util/prop-number props' :alpha)
              update-events target (phlox.util/prop-map props :on) (phlox.util/prop-map props' :on) dispatch!
              update-filters target (phlox.util/prop-list props :filters) (phlox.util/prop-list props' :filters)
          :schema $ quote $ Fn phlox.schema/PhloxElement phlox.schema/PhloxElement phlox.core/PixiDisplayHost phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
        'update-rect $ %{} 'CodeEntry
          :code $ quote $ defn update-rect (element old-element target dispatch!)
            let
                props $ :props element
                props' $ :props old-element
                size $ phlox.util/prop-numbers props :size
                size' $ phlox.util/prop-numbers props' :size
                radius $ phlox.util/prop-number props :radius
                radius' $ phlox.util/prop-number props' :radius
                line-style $ phlox.util/prop-map props :line-style
                line-style' $ phlox.util/prop-map props' :line-style
                fill $ phlox.util/prop-number props :fill
                fill' $ phlox.util/prop-number props' :fill
              when
                or (not= size size') (not= radius radius') (not= line-style line-style') (not= fill fill')
                phlox.core/ffi-graphics-clear! target
                init-fill target fill
                init-line-style target line-style
                draw-rect target size radius
              update-position target (phlox.util/prop-numbers props :position) (phlox.util/prop-numbers props' :position)
              update-scale target (phlox.util/prop props :scale) (phlox.util/prop props' :scale)
              update-rotation target (phlox.util/prop-number props :rotation) (phlox.util/prop-number props' :rotation)
              update-angle target (phlox.util/prop-number props :angle) (phlox.util/prop-number props' :angle)
              update-pivot target (phlox.util/prop-numbers props :pivot) (phlox.util/prop-numbers props' :pivot)
              update-alpha target (phlox.util/prop-number props :alpha) (phlox.util/prop-number props' :alpha)
              update-events target (phlox.util/prop-map props :on) (phlox.util/prop-map props' :on) dispatch!
              update-filters target (phlox.util/prop-list props :filters) (phlox.util/prop-list props' :filters)
          :schema $ quote $ Fn phlox.schema/PhloxElement phlox.schema/PhloxElement phlox.core/PixiDisplayHost phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
        'update-scale $ %{} 'CodeEntry
          :doc "|Apply a changed `:scale` prop; a removed prop resets the scale to 1."
          :code $ quote $ defn update-scale (target scale-option scale-option0)
            when (not= scale-option scale-option0)
              set-scale! target $ match scale-option
                (:some value) value
                (:none) 1
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost (Option phlox.schema/PhloxPropValue) (Option phlox.schema/PhloxPropValue) (-> Unit) (:features :js-ffi)
        'update-shader $ %{} 'CodeEntry
          :code $ quote $ defn update-shader (target shader-option shader-option0 uniforms-option)
            when
              not $ &= shader-option shader-option0
              match shader-option
                (:some shader)
                  let
                      mesh $ js-cast target 'phlox.core/PixiMeshHost
                    calcit.js/set! (.-shader mesh)
                      js-cast (init-shader shader uniforms-option) 'phlox.core/PixiShaderHost
                (:none) &unit
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost
            Option $ Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
            Option $ Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
            Option phlox.schema/PhloxHostObject
            -> Unit
            :features :js-ffi
        'update-text $ %{} 'CodeEntry
          :code $ quote $ defn update-text (element old-element target)
            let
                props $ :props element
                props' $ :props old-element
                text-style $ phlox.util/prop-map props :style
                text-style' $ phlox.util/prop-map props' :style
              when
                not= (phlox.util/prop-string props :text) (phlox.util/prop-string props' :text)
                calcit.js/set! (.-text target) (phlox.util/prop-string-or props :text |)
              when (not= text-style text-style')
                let
                    new-style $ calcit.js/new PIXI/TextStyle $ convert-line-style
                      .unwrap-or text-style $ {}
                  calcit.js/set! (.-style target) new-style
              update-position target (phlox.util/prop-numbers props :position) (phlox.util/prop-numbers props' :position)
              update-scale target (phlox.util/prop props :scale) (phlox.util/prop props' :scale)
              update-rotation target (phlox.util/prop-number props :rotation) (phlox.util/prop-number props' :rotation)
              update-angle target (phlox.util/prop-number props :angle) (phlox.util/prop-number props' :angle)
              update-pivot target (phlox.util/prop-numbers props :pivot) (phlox.util/prop-numbers props' :pivot)
              update-alpha target (phlox.util/prop-number props :alpha) (phlox.util/prop-number props' :alpha)
              if
                not $ &= (phlox.util/prop-tag-or props :align :left) (phlox.util/prop-tag-or props' :align :left)
                phlox.core/ffi-set-anchor!
                  phlox.core/ffi-anchor $ phlox.core/as-pixi-anchored target
                  if
                    &= :center $ phlox.util/prop-tag-or props :align :left
                    , 0.5 0
              update-filters target (phlox.util/prop-list props :filters) (phlox.util/prop-list props' :filters)
          :schema $ quote $ Fn phlox.schema/PhloxElement phlox.schema/PhloxElement phlox.core/PixiDisplayHost (-> Unit) (:features :io :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.render $ :require (|pixi.js :as PIXI)
          phlox.util :refer $ use-number element? remove-nil-values index-items convert-line-style
          phlox.util.lcs :refer $ find-minimal-ops lcs-state-0
          phlox.render.draw :refer $ call-graphics-ops update-position update-pivot update-rotation update-alpha update-events draw-circle draw-rect init-events init-position init-pivot init-angle init-rotation init-alpha init-line-style
          phlox.check :refer $ dev-check lilac-color lilac-rect lilac-text lilac-container lilac-graphics lilac-circle
          phlox.config :refer $ dev?
    'phlox.render.draw $ %{} 'FileEntry
      :defs $ {}
        'call-graphics-ops $ %{} 'CodeEntry
          :code $ quote $ defn call-graphics-ops (target ops)
            let
                g $ phlox.core/as-pixi-graphics target
              &doseq (pair ops)
                match (phlox.util/val->list pair)
                  (:some command)
                    match (first command)
                      (:some raw-op)
                        match (phlox.util/val->tag raw-op)
                          (:some op)
                            match op
                              :end-fill $ .endFill g
                              :close-path $ .closePath g
                              :begin-hole $ .beginHole g
                              :end-hole $ .endHole g
                              _ $ match (.get command 1)
                                (:some data)
                                  match op
                                    :move-to $ match (phlox.util/val->numbers data)
                                      (:some pt)
                                        .moveTo g
                                          .unwrap-or (first pt) 0
                                          .unwrap-or (last pt) 0
                                      (:none) &unit
                                    :line-to $ match (phlox.util/val->numbers data)
                                      (:some pt)
                                        .lineTo g
                                          .unwrap-or (first pt) 0
                                          .unwrap-or (last pt) 0
                                      (:none) &unit
                                    :line-style $ init-line-style target $ phlox.util/val->map data
                                    :begin-fill $ match (phlox.util/val->map data)
                                      (:some m)
                                        .beginFill g (phlox.util/prop-number-or m :color 0) (phlox.util/prop-number-or m :alpha 1)
                                      (:none) &unit
                                    :arc $ match (phlox.util/val->map data)
                                      (:some m)
                                        let
                                            center $ phlox.util/prop-numbers-or m :center $ [] 0 0
                                            radian $ match (phlox.util/prop-numbers m :radian)
                                              (:some r) r
                                              (:none)
                                                match (phlox.util/prop-numbers m :angle)
                                                  (:some ang) (map ang angle->radian)
                                                  (:none)
                                                    do (js/console.warn "|Unknown arc" m) ([] 0 0)
                                          .arc g
                                            .unwrap-or (first center) 0
                                            .unwrap-or (last center) 0
                                            phlox.util/prop-number-or m :radius 0
                                            .unwrap-or (first radian) 0
                                            .unwrap-or (last radian) 0
                                            phlox.util/prop-bool-or m :anticlockwise? false
                                      (:none) &unit
                                    :arc-to $ match (phlox.util/val->map data)
                                      (:some m)
                                        let
                                            p1 $ phlox.util/prop-numbers-or m :p1 $ [] 0 0
                                            p2 $ phlox.util/prop-numbers-or m :p2 $ [] 0 0
                                          .arcTo g
                                            .unwrap-or (first p1) 0
                                            .unwrap-or (last p1) 0
                                            .unwrap-or (first p2) 0
                                            .unwrap-or (last p2) 0
                                            phlox.util/prop-number-or m :radius 0
                                      (:none) &unit
                                    :bezier-to $ match (phlox.util/val->map data)
                                      (:some m)
                                        let
                                            p1 $ phlox.util/prop-numbers-or m :p1 $ [] 0 0
                                            p2 $ phlox.util/prop-numbers-or m :p2 $ [] 0 0
                                            to-p $ phlox.util/prop-numbers-or m :to-p $ [] 0 0
                                          .bezierCurveTo g
                                            .unwrap-or (first p1) 0
                                            .unwrap-or (last p1) 0
                                            .unwrap-or (first p2) 0
                                            .unwrap-or (last p2) 0
                                            .unwrap-or (first to-p) 0
                                            .unwrap-or (last to-p) 0
                                      (:none) &unit
                                    :quadratic-to $ match (phlox.util/val->map data)
                                      (:some m)
                                        let
                                            p1 $ phlox.util/prop-numbers-or m :p1 $ [] 0 0
                                            to-p $ phlox.util/prop-numbers-or m :to-p $ [] 0 0
                                          .quadraticCurveTo g
                                            .unwrap-or (first p1) 0
                                            .unwrap-or (last p1) 0
                                            .unwrap-or (first to-p) 0
                                            .unwrap-or (last to-p) 0
                                      (:none) &unit
                                    _ $ js/console.warn "|not supported op:" op data
                                (:none) &unit
                          (:none) &unit
                      (:none) &unit
                  (:none) &unit
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost (List phlox.schema/PhloxPropValue) (-> Unit) (:features :io :js-ffi)
        'draw-circle $ %{} 'CodeEntry
          :code $ quote $ defn draw-circle (target radius-option)
            match radius-option
              (:some n)
                .drawCircle (phlox.core/as-pixi-graphics target) 0 0 $ use-number n
              (:none) (js/console.warn "|Unknown radius" radius-option)
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost (Option Number) (-> Unit) (:features :js-ffi)
        'draw-rect $ %{} 'CodeEntry
          :code $ quote $ defn draw-rect (target size-option radius-option)
            match size-option
              (:some xs)
                let
                    g $ phlox.core/as-pixi-graphics target
                  match radius-option
                    (:some radius)
                      .drawRoundedRect g 0 0
                        use-number $ .unwrap-or (first xs) 0
                        use-number $ .unwrap-or (last xs) 0
                        , radius
                    (:none)
                      .drawRect g 0 0
                        use-number $ .unwrap-or (first xs) 0
                        use-number $ .unwrap-or (last xs) 0
              (:none) (js/console.warn "|Unknown size" size-option)
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost
            Option $ List Number
            Option Number
            -> Unit
            :features :js-ffi
        'init-alpha $ %{} 'CodeEntry
          :code $ quote $ defn init-alpha (target value-option)
            match value-option
              (:some value)
                calcit.js/set! (.-alpha target) value
              (:none) &unit
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost (Option Number) (-> Unit) (:features :js-ffi)
        'init-angle $ %{} 'CodeEntry
          :code $ quote $ defn init-angle (target value-option)
            match value-option
              (:some value)
                calcit.js/set! (.-angle target) value
              (:none) &unit
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost (Option Number) (-> Unit) (:features :js-ffi)
        'init-events $ %{} 'CodeEntry
          :code $ quote $ defn init-events (target events-option dispatch!)
            match events-option
              (:some events)
                do
                  calcit.js/set! (.-eventMode target) |dynamic
                  calcit.js/set! (.-buttonMode target) true
                  &doseq
                    pair $ to-pairs events
                    let[] (k raw-listener) pair $ match (phlox.util/val->fn raw-listener)
                      (:some listener)
                        .on target
                          match k
                            (Tag t) (to-string t)
                            (String s) s
                            (Number n) (str n)
                            (Bool b) (str b)
                          fn (event)
                            fn-type $ Fn JsObject $ -> Unit
                            listener (phlox.core/as-host-object event) dispatch!
                      (:none) &unit
              (:none) &unit
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost
            Option $ Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
            , phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
        'init-line-style $ %{} 'CodeEntry
          :code $ quote $ defn init-line-style (target line-style-option)
            match line-style-option
              (:some line-style)
                .lineStyle (phlox.core/as-pixi-graphics target)
                  js-object
                    :width $ use-number $ phlox.util/prop-number-or line-style :width 0
                    :color $ use-number $ phlox.util/prop-number-or line-style :color 0
                    :alpha $ use-number $ phlox.util/prop-number-or line-style :alpha 1
                    :join $ read-line-join $ phlox.util/prop-tag-or line-style :join :miter
                    :cap $ read-line-cap $ phlox.util/prop-tag-or line-style :cap :butt
              (:none) &unit
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost
            Option $ Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
            -> Unit
            :features :io :js-ffi
        'init-pivot $ %{} 'CodeEntry
          :code $ quote $ defn init-pivot (target point-option)
            match point-option
              (:some point)
                set-point-vector! (phlox.core/ffi-pivot target) point
              (:none) &unit
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost
            Option $ List Number
            -> Unit
            :features :js-ffi
        'init-position $ %{} 'CodeEntry
          :code $ quote $ defn init-position (target point-option)
            match point-option
              (:some point)
                set-point-vector! (phlox.core/ffi-position target) point
              (:none) &unit
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost
            Option $ List Number
            -> Unit
            :features :js-ffi
        'init-rotation $ %{} 'CodeEntry
          :code $ quote $ defn init-rotation (target value-option)
            match value-option
              (:some value)
                calcit.js/set! (.-rotation target) value
              (:none) &unit
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost (Option Number) (-> Unit) (:features :js-ffi)
        'read-line-cap $ %{} 'CodeEntry
          :code $ quote $ defn read-line-cap (x)
            let
                line-cap $ js-cast PIXI/LINE_CAP 'phlox.core/PixiLineCapHost
              match x
                :butt $ line-cap :BUTT
                :round $ line-cap :ROUND
                :square $ line-cap :SQUARE
                _ $ do (println "|unknown line-cap:" x) (line-cap :BUTT)
          :schema $ quote $ Fn Tag
            -> $ JsNullish JsObject
            :features :io :js-ffi
        'read-line-join $ %{} 'CodeEntry
          :code $ quote $ defn read-line-join (x)
            let
                line-join $ js-cast PIXI/LINE_JOIN 'phlox.core/PixiLineJoinHost
              match x
                :bevel $ line-join :BEVEL
                :miter $ line-join :MITER
                :round $ line-join :ROUND
                _ $ do (println "|unknown line-join value:" x) (line-join :MITER)
          :schema $ quote $ Fn Tag
            -> $ JsNullish JsObject
            :features :io :js-ffi
        'set-point-vector! $ %{} 'CodeEntry
          :code $ quote $ defn set-point-vector! (vec xs)
            phlox.core/ffi-set-x! vec $ .unwrap-or (first xs) 0
            phlox.core/ffi-set-y! vec $ .unwrap-or (last xs) 0
            , &unit
          :schema $ quote $ Fn phlox.core/PixiVectorHost (List Number) (-> Unit) (:features :js-ffi)
        'update-alpha $ %{} 'CodeEntry
          :code $ quote $ defn update-alpha (target value-option value-option0)
            when
              not $ &= value-option value-option0
              calcit.js/set! (.-alpha target)
                match value-option
                  (:some value) value
                  (:none) 1
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost (Option Number) (Option Number) (-> Unit) (:features :js-ffi)
        'update-events $ %{} 'CodeEntry
          :code $ quote $ defn update-events (target events-option old-events-option dispatch!)
            match old-events-option
              (:some old-events)
                &doseq
                  k $ keys old-events
                  .off target $ match k
                    (Tag t) (to-string t)
                    (String s) s
                    (Number n) (str n)
                    (Bool b) (str b)
              (:none) &unit
            match events-option
              (:some events)
                do
                  &doseq
                    pair $ to-pairs events
                    let[] (k raw-listener) pair $ match (phlox.util/val->fn raw-listener)
                      (:some listener)
                        .on target
                          match k
                            (Tag t) (to-string t)
                            (String s) s
                            (Number n) (str n)
                            (Bool b) (str b)
                          fn (event)
                            fn-type $ Fn JsObject $ -> Unit
                            listener (phlox.core/as-host-object event) dispatch!
                      (:none) &unit
                  calcit.js/set! (.-buttonMode target) true
                  calcit.js/set! (.-eventMode target) |dynamic
              (:none)
                do
                  calcit.js/set! (.-buttonMode target) false
                  calcit.js/set! (.-eventMode target) |none
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost
            Option $ Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
            Option $ Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
            , phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
        'update-pivot $ %{} 'CodeEntry
          :code $ quote $ defn update-pivot (target point-option point-option0)
            when
              not $ &= point-option point-option0
              let
                  point $ match point-option
                    (:some value) value
                    (:none) ([] 0 0)
                set-point-vector! (phlox.core/ffi-pivot target) point
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost
            Option $ List Number
            Option $ List Number
            -> Unit
            :features :js-ffi
        'update-position $ %{} 'CodeEntry
          :code $ quote $ defn update-position (target point-option point-option0)
            when
              not $ &= point-option point-option0
              let
                  point $ match point-option
                    (:some value) value
                    (:none) ([] 0 0)
                set-point-vector! (phlox.core/ffi-position target) point
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost
            Option $ List Number
            Option $ List Number
            -> Unit
            :features :js-ffi
        'update-rotation $ %{} 'CodeEntry
          :code $ quote $ defn update-rotation (target value-option value-option0)
            when
              not $ &= value-option value-option0
              calcit.js/set! (.-rotation target)
                match value-option
                  (:some value) value
                  (:none) 0
            , &unit
          :schema $ quote $ Fn phlox.core/PixiDisplayHost (Option Number) (Option Number) (-> Unit) (:features :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.render.draw $ :require
          phlox.util :refer $ use-number
          phlox.check :refer $ dev-check dev-check-message lilac-point lilac-line-style lilac-color
          phlox.math :refer $ angle->radian
          phlox.render.draw :refer $ init-line-style
          |pixi.js :as PIXI
    'phlox.schema $ %{} 'FileEntry
      :defs $ {}
        'DrawMode $ %{} 'CodeEntry
          :doc "|A mesh `:draw-mode` prop: a tag alias such as :triangles, or a PIXI draw mode number."
          :code $ quote $ defunion DrawMode Tag Number
          :schema $ quote UnionDef
        'LineCap $ %{} 'CodeEntry
          :code $ quote $ defenum LineCap (:butt) (:round) (:square)
          :schema $ quote EnumDef
        'LineJoin $ %{} 'CodeEntry
          :code $ quote $ defenum LineJoin (:miter) (:bevel) (:round)
          :schema $ quote EnumDef
        'LineStyleKey $ %{} 'CodeEntry
          :code $ quote $ defunion LineStyleKey Tag String
          :schema $ quote UnionDef
        'LineStyleScalar $ %{} 'CodeEntry
          :code $ quote $ defunion LineStyleScalar Tag String Number Bool
          :schema $ quote UnionDef
        'LineStyleValue $ %{} 'CodeEntry
          :code $ quote $ defunion LineStyleValue Tag String Number Bool (List LineStyleScalar)
          :schema $ quote UnionDef
        'PathOp $ %{} 'CodeEntry
          :code $ quote $ defenum PathOp
            :move-to $ List Number
            :line-to $ List Number
            :arc (List Number) Number $ List Number
            :directed-arc (List Number) Number (List Number) Bool
            :directed-arc-radians (List Number) Number (List Number) Bool
            :quadratic-to (List Number) (List Number)
            :bezier-to (List Number) (List Number) (List Number)
            :close-path
            :begin-fill Number Number
            :end-fill
            :line-style Number Number Number
            :line-style-with Number Number Number phlox.schema/LineJoin phlox.schema/LineCap
          :schema $ quote EnumDef
        'PhloxChild $ %{} 'CodeEntry
          :code $ quote $ defunion PhloxChild phlox.schema/PhloxElement (Option phlox.schema/PhloxElement)
          :schema $ quote UnionDef
        'PhloxChildKey $ %{} 'CodeEntry
          :code $ quote $ defunion PhloxChildKey Number String Tag Bool
          :schema $ quote UnionDef
        'PhloxDispatch $ %{} 'CodeEntry $ :code
          quote $ deftype PhloxDispatch $ Fn phlox.schema/PhloxDispatchOp phlox.schema/PhloxPropValue (-> Unit) (:features :io :js-ffi :state)
        'PhloxDispatchOp $ %{} 'CodeEntry
          :code $ quote $ defunion PhloxDispatchOp Tag (List phlox.schema/PhloxChildKey) phlox.schema/PhloxOp
          :schema $ quote UnionDef
        'PhloxElement $ %{} 'CodeEntry
          :code $ quote $ defstruct PhloxElement (:name Tag)
            :props $ Map Tag phlox.schema/PhloxPropValue
            :children $ List $ Tuple phlox.schema/PhloxChildKey phlox.schema/PhloxElement
            :impls phlox.schema/PhloxTransformable
          :schema $ quote StructDef
        'PhloxElementTransformableImpl $ %{} 'CodeEntry
          :code $ quote $ defimpl PhloxElement PhloxTransformable
            .at $ fn (self x y)
              fn-type $ Fn PhloxElement Number Number $ -> PhloxElement
              assoc self :props $ assoc (:props self) :position $ [] x y
            .with-position $ fn (self pos)
              fn-type $ Fn PhloxElement (List Number) (-> PhloxElement)
              assoc self :props $ assoc (:props self) :position pos
            .with-alpha $ fn (self alpha)
              fn-type $ Fn PhloxElement Number $ -> PhloxElement
              assoc self :props $ assoc (:props self) :alpha alpha
            .with-rotation $ fn (self angle)
              fn-type $ Fn PhloxElement Number $ -> PhloxElement
              assoc self :props $ assoc (:props self) :rotation angle
            .with-scale $ fn (self scale)
              fn-type $ Fn PhloxElement Scale $ -> PhloxElement
              assoc self :props $ assoc (:props self) :scale scale
          :schema $ quote Impl
        'PhloxEventHandler $ %{} 'CodeEntry $ :code
          quote $ deftype PhloxEventHandler $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
        'PhloxHostObject $ %{} 'CodeEntry
          :code $ quote $ deftrait PhloxHostObject
            .to-string $ Fn phlox.schema/PhloxHostObject $ -> String
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :to-string |toString
          :schema $ quote Trait
        'PhloxOp $ %{} 'CodeEntry
          :code $ quote $ defenum PhloxOp
            :states (List phlox.schema/PhloxChildKey) (Option phlox.schema/PhloxPropValue)
            :op Tag $ Option phlox.schema/PhloxPropValue
          :schema $ quote EnumDef
        'PhloxPlugin $ %{} 'CodeEntry
          :code $ quote $ deftrait PhloxPlugin
            .ui $ Fn Self $ -> phlox.schema/PhloxElement
          :schema $ quote Trait
        'PhloxPropValue $ %{} 'CodeEntry
          :code $ quote $ defunion PhloxPropValue Bool Number String Tag phlox.schema/PhloxHostObject (List phlox.schema/PhloxPropValue) (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (Option phlox.schema/PhloxPropValue)
            Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
          :schema $ quote UnionDef
        'PhloxTransformable $ %{} 'CodeEntry
          :code $ quote $ deftrait PhloxTransformable
            .at $ Fn Self Number Number $ -> Self
            .with-position $ Fn Self (List Number) (-> Self)
            .with-alpha $ Fn Self Number $ -> Self
            .with-rotation $ Fn Self Number $ -> Self
            .with-scale $ Fn Self phlox.schema/Scale $ -> Self
          :schema $ quote Trait
        'Scale $ %{} 'CodeEntry
          :doc "|A `:scale` prop: one factor for both axes, or `[] x y`."
          :code $ quote $ defunion Scale Number (List Number)
          :schema $ quote UnionDef
        'render-plugin $ %{} 'CodeEntry
          :code $ quote $ defn render-plugin (plugin) (.ui plugin)
          :schema $ quote $ Fn P (-> PhloxElement) (:generics P)
            :where $ P PhloxPlugin
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.schema
    'phlox.util $ %{} 'FileEntry
      :defs $ {}
        '*ctx-instance $ %{} 'CodeEntry
          :code $ quote $ defref *ctx-instance None
          :schema $ quote $ Ref (Option phlox.core/CanvasContextHost)
        'as-element $ %{} 'CodeEntry
          :code $ quote $ defn as-element (x)
            match x
              (schema/PhloxElement el) (Some el)
              (Option opt) opt
          :schema $ quote $ Fn schema/PhloxChild
            -> $ Option schema/PhloxElement
        'as-option $ %{} 'CodeEntry
          :doc "|A value as an Option: an Option stays as it is, nil becomes none, anything else is present."
          :code $ quote $ defn as-option (value)
            match value
              (Option opt) opt
              _ $ Some value
          :schema $ quote $ Fn schema/PhloxPropValue
            -> $ Option schema/PhloxPropValue
        'camel-case $ %{} 'CodeEntry
          :code $ quote $ defn camel-case (x)
            let
                parts $ split x |-
              match (first parts)
                (:none) |
                (:some head)
                  loop
                      xs $ rest parts
                      acc head
                    match (first xs)
                      (:none) acc
                      (:some part)
                        let
                            next-acc $ match (nth part 0)
                              (:none) (str acc |-)
                              (:some ch)
                                str acc
                                  .to-upper-case $ js-string ch
                                  &str:slice part 1
                          recur (rest xs) next-acc
          :schema $ quote $ Fn String (-> String) (:features :js-ffi)
        'canvas-center! $ %{} 'CodeEntry
          :code $ quote $ defn canvas-center! ()
            []
              &* 0.5 $ phlox.core/ffi-window-width
              &* 0.5 $ phlox.core/ffi-window-height
          :schema $ quote $ Fn
            -> $ List Number
            :features :js-ffi
        'convert-line-style $ %{} 'CodeEntry
          :code $ quote $ defn convert-line-style (props)
            let
                gradient $ js-cast PIXI/TEXT_GRADIENT 'phlox.core/PixiTextGradientHost
                entries $ loop
                    xs $ .to-list $ to-pairs props
                    acc $ assert-type ({}) (Map String schema/PhloxPropValue)
                  match (first xs)
                    (:none) acc
                    (:some pair)
                      let[] (k v) pair $ let
                          key-name $ camel-case $ match k
                            (Tag t) (to-string t)
                            (String s) s
                            (Number n) (str n)
                            (Bool b) (str b)
                          next-acc $ match k
                            (Tag t)
                              if (&= t :fill-gradient-type)
                                match v
                                  (Tag gv)
                                    match gv
                                      :h $ assoc acc key-name $ gradient :LINEAR_HORIZONTAL
                                      :horizontal $ assoc acc key-name $ gradient :LINEAR_HORIZONTAL
                                      :v $ assoc acc key-name $ gradient :LINEAR_VERTICAL
                                      :vertical $ assoc acc key-name $ gradient :LINEAR_VERTICAL
                                      _ $ do (println "|unknown gradient type:" gv) acc
                                  _ $ do (println "|unknown gradient type:" v) acc
                                match v
                                  (Tag vt)
                                    assoc acc key-name $ to-string vt
                                  (String s) (assoc acc key-name s)
                                  (Number n) (assoc acc key-name n)
                                  (Bool b) (assoc acc key-name b)
                                  (List list-v) (assoc acc key-name list-v)
                                  _ $ do (println "|Unknown style value:" v) acc
                            _ $ match v
                              (Tag vt)
                                assoc acc key-name $ to-string vt
                              (String s) (assoc acc key-name s)
                              (Number n) (assoc acc key-name n)
                              (Bool b) (assoc acc key-name b)
                              (List list-v) (assoc acc key-name list-v)
                              _ $ do (println "|Unknown style value:" v) acc
                        recur (rest xs) next-acc
              js-ffi.contract/expect-object |PIXI.TextStyle $ calcit.js/to-js-data entries
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) (-> JsObject) (:features :io :js-ffi)
        'detect-func-in-map? $ %{} 'CodeEntry
          :code $ quote $ defn detect-func-in-map? (params)
            match (first params)
              (:none) false
              (:some p0)
                if
                  and (map? p0)
                    any? (to-pairs p0)
                      fn (pair)
                        match (last pair)
                          (:some v) (fn? v)
                          (:none) false
                  , true $ recur $ rest params
          :schema $ quote $ Fn (List T) (-> Bool) (:generics T) (:open :reflect)
        'element? $ %{} 'CodeEntry
          :code $ quote $ defn element? (x)
            .some? $ as-element x
          :schema $ quote $ Fn schema/PhloxChild (-> Bool)
        'filter-children $ %{} 'CodeEntry
          :code $ quote $ defn filter-children (pairs)
            loop
                xs pairs
                acc $ assert-type ([])
                  List $ Tuple schema/PhloxChildKey schema/PhloxElement
              match (first xs)
                (:none) acc
                (:some item)
                  let[] (k child) item $ let
                      next-acc $ match (as-element child)
                        (:some el)
                          let
                              pair $ assert-type ([] k el) (Tuple schema/PhloxChildKey schema/PhloxElement)
                            append acc pair
                        (:none) acc
                    recur (rest xs) next-acc
          :schema $ quote $ Fn
            List $ Tuple schema/PhloxChildKey schema/PhloxChild
            -> $ List $ Tuple schema/PhloxChildKey schema/PhloxElement
        'index-children $ %{} 'CodeEntry
          :code $ quote $ defn index-children (children)
            loop
                idx 0
                xs children
                acc $ assert-type ([])
                  List $ Tuple schema/PhloxChildKey schema/PhloxElement
              match (first xs)
                (:none) acc
                (:some child)
                  let
                      next-acc $ match (as-element child)
                        (:some el)
                          let
                              pair $ assert-type ([] idx el) (Tuple schema/PhloxChildKey schema/PhloxElement)
                            append acc pair
                        (:none) acc
                    recur (inc idx) (rest xs) next-acc
          :schema $ quote $ Fn (List schema/PhloxChild)
            -> $ List $ Tuple schema/PhloxChildKey schema/PhloxElement
        'index-items $ %{} 'CodeEntry
          :code $ quote $ defn index-items (xs)
            -> xs $ map-indexed $ fn (idx x) ([] idx x)
          :schema $ quote $ Fn (List T)
            -> $ List $ List Dynamic
            :generics T
            :open :decode
        'measure-text-width! $ %{} 'CodeEntry
          :code $ quote $ defn measure-text-width! (text size font-family)
            let
                ctx $ match @*ctx-instance
                  (:some ctx) ctx
                  (:none)
                    let
                        doc $ phlox.core/ffi-document
                        el $ js-cast (phlox.core/ffi-create-element doc |canvas) 'phlox.core/CanvasHost
                        created $ js-cast (phlox.core/ffi-get-context el |2d) 'phlox.core/CanvasContextHost
                      reset! *ctx-instance $ Some created
                      , created
              phlox.core/ffi-set-font! ctx $ str size "|px " font-family
              phlox.core/ffi-text-width $ phlox.core/ffi-measure-text ctx text
          :schema $ quote $ Fn String Number String (-> Number) (:features :js-ffi :state)
        'prop $ %{} 'CodeEntry
          :doc "|Read a prop of an untyped map as an Option: a nil map, a missing key, a nil value and a none value are all none; an Option value is used as it is."
          :code $ quote $ defn prop (props key)
            match (get props key)
              (:some value) (as-option value)
              (:none) None
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey
            -> $ Option schema/PhloxPropValue
        'prop-bool $ %{} 'CodeEntry
          :code $ quote $ defn prop-bool (props key)
            match (prop props key)
              (:some v) (val->bool v)
              (:none) None
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey
            -> $ Option Bool
        'prop-bool-or $ %{} 'CodeEntry
          :code $ quote $ defn prop-bool-or (props key default)
            .unwrap-or (prop-bool props key) default
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey Bool (-> Bool)
        'prop-cursor $ %{} 'CodeEntry
          :code $ quote $ defn prop-cursor (states)
            match (prop states :cursor)
              (:some v)
                .unwrap-or (val->cursor v) ([])
              (:none) ([])
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue)
            -> $ List schema/PhloxChildKey
        'prop-fn $ %{} 'CodeEntry
          :code $ quote $ defn prop-fn (props key)
            match (prop props key)
              (:some v) (val->fn v)
              (:none) None
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey
            -> $ Option schema/PhloxEventHandler
        'prop-host $ %{} 'CodeEntry
          :code $ quote $ defn prop-host (props key)
            match (prop props key)
              (:some v) (val->host v)
              (:none) None
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey
            -> $ Option schema/PhloxHostObject
        'prop-list $ %{} 'CodeEntry
          :code $ quote $ defn prop-list (props key)
            match (prop props key)
              (:some v) (val->list v)
              (:none) None
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey
            -> $ Option $ List schema/PhloxPropValue
        'prop-list-or $ %{} 'CodeEntry
          :code $ quote $ defn prop-list-or (props key default)
            .unwrap-or (prop-list props key) default
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey (List schema/PhloxPropValue)
            -> $ List schema/PhloxPropValue
        'prop-map $ %{} 'CodeEntry
          :code $ quote $ defn prop-map (props key)
            match (prop props key)
              (:some v) (val->map v)
              (:none) None
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey
            -> $ Option $ Map schema/PhloxChildKey schema/PhloxPropValue
        'prop-map-or $ %{} 'CodeEntry
          :code $ quote $ defn prop-map-or (props key default)
            .unwrap-or (prop-map props key) default
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey (Map schema/PhloxChildKey schema/PhloxPropValue)
            -> $ Map schema/PhloxChildKey schema/PhloxPropValue
        'prop-number $ %{} 'CodeEntry
          :code $ quote $ defn prop-number (props key)
            match (prop props key)
              (:some v) (val->number v)
              (:none) None
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey
            -> $ Option Number
        'prop-number-or $ %{} 'CodeEntry
          :code $ quote $ defn prop-number-or (props key default)
            .unwrap-or (prop-number props key) default
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey Number (-> Number)
        'prop-numbers $ %{} 'CodeEntry
          :code $ quote $ defn prop-numbers (props key)
            match (prop props key)
              (:some v) (val->numbers v)
              (:none) None
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey
            -> $ Option $ List Number
        'prop-numbers-or $ %{} 'CodeEntry
          :code $ quote $ defn prop-numbers-or (props key default)
            .unwrap-or (prop-numbers props key) default
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey (List Number)
            -> $ List Number
        'prop-or $ %{} 'CodeEntry
          :doc "|Read a prop of an untyped map, or default when it is absent or nil."
          :code $ quote $ defn prop-or (props key default)
            match (prop props key)
              (:some value) value
              (:none) default
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey schema/PhloxPropValue (-> schema/PhloxPropValue)
        'prop-string $ %{} 'CodeEntry
          :code $ quote $ defn prop-string (props key)
            match (prop props key)
              (:some v) (val->string v)
              (:none) None
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey
            -> $ Option String
        'prop-string-or $ %{} 'CodeEntry
          :code $ quote $ defn prop-string-or (props key default)
            .unwrap-or (prop-string props key) default
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey String (-> String)
        'prop-tag $ %{} 'CodeEntry
          :code $ quote $ defn prop-tag (props key)
            match (prop props key)
              (:some v) (val->tag v)
              (:none) None
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey
            -> $ Option Tag
        'prop-tag-or $ %{} 'CodeEntry
          :code $ quote $ defn prop-tag-or (props key default)
            .unwrap-or (prop-tag props key) default
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey Tag (-> Tag)
        'rand-color $ %{} 'CodeEntry
          :code $ quote $ defn rand-color ()
            floor $ * (random) 0xffffff
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'remove-nil-values $ %{} 'CodeEntry
          :code $ quote $ defn remove-nil-values (dict)
            -> dict $ filter $ fn (pair)
              match (last pair)
                (:some v) (non-nil? v)
                (:none) false
          :schema $ quote $ Fn
            List $ List T
            -> $ List $ List T
            :generics T
            :open :reflect
          :tests $ [] $ %{} 'TestEntry (:name |nil-filter-keeps-false-and-keys)
            :code $ quote $ assert=
              [] ([] false false) ([] true false)
              remove-nil-values $ [] ([] false false) ([] true false)
            :tags $ #{} :unit
        'require-prop $ %{} 'CodeEntry
          :doc "|Read a prop that must be present; raises with the key when it is absent or nil."
          :code $ quote $ defn require-prop (props key)
            match (prop props key)
              (:some value) value
              (:none)
                raise $ str "|[phlox] missing " $ match key
                  (Tag t) (to-string t)
                  (String s) s
                  (Number n) (str n)
                  (Bool b) (str b)
          :schema $ quote $ Fn (Map schema/PhloxChildKey schema/PhloxPropValue) schema/PhloxChildKey (-> schema/PhloxPropValue)
        'use-number $ %{} 'CodeEntry
          :code $ quote $ defn use-number (n)
            if
              js-ffi.contract/expect-bool |isNaN $ js/isNaN n
              do (js/console.error "|Invalid number:" n) 0
              , n
          :schema $ quote $ Fn Number (-> Number) (:features :js-ffi)
        'val->bool $ %{} 'CodeEntry
          :code $ quote $ defn val->bool (v)
            match v
              (Bool b) (Some b)
              _ None
          :schema $ quote $ Fn schema/PhloxPropValue
            -> $ Option Bool
        'val->child-key $ %{} 'CodeEntry
          :code $ quote $ defn val->child-key (v)
            match v
              (Number n)
                let
                    k $ assert-type n schema/PhloxChildKey
                  Some k
              (String s)
                let
                    k $ assert-type s schema/PhloxChildKey
                  Some k
              (Tag t)
                let
                    k $ assert-type t schema/PhloxChildKey
                  Some k
              (Bool b)
                let
                    k $ assert-type b schema/PhloxChildKey
                  Some k
              _ None
          :schema $ quote $ Fn schema/PhloxPropValue
            -> $ Option schema/PhloxChildKey
        'val->cursor $ %{} 'CodeEntry
          :code $ quote $ defn val->cursor (v)
            match v
              (List xs)
                let
                    init $ assert-type ([]) (List schema/PhloxChildKey)
                    out $ foldl xs init $ fn (acc item)
                      match (val->child-key item)
                        (:some k) (append acc k)
                        (:none) acc
                  Some out
              _ None
          :schema $ quote $ Fn schema/PhloxPropValue
            -> $ Option $ List schema/PhloxChildKey
        'val->fn $ %{} 'CodeEntry
          :code $ quote $ defn val->fn (v)
            match v
              (Fn f) (Some f)
              _ None
          :schema $ quote $ Fn schema/PhloxPropValue
            -> $ Option schema/PhloxEventHandler
        'val->host $ %{} 'CodeEntry
          :code $ quote $ defn val->host (v)
            match v
              (schema/PhloxHostObject h) (Some h)
              _ None
          :schema $ quote $ Fn schema/PhloxPropValue
            -> $ Option schema/PhloxHostObject
        'val->list $ %{} 'CodeEntry
          :code $ quote $ defn val->list (v)
            match v
              (List xs) (Some xs)
              _ None
          :schema $ quote $ Fn schema/PhloxPropValue
            -> $ Option $ List schema/PhloxPropValue
        'val->map $ %{} 'CodeEntry
          :code $ quote $ defn val->map (v)
            match v
              (Map m) (Some m)
              _ None
          :schema $ quote $ Fn schema/PhloxPropValue
            -> $ Option $ Map schema/PhloxChildKey schema/PhloxPropValue
        'val->number $ %{} 'CodeEntry
          :code $ quote $ defn val->number (v)
            match v
              (Number n) (Some n)
              _ None
          :schema $ quote $ Fn schema/PhloxPropValue
            -> $ Option Number
        'val->numbers $ %{} 'CodeEntry
          :code $ quote $ defn val->numbers (v)
            match v
              (List xs)
                let
                    init $ assert-type ([]) (List Number)
                    nums $ foldl xs init $ fn (acc item)
                      match item
                        (Number n) (append acc n)
                        _ acc
                  Some nums
              _ None
          :schema $ quote $ Fn schema/PhloxPropValue
            -> $ Option $ List Number
        'val->string $ %{} 'CodeEntry
          :code $ quote $ defn val->string (v)
            match v
              (String s) (Some s)
              _ None
          :schema $ quote $ Fn schema/PhloxPropValue
            -> $ Option String
        'val->tag $ %{} 'CodeEntry
          :code $ quote $ defn val->tag (v)
            match v
              (Tag t) (Some t)
              _ None
          :schema $ quote $ Fn schema/PhloxPropValue
            -> $ Option Tag
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.util $ :require
          js-ffi.browser :refer $ random
          |pixi.js :as PIXI
          phlox.schema :as schema
    'phlox.util.lcs $ %{} 'FileEntry
      :defs $ {}
        'ChildChange $ %{} 'CodeEntry
          :code $ quote $ defstruct ChildChange (:generics K) (:kind Tag) (:key K)
          :schema $ quote StructDef
        'LcsState $ %{} 'CodeEntry
          :code $ quote $ defstruct LcsState (:generics K) (:step Number)
            :acc $ List $ ChildChange K
          :schema $ quote StructDef
        'append-op $ %{} 'CodeEntry
          :code $ quote $ defn append-op (state kind key cost)
            LcsState :step
              + (:step state) cost
              , :acc $ append (:acc state) (ChildChange :kind kind :key key)
          :schema $ quote $ Fn (LcsState K) Tag K Number
            -> $ LcsState K
            :generics K
        'find-minimal-ops $ %{} 'CodeEntry
          :code $ quote $ defn find-minimal-ops (state xs ys)
            match (first xs)
              (:none)
                match (first ys)
                  (:none) state
                  (:some y0)
                    recur (append-op state :add y0 1) xs $ rest ys
              (:some x0)
                match (first ys)
                  (:none)
                    recur (append-op state :remove x0 1) (rest xs) ys
                  (:some y0)
                    cond
                        identical? x0 y0
                        recur (append-op state :remains x0 0) (rest xs) (rest ys)
                      (not (any? ys (fn (y) (identical? x0 y))))
                        recur (append-op state :remove x0 1) (rest xs) ys
                      (not (any? xs (fn (x) (identical? y0 x))))
                        recur (append-op state :add y0 1) xs $ rest ys
                      true $ let
                          solution-a $ find-minimal-ops (append-op state :remove x0 1) (rest xs) ys
                          solution-b $ find-minimal-ops (append-op state :add y0 1) xs $ rest ys
                        if
                          <= (:step solution-a) (:step solution-b)
                          , solution-a solution-b
          :schema $ quote $ Fn (LcsState K) (List K) (List K)
            -> $ LcsState K
            :generics K
          :tests $ [] $ %{} 'TestEntry (:name |legacy-simple-changes)
            :code $ quote $ do
              assert=
                LcsState :step 2 :acc $ [] (ChildChange :kind :remove :key |a) (ChildChange :kind :add :key |b)
                find-minimal-ops (lcs-state-0) ([] |a) ([] |b)
              assert=
                LcsState :step 0 :acc $ [] $ ChildChange :kind :remains :key |a
                find-minimal-ops (lcs-state-0) ([] |a) ([] |a)
              assert=
                LcsState :step 1 :acc $ [] $ ChildChange :kind :add :key |a
                find-minimal-ops (lcs-state-0) ([]) ([] |a)
              assert=
                LcsState :step 1 :acc $ [] (ChildChange :kind :remains :key |a) (ChildChange :kind :remove :key |b) (ChildChange :kind :remains :key |c)
                find-minimal-ops (lcs-state-0) ([] |a |b |c) ([] |a |c)
              assert=
                LcsState :step 2 :acc $ [] (ChildChange :kind :remains :key |a) (ChildChange :kind :remove :key |b) (ChildChange :kind :remains :key |c) (ChildChange :kind :add :key |c)
                find-minimal-ops (lcs-state-0) ([] |a |b |c) ([] |a |c |c)
              assert=
                LcsState :step 3 :acc $ [] (ChildChange :kind :remains :key |a) (ChildChange :kind :add :key |b1) (ChildChange :kind :add :key |b2) (ChildChange :kind :add :key |b3) (ChildChange :kind :remains :key |c)
                find-minimal-ops (lcs-state-0) ([] |a |c) ([] |a |b1 |b2 |b3 |c)
            :tags $ #{} :unit
        'lcs-state-0 $ %{} 'CodeEntry
          :code $ quote $ defn lcs-state-0 ()
            LcsState :step 0 :acc $ []
          :schema $ quote $ Fn
            -> $ LcsState K
            :generics K
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.util.lcs
    'phlox.util.styles $ %{} 'FileEntry
      :defs $ {}
        'LayoutValue $ %{} 'CodeEntry
          :code $ quote $ defunion LayoutValue Number Tag
          :schema $ quote UnionDef
        'font-code $ %{} 'CodeEntry
          :code $ quote $ def font-code "|Source Code Pro, Menlo, Ubuntu Mono, Consolas, monospace"
          :schema $ quote String
        'font-normal $ %{} 'CodeEntry
          :code $ quote $ def font-normal "|Hind, Helvetica, Arial, sans-serif"
          :schema $ quote String
        'layout-column $ %{} 'CodeEntry
          :code $ quote $ def layout-column
            {} (:display |flex) (:align-items |stretch) (:flex-direction |column)
          :schema $ quote $ Map Tag String
        'layout-expand $ %{} 'CodeEntry
          :code $ quote $ def layout-expand
            {} (:flex 1) (:overflow :auto)
          :schema $ quote $ Map Tag LayoutValue
        'layout-row $ %{} 'CodeEntry
          :code $ quote $ def layout-row
            {} (:display |flex) (:align-items |stretch) (:flex-direction |row)
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns phlox.util.styles
