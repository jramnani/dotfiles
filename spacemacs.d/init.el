;; -*- mode: emacs-lisp; lexical-binding: t -*-
;; This file is loaded by Spacemacs at startup.
;; It must be stored in your home directory.

(defun dotspacemacs/layers ()
  "Layer configuration:
This function should only modify configuration layer settings."
  (setq-default
   ;; Base distribution to use. This is a layer contained in the directory
   ;; `+distribution'. For now available distributions are `spacemacs-base'
   ;; or `spacemacs'. (default 'spacemacs)
   dotspacemacs-distribution 'spacemacs

   ;; Lazy installation of layers (i.e. layers are installed only when a file
   ;; with a supported type is opened). Possible values are `all', `unused'
   ;; and `nil'. `unused' will lazy install only unused layers (i.e. layers
   ;; not listed in variable `dotspacemacs-configuration-layers'), `all' will
   ;; lazy install any layer that support lazy installation even the layers
   ;; listed in `dotspacemacs-configuration-layers'. `nil' disable the lazy
   ;; installation feature and you have to explicitly list a layer in the
   ;; variable `dotspacemacs-configuration-layers' to install it.
   ;; (default 'unused)
   dotspacemacs-enable-lazy-installation 'unused

   ;; If non-nil then Spacemacs will ask for confirmation before installing
   ;; a layer lazily. (default t)
   dotspacemacs-ask-for-lazy-installation t

   ;; List of additional paths where to look for configuration layers.
   ;; Paths must have a trailing slash (i.e. `~/.mycontribs/')
   dotspacemacs-configuration-layer-path '()

   ;; List of configuration layers to load.
   dotspacemacs-configuration-layers
   '(typescript
     ;; ----------------------------------------------------------------
     ;; Example of useful layers you may want to use right away.
     ;; Uncomment some layer names and press `SPC f e R' (Vim style) or
     ;; `M-m f e R' (Emacs style) to install them.
     ;; ----------------------------------------------------------------
     ansible
     (auto-completion :variables
                      ;; auto-completion introduces an annoying delay when
                      ;; writing shell scripts. Disable automatic suggestions.
                      ;; Use the TAB key to explicitly opt-in to them.
                      ;; Otherwise check this documentation for how to disable
                      ;; auto-complete for just the sh-mode layer.
                      ;; https://develop.spacemacs.org/doc/DOCUMENTATION.html#disabling-layer-services-in-other-layers
                      auto-completion-idle-delay nil
                      auto-completion-minimum-prefix-length 3
                      company-emoji-insert-unicode nil)
     ;; better-defaults
     clojure
     csv
     emacs-lisp
     emoji
     (elixir :variables
             elixir-backend 'lsp)
     elm
     git
     helm
     html
     (javascript :variables
                 ;; Requires the npm package, typescript-language-server, to be
                 ;; installed on the host.
                 javascript-backend 'lsp
                 ;; Requires the npm package, import-js, to be installed on the
                 ;; host.
                 javascript-import-tool 'import-js
                 ;; Requires the npm package, prettier or web-beautify, to be
                 ;; installed on the host.
                 javascript-fmt-tool 'web-beautify
                 ;; Configure indent level for all JS and JSON files.
                 js-indent-level 2)
     kotlin
     lsp
     lua
     markdown
     multiple-cursors
     neotree
     org
     php
     python
     (ruby :variables
           ruby-backend 'lsp
           lsp-solargraph-use-bundler t)
     ruby-on-rails
     rust
     (shell :variables
            shell-default-shell 'vterm
            shell-default-height 30
            shell-default-position 'bottom)
     ;; LSP mode is not working for me.
     ;; The only language server available at the moment
     ;; is in JavaScript, and I don't have time right now
     ;; to mess about with configuring NVM + an NPM global
     ;; install + configuring this layer to find the correct
     ;; NPM shell script to invoke the LSP backend.
     ;; Set it to nil for now and try to get it working later.
     (shell-scripts :variables
                    shell-scripts-backend nil)
     sql
     ;; spell-checking
     syntax-checking
     systemd
     (xclipboard :variables
                 ;; Disable history for now. I'll need to dig into later and
                 ;; learn how to set it up for all the platforms I use.
                 xclipboard-enable-cliphist nil)
     yaml
     ;; version-control
     vimscript
     windows-scripts
     )


   ;; List of additional packages that will be installed without being wrapped
   ;; in a layer (generally the packages are installed only and should still be
   ;; loaded using load/require/use-package in the user-config section below in
   ;; this file). If you need some configuration for these packages, then
   ;; consider creating a layer. You can also put the configuration in
   ;; `dotspacemacs/user-config'. To use a local version of a package, use the
   ;; `:location' property: '(your-package :location "~/path/to/your-package/")
   ;; Also include the dependencies as they will not be resolved automatically.
   dotspacemacs-additional-packages '(dokuwiki-mode)

   ;; A list of packages that cannot be updated.
   dotspacemacs-frozen-packages '()

   ;; A list of packages that will not be installed and loaded.
   dotspacemacs-excluded-packages '()

   ;; Defines the behaviour of Spacemacs when installing packages.
   ;; Possible values are `used-only', `used-but-keep-unused' and `all'.
   ;; `used-only' installs only explicitly used packages and deletes any unused
   ;; packages as well as their unused dependencies. `used-but-keep-unused'
   ;; installs only the used packages but won't delete unused ones. `all'
   ;; installs *all* packages supported by Spacemacs and never uninstalls them.
   ;; (default is `used-only')
   dotspacemacs-install-packages 'used-only))

(defun dotspacemacs/init ()
  "Initialization:
This function is called at the very beginning of Spacemacs startup,
before layer configuration.
It should only modify the values of Spacemacs settings."
  ;; This setq-default sexp is an exhaustive list of all the supported
  ;; spacemacs settings.
  (setq-default
   ;; If non-nil then enable support for the portable dumper. You'll need
   ;; to compile Emacs 27 from source following the instructions in file
   ;; EXPERIMENTAL.org at to root of the git repository.
   ;; (default nil)
   dotspacemacs-enable-emacs-pdumper nil

   ;; Name of executable file pointing to emacs 27+. This executable must be
   ;; in your PATH.
   ;; (default "emacs")
   dotspacemacs-emacs-pdumper-executable-file "emacs"

   ;; Name of the Spacemacs dump file. This is the file will be created by the
   ;; portable dumper in the cache directory under dumps sub-directory.
   ;; To load it when starting Emacs add the parameter `--dump-file'
   ;; when invoking Emacs 27.1 executable on the command line, for instance:
   ;;   ./emacs --dump-file=$HOME/.emacs.d/.cache/dumps/spacemacs-27.1.pdmp
   ;; (default (format "spacemacs-%s.pdmp" emacs-version))
   dotspacemacs-emacs-dumper-dump-file (format "spacemacs-%s.pdmp" emacs-version)

   ;; If non-nil ELPA repositories are contacted via HTTPS whenever it's
   ;; possible. Set it to nil if you have no way to use HTTPS in your
   ;; environment, otherwise it is strongly recommended to let it set to t.
   ;; This variable has no effect if Emacs is launched with the parameter
   ;; `--insecure' which forces the value of this variable to nil.
   ;; (default t)
   dotspacemacs-elpa-https t

   ;; Maximum allowed time in seconds to contact an ELPA repository.
   ;; (default 5)
   dotspacemacs-elpa-timeout 5

   ;; Set `gc-cons-threshold' and `gc-cons-percentage' when startup finishes.
   ;; This is an advanced option and should not be changed unless you suspect
   ;; performance issues due to garbage collection operations.
   ;; (default '(100000000 0.1))
   dotspacemacs-gc-cons '(100000000 0.1)

   ;; Set `read-process-output-max' when startup finishes.
   ;; This defines how much data is read from a foreign process.
   ;; Setting this >= 1 MB should increase performance for lsp servers
   ;; in emacs 27.
   ;; (default (* 1024 1024))
   dotspacemacs-read-process-output-max (* 1024 1024)

   ;; If non-nil then Spacelpa repository is the primary source to install
   ;; a locked version of packages. If nil then Spacemacs will install the
   ;; latest version of packages from MELPA. Spacelpa is currently in
   ;; experimental state please use only for testing purposes.
   ;; (default nil)
   dotspacemacs-use-spacelpa nil

   ;; If non-nil then verify the signature for downloaded Spacelpa archives.
   ;; (default t)
   dotspacemacs-verify-spacelpa-archives t

   ;; If non-nil then spacemacs will check for updates at startup
   ;; when the current branch is not `develop'. Note that checking for
   ;; new versions works via git commands, thus it calls GitHub services
   ;; whenever you start Emacs. (default nil)
   dotspacemacs-check-for-update nil

   ;; If non-nil, a form that evaluates to a package directory. For example, to
   ;; use different package directories for different Emacs versions, set this
   ;; to `emacs-version'. (default 'emacs-version)
   dotspacemacs-elpa-subdirectory 'emacs-version

   ;; One of `vim', `emacs' or `hybrid'.
   ;; `hybrid' is like `vim' except that `insert state' is replaced by the
   ;; `hybrid state' with `emacs' key bindings. The value can also be a list
   ;; with `:variables' keyword (similar to layers). Check the editing styles
   ;; section of the documentation for details on available variables.
   ;; (default 'vim)
   dotspacemacs-editing-style 'vim

   ;; If non-nil show the version string in the Spacemacs buffer. It will
   ;; appear as (spacemacs version)@(emacs version)
   ;; (default t)
   dotspacemacs-startup-buffer-show-version t

   ;; Specify the startup banner. Default value is `official', it displays
   ;; the official spacemacs logo. An integer value is the index of text
   ;; banner, `random' chooses a random text banner in `core/banners'
   ;; directory. A string value must be a path to an image format supported
   ;; by your Emacs build.
   ;; If the value is nil then no banner is displayed. (default 'official)
   dotspacemacs-startup-banner 'official

   ;; List of items to show in startup buffer or an association list of
   ;; the form `(list-type . list-size)`. If nil then it is disabled.
   ;; Possible values for list-type are:
   ;; `recents' `bookmarks' `projects' `agenda' `todos'.
   ;; List sizes may be nil, in which case
   ;; `spacemacs-buffer-startup-lists-length' takes effect.
   dotspacemacs-startup-lists '((recents . 5)
                                (projects . 7))

   ;; True if the home buffer should respond to resize events. (default t)
   dotspacemacs-startup-buffer-responsive t

   ;; Default major mode for a new empty buffer. Possible values are mode
   ;; names such as `text-mode'; and `nil' to use Fundamental mode.
   ;; (default `text-mode')
   dotspacemacs-new-empty-buffer-major-mode 'text-mode

   ;; Default major mode of the scratch buffer (default `text-mode')
   dotspacemacs-scratch-mode 'text-mode

   ;; Initial message in the scratch buffer, such as "Welcome to Spacemacs!"
   ;; (default nil)
   dotspacemacs-initial-scratch-message nil

   ;; List of themes, the first of the list is loaded when spacemacs starts.
   ;; Press `SPC T n' to cycle to the next theme in the list (works great
   ;; with 2 themes variants, one dark and one light)
   dotspacemacs-themes '(spacemacs-dark
                         spacemacs-light)

   ;; Set the theme for the Spaceline. Supported themes are `spacemacs',
   ;; `all-the-icons', `custom', `doom', `vim-powerline' and `vanilla'. The
   ;; first three are spaceline themes. `doom' is the doom-emacs mode-line.
   ;; `vanilla' is default Emacs mode-line. `custom' is a user defined themes,
   ;; refer to the DOCUMENTATION.org for more info on how to create your own
   ;; spaceline theme. Value can be a symbol or list with additional properties.
   ;; (default '(spacemacs :separator wave :separator-scale 1.5))
   dotspacemacs-mode-line-theme '(spacemacs :separator wave :separator-scale 1.5)

   ;; If non-nil the cursor color matches the state color in GUI Emacs.
   ;; (default t)
   dotspacemacs-colorize-cursor-according-to-state t

   ;; Default font or prioritized list of fonts.
   dotspacemacs-default-font '("Source Code Pro"
                               :size 14.0
                               :weight normal
                               :width normal)

   ;; The leader key (default "SPC")
   dotspacemacs-leader-key "SPC"

   ;; The key used for Emacs commands `M-x' (after pressing on the leader key).
   ;; (default "SPC")
   dotspacemacs-emacs-command-key "SPC"

   ;; The key used for Vim Ex commands (default ":")
   dotspacemacs-ex-command-key ":"

   ;; The leader key accessible in `emacs state' and `insert state'
   ;; (default "M-m")
   dotspacemacs-emacs-leader-key "M-m"

   ;; Major mode leader key is a shortcut key which is the equivalent of
   ;; pressing `<leader> m`. Set it to `nil` to disable it. (default ",")
   dotspacemacs-major-mode-leader-key ","

   ;; Major mode leader key accessible in `emacs state' and `insert state'.
   ;; (default "C-M-m" for terminal mode, "<M-return>" for GUI mode).
   ;; Thus M-RET should work as leader key in both GUI and terminal modes.
   ;; C-M-m also should work in terminal mode, but not in GUI mode.
   dotspacemacs-major-mode-emacs-leader-key (if window-system "<M-return>" "C-M-m")

   ;; These variables control whether separate commands are bound in the GUI to
   ;; the key pairs `C-i', `TAB' and `C-m', `RET'.
   ;; Setting it to a non-nil value, allows for separate commands under `C-i'
   ;; and TAB or `C-m' and `RET'.
   ;; In the terminal, these pairs are generally indistinguishable, so this only
   ;; works in the GUI. (default nil)
   dotspacemacs-distinguish-gui-tab nil

   ;; Name of the default layout (default "Default")
   dotspacemacs-default-layout-name "Default"

   ;; If non-nil the default layout name is displayed in the mode-line.
   ;; (default nil)
   dotspacemacs-display-default-layout nil

   ;; If non-nil then the last auto saved layouts are resumed automatically upon
   ;; start. (default nil)
   dotspacemacs-auto-resume-layouts nil

   ;; If non-nil, auto-generate layout name when creating new layouts. Only has
   ;; effect when using the "jump to layout by number" commands. (default nil)
   dotspacemacs-auto-generate-layout-names nil

   ;; Size (in MB) above which spacemacs will prompt to open the large file
   ;; literally to avoid performance issues. Opening a file literally means that
   ;; no major mode or minor modes are active. (default is 1)
   dotspacemacs-large-file-size 1

   ;; Location where to auto-save files. Possible values are `original' to
   ;; auto-save the file in-place, `cache' to auto-save the file to another
   ;; file stored in the cache directory and `nil' to disable auto-saving.
   ;; (default 'cache)
   dotspacemacs-auto-save-file-location 'cache

   ;; Maximum number of rollback slots to keep in the cache. (default 5)
   dotspacemacs-max-rollback-slots 5

   ;; If non-nil, the paste transient-state is enabled. While enabled, after you
   ;; paste something, pressing `C-j' and `C-k' several times cycles through the
   ;; elements in the `kill-ring'. (default nil)
   dotspacemacs-enable-paste-transient-state nil

   ;; Which-key delay in seconds. The which-key buffer is the popup listing
   ;; the commands bound to the current keystroke sequence. (default 0.4)
   dotspacemacs-which-key-delay 0.4

   ;; Which-key frame position. Possible values are `right', `bottom' and
   ;; `right-then-bottom'. right-then-bottom tries to display the frame to the
   ;; right; if there is insufficient space it displays it at the bottom.
   ;; (default 'bottom)
   dotspacemacs-which-key-position 'bottom

   ;; Control where `switch-to-buffer' displays the buffer. If nil,
   ;; `switch-to-buffer' displays the buffer in the current window even if
   ;; another same-purpose window is available. If non-nil, `switch-to-buffer'
   ;; displays the buffer in a same-purpose window even if the buffer can be
   ;; displayed in the current window. (default nil)
   dotspacemacs-switch-to-buffer-prefers-purpose nil

   ;; If non-nil a progress bar is displayed when spacemacs is loading. This
   ;; may increase the boot time on some systems and emacs builds, set it to
   ;; nil to boost the loading time. (default t)
   dotspacemacs-loading-progress-bar t

   ;; If non-nil the frame is fullscreen when Emacs starts up. (default nil)
   ;; (Emacs 24.4+ only)
   dotspacemacs-fullscreen-at-startup nil

   ;; If non-nil `spacemacs/toggle-fullscreen' will not use native fullscreen.
   ;; Use to disable fullscreen animations in OSX. (default nil)
   dotspacemacs-fullscreen-use-non-native nil

   ;; If non-nil the frame is maximized when Emacs starts up.
   ;; Takes effect only if `dotspacemacs-fullscreen-at-startup' is nil.
   ;; (default nil) (Emacs 24.4+ only)
   dotspacemacs-maximized-at-startup nil

   ;; If non-nil the frame is undecorated when Emacs starts up. Combine this
   ;; variable with `dotspacemacs-maximized-at-startup' in OSX to obtain
   ;; borderless fullscreen. (default nil)
   dotspacemacs-undecorated-at-startup nil

   ;; A value from the range (0..100), in increasing opacity, which describes
   ;; the transparency level of a frame when it's active or selected.
   ;; Transparency can be toggled through `toggle-transparency'. (default 90)
   dotspacemacs-active-transparency 90

   ;; A value from the range (0..100), in increasing opacity, which describes
   ;; the transparency level of a frame when it's inactive or deselected.
   ;; Transparency can be toggled through `toggle-transparency'. (default 90)
   dotspacemacs-inactive-transparency 90

   ;; If non-nil show the titles of transient states. (default t)
   dotspacemacs-show-transient-state-title t

   ;; If non-nil show the color guide hint for transient state keys. (default t)
   dotspacemacs-show-transient-state-color-guide t

   ;; If non-nil unicode symbols are displayed in the mode line.
   ;; If you use Emacs as a daemon and wants unicode characters only in GUI set
   ;; the value to quoted `display-graphic-p'. (default t)
   dotspacemacs-mode-line-unicode-symbols t

   ;; If non-nil smooth scrolling (native-scrolling) is enabled. Smooth
   ;; scrolling overrides the default behavior of Emacs which recenters point
   ;; when it reaches the top or bottom of the screen. (default t)
   dotspacemacs-smooth-scrolling t

   ;; Control line numbers activation.
   ;; If set to `t', `relative' or `visual' then line numbers are enabled in all
   ;; `prog-mode' and `text-mode' derivatives. If set to `relative', line
   ;; numbers are relative. If set to `visual', line numbers are also relative,
   ;; but lines are only visual lines are counted. For example, folded lines
   ;; will not be counted and wrapped lines are counted as multiple lines.
   ;; This variable can also be set to a property list for finer control:
   ;; '(:relative nil
   ;;   :visual nil
   ;;   :disabled-for-modes dired-mode
   ;;                       doc-view-mode
   ;;                       markdown-mode
   ;;                       org-mode
   ;;                       pdf-view-mode
   ;;                       text-mode
   ;;   :size-limit-kb 1000)
   ;; When used in a plist, `visual' takes precedence over `relative'.
   ;; (default nil)
   dotspacemacs-line-numbers t

   ;; Code folding method. Possible values are `evil', `origami' and `vimish'.
   ;; (default 'evil)
   dotspacemacs-folding-method 'evil

   ;; If non-nil `smartparens-strict-mode' will be enabled in programming modes.
   ;; (default nil)
   dotspacemacs-smartparens-strict-mode nil

   ;; If non-nil pressing the closing parenthesis `)' key in insert mode passes
   ;; over any automatically added closing parenthesis, bracket, quote, etc...
   ;; This can be temporary disabled by pressing `C-q' before `)'. (default nil)
   dotspacemacs-smart-closing-parenthesis nil

   ;; Select a scope to highlight delimiters. Possible values are `any',
   ;; `current', `all' or `nil'. Default is `all' (highlight any scope and
   ;; emphasis the current one). (default 'all)
   dotspacemacs-highlight-delimiters 'all

   ;; If non-nil, start an Emacs server if one is not already running.
   ;; (default nil)
   dotspacemacs-enable-server t

   ;; Set the emacs server socket location.
   ;; If nil, uses whatever the Emacs default is, otherwise a directory path
   ;; like \"~/.emacs.d/server\". It has no effect if
   ;; `dotspacemacs-enable-server' is nil.
   ;; (default nil)
   dotspacemacs-server-socket-dir nil

   ;; If non-nil, advise quit functions to keep server open when quitting.
   ;; (default nil)
   dotspacemacs-persistent-server nil

   ;; List of search tool executable names. Spacemacs uses the first installed
   ;; tool of the list. Supported tools are `rg', `ag', `pt', `ack' and `grep'.
   ;; (default '("rg" "ag" "pt" "ack" "grep"))
   dotspacemacs-search-tools '("rg" "ag" "pt" "ack" "grep")

   ;; Format specification for setting the frame title.
   ;; %a - the `abbreviated-file-name', or `buffer-name'
   ;; %t - `projectile-project-name'
   ;; %I - `invocation-name'
   ;; %S - `system-name'
   ;; %U - contents of $USER
   ;; %b - buffer name
   ;; %f - visited file name
   ;; %F - frame name
   ;; %s - process status
   ;; %p - percent of buffer above top of window, or Top, Bot or All
   ;; %P - percent of buffer above bottom of window, perhaps plus Top, or Bot or All
   ;; %m - mode name
   ;; %n - Narrow if appropriate
   ;; %z - mnemonics of buffer, terminal, and keyboard coding systems
   ;; %Z - like %z, but including the end-of-line format
   ;; (default "%I@%S")
   dotspacemacs-frame-title-format "%I@%S"

   ;; Format specification for setting the icon title format
   ;; (default nil - same as frame-title-format)
   dotspacemacs-icon-title-format nil

   ;; Delete whitespace while saving buffer. Possible values are `all'
   ;; to aggressively delete empty line and long sequences of whitespace,
   ;; `trailing' to delete only the whitespace at end of lines, `changed' to
   ;; delete only whitespace for changed lines or `nil' to disable cleanup.
   ;; (default nil)
   dotspacemacs-whitespace-cleanup 'changed

   ;; If non nil activate `clean-aindent-mode' which tries to correct
   ;; virtual indentation of simple modes. This can interfer with mode specific
   ;; indent handling like has been reported for `go-mode'.
   ;; If it does deactivate it here.
   ;; (default t)
   dotspacemacs-use-clean-aindent-mode t

   ;; If non-nil shift your number row to match the entered keyboard layout
   ;; (only in insert state). Currently supported keyboard layouts are:
   ;; `qwerty-us', `qwertz-de' and `querty-ca-fr'.
   ;; New layouts can be added in `spacemacs-editing' layer.
   ;; (default nil)
   dotspacemacs-swap-number-row nil

   ;; Either nil or a number of seconds. If non-nil zone out after the specified
   ;; number of seconds. (default nil)
   dotspacemacs-zone-out-when-idle nil

   ;; Run `spacemacs/prettify-org-buffer' when
   ;; visiting README.org files of Spacemacs.
   ;; (default nil)
   dotspacemacs-pretty-docs nil

   ;; If nil the home buffer shows the full path of agenda items
   ;; and todos. If non nil only the file name is shown.
   dotspacemacs-home-shorten-agenda-source nil))

(defun dotspacemacs/user-env ()
  "Environment variables setup.
This function defines the environment variables for your Emacs session. By
default it calls `spacemacs/load-spacemacs-env' which loads the environment
variables declared in `~/.spacemacs.env' or `~/.spacemacs.d/.spacemacs.env'.
See the header of this file for more information."
  (spacemacs/load-spacemacs-env))

(defun dotspacemacs/user-init ()
  "Initialization for user code:
This function is called immediately after `dotspacemacs/init', before layer
configuration.
It is mostly for variables that should be set before packages are loaded.
If you are unsure, try setting them in `dotspacemacs/user-config' first."
  ;; Fix for a native compilation issue on macOS 27 Golden Gate.
  ;; Context: https://www.reddit.com/r/emacs/comments/1uy4xid/native_compilation_error_on_macos_27/
  (when (eq system-type 'darwin)
    (setenv "MACOSX_DEPLOYMENT_TARGET"
            (or (getenv "MACOSX_DEPLOYMENT_TARGET")
                (string-trim (shell-command-to-string "sw_vers -productVersion")))))

  ;; Set font size to something comfortable. On Linux I usually have worse
  ;; scaling sizes than when I'm on a Mac.
  (if (eq system-type 'gnu/linux)
      (setq-default dotspacemacs-default-font '("Source Code Pro"
                                                :size 12.0
                                                :weight normal
                                                :width normal)))
  (setq-default git-magit-status-fullscreen t)
  ;; Started getting this warning recently.
  ;; https://github.com/emacs-evil/evil-collection/issues/215
  ;; https://github.com/emacs-evil/evil-collection/issues/60
  (setq evil-want-keybinding nil)
  )

(defun dotspacemacs/user-load ()
  "Library to load while dumping.
This function is called only while dumping Spacemacs configuration. You can
`require' or `load' the libraries of your choice that will be included in the
dump."
  )

(defun dotspacemacs/user-config ()
  "Configuration for user code:
This function is called at the very end of Spacemacs startup, after layer
configuration.
Put your configuration code here, except for variables that should be set
before packages are loaded."

  ;; Artist mode - draw ASCII art in Emacs
  ;; Evil and artist-mode do not mix.
  ;; Credit: https://github.com/syl20bnr/spacemacs/issues/4926#issuecomment-179694835
  (defun artist-mode-toggle-emacs-state ()
    (if artist-mode
        (evil-emacs-state)
      (evil-exit-emacs-state)))

  (unless (eq dotspacemacs-editing-style 'emacs)
    (add-hook 'artist-mode-hook #'artist-mode-toggle-emacs-state))


  ;; When I highlight a region and paste, I want to overwrite the region, not append to it.
  (delete-selection-mode 1)

  ;; When I open a new buffer, I do not want whitespace-mode on by default. I
  ;; don't know why Spacemacs started doing this automatically when opening a
  ;; new buffer, but it is annoying.
  (spacemacs/toggle-whitespace-globally-off)

  ;; Configure Evil to not suck at undoing things.
  (setq-default evil-want-fine-undo t)
  ;; Configure Evil to not put junk in your clipboard
  ;; Source: https://github.com/syl20bnr/spacemacs/issues/1504
  (fset 'evil-visual-update-x-selection 'ignore)

  ;; Send all evil-delete operations to the blackhole register so they
  ;; never clobber the system clipboard.
  (defun jramnani/evil-delete (orig-fn beg end &optional type _ &rest args)
    (apply orig-fn beg end type ?_ args))

  (advice-add 'evil-delete :around #'jramnani/evil-delete)

  ;; Configure evil search highlight behavior
  (setq evil-search-highlight-string-min-len 4)
  ;; Bring in some old muscle memory about clearing the current search highlight.
  ;; (define-key evil-normal-state-map (kbd "<f2>") 'toggle-search-pattern-highlight)
  ;; (global-set-key (kbd "<f2>") 'evil-ex-nohighlight)
  (defun toggle-search-pattern-highlight ()
    "Toggle the previous search patterns highlight On or Off."
    (interactive)
    (if (evil-ex-hl-active-p 'evil-ex-search)
        (evil-ex-nohighlight)
      (evil-ex-search-activate-highlight evil-ex-search-pattern)))

  (global-set-key (kbd "<f2>") 'toggle-search-pattern-highlight)
  (define-key evil-normal-state-map (kbd "<f2>") 'toggle-search-pattern-highlight)
  (evil-define-key 'normal 'evil-normal-state-map (kbd "<f2>") 'toggle-search-pattern-highlight)


  ;; Git
  ;; Fix bug in that b0rks the ability to edit the list of git rebase todo items.
  ;; Fix by disabling helm-ls-git from the git rebase mode.
  ;; Credit: https://github.com/syl20bnr/spacemacs/issues/15089#issuecomment-984207351
  (setq auto-mode-alist (delete '("/git-rebase-todo$" . helm-ls-git-rebase-todo-mode) auto-mode-alist))

  ;; Tell Magit to set the line length for git commit message body to 72.
  (add-hook 'git-commit-mode-hook (lambda () (setq fill-column 72)))
  ;; When I open a new git commit buffer, I do not want whitespace-mode on by
  ;; default. I don't know why Spacemacs started doing this automatically when
  ;; opening a new buffer, but it is annoying.
  (add-hook 'helm-ls-git-commit-mode-hook (lambda () (whitespace-mode -1)))
  (setq git-commit-summary-max-length 50)

  ;; When editing Git commit messages, start in insert mode.
  (push '("COMMIT_EDITMSG" . insert) evil-buffer-regexps)


  ;; Dokuwiki
  (use-package dokuwiki-mode
    :ensure t)

  ;; Dotenv
  ;; dotenv treats "=" as an "_" character, so searching with "*" will include the equal sign
  ;; when you are searching for a variable name. Which is annoying. Appeared in Emacs 31.1.
  (use-package dotenv-mode
    :ensure t
    :config
    ;; '=' must be punctuation so that 'FOO', not 'FOO=' is the symbol at point.
    ;; dotenv-mode-syntax-table is a shared object, so this fixes all .env buffers.
    (modify-syntax-entry ?= "." dotenv-mode-syntax-table))

  ;; Elixir
  (use-package elixir-mode
    :ensure t
    :mode ("\\.exs\\'" "\\.ex\\'" "\\.eex\'" "\\.heex\'"))

  ;; Helpful
  (use-package helpful
    :init
    (global-set-key (kbd "C-h f") #'helpful-callable)
    (global-set-key (kbd "C-h v") #'helpful-variable)
    (global-set-key (kbd "C-h k") #'helpful-key)
    (global-set-key (kbd "C-h x") #'helpful-command)
    :ensure t)

  ;; Justfile is like Makefiles
  (use-package just-mode
    :ensure t)

  ;; Markdown
  ;; When I'm on a Mac, try using the Marked application for live previews.
  (use-package markdown-mode
    :config
    (progn
      (when (eq system-type 'darwin)
        (defun markdown-preview-file ()
          "Use Marked.app to preview the current file"
          (interactive)
          (shell-command
           (format "open -a 'Marked 2.app' %s"
                   (shell-quote-argument (buffer-file-name))))
          )
        ;; This keybinding is currently shadowed by orgtbl.
        ;; (define-key markdown-mode-map (kbd "C-c C-c p") 'markdown-preview-file)
        ;; Quickest shortcut. Will I remember this?
        (evil-define-key 'normal markdown-mode-map
          (kbd "gp") 'markdown-preview-file)
        ;; Do it the Spacemacs way since the mnemonic might be easier for me to
        ;; remember. Using the "o" namespace reserved for user customization.
        ;; The resulting shortcut is: "SPC m o p"
        (spacemacs/set-leader-keys-for-major-mode 'markdown-mode "mop" 'markdown-preview-file)))
    :ensure t)

  ;; NeoTree
  ;; Use my old Vim keybinding for this.
  (spacemacs/set-leader-keys "d" 'neotree-find-project-root)

  ;; Outline magic adds some extensions to Emacs vanilla outline-mode.
  ;; It adds visibility cycling and adds structural editing.
  ;; dokuwiki-mode supports outline-magic and makes it nicer to use.
  (use-package outline-magic
    :ensure t)

  ;; Delete multiple blank lines.
  ;; Credit: https://masteringemacs.org/article/removing-blank-lines-buffer
  (defun flush-blank-lines (start end)
    (interactive "r") (flush-lines "^\\s-*$" start end nil))
  (spacemacs/set-leader-keys "xdl" 'flush-blank-lines)

  ;; Set focus when we open the frame.
  ;; https://apple.stackexchange.com/questions/467216/emacs-starts-up-without-window-focus-in-macos-sonoma
  (when (eq system-type 'darwin)
    (select-frame-set-input-focus (selected-frame)))

  ;; Edit Server

  (use-package edit-server
    :ensure t
    :commands edit-server-start
    :init (progn
            (setq edit-server-new-frame nil)

            (if after-init-time
                (edit-server-start)
              (add-hook 'after-init-hook
                        #'(lambda() (edit-server-start))))))

  ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
  ;;
  ;; Machine local config
  ;;
  ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  (load "~/.emacs.local.el" 'noerror 'nomessage)
  )

;; Do not write anything past this comment. This is where Emacs will
;; auto-generate custom variable definitions.
(defun dotspacemacs/emacs-custom-settings ()
  "Emacs custom settings.
This is an auto-generated function, do not modify its content directly, use
Emacs customize menu instead.
This function is called at the very end of Spacemacs initialization."
  (custom-set-variables
   ;; custom-set-variables was added by Custom.
   ;; If you edit it by hand, you could mess it up, so be careful.
   ;; Your init file should contain only one such instance.
   ;; If there is more than one, they won't work right.
   '(evil-want-Y-yank-to-eol nil)
   '(package-selected-packages
     '(ac-ispell ac-php-core ace-jump-helm-line ace-link ace-window adaptive-wrap
                 add-node-modules-path aggressive-indent alert anaconda-mode
                 ansible ansible-doc anzu async auto-compile auto-complete
                 auto-dictionary auto-highlight-symbol auto-yasnippet avy bind-key
                 bind-map blacken bmx-mode bui bundler cargo cfrs chruby
                 clean-aindent-mode column-enforce-mode company company-anaconda
                 company-ansible company-emoji company-lua company-php
                 company-phpactor company-shell company-statistics
                 company-terraform composer concurrent counsel counsel-gtags
                 csv-mode ctable cython-mode dactyl-mode dap-mode dash
                 dash-functional deferred define-word diminish dokuwiki-mode
                 drupal-mode dumb-jump edit-server elisp-slime-nav elixir-mode
                 elm-mode elm-test-runner emoji-cheat-sheet-plus emojify
                 enh-ruby-mode epc epl esh-help eshell-prompt-extras eshell-z
                 eval-sexp-fu evil evil-anzu evil-args evil-ediff evil-escape
                 evil-exchange evil-iedit-state evil-indent-plus evil-lisp-state
                 evil-magit evil-matchit evil-mc evil-nerd-commenter evil-numbers
                 evil-search-highlight-persist evil-surround evil-tutor
                 evil-unimpaired evil-visual-mark-mode evil-visualstar
                 exec-path-from-shell expand-region eyebrowse f fancy-battery
                 fill-column-indicator fish-mode flx flx-ido flycheck
                 flycheck-bashate flycheck-credo flycheck-elm flycheck-pos-tip
                 flycheck-rust flyspell-correct flyspell-correct-helm fuzzy geben
                 ggtags gh-md git-commit git-link git-messenger git-timemachine
                 gitattributes-mode gitconfig-mode gitignore-mode gntp gnuplot
                 golden-ratio google-translate goto-chg grizzl hcl-mode helm
                 helm-ag helm-c-yasnippet helm-company helm-core helm-descbinds
                 helm-flx helm-gitignore helm-gtags helm-lsp helm-make
                 helm-mode-manager helm-projectile helm-pydoc helm-swoop
                 helm-themes helpful hierarchy highlight highlight-indentation
                 highlight-numbers highlight-parentheses hl-todo htmlize
                 hungry-delete hydra iedit import-js importmagic indent-guide
                 inf-ruby insert-shebang ivy jinja2-mode js-doc js2-mode
                 js2-refactor json-mode json-navigator json-reformat json-snatcher
                 link-hint linum-relative live-py-mode livid-mode log4e
                 lorem-ipsum lsp-mode lsp-origami lsp-pyright lsp-python-ms
                 lsp-treemacs lsp-ui lua-mode lv macrostep magit magit-gitflow
                 magit-popup markdown-mode markdown-toc mermaid-mode minitest
                 mmm-mode move-text multi-term multiple-cursors neotree
                 nodejs-repl ob-elixir open-junk-file org-bullets
                 org-category-capture org-download org-mime org-plus-contrib
                 org-pomodoro org-present org-projectile orgit origami
                 outline-magic packed paradox parent-mode pcre2el persp-mode
                 pfuture php-auto-yasnippets php-extras php-mode php-runtime
                 phpactor phpcbf phpunit pip-requirements pipenv pippel pkg-info
                 popup popwin pos-tip posframe powerline powershell prettier-js
                 projectile py-isort pyenv-mode pytest pythonic pyvenv racer
                 rainbow-delimiters rake rbenv reformatter request restart-emacs
                 robe ron-mode rspec-mode rubocop rubocopfmt ruby-hash-syntax
                 ruby-refactor ruby-test-mode ruby-tools rust-mode rvm s
                 seeing-is-believing shell-pop simple-httpd skewer-mode
                 smartparens smeargle spaceline sphinx-doc spinner sql-indent
                 sqlup-mode swiper systemd terminal-here tern terraform-mode
                 toc-org toml-mode transient treemacs typescript-mode undo-tree
                 use-package uuidgen vi-tilde-fringe vimrc-mode
                 volatile-highlights vterm web-beautify which-key winum
                 with-editor ws-butler xcscope xterm-color yaml-mode yapfify
                 yasnippet))
   '(safe-local-variable-values
     '((ruby-backend quote lsp) (ruby-test-runner quote rspec)
       (ruby-backend quote robe) (setq create-lockfiles)
       (javascript-backend . tide) (javascript-backend . tern)
       (javascript-backend . lsp)))
   '(warning-suppress-types '(((evil-collection)))))
  (custom-set-faces
   ;; custom-set-faces was added by Custom.
   ;; If you edit it by hand, you could mess it up, so be careful.
   ;; Your init file should contain only one such instance.
   ;; If there is more than one, they won't work right.
   )
  )
