(use-package clojure-mode
  :ensure t)
(use-package cider
  :ensure t)
(use-package smartparens
  :ensure smartparens  ;; install the package
  :hook (prog-mode  clojure-mode)
  :config
  ;; load default config
  (require 'smartparens-config))
