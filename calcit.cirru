
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:init-fn 'app.main/main!) (:reload-fn 'app.main/reload!) (:target :browser)
      :modules $ []
      :type-slots $ {} $ :dispatch-op 'app.schema/Op
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'comp-bullet $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-bullet (text color)
            <> text $ {} (:white-space :nowrap) (:font-size 26) (:writing-mode :vertical-lr) (:color color)
          :schema $ quote $ Fn String String (-> respo.schema/Component) (:features :io :state)
        'comp-container $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-container (reel on-control!)
            let
                store $ :store reel
                states store.:states
                progress store.:progress
                bullets store.:bullets
                window-width $ viewport-width
                window-height $ viewport-height
              div
                {} $ :style $ -> (.merge ui/global ui/fullscreen ui/column) (assoc :color :white) (assoc :user-select :none) (assoc :overflow :hidden)
                div
                  {} $ :style $ .merge ui/fullscreen ui/center
                    {} (:position |absolute) (:z-index |-10)
                  create-element :video $ {}
                    :style $ {} $ :width |100%
                    :src |/videos/diandian.mov
                    :autoplay true
                    :muted true
                    :loop true
                div
                  {} $ :style ui/expand
                  keyed-> ({})
                    -> bullets $ map-indexed $ fn (idx bullet)
                      let
                          bullet-progress bullet.:progress
                          bullet-rand bullet.:rand
                          dx $ -> (- bullet-progress progress) (/ display-duration) (* window-width) negate $ + (* 0.25 window-width)
                        keyed-element idx $ div
                          {} $ :style $ {} (:position :absolute)
                            :top $ -> window-height (+ 400) (- dx)
                            :right $ -> window-width (- 40) (* bullet-rand) (+ 40)
                          comp-bullet bullet.:content bullet.:color
                if dev?
                  Some $ comp-typed-reel (>> states :reel) reel ({}) on-control!
                  , None
          :schema $ quote $ Fn (reel.typed/State Op app.schema/Store)
            Fn reel.typed/Control (-> Unit) (:features :io :state)
            -> respo.schema/Component
            :features :io :js-ffi :state
        'comp-footer $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-footer ()
            div
              {} $ :style $ .merge ui/row-parted
                {} $ :padding "|8px 16px"
              div
                {} $ :style ui/row-middle
                span $ {} (:inner-text "|开始/暂停")
                  :on-click $ fn (e d!)
                    fn-type $ Fn respo.schema/RespoEvent
                      Fn Op (-> Unit) (:features :io :state)
                      -> Unit
                      :features :io :state
                    d! $ Op :toggle
                space-x 8
                div
                  {}
                    :style $ {} (:width 200) (:height 32) (:background-color :white) (:padding "|0 8px") (:border-radius |4px)
                    :value |
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn Op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state :js-ffi
                      match (prompt-text "|弹幕内容")
                        (:some content)
                          do (reset-timer!)
                            d! $ Op :bullet content (random) |white
                        (:none) &unit
                  <> "|发弹幕" $ {} $ :color |#aaa
              span $ {} (:inner-text "|重新开始")
                :on-click $ fn (e d!)
                  fn-type $ Fn respo.schema/RespoEvent
                    Fn Op (-> Unit) (:features :io :state)
                    -> Unit
                    :features :io :state
                  d! $ Op :restart
          :schema $ quote $ Fn (-> respo.schema/Component) (:features :io :state)
        'comp-progress $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-progress (progress)
            let
                ratio $ / progress video-length
              div
                {} $ :style $ {} (:padding "|0px 8px")
                div
                  {} $ :style $ {} (:height 12)
                    :border-top $ str "|1px solid " $ hsl 0 0 50
                  div $ {} $ :style
                    {} (:height 16)
                      :border-right $ str "|8px solid " $ hsl 0 0 90 (Some 0.7)
                      :bottom 8
                      :position :relative
                      :width $ str (* ratio 100) |%
          :schema $ quote $ Fn Number (-> respo.schema/Component) (:features :io :state)
        'prompt-text $ %{} 'CodeEntry
          :code $ quote $ defn prompt-text (message) (js-ffi.browser/prompt! message)
          :schema $ quote $ Fn String
            -> $ Option String
            :features :js-ffi
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.container $ :require (respo-ui.core :as ui)
          respo-ui.core :refer $ hsl
          respo.core :refer $ defcomp defeffect <> >> div button textarea span input keyed-> keyed-element create-element
          respo.comp.space :refer $ space-x
          app.config :refer $ dev? video-length display-duration
          app.timer :refer $ reset-timer!
          app.schema :refer $ Op
          js-ffi.browser :refer $ viewport-width viewport-height random
          reel.comp.reel :refer $ comp-typed-reel
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry
          :code $ quote $ def dev?
            = |dev $ .unwrap-or (get-env |mode) |release
          :schema $ quote Bool
        'display-duration $ %{} 'CodeEntry
          :code $ quote $ def display-duration (* 1000 20)
          :schema $ quote Number
        'site $ %{} 'CodeEntry
          :code $ quote $ def site
            {} $ :storage-key |bullet-train
          :schema $ quote $ Map Tag String
        'video-length $ %{} 'CodeEntry
          :code $ quote $ def video-length (* 1000 60 4)
          :schema $ quote Number
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*auto-bullets $ %{} 'CodeEntry
          :code $ quote $ defref *auto-bullets 0
          :schema $ quote $ Ref Number
        '*reel $ %{} 'CodeEntry
          :code $ quote $ defref *reel (typed/new-reel app.schema/store)
          :schema $ quote $ Ref (typed/State schema/Op schema/Store)
        '*ticking $ %{} 'CodeEntry
          :code $ quote $ defref *ticking 0
          :schema $ quote $ Ref Number
        'dispatch! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch! (op)
            when config/dev? $ println |Dispatch: op
            dispatch-resolved! op
            , &unit
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :state)
        'dispatch-resolved! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch-resolved! (op)
            reset! *reel $ match op
              (reel.typed/Control control) (typed/apply-control updater @*reel control)
              (app.schema/Op action)
                typed/record-op updater @*reel action (generate-id!) (host/now-ms)
            render-app!
            , &unit
          :schema $ quote $ Fn schema/ResolvedOp (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! ()
            println "|Running mode:" $ if config/dev? |dev |release
            render-app!
            listen-devtools! |k on-control!
            add-event-listener! |beforeunload $ fn (event) (persist-storage!)
            repeat! 60 persist-storage!
            random-bullets!
            start-tick!
            println "|App started."
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry
          :code $ quote $ def mount-target
            .unwrap $ respo.ffi.browser/query-selector |.app
          :schema $ quote respo.dom/DomElement
        'on-control! $ %{} 'CodeEntry
          :code $ quote $ defn on-control! (control) (dispatch-resolved! control)
          :schema $ quote $ Fn typed/Control (-> Unit) (:features :io :state)
        'persist-storage! $ %{} 'CodeEntry
          :code $ quote $ defn persist-storage! ()
            storage-set!
              .unwrap $ get config/site :storage-key
              format-cirru-edn $ :store @*reel
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
        'rand-content! $ %{} 'CodeEntry
          :code $ quote $ defn rand-content! ()
            let
                size $ + 2 $ floor
                  * 6 $ random
              -> (range size)
                map $ fn (idx)
                  if
                    > (random) 0.6
                    , "|呜" "|喵"
                join-string |
          :schema $ quote $ Fn (-> String)
        'random-bullets! $ %{} 'CodeEntry
          :code $ quote $ defn random-bullets! ()
            reset! *auto-bullets $ set-interval!
              fn ()
                set-timeout!
                  fn () $ &doseq
                    _ $ range 8
                    dispatch! $ app.schema/Op :bullet (rand-content!) (random)
                      if
                        > (random) 0.8
                        hsl
                          * 360 $ random
                          , 90 70
                        , |white
                  * 2000 $ random
                , &unit
              , 400
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-cache!)
                reset! *reel $ typed/refresh updater @*reel app.schema/store
                render-app!
                clear-timeout! @*ticking
                clear-interval! @*auto-bullets
                random-bullets!
                start-tick!
                (js-cast hud! (Fn String String (-> Unit) (:features :io :js-ffi)))
                  , |ok~ |Ok
              (js-cast hud! (Fn String JsObject (-> Unit) (:features :io :js-ffi)))
                , |error build-errors
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry
          :code $ quote $ defn render-app! ()
            render-with! mount-target
              fn () $ comp-container @*reel on-control!
              , dispatch!
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'repeat! $ %{} 'CodeEntry
          :code $ quote $ defn repeat! (duration callback)
            set-interval! callback $ * 1000 duration
          :schema $ quote $ Fn Number
            Fn (-> Unit) (:features :state)
            -> Number
            :features :js-ffi
        'start-tick! $ %{} 'CodeEntry
          :code $ quote $ defn start-tick! ()
            reset! *ticking $ set-timeout!
              fn ()
                let
                    delta $ delta-time!
                    store $ :store @*reel
                  when store.:playing? $ dispatch! $ app.schema/Op :tick delta
                start-tick!
              , 20
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.main $ :require
          respo.core :refer $ render-with! clear-cache!
          respo-ui.core :refer $ hsl
          app.comp.container :refer $ comp-container
          app.updater :refer $ updater
          app.schema :as schema
          reel.util :refer $ listen-devtools!
          app.config :as config
          |./calcit.build-errors :default build-errors
          |bottom-tip :default hud!
          app.timer :refer $ delta-time!
          js-ffi.browser :refer $ query-selector add-event-listener! set-interval! set-timeout! clear-timeout! clear-interval! storage-set! random
          reel.typed :as typed
          js-ffi.shared :as host
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'Bullet $ %{} 'CodeEntry
          :code $ quote $ defstruct Bullet (:progress Number) (:content String) (:rand Number) (:color String)
          :schema $ quote StructDef
        'Op $ %{} 'CodeEntry
          :code $ quote $ defenum Op
            :states (List respo.schema/CoordKey) String
            :hydrate-storage app.schema/Store
            :tick Number
            :toggle
            :restart
            :bullet String Number String
          :schema $ quote EnumDef
        'ResolvedOp $ %{} 'CodeEntry
          :code $ quote $ defunion ResolvedOp Op reel.typed/Control
          :schema $ quote UnionDef
        'Store $ %{} 'CodeEntry
          :code $ quote $ defstruct Store (:states respo.schema/States) (:progress Number) (:playing? Bool)
            :bullets $ List app.schema/Bullet
          :schema $ quote StructDef
        'bullet $ %{} 'CodeEntry
          :code $ quote $ def bullet
            Bullet :progress 0 :content | :rand 1 :color |white
          :schema $ quote Bullet
        'store $ %{} 'CodeEntry
          :code $ quote $ def store
            Store :states
              {} $ :cursor $ []
              , :progress 0 :playing? true :bullets $ []
          :schema $ quote Store
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.schema
    'app.timer $ %{} 'FileEntry
      :defs $ {}
        '*tracked-time $ %{} 'CodeEntry
          :code $ quote $ defref *tracked-time (now-ms)
          :schema $ quote $ Ref Number
        'delta-time! $ %{} 'CodeEntry
          :code $ quote $ defn delta-time! ()
            let
                now $ now-ms
                delta $ - now @*tracked-time
              reset! *tracked-time now
              , delta
          :schema $ quote $ Fn (-> Number) (:features :state)
        'reset-timer! $ %{} 'CodeEntry
          :code $ quote $ defn reset-timer! ()
            reset! *tracked-time $ now-ms
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.timer $ :require
          js-ffi.shared :refer $ now-ms
    'app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry
          :code $ quote $ defn updater (store op op-id op-time)
            match op
              (:states cursor data)
                assoc store :states $ respo.core/as-states-map $ update-state-tree store.:states cursor data
              (:hydrate-storage data) data
              (:tick data)
                let
                    next-progress $ + store.:progress data
                  if (>= next-progress config/video-length)
                    -> store (assoc :progress config/video-length) (assoc :playing? false)
                    assoc store :progress next-progress
              (:toggle) (update store :playing? not)
              (:restart)
                -> store (assoc :progress 0) (assoc :playing? true)
              (:bullet content rand color)
                let
                    items0 store.:bullets
                    items $ if
                      > (.len items0) 800
                      slice items0 600
                      , items0
                  assoc store :bullets $ conj items $ app.schema/Bullet :progress store.:progress :content content :rand rand :color color
          :schema $ quote $ Fn schema/Store schema/Op String Number (-> schema/Store)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.updater $ :require
          respo.cursor :refer $ update-state-tree
          app.schema :as schema
          app.config :as config
