;; When launched from outside of a terminal, Emacs does not have Homebrew's bin
;; folder added to path. So we have to add it in order to get access to tools
;; rg and fd.
(add-to-list 'exec-path "/opt/homebrew/bin")
(add-to-list 'exec-path "~/go/bin")
(setq custom-file "~/.emacs.d/custom.el")
(load custom-file t)

(require 'package)
(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/") t)

(tool-bar-mode 0)
(setq inhibit-startup-screen 1)
; No backup files. This is what version control is for.
(setq make-backup-files nil)

(global-display-line-numbers-mode 1)
(setq display-line-numbers-type 'relative)

(which-key-mode)

(add-to-list 'default-frame-alist
             '(font . "Iosevka Nerd Font-15"))


(use-package doom-themes
  :ensure t
  :custom
  ;; Global settings (defaults)
  (doom-themes-enable-bold t)   ; if nil, bold is universally disabled
  (doom-themes-enable-italic t) ; if nil, italics is universally disabled
  :config
  (load-theme 'doom-flatwhite t)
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

(use-package evil
  :ensure t
  :init
  (evil-mode))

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

;; NOTE: When launching Emacs from launchpad, the zsh config that adds homebrew to my
;; path doesn't run. So, in order for Emacs to find ripgrep, I had to symlink rg
;; into /usr/local/bin

;; Consult is the main search and navigation package. It has a huge amount of commands and
;; I will need to attach a ton of bindings to it. But let's just use it slowly for now.
;; https://github.com/minad/consult
(use-package consult
  :ensure t
  :config
  (recentf-mode))

(use-package corfu
  :ensure t
  :init
  (global-corfu-mode))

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


;; Languages
(use-package markdown-mode
  :ensure t
  :config
  (outline-minor-mode))

(load "~/.emacs.d/go.el")

;; BINDINGS
(evil-set-leader 'normal (kbd "SPC"))
(evil-define-key 'normal 'global (kbd "<leader>ff") 'consult-fd)
(evil-define-key 'normal 'global (kbd "<leader>fg") 'consult-ripgrep)
(evil-define-key 'normal 'global (kbd "<leader>fb") 'consult-buffer)
