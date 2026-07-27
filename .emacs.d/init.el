;;; init.el

(add-to-list 'load-path
             (expand-file-name "lisp" user-emacs-directory))

(require 'bootstrap)
(require 'config)

(let ((private (expand-file-name "private.el" user-emacs-directory)))
  (when (file-exists-p private)
    (load private)))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages '(## corfu eat evil gptel vterm)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
