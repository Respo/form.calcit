
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |form
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'form.main/main!) (:mode :js) (:reload-fn 'form.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |respo.calcit/ |respo-ui.calcit/ |reel.calcit/ |alerts.calcit/
      :type-slots $ {} $ :dispatch-op 'form.types/Op
  :files $ {}
    'form.comp.container $ %{} 'FileEntry
      :defs $ {}
        'comp-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-container (reel on-control!)
            let
                store $ :store reel
                states $ :states store
              div
                {} $ :style $ .merge ui/global ui/row
                comp-form
                  decode-map-as (>> states :form-example) (Map Tag form.types/FormValue)
                  , form-items ({})
                    fn (form) (println |form form)
                    FormOptions :on-cancel $ Some $ fn () (println |cancel)
                if dev?
                  Some $ comp-typed-reel (>> states :reel) reel ({}) on-control!
                  , None
          :examples $ []
          :schema $ quote $ Fn (reel.typed/State form.types/Op form.types/Store)
            Fn reel.typed/Control (-> Unit) (:features :io :state)
            -> respo.schema/Component
            :features :io :js-ffi :state
        'counter-next $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn counter-next (value)
            match (counter-value value)
              (Number n) (inc n)
              _ $ raise |invalid-counter-value
          :examples $ []
          :schema $ quote $ Fn (Option form.types/FormValue) (-> Number) (:open :decode)
        'counter-value $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn counter-value (value)
            match value
              (:none) 0
              (:some v)
                match v
                  (Bool b) (if b v 0)
                  _ v
          :examples $ []
          :schema $ quote $ Fn (Option form.types/FormValue) (-> form.types/FormValue) (:open :decode)
        'form-items $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def form-items
            []
              FormItem :type :input :name :name :label |Name :required? (Some true) :placeholder (Some "|a name") :options None :render None
              FormItem :type :input :name :place :label |Place :required? None :placeholder (Some "|a place") :options None :render None
              FormItem :type :select-popup :name :kind :label |Kind :required? None :placeholder (Some "|Nothing selected") :render None :options $ Some $ [] (FormOption :value :a :title |A) (FormOption :value :b :title |B)
              FormItem :type :custom :name :custom :label |Counter :required? None :placeholder None :options None :render $ Some $ fn (value item modify-form! state)
                fn-type $ Fn (Option form.types/FormValue) FormItem
                  Fn
                    Fn form.types/Op $ -> Unit
                    Map Tag form.types/FormValue
                    -> Unit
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
                          Fn form.types/Op $ -> Unit
                          -> Unit
                        modify-form! d! $ {}
                          :name $ :name typed-item
                          :value $ counter-next value
                    <> $ match (counter-value value)
                      (Number n) (str n)
                      (String s) s
                      _ |0
          :examples $ []
          :schema $ quote $ List FormItem
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns form.comp.container
          :require (respo-ui.core :as ui)
            respo-ui.core :refer $ hsl
            respo.core :refer $ defcomp defeffect <> >> div button textarea span input
            respo.comp.space :refer $ =<
            reel.comp.reel :refer $ comp-typed-reel
            form.config :refer $ dev?
            form.core :refer $ comp-form
            form.schema :refer $ FormItem FormOption FormOptions
    'form.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def dev?
            = |dev $
              get-env |mode
              , .unwrap-or |release
          :examples $ []
          :schema $ quote Bool
        'site $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def site (form.types/SiteConfig :storage-key |workflow)
          :examples $ []
          :schema $ quote form.types/SiteConfig
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns form.config
    'form.core $ %{} 'FileEntry
      :defs $ {}
        '%form-plugin $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn %form-plugin (state rendered cursor) (FormPlugin :form state rendered cursor)
          :examples $ []
          :schema $ quote $ Fn (Map Tag T) respo.schema/Element (List respo.schema/CoordKey)
            -> $ FormPlugin T
            :generics T
        'FormPlugin $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum FormPlugin (:generics T) (:impls FormPluginTrait)
            :form (Map Tag T) respo.schema/Element $ List respo.schema/CoordKey
          :examples $ []
          :schema $ quote EnumDef
        'FormPlugin0 $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def FormPlugin0 FormPlugin
          :examples $ []
          :schema $ quote EnumDef
        'FormPluginImpl $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defimpl FormPlugin FormPluginTrait (.get form-plugin-get) (.render form-plugin-render) (.reset form-plugin-reset)
          :examples $ []
          :schema $ quote Impl
        'FormPluginTrait $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait FormPluginTrait
            .get $ Fn (form.core/FormPlugin T)
              -> $ Map Tag T
              :generics T
            .render $ Fn (form.core/FormPlugin T) (-> respo.schema/Element) (:generics T)
            .reset $ Fn (form.core/FormPlugin form.types/FormValue)
              Fn form.types/Op $ -> Unit
              Option $ Map Tag form.types/FormValue
              -> Unit
          :examples $ []
          :schema $ quote Trait
        'InputUpdateValue $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion InputUpdateValue String Tag
          :examples $ []
          :schema $ quote UnionDef
        'MenuItem $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum MenuItem (:item Tag String)
          :examples $ []
          :schema $ quote EnumDef
        'comp-form $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-form (states items form0 on-change options)
            let
                typed-states $ decode-map-as
                  if
                    and (contains? states :data)
                      non-nil? $
                        get states :data
                        , .unwrap
                    select-keys states $ [] :cursor :data
                    select-keys states $ [] :cursor
                  , form.schema/FormStates
                state $
                  :data typed-states
                  , .unwrap-or form0
                form-plugin $ use-form
                  decode-map-as (>> states :items) (Map Tag form.types/FormValue)
                  , items
                on-cancel $
                  :on-cancel options
                  , .unwrap-or $ fn () &unit
              div ({}) (form-plugin-render form-plugin)
                div
                  {} $ :style ui/row-center
                  button $ {} (:style ui/button) (:inner-text |Cancel)
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn form.types/Op $ -> Unit
                        -> Unit
                      form-plugin-reset form-plugin d!
                      on-cancel
                  space-x 8
                  button $ {} (:style ui/button) (:inner-text |Submit)
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn form.types/Op $ -> Unit
                        -> Unit
                      on-change $ form-plugin-get form-plugin
          :examples $ []
          :schema $ quote $ Fn (Map Tag State) (List FormItem) (Map Tag form.types/FormValue)
            Fn (Map Tag form.types/FormValue) (-> Unit)
            , FormOptions (-> respo.schema/Component) (:generics State) (:features :io :js-ffi :state) (:open :decode)
        'css-close-icon $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle css-close-icon
            {}
              |$0 $ {} (:opacity 0.3) (:cursor :pointer)
              |$0:hover $ {} $ :opacity 1
          :examples $ []
          :schema $ quote String
        'form-plugin-get $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn form-plugin-get (self)
            match self
              (:form state rendered cursor) state
              _ $ raise |Invalid-form-plugin
          :examples $ []
          :schema $ quote $ Fn (FormPlugin T)
            -> $ Map Tag T
            :generics T
        'form-plugin-render $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn form-plugin-render (self)
            match self
              (:form state rendered cursor) rendered
              _ $ raise |Invalid-form-plugin
          :examples $ []
          :schema $ quote $ Fn (FormPlugin T) (-> respo.schema/Element) (:generics T)
        'form-plugin-reset $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn form-plugin-reset (self d! data)
            match self
              (:form state rendered cursor)
                d! $ form.types/Op :states cursor $ data .unwrap-or ({})
              _ $ raise |Invalid-form-plugin
          :examples $ []
          :schema $ quote $ Fn (FormPlugin form.types/FormValue)
            Fn form.types/Op $ -> Unit
            Option $ Map Tag form.types/FormValue
            -> Unit
        'render-custom $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-custom (state item modify-form!)
            let
                value $ get state $ :name item
                render $
                  :render item
                  , .unwrap-or $ fn (value item modify-form! state)
                    fn-type $ Fn (Option form.types/FormValue) FormItem
                      Fn
                        Fn form.types/Op $ -> Unit
                        Map Tag form.types/FormValue
                        -> Unit
                      Map Tag form.types/FormValue
                      -> respo.schema/Element
                    div ({}) (<> |Missing-custom-renderer)
              render value item modify-form! state
          :examples $ []
          :schema $ quote $ Fn (Map Tag form.types/FormValue) FormItem
            Fn
              Fn form.types/Op $ -> Unit
              Map Tag form.types/FormValue
              -> Unit
            -> respo.schema/Element
        'render-input $ %{} 'CodeEntry (:doc |)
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
                    Fn form.types/Op $ -> Unit
                    -> Unit
                  modify-form! d! $ {}
                    :name $ :name item
                    :value $ event-value e
          :examples $ []
          :schema $ quote $ Fn (Option form.types/FormValue) FormItem
            Fn
              Fn form.types/Op $ -> Unit
              Map Tag InputUpdateValue
              -> Unit
            -> respo.schema/Element
        'render-label $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-label (item)
            div
              {} $ :style $ {} (:width 100)
              <> $ :label item
              if
                  :required? item
                  , .unwrap-or false
                Some $ <> |* $ {}
                , None
          :examples $ []
          :schema $ quote $ Fn FormItem (-> respo.schema/Element)
        'render-select-popup $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-select-popup (states cursor selected item modify-form!)
            let
                options $ ->
                    :options item
                    , .unwrap-or $ []
                  map $ fn (option)
                    fn-type $ Fn FormOption $ -> MenuItem
                    let
                        typed-option option
                      MenuItem :item (:value typed-option) (:title typed-option)
                placeholder $
                  :placeholder item
                  , .unwrap-or "|To select..."
                empty-selection $ assert-type None form.types/FormValue
                select-plugin $ respo-alerts.core/use-modal-menu-with (>> states :select)
                  {} (:title |Select) (:items options)
                    :on-result $ fn (result d!)
                      fn-type $ Fn (JsNullish respo-alerts.schema/MenuItem)
                        Fn form.types/Op $ -> Unit
                        -> Unit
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
                  fn (c s)
                    fn-type $ Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue) (-> form.types/Op)
                    form.types/Op :states c s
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
                        Fn form.types/Op $ -> Unit
                        -> Unit
                        :features :io :state
                      .show select-plugin d!
                      , &unit
                  if-let (raw-selected selected)
                    let
                        selected-item raw-selected
                      div
                        {} $ :style ui/row
                        <> $ :display selected-item
                        space-x 8
                        span $ {} (:inner-text "|⨉") (:class-name css-close-icon)
                          :on-click $ fn (e d!)
                            fn-type $ Fn respo.schema/RespoEvent
                              Fn form.types/Op $ -> Unit
                              -> Unit
                            modify-form! d! $ {}
                              :name $ :name item
                              :value empty-selection
                    <> placeholder $ {}
                      :color $ hsl 0 0 80
                      :font-family ui/font-fancy
                      :font-style :italic
                .render select-plugin
          :examples $ []
          :schema $ quote $ Fn (Map Tag V) (List respo.schema/CoordKey) (Option SelectedOption) FormItem
            Fn
              Fn form.types/Op $ -> Unit
              Map Tag form.types/FormValue
              -> Unit
            -> respo.schema/Element
            :generics V
            :features :io :js-ffi :state
            :open :decode
        'use-form $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn use-form (states form-items)
            let
                typed-states $ decode-map-as
                  if
                    and (contains? states :data)
                      non-nil? $
                        get states :data
                        , .unwrap
                    select-keys states $ [] :cursor :data
                    select-keys states $ [] :cursor
                  , form.schema/FormStates
                cursor $ :cursor typed-states
                state $
                  :data typed-states
                  , .unwrap-or $ {}
                modify-form! $ fn (d! pairs)
                  fn-type $ Fn
                    Fn form.types/Op $ -> Unit
                    Map Tag form.types/FormValue
                    -> Unit
                  let
                      new-form $ let
                          name $
                            get pairs :name
                            , .unwrap
                        match name
                          (Tag k)
                            assoc state k $ .unwrap $ get pairs :value
                          _ $ raise |invalid-form-field-name
                    d! $ form.types/Op :states cursor new-form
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
                                          Some $ decode-map-as v form.schema/SelectedOption
                                    _ $ Some $ decode-map-as raw form.schema/SelectedOption
                            render-select-popup states cursor selected item modify-form!
                          :custom $ render-custom state item modify-form!
                          _ $ <> $ str |Unknown_type_ (:type item)
              %form-plugin state rendered cursor
          :examples $ []
          :schema $ quote $ Fn (Map Tag V) (List FormItem)
            -> $ FormPlugin form.types/FormValue
            :generics V
            :features :io :js-ffi :state
            :open :decode
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns form.core
          :require
            respo.core :refer $ defcomp >> keyed-> keyed-element <> div button textarea span input event-value
            respo-ui.core :as ui
            respo-ui.core :refer $ hsl
            respo.comp.space :refer $ space-x
            respo-alerts.core :refer $ use-modal-menu
            respo.css :refer $ defstyle
            form.schema :refer $ FormItem FormOption FormOptions FormStates SelectedOption
    'form.main $ %{} 'FileEntry
      :defs $ {}
        '*reel $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *reel (typed/new-reel schema/store)
          :examples $ []
          :schema $ quote $ Ref (typed/State types/Op types/Store)
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op)
            when config/dev? $ js/console.log |Dispatch: op
            reset! *reel $ match op
              (reel.typed/Control action) (typed/apply-control updater @*reel action)
              (form.types/Op action)
                typed/record-op updater @*reel action (generate-id!)
                  :timestamp $ shared/date-now-snapshot
            render-app!
            , &unit
          :examples $ []
          :schema $ quote $ Fn types/DemoOp (-> Unit) (:features :io :js-ffi :state)
        'dispatch-from-view! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch-from-view! (raw)
            dispatch! $ types/decode-op raw
          :examples $ []
          :schema $ quote $ Fn types/Op (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry (:doc |)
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
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def mount-target respo-main/mount-target
          :examples $ []
          :schema $ quote $ JsNullish respo.dom/DomElement
        'on-control! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn on-control! (control) (dispatch! control)
          :examples $ []
          :schema $ quote $ Fn typed/Control (-> Unit) (:features :io :js-ffi :state)
        'persist-storage! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn persist-storage! ()
            browser/storage-set! (:storage-key config/site)
              format-cirru-edn $ :store @*reel
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-cache!)
                reset! *reel $ typed/refresh updater @*reel schema/store
                render-app!
                show-hud! |ok~ $ js-value:from |Ok
              show-hud! |error $ js-value:from build-errors
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! ()
            render-with! mount-target
              fn () $ comp-container @*reel on-control!
              , dispatch-from-view!
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'show-hud! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn show-hud! (kind message)
            let
                f $ js-cast hud! $ Fn String JsValue (-> Unit)
              f kind message
          :examples $ []
          :schema $ quote $ Fn String JsValue (-> Unit) (:features :js-ffi)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns form.main
          :require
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
        'FormItem $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct FormItem (:type Tag) (:name Tag) (:label String)
            :required? $ Option Bool
            :placeholder $ Option String
            :options $ Option $ List form.schema/FormOption
            :render $ Option $ Fn (Option form.types/FormValue) form.schema/FormItem
              Fn
                Fn form.types/Op $ -> Unit
                Map Tag form.types/FormValue
                -> Unit
              Map Tag form.types/FormValue
              -> respo.schema/Element
          :examples $ []
          :schema $ quote StructDef
        'FormOption $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct FormOption (:value Tag) (:title String)
          :examples $ []
          :schema $ quote StructDef
        'FormOptions $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct FormOptions
            :on-cancel $ Option $ Fn (-> Unit)
          :examples $ []
          :schema $ quote StructDef
        'FormStates $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct FormStates
            :cursor $ List respo.schema/CoordKey
            :data $ Option $ Map Tag form.types/FormValue
          :examples $ []
          :schema $ quote StructDef
        'SelectedOption $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct SelectedOption (:value Tag) (:display String)
          :examples $ []
          :schema $ quote StructDef
        'store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def store
            form.types/Store :states $ {} $ :cursor ([])
          :examples $ []
          :schema $ quote form.types/Store
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns form.schema
    'form.types $ %{} 'FileEntry
      :defs $ {}
        'DemoOp $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion DemoOp form.types/Op reel.typed/Control
          :examples $ []
          :schema $ quote UnionDef
        'FormValue $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion FormValue Bool String Number Tag (Option FormValue) (List FormValue) (Map respo.schema/CoordKey FormValue)
          :examples $ []
          :schema $ quote UnionDef
        'Op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Op
            :states (List respo.schema/CoordKey) form.types/FormValue
            :hydrate-storage form.types/Store
          :examples $ []
          :schema $ quote EnumDef
        'SiteConfig $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct SiteConfig (:storage-key String)
          :examples $ []
          :schema $ quote StructDef
        'Store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Store
            :states $ Map respo.schema/CoordKey form.types/FormValue
          :examples $ []
          :schema $ quote StructDef
        'decode-op $ %{} 'CodeEntry (:doc |)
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
          :examples $ []
          :schema $ quote $ Fn Input (-> Op) (:generics Input) (:open :decode)
        'decode-store $ %{} 'CodeEntry (:doc |)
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
          :examples $ []
          :schema $ quote $ Fn Raw
            -> $ Option Store
            :generics Raw
            :open :decode
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns form.types
    'form.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (store op op-id op-time)
            match op
              (:states cursor data)
                assoc store :states $ decode-map-as
                  update-state-tree (:states store) cursor data
                  Map respo.schema/CoordKey form.types/FormValue
              (:hydrate-storage data) data
          :examples $ []
          :schema $ quote $ Fn form.types/Store form.types/Op String Number (-> form.types/Store)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns form.updater
          :require $ respo.cursor :refer $ update-state-tree
