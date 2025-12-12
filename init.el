;; When launched from outside of a terminal, Emacs does not have Homebrew's bin
;; folder added to path. So we have to add it in order to get access to tools
;; rg and fd.
(add-to-list 'exec-path "/opt/homebrew/bin")
(setq custom-file "~/.emacs.d/custom.el")
(load custom-file t)

(tool-bar-mode 0)
(setq inhibit-startup-screen 1)
; Save backup files to a different place, taken from:
; https://stackoverflow.com/questions/2680389/how-to-remove-all-files-ending-with-made-by-emacs
(setq backup-directory-alist '(("." . "~/.emacs.d/backup"))
  backup-by-copying t    ; Don't delink hardlinks
  version-control t      ; Use version numbers on backups
  delete-old-versions t  ; Automatically delete excess backups
  kept-new-versions 20   ; how many of the newest versions to keep
  kept-old-versions 5    ; and how many of the old
)

(global-display-line-numbers-mode 1)
(setq display-line-numbers-type 'relative)

(which-key-mode)

(add-to-list 'default-frame-alist
             '(font . "Iosevka-15"))

(use-package gruvbox-theme
  :ensure t)
  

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

;; Languages
(use-package markdown-mode
  :ensure t
  :config
  (outline-minor-mode))

;; BINDINGS
(evil-set-leader 'normal (kbd "SPC"))
(evil-define-key 'normal 'global (kbd "<leader>ff") 'consult-fd)
(evil-define-key 'normal 'global (kbd "<leader>fg") 'consult-ripgrep)
(evil-define-key 'normal 'global (kbd "<leader>fb") 'consult-buffer)
