;; (require 'project)

(use-package pyvenv
  :ensure t)

(add-hook 'python-ts-mode-hook 'eglot-ensure)
(add-hook 'python-ts-mode-hook 'outline-minor-mode)
(add-hook 'python-ts-mode-hook 'pyvenv-mode)
