;; https://go.dev/gopls/editor/emacs
(require 'project)

(defun project-find-go-module (dir)
  (when-let ((root (locate-dominating-file dir "go.mod")))
    (cons 'go-module root)))

(cl-defmethod project-root ((project (head go-module)))
  (cdr project))

;; TODO: Figure out why the TAB key inserts two tabs when I set this to 4.
(defun config-indentation ()
  (setq tab-width 8))

(add-to-list 'major-mode-remap-alist '(go-mode . go-ts-mode))
(add-hook 'project-find-functions #'project-find-go-module)
(add-hook 'go-ts-mode-hook 'eglot-ensure)
(add-hook 'go-ts-mode-hook 'config-indentation)
(add-hook 'go-ts-mode-hook 'outline-minor-mode)
