;; When launched from outside of a terminal, Emacs does not have Homebrew's bin
;; folder added to path. So we have to add it in order to get access to tools
;; rg and fd.
(add-to-list 'exec-path "/opt/homebrew/bin")
(add-to-list 'exec-path "~/go/bin")
(add-to-list 'exec-path "/Users/jds/.ghcup/bin")
;; I don't really like this... But it gets language servers working if
;; Ive installed them in the relevant virtual env.
(add-to-list 'exec-path "/Users/jseiler/.pyenv/shims")
(add-to-list 'exec-path "/Users/jds/Library/Application\ Support/Coursier/bin")

(require 'package)
(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/") t)

;;
;; BASICS
;;

(setq custom-file "~/.emacs.d/custom.el")
(load custom-file t)
(tool-bar-mode 0)
(setq inhibit-startup-screen 1)
(setq make-backup-files nil)
;; Emacs 26+
;; I think this will make Emacs auto-save file buffers directly
;; as opposed to creating an autosave (#foo.txt#) file?
;; I may have to do additional configuration to stop the auto-save
;; files from being created.
(auto-save-visited-mode 1)
(setq auto-save-visited-interval 60)

(global-display-line-numbers-mode 1)
(setq display-line-numbers-type 'relative)

(which-key-mode)
(add-to-list 'default-frame-alist
             '(font . "Iosevka Nerd Font-15"))

;; 
;; PATH
;;

;; https://github.com/purcell/exec-path-from-shell
(use-package exec-path-from-shell
             :ensure t)
;; MacOS is frustrating because when you launch a GUI window it doesn't
;; inherit most of the environment variables that you get when running
;; from a shell. You have to shim them in... This makes getting language
;; servers and other tools running a huge pain. `exec-path-from-shell`
;; handles this for us.
(when (memq window-system '(mac ns x))
  (exec-path-from-shell-initialize))

;;
;; Theme and Syntax Highlighting
;;

(use-package doom-themes
  :ensure t
  :custom
  ;; Global settings (defaults)
  (doom-themes-enable-bold t)   ; if nil, bold is universally disabled
  (doom-themes-enable-italic t) ; if nil, italics is universally disabled
  :config
  (load-theme 'doom-bluloco-light t)
  ;; Enable flashing mode-line on errors
  (doom-themes-visual-bell-config)
  ;; Corrects (and improves) org-mode's native fontification.
  (doom-themes-org-config))

;; Run M-x nerd-icons-install-fonts
;; to install the necessary icon font
(use-package doom-modeline
  :ensure t
  :hook (after-init . doom-modeline-mode))


(setq treesit-extra-load-path (list "~/.emacs.d/treesit/dist"))
(use-package treesit)

;;
;; Substantial Functional Changes / Packages
;;

;; https://jeffkreeftmeijer.com/emacs-evil-org-tab/
(use-package evil
  :ensure t
  :init
  (evil-mode)
  (setq evil-want-C-i-jump nil))

;; https://github.com/minad/vertico
;; has more config examples but I want to keep it extremely simple to start
;; so that I can actually learn what the tool does before I start adding
;; things I don't understand
(use-package vertico
  :ensure t
  :init
  (vertico-mode))

(use-package vertico-buffer
  :after vertico
  :ensure nil
  :init
  (vertico-buffer-mode))

;; Persist history across sessions because Vertico sorts by history pos.
;; savehist is part of Emacs
(use-package savehist
  :init
  (savehist-mode))

;; Ripped from the Vertico README
;; `orderless` provides fuzzy-style completions that are much more flexible.
(use-package orderless
  :ensure t
  :custom
  ;; Configure a custom style dispatcher (see the Consult wiki)
  ;; (orderless-style-dispatchers '(+orderless-consult-dispatch orderless-affix-dispatch))
  ;; (orderless-component-separator #'orderless-escapable-split-on-space)
  (completion-styles '(orderless basic))
  (completion-category-overrides nil)
  (completion-category-defaults nil) ;; Disable defaults, use our settings
  (completion-pcm-leading-wildcard t)) ;; Emacs 31: partial-completion behaves like substring

;; Consult is the main search and navigation package. It has a huge amount of commands and
;; I will need to attach a ton of bindings to it. But let's just use it slowly for now.
;; https://github.com/minad/consult
(use-package consult
  :ensure t
  :config
  (recentf-mode))

;; Autocomplete package (e.g. Company Mode)
(use-package corfu
  :ensure t
  :init
  (global-corfu-mode))

;; Window Switcher
(use-package ace-window
  :ensure t)

(use-package yasnippet
  :ensure t
  :init
  (yas-global-mode)
  ;; Alternately:
  ;; (yas-reload-all)
  ;; (add-hook 'prog-mode-hook #'yas-minor-mode)
  ;; ... for each prog-mode you want snippets in
  :config
  ;; The default snippet directory is gitignored so that proprietary material
  ;; is not shared in version control.
  ;; snippets.share is for innocuous snippets that are fine being public
  (setq yas-snippet-dirs '("~/.emacs.d/snippets" "~/.emacs.d/snippets.share")))


;; https://github.com/alexluigit/dirvish/blob/main/docs/CUSTOMIZING.org#Sample-config
;; For cool stuff you can do
(use-package dirvish
             :ensure t
	     :init
             (dirvish-override-dired-mode)
             :config
	     ;; brew install coreutils
	     ;; to install GNU ls
	     (setq insert-directory-program "gls"))

;;
;; Languages
;;

(add-hook 'org-mode-hook 'org-indent-mode)
(setq org-startup-with-inline-images 1)
(setq org-agenda-files '("~/org"))
(setq org-link-abbrev-list '(
			    ("n" . "~/org/%s")
			    ("r" . "~/Repos/%s")
			    ))
;; Certain status updates are logged with a timestamp.
;; This puts them in a drawer called LOGBOOK
(setq org-log-into-drawer t)
(setq org-capture-templates
      '(
	("t" "Todo"
	 entry (file+headline "~/org/todo.org" "Inbox")
         "* TODO %?\n  %i\n  %a")
	("j" "Journal Entry"
	 entry (file+datetree "~/org/journal.org")
	 "* %?"
	 :empty-lines 1)
	))
;; Puts a special timestamp (same line that deadlines and schedules go) for when items are completed.
(setq org-log-done 'time)
;; Removes items from the agenda view if they have a deadline and are marked
;; as done. Having completed items on the agenda view makes it difficult
;; for me to see what I have left.
(setq org-agenda-skip-deadline-if-done t)


(use-package markdown-mode
  :ensure t
  :config
  (outline-minor-mode))

(load "~/.emacs.d/go.el")
(load "~/.emacs.d/python.el")
(load "~/.emacs.d/clojure.el")

;;
;; Global Bindings
;;

;; https://github.com/emacs-evil/evil/issues/1604
;; Disables particular Evil bindings that conflict with org mode.
(with-eval-after-load 'evil-maps (define-key evil-motion-state-map (kbd "TAB") nil))

(evil-set-leader 'normal (kbd "SPC"))
(evil-define-key 'normal 'global (kbd "<leader>ff") 'consult-fd)
(evil-define-key 'normal 'global (kbd "<leader>fg") 'consult-ripgrep)
(evil-define-key 'normal 'global (kbd "<leader>fb") 'consult-buffer)
(global-set-key (kbd "M-o") 'ace-window)
(global-set-key (kbd "C-c l") #'org-store-link)
(global-set-key (kbd "C-c a") #'org-agenda)
(global-set-key (kbd "C-c c") #'org-capture)
