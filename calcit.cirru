
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |form
  :entries $ {} $ :default
    {} (:init-fn 'form.main/main!) (:reload-fn 'form.main/reload!) (:target :browser)
      :modules $ []
      :type-slots $ {} $ :dispatch-op 'form.types/Op
  :files $ {}
    'form.comp.container $ %{} 'FileEntry
      :defs $ {}
        'comp-container $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-container (reel on-control!)
            let
                states $ bind-reel-states reel $ fn (cursor data)
                  fn-type $ Fn (List respo.schema/CoordKey) respo.schema/StateValue $ -> form.types/Op
                  form.types/Op :states cursor $ decode-map-as data form.types/FormValue
                plugin-form $ use-form (>> states :plugin-example) form-items
              div
                {} $ :style $ .merge ui/global ui/row
                div
                  {} $ :style $ {} (:padding |16px)
                  div ({}) (<> "|Component API (comp-form)")
                  comp-form (>> states :form-example) form-items ({})
                    fn (form) (println |form form)
                    FormOptions :on-cancel $ Some $ fn () (println |cancel)
                div
                  {} $ :style $ {} (:padding |16px)
                  div ({}) (<> "|Hook Plugin API (use-form)")
                  .ui plugin-form
                  div
                    {} $ :style ui/row-center
                    button $ {} (:style ui/button) (:inner-text |Reset)
                      :on-click $ fn (e d!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn *dispatch-op (-> Unit) (:features :io :state)
                          -> Unit
                          :features :io :state
                        .reset! plugin-form d!
                    space-x 8
                    span $ {} $ :inner-text
                      str "|Values: " $ format-cirru-edn $ .values plugin-form
                if dev?
                  Some $ comp-typed-reel (>> states :reel) reel ({}) on-control!
                  , None
          :schema $ quote $ Fn (reel.typed/State form.types/Op form.types/Store)
            Fn reel.typed/Control (-> Unit) (:features :io :state)
            -> respo.schema/Component
            :features :io :js-ffi :state
        'counter-next $ %{} 'CodeEntry
          :code $ quote $ defn counter-next (value)
            match (counter-value value)
              (Number n) (inc n)
              _ $ raise |invalid-counter-value
          :schema $ quote $ Fn (Option form.types/FormValue) (-> Number) (:open :decode)
        'counter-value $ %{} 'CodeEntry
          :code $ quote $ defn counter-value (value)
            match value
              (:none) 0
              (:some v)
                match v
                  (Bool b) (if b v 0)
                  _ v
          :schema $ quote $ Fn (Option form.types/FormValue) (-> form.types/FormValue) (:open :decode)
        'form-items $ %{} 'CodeEntry
          :code $ quote $ def form-items
            []
              FormItem :type :input :name :name :label |Name :required? (Some true) :placeholder (Some "|a name") :options None :render None
              FormItem :type :input :name :place :label |Place :required? None :placeholder (Some "|a place") :options None :render None
              FormItem :type :select-popup :name :kind :label |Kind :required? None :placeholder (Some "|Nothing selected") :render None :options $ Some $ [] (FormOption :value :a :title |A) (FormOption :value :b :title |B)
              FormItem :type :custom :name :custom :label |Counter :required? None :placeholder None :options None :render $ Some $ fn (value item modify-form! state)
                fn-type $ Fn (Option form.types/FormValue) FormItem
                  Fn
                    Fn *dispatch-op (-> Unit) (:features :io :state)
                    Map Tag form.types/FormValue
                    -> Unit
                    :features :io :state
                  Map Tag form.types/FormValue
                  -> respo.schema/Element
                let
                    typed-item item
                  div
                    {}
                      :style $ {} (:cursor :pointer) (:padding "|0px 8px")
                        :background-color $ hsl 0 0 90
                      :on-click $ fn (e d!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn *dispatch-op (-> Unit) (:features :io :state)
                          -> Unit
                          :features :io :state
                        modify-form! d! $ {}
                          :name $ :name typed-item
                          :value $ counter-next value
                    <> $ match (counter-value value)
                      (Number n) (str n)
                      (String s) s
                      _ |0
          :schema $ quote $ List FormItem
      :ns $ %{} 'NsEntry $ :code
        quote $ ns form.comp.container $ :require (respo-ui.core :as ui)
          respo-ui.core :refer $ hsl
          respo.core :refer $ defcomp defeffect <> >> div button textarea span input
          respo.comp.space :refer $ space-x
          reel.comp.reel :refer $ comp-typed-reel
          form.config :refer $ dev?
          form.core :refer $ comp-form use-form
          form.schema :refer $ FormItem FormOption FormOptions
          reel.typed :refer $ bind-reel-states
          respo.schema :refer $ *dispatch-op
    'form.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry
          :code $ quote $ def dev?
            = |dev $
              get-env |mode
              , .unwrap-or |release
          :schema $ quote Bool
        'site $ %{} 'CodeEntry
          :code $ quote $ def site (form.types/SiteConfig :storage-key |workflow)
          :schema $ quote form.types/SiteConfig
      :ns $ %{} 'NsEntry $ :code
        quote $ ns form.config
    'form.core $ %{} 'FileEntry
      :defs $ {}
        '%form-plugin $ %{} 'CodeEntry
          :code $ quote $ defn %form-plugin (state rendered cursor) (FormPlugin :form state rendered cursor)
          :schema $ quote $ Fn (Map Tag T) respo.schema/Element (List respo.schema/CoordKey)
            -> $ FormPlugin T
            :generics T
        'FormPlugin $ %{} 'CodeEntry
          :code $ quote $ defenum FormPlugin (:generics T) (:impls hooks/RespoPlugin FormPluginTrait FormPluginOps)
            :form (Map Tag T) respo.schema/Element $ List respo.schema/CoordKey
            :bound
              hooks/StateSlot $ Map Tag T
              , respo.schema/Element
          :schema $ quote EnumDef
        'FormPlugin0 $ %{} 'CodeEntry
          :code $ quote $ def FormPlugin0 FormPlugin
          :schema $ quote EnumDef
        'FormPlugin:FormPluginOps $ %{} 'CodeEntry
          :code $ quote $ defimpl FormPlugin FormPluginOps (.values form-plugin-values) (.cursor form-plugin-cursor) (.get-field form-plugin-get-field) (.set-field! form-plugin-set-field!) (.reset! form-plugin-reset!)
          :schema $ quote Impl
        'FormPlugin:RespoPlugin $ %{} 'CodeEntry
          :code $ quote $ defimpl FormPlugin hooks/RespoPlugin (.ui form-plugin-ui)
          :schema $ quote Impl
        'FormPluginImpl $ %{} 'CodeEntry
          :code $ quote $ defimpl FormPlugin FormPluginTrait (.get form-plugin-get) (.render form-plugin-render) (.reset form-plugin-reset)
          :schema $ quote Impl
        'FormPluginOps $ %{} 'CodeEntry
          :code $ quote $ deftrait FormPluginOps
            .values $ Fn (form.core/FormPlugin T)
              -> $ Map Tag T
              :generics T
            .cursor $ Fn (form.core/FormPlugin T)
              -> $ List respo.schema/CoordKey
              :generics T
            .get-field $ Fn (form.core/FormPlugin T) Tag
              -> $ Option T
              :generics T
            .set-field! $ Fn (form.core/FormPlugin T) Tag T
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :generics T
              :features :io :state
            .reset! $ Fn (form.core/FormPlugin T)
              Fn *dispatch-op (-> Unit) (:features :io :state)
              Option $ Map Tag T
              -> Unit
              :generics T
              :features :io :state
          :schema $ quote Trait
        'FormPluginTrait $ %{} 'CodeEntry
          :code $ quote $ deftrait FormPluginTrait
            .get $ Fn (form.core/FormPlugin T)
              -> $ Map Tag T
              :generics T
            .render $ Fn (form.core/FormPlugin T) (-> respo.schema/Element) (:generics T)
            .reset $ Fn (form.core/FormPlugin T)
              Fn *dispatch-op (-> Unit) (:features :io :state)
              Option $ Map Tag T
              -> Unit
              :generics T
              :features :io :state
          :schema $ quote Trait
        'InputUpdateValue $ %{} 'CodeEntry
          :code $ quote $ defunion InputUpdateValue String Tag
          :schema $ quote UnionDef
        'MenuItem $ %{} 'CodeEntry
          :code $ quote $ defenum MenuItem (:item Tag String)
          :schema $ quote EnumDef
        'comp-form $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-form (states items form0 on-change options)
            let
                form-plugin $ use-form-with-initial (>> states :items) items form0
                on-cancel $
                  :on-cancel options
                  , .unwrap-or $ fn () &unit
              div ({}) (.ui form-plugin)
                div
                  {} $ :style ui/row-center
                  button $ {} (:style ui/button) (:inner-text |Cancel)
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      .reset! form-plugin d!
                      on-cancel
                  space-x 8
                  button $ {} (:style ui/button) (:inner-text |Submit)
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      on-change $ .values form-plugin
          :schema $ quote $ Fn StateInput (List FormItem) (Map Tag form.types/FormValue)
            Fn (Map Tag form.types/FormValue) (-> Unit)
            , FormOptions (-> Component) (:generics StateInput) (:features :io :js-ffi :state) (:open :decode)
        'css-close-icon $ %{} 'CodeEntry
          :code $ quote $ defstyle css-close-icon
            {}
              |$0 $ {} (:opacity 0.3) (:cursor :pointer)
              |$0:hover $ {} $ :opacity 1
          :schema $ quote String
        'form-plugin-cursor $ %{} 'CodeEntry
          :code $ quote $ defn form-plugin-cursor (self)
            match self
              (:form _state _rendered cursor) cursor
              (:bound slot _rendered) (.cursor slot)
          :schema $ quote $ Fn (FormPlugin T)
            -> $ List respo.schema/CoordKey
            :generics T
        'form-plugin-get $ %{} 'CodeEntry
          :code $ quote $ defn form-plugin-get (self) (form-plugin-values self)
          :schema $ quote $ Fn (FormPlugin T)
            -> $ Map Tag T
            :generics T
        'form-plugin-get-field $ %{} 'CodeEntry
          :code $ quote $ defn form-plugin-get-field (self field)
            get (form-plugin-values self) field
          :schema $ quote $ Fn (FormPlugin T) Tag
            -> $ Option T
            :generics T
        'form-plugin-render $ %{} 'CodeEntry
          :code $ quote $ defn form-plugin-render (self)
            match self
              (:form _state rendered _cursor) rendered
              (:bound _slot rendered) rendered
          :schema $ quote $ Fn (FormPlugin T) (-> respo.schema/Element) (:generics T)
        'form-plugin-reset $ %{} 'CodeEntry
          :code $ quote $ defn form-plugin-reset (self d! data) (form-plugin-reset! self d! data)
          :schema $ quote $ Fn (FormPlugin T)
            Fn *dispatch-op (-> Unit) (:features :io :state)
            Option $ Map Tag T
            -> Unit
            :generics T
            :features :io :state
        'form-plugin-reset! $ %{} 'CodeEntry
          :code $ quote $ defn form-plugin-reset! (self d! data)
            match self
              (:form _state _rendered cursor)
                hooks/dispatch-state! ({}) cursor
                  data .unwrap-or $ {}
                  , d!
              (:bound slot _rendered)
                match data
                  (:some next-data) (.set! slot next-data d!)
                  (:none) (.reset! slot d!)
          :schema $ quote $ Fn (FormPlugin T)
            Fn *dispatch-op (-> Unit) (:features :io :state)
            Option $ Map Tag T
            -> Unit
            :generics T
            :features :io :state
          :tests $ [] $ %{} 'TestEntry (:name |reset-empty-and-explicit-values)
            :code $ quote $ let
                *store $ ref $ form.types/Store :states
                  {} $ :profile $ {}
                    :data $ {} (:name |Alice) (:place |Beijing)
                make-states $ fn () $ hooks/bind-states-op (:states @*store)
                  fn (cursor data)
                    fn-type $ Fn (List respo.schema/CoordKey) respo.schema/StateValue $ -> form.types/Op
                    form.types/Op :states cursor $ decode-map-as data form.types/FormValue
                capture! $ fn (op)
                  fn-type $ Fn form.types/Op (-> Unit) (:features :state)
                  reset! *store $ form.updater/updater @*store op |t2 2
                  , &unit
                items $ [] $ FormItem :type :input :name :name :label |Name :required? None :placeholder None :options None :render None
                plugin0 $ use-form
                  >> (make-states) :profile
                  , items
              .reset! plugin0 capture!
              let
                  plugin1 $ use-form
                    >> (make-states) :profile
                    , items
                assert= 0 $ count $ .values plugin1
                .reset! plugin1 capture! $ Some $ {}
                  :name $ assert-type |Bob form.types/FormValue
              let
                  plugin2 $ use-form
                    >> (make-states) :profile
                    , items
                assert=
                  Some $ assert-type |Bob form.types/FormValue
                  .get-field plugin2 :name
                .reset plugin2 capture!
              let
                  plugin3 $ use-form
                    >> (make-states) :profile
                    , items
                assert= 0 $ count $ .values plugin3
            :tags $ #{} :unit
        'form-plugin-set-field! $ %{} 'CodeEntry
          :code $ quote $ defn form-plugin-set-field! (self field value d!)
            match self
              (:form state _rendered cursor)
                hooks/dispatch-state! ({}) cursor (assoc state field value) d!
              (:bound slot _rendered)
                .set! slot
                  assoc (.get slot) field value
                  , d!
          :schema $ quote $ Fn (FormPlugin T) Tag T
            Fn *dispatch-op (-> Unit) (:features :io :state)
            -> Unit
            :generics T
            :features :io :state
        'form-plugin-ui $ %{} 'CodeEntry
          :code $ quote $ defn form-plugin-ui (self)
            Component :name :form-plugin :effects ([]) :listeners ([]) :tree $ Some $ RenderNode :element (form-plugin-render self)
          :schema $ quote $ Fn (FormPlugin T) (-> Component) (:generics T) (:features :io :state)
        'form-plugin-values $ %{} 'CodeEntry
          :code $ quote $ defn form-plugin-values (self)
            match self
              (:form state _rendered _cursor) state
              (:bound slot _rendered) (.get slot)
          :schema $ quote $ Fn (FormPlugin T)
            -> $ Map Tag T
            :generics T
        'render-custom $ %{} 'CodeEntry
          :code $ quote $ defn render-custom (state item modify-form!)
            let
                value $ get state $ :name item
                render $
                  :render item
                  , .unwrap-or $ fn (value item modify-form! state)
                    fn-type $ Fn (Option form.types/FormValue) FormItem
                      Fn
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        Map Tag form.types/FormValue
                        -> Unit
                        :features :io :state
                      Map Tag form.types/FormValue
                      -> respo.schema/Element
                      :features :io :js-ffi :state
                    div ({}) (<> |Missing-custom-renderer)
              render value item modify-form! state
          :schema $ quote $ Fn (Map Tag form.types/FormValue) FormItem
            Fn
              Fn *dispatch-op (-> Unit) (:features :io :state)
              Map Tag form.types/FormValue
              -> Unit
              :features :io :state
            -> respo.schema/Element
            :features :io :js-ffi :state
        'render-input $ %{} 'CodeEntry
          :code $ quote $ defn render-input (value item modify-form!)
            let
                value-str $ match value
                  (:none) |
                  (:some v)
                    match v
                      (String s) s
                      (Number n) (str n)
                      (Bool b) (str b)
                      (Tag t) (to-string t)
                      _ |
              input $ {} (:style ui/input)
                :placeholder $ .unwrap-or (:placeholder item) |
                :value value-str
                :on-input $ fn (e d!)
                  fn-type $ Fn respo.schema/RespoEvent
                    Fn *dispatch-op (-> Unit) (:features :io :state)
                    -> Unit
                    :features :io :state
                  modify-form! d! $ {}
                    :name $ :name item
                    :value $ event-value e
          :schema $ quote $ Fn (Option form.types/FormValue) FormItem
            Fn
              Fn *dispatch-op (-> Unit) (:features :io :state)
              Map Tag InputUpdateValue
              -> Unit
              :features :io :state
            -> respo.schema/Element
            :features :io
        'render-label $ %{} 'CodeEntry
          :code $ quote $ defn render-label (item)
            div
              {} $ :style $ {} (:width 100)
              <> $ :label item
              if
                  :required? item
                  , .unwrap-or false
                Some $ <> |* $ {}
                , None
          :schema $ quote $ Fn FormItem (-> respo.schema/Element) (:features :io)
        'render-select-popup $ %{} 'CodeEntry
          :code $ quote $ defn render-select-popup (states _cursor selected item modify-form!)
            let
                options $ ->
                    :options item
                    , .unwrap-or $ []
                  map $ fn (option)
                    fn-type $ Fn FormOption $ -> alerts-schema/MenuItem
                    alerts-schema/MenuItem :item (:value option) (:title option)
                placeholder $
                  :placeholder item
                  , .unwrap-or "|To select..."
                empty-selection $ assert-type None form.types/FormValue
                select-plugin $ use-modal-menu (>> states :select)
                  -> (modal-menu-options) (.with-title |Select) (.with-items options)
                    .with-on-result $ fn (result d!)
                      fn-type $ Fn (JsNullish alerts-schema/MenuItem)
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :js-ffi :state
                      let
                          selection $ js-nullish->option result
                          next-val $ match selection
                            (:none) empty-selection
                            (:some chosen)
                              match chosen $
                                :item selected-value selected-label
                                assert-type
                                  {} (:value selected-value)
                                    :display $ respo-alerts.core/read-text-value selected-label
                                  , form.types/FormValue
                        modify-form! d! $ assert-type
                          {}
                            :name $ :name item
                            :value next-val
                          Map Tag form.types/FormValue
              div ({})
                div
                  {}
                    :style $ {} (:line-height |28px) (:padding "|0 8px")
                      :background-color $ hsl 0 0 94
                      :border-radius |3px
                      :cursor :pointer
                      :display :inline-block
                      :min-width 80
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      .show select-plugin d!
                      , &unit
                  if-let (selected-item selected)
                    div
                      {} $ :style ui/row
                      <> $ :display selected-item
                      space-x 8
                      span $ {} (:inner-text "|⨉") (:class-name css-close-icon)
                        :on-click $ fn (e d!)
                          fn-type $ Fn respo.schema/RespoEvent
                            Fn *dispatch-op (-> Unit) (:features :io :state)
                            -> Unit
                            :features :io :state
                          modify-form! d! $ {}
                            :name $ :name item
                            :value empty-selection
                    <> placeholder $ {}
                      :color $ hsl 0 0 80
                      :font-family ui/font-fancy
                      :font-style :italic
                .ui select-plugin
          :schema $ quote $ Fn StateInput (List respo.schema/CoordKey) (Option SelectedOption) FormItem
            Fn
              Fn *dispatch-op (-> Unit) (:features :io :state)
              Map Tag form.types/FormValue
              -> Unit
              :features :io :state
            -> respo.schema/Element
            :generics StateInput
            :features :io :js-ffi :state
            :open :decode
          :tests $ [] $ %{} 'TestEntry (:name |select-popup-placeholder-selected-and-open-menu)
            :code $ quote $ let
                base-states $ hooks/bind-states-op
                  {} $ :kind $ {}
                    :select $ {} $ :data
                      {} $ :show? true
                  fn (cursor data)
                    fn-type $ Fn (List respo.schema/CoordKey) respo.schema/StateValue $ -> form.types/Op
                    form.types/Op :states cursor $ decode-map-as data form.types/FormValue
                select-item $ FormItem :type :select-popup :name :kind :label |Kind :required? None :placeholder (Some "|Nothing selected") :render None :options $ Some
                  [] (FormOption :value :a :title |A) (FormOption :value :b :title |B)
                noop-modify! $ fn (_d! _pairs)
                  fn-type $ Fn
                    Fn *dispatch-op (-> Unit) (:features :io :state)
                    Map Tag form.types/FormValue
                    -> Unit
                    :features :io :state
                  , &unit
                closed-el $ render-select-popup
                  hooks/bind-states-op ({})
                    fn (cursor data)
                      fn-type $ Fn (List respo.schema/CoordKey) respo.schema/StateValue $ -> form.types/Op
                      form.types/Op :states cursor $ decode-map-as data form.types/FormValue
                  [] :empty
                  , None select-item noop-modify!
                selected-el $ render-select-popup (>> base-states :kind) ([] :kind)
                  Some $ SelectedOption :value :a :display |Option-A
                  , select-item noop-modify!
              assert= :div $ :name closed-el
              assert= 2 $ count $ :children closed-el
              assert= :div $ :name selected-el
              assert= 2 $ count $ :children selected-el
              let
                  modal-pair $ .unwrap $ get (:children selected-el) 1
                  modal-comp $ match
                    .unwrap $ :node modal-pair
                    (:component comp) comp
                    (:element _el) (raise |expected-modal-component)
                assert= true $ .some? $ :tree modal-comp
            :tags $ #{} :unit
        'use-form $ %{} 'CodeEntry
          :code $ quote $ defn use-form (states form-items)
            use-form-with-initial states form-items $ {}
          :schema $ quote $ Fn StateInput (List FormItem)
            -> $ FormPlugin form.types/FormValue
            :generics StateInput
            :features :io :js-ffi :state
            :open :decode
          :tests $ [] $ %{} 'TestEntry (:name |polymorphic-bind-states-op-set-field-and-ui)
            :code $ quote $ let
                *store $ ref $ form.types/Store :states
                  {} $ :profile $ {}
                    :data $ {} (:name |Alice) (:custom 2)
                make-states $ fn () $ hooks/bind-states-op (:states @*store)
                  fn (cursor data)
                    fn-type $ Fn (List respo.schema/CoordKey) respo.schema/StateValue $ -> form.types/Op
                    form.types/Op :states cursor $ decode-map-as data form.types/FormValue
                capture! $ fn (op)
                  fn-type $ Fn form.types/Op (-> Unit) (:features :state)
                  reset! *store $ form.updater/updater @*store op |t1 1
                  , &unit
                items $ []
                  FormItem :type :input :name :name :label |Name :required? (Some true) :placeholder None :options None :render None
                  FormItem :type :input :name :place :label |Place :required? None :placeholder None :options None :render None
                plugin0 $ use-form
                  >> (make-states) :profile
                  , items
              assert= ([] :profile) (.cursor plugin0)
              assert=
                Some $ assert-type |Alice form.types/FormValue
                .get-field plugin0 :name
              assert= None $ .get-field plugin0 :place
              assert= (.values plugin0) (form-plugin-get plugin0)
              assert= :form-plugin $ :name $ .ui plugin0
              .set-field! plugin0 :place |Shanghai capture!
              let
                  plugin1 $ use-form
                    >> (make-states) :profile
                    , items
                assert=
                  Some $ assert-type |Alice form.types/FormValue
                  .get-field plugin1 :name
                assert=
                  Some $ assert-type |Shanghai form.types/FormValue
                  .get-field plugin1 :place
            :tags $ #{} :unit
        'use-form-with-initial $ %{} 'CodeEntry
          :code $ quote $ defn use-form-with-initial (states form-items initial-form)
            let
                slot $ hooks/use-state states (Map Tag form.types/FormValue) initial-form
                cursor $ .cursor slot
                state $ .get slot
                modify-form! $ fn (d! pairs)
                  fn-type $ Fn
                    Fn *dispatch-op (-> Unit) (:features :io :state)
                    Map Tag form.types/FormValue
                    -> Unit
                    :features :io :state
                  let
                      new-form $ match (get pairs :name)
                        (:some raw-name)
                          match raw-name
                            (Tag k)
                              assoc state k $ .unwrap $ get pairs :value
                            _ $ raise |invalid-form-field-name
                        (:none) (raise |invalid-form-field-name)
                    .set! slot new-form d!
                rendered $ keyed-> ({})
                  map-indexed form-items $ fn (idx item)
                    fn-type $ Fn Number FormItem $ -> respo.schema/ChildPair
                    let
                        item-value $ get state $ :name item
                      keyed-element idx $ div
                        {} $ :style $ .merge ui/row
                          {} $ :padding |8px
                        render-label item
                        match (:type item)
                          :input $ render-input item-value item modify-form!
                          :select-popup $ let
                              selected $ match item-value
                                (:none) None
                                (:some raw)
                                  match raw
                                    (Option opt)
                                      match opt
                                        (:none) None
                                        (:some v)
                                          Some $ decode-map-as v SelectedOption
                                    _ $ Some $ decode-map-as raw SelectedOption
                            render-select-popup states cursor selected item modify-form!
                          :custom $ render-custom state item modify-form!
                          _ $ <> $ str |Unknown_type_ (:type item)
              FormPlugin :bound slot rendered
          :schema $ quote $ Fn StateInput (List FormItem) (Map Tag form.types/FormValue)
            -> $ FormPlugin form.types/FormValue
            :generics StateInput
            :features :io :js-ffi :state
            :open :decode
      :ns $ %{} 'NsEntry $ :code
        quote $ ns form.core $ :require
          respo.core :refer $ defcomp >> keyed-> keyed-element <> div button textarea span input event-value
          respo-ui.core :as ui
          respo-ui.core :refer $ hsl
          respo.comp.space :refer $ space-x
          respo-alerts.core :refer $ use-modal-menu modal-menu-options
          respo.css :refer $ defstyle
          form.schema :refer $ FormItem FormOption FormOptions FormStates SelectedOption
          respo.hooks :as hooks
          respo-alerts.schema :as alerts-schema
          respo.schema :refer $ *dispatch-op Component RenderNode
    'form.main $ %{} 'FileEntry
      :defs $ {}
        '*reel $ %{} 'CodeEntry
          :code $ quote $ defref *reel (typed/new-reel schema/store)
          :schema $ quote $ Ref (typed/State types/Op types/Store)
        'dispatch! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch! (op)
            when config/dev? $ js/console.log |Dispatch: op
            reset! *reel $ match op
              (reel.typed/Control action) (typed/apply-control updater @*reel action)
              (form.types/Op action)
                typed/record-op updater @*reel action (generate-id!)
                  :timestamp $ shared/date-now-snapshot
            render-app!
            , &unit
          :schema $ quote $ Fn types/DemoOp (-> Unit) (:features :io :js-ffi :state)
        'dispatch-from-view! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch-from-view! (raw)
            dispatch! $ types/decode-op raw
          :schema $ quote $ Fn types/Op (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! ()
            println |Running_mode: $ if config/dev? |dev |release
            if config/dev? $ calcit.js/load-console-formatter!
            render-app!
            listen-devtools-toggle! |k $ fn () $ on-control! (typed/Control :toggle)
            let
                restored? $ match
                  browser/storage-get $ :storage-key config/site
                  (:some raw)
                    match (try-parse-cirru-edn-as raw types/Store)
                      (:ok stored)
                        do
                          dispatch! $ types/Op :hydrate-storage stored
                          , true
                      (:err error)
                        do
                          show-hud! |error $ js-value:from |Ignored_invalid_saved_state
                          , false
                  (:none) true
              if restored?
                do
                  browser/set-before-unload! $ fn (event) (persist-storage!)
                  browser/set-interval! persist-storage! 60000
                , &unit
            println |App_started.
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry
          :code $ quote $ def mount-target respo-main/mount-target
          :schema $ quote $ JsNullish respo.dom/DomElement
        'on-control! $ %{} 'CodeEntry
          :code $ quote $ defn on-control! (control) (dispatch! control)
          :schema $ quote $ Fn typed/Control (-> Unit) (:features :io :js-ffi :state)
        'persist-storage! $ %{} 'CodeEntry
          :code $ quote $ defn persist-storage! ()
            browser/storage-set! (:storage-key config/site)
              format-cirru-edn $ :store @*reel
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-cache!)
                reset! *reel $ typed/refresh updater @*reel schema/store
                render-app!
                show-hud! |ok~ $ js-value:from |Ok
              show-hud! |error $ js-value:from build-errors
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry
          :code $ quote $ defn render-app! ()
            render-with! mount-target
              fn () $ comp-container @*reel on-control!
              , dispatch-from-view!
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'show-hud! $ %{} 'CodeEntry
          :code $ quote $ defn show-hud! (kind message)
            let
                f $ js-cast hud! $ Fn String JsValue (-> Unit)
              f kind message
          :schema $ quote $ Fn String JsValue (-> Unit) (:features :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns form.main $ :require
          respo.core :refer $ render-with! clear-cache!
          form.comp.container :refer $ comp-container
          form.updater :refer $ updater
          form.schema :as schema
          reel.util :refer $ listen-devtools-toggle!
          form.config :as config
          |./calcit.build-errors :default build-errors
          |bottom-tip :default hud!
          reel.typed :as typed
          js-ffi.browser :as browser
          js-ffi.shared :as shared
          form.types :as types
          respo.main :as respo-main
    'form.schema $ %{} 'FileEntry
      :defs $ {}
        'FormItem $ %{} 'CodeEntry
          :code $ quote $ defstruct FormItem (:type Tag) (:name Tag) (:label String)
            :required? $ Option Bool
            :placeholder $ Option String
            :options $ Option $ List form.schema/FormOption
            :render $ Option $ Fn (Option form.types/FormValue) form.schema/FormItem
              Fn
                Fn *dispatch-op (-> Unit) (:features :io :state)
                Map Tag form.types/FormValue
                -> Unit
                :features :io :state
              Map Tag form.types/FormValue
              -> respo.schema/Element
              :features :io :js-ffi :state
          :schema $ quote StructDef
        'FormOption $ %{} 'CodeEntry
          :code $ quote $ defstruct FormOption (:value Tag) (:title String)
          :schema $ quote StructDef
        'FormOptions $ %{} 'CodeEntry
          :code $ quote $ defstruct FormOptions
            :on-cancel $ Option $ Fn (-> Unit)
          :schema $ quote StructDef
        'FormStates $ %{} 'CodeEntry
          :code $ quote $ defstruct FormStates
            :cursor $ List respo.schema/CoordKey
            :data $ Option $ Map Tag form.types/FormValue
          :schema $ quote StructDef
        'SelectedOption $ %{} 'CodeEntry
          :code $ quote $ defstruct SelectedOption (:value Tag) (:display String)
          :schema $ quote StructDef
        'store $ %{} 'CodeEntry
          :code $ quote $ def store
            form.types/Store :states $ {} $ :cursor ([])
          :schema $ quote form.types/Store
      :ns $ %{} 'NsEntry $ :code
        quote $ ns form.schema $ :require
          respo.schema :refer $ *dispatch-op
    'form.types $ %{} 'FileEntry
      :defs $ {}
        'DemoOp $ %{} 'CodeEntry
          :code $ quote $ defunion DemoOp form.types/Op reel.typed/Control
          :schema $ quote UnionDef
        'FormValue $ %{} 'CodeEntry
          :code $ quote $ defunion FormValue Bool String Number Tag (Option FormValue) (List FormValue) (Map respo.schema/CoordKey FormValue)
          :schema $ quote UnionDef
        'Op $ %{} 'CodeEntry
          :code $ quote $ defenum Op
            :states (List respo.schema/CoordKey) form.types/FormValue
            :hydrate-storage form.types/Store
          :schema $ quote EnumDef
        'SiteConfig $ %{} 'CodeEntry
          :code $ quote $ defstruct SiteConfig (:storage-key String)
          :schema $ quote StructDef
        'Store $ %{} 'CodeEntry
          :code $ quote $ defstruct Store
            :states $ Map respo.schema/CoordKey form.types/FormValue
          :schema $ quote StructDef
        'decode-op $ %{} 'CodeEntry
          :code $ quote $ defn decode-op (op)
            if (enum? op)
              match op
                (:states cursor data)
                  if (list? cursor)
                    Op :states
                      decode-map-as cursor $ List respo.schema/CoordKey
                      decode-map-as data form.types/FormValue
                    raise |invalid-states-cursor
                (:hydrate-storage data)
                  match (decode-store data)
                    (:some store) (Op :hydrate-storage store)
                    (:none) (raise |invalid-stored-form)
                _ $ raise |unknown-form-action
              raise |expected-form-action
          :schema $ quote $ Fn Input (-> Op) (:generics Input) (:open :decode)
        'decode-store $ %{} 'CodeEntry
          :code $ quote $ defn decode-store (data)
            let
                maybe-states $ match (try-struct->map data)
                  (:some m) (get m :states)
                  (:none)
                    match
                      try-decode-map-as data $ Map Tag form.types/FormValue
                      (:ok m) (get m :states)
                      (:err _) None
              match maybe-states
                (:some states)
                  match
                    try-decode-map-as states $ Map respo.schema/CoordKey form.types/FormValue
                    (:ok m)
                      Some $ Store :states m
                    (:err _) None
                (:none) None
          :schema $ quote $ Fn Raw
            -> $ Option Store
            :generics Raw
            :open :decode
      :ns $ %{} 'NsEntry $ :code
        quote $ ns form.types
    'form.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry
          :code $ quote $ defn updater (store op op-id op-time)
            match op
              (:states cursor data)
                assoc store :states $ decode-map-as
                  update-state-tree (:states store) cursor data
                  Map respo.schema/CoordKey form.types/FormValue
              (:hydrate-storage data) data
          :schema $ quote $ Fn form.types/Store form.types/Op String Number (-> form.types/Store)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns form.updater $ :require
          respo.cursor :refer $ update-state-tree
