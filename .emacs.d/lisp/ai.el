;;; ai.el

(use-package gptel
  :ensure t
  :defer t
  :config
  ;; hooks
  ;; keybindings
  ;; helper functions
  )

(defun my-gptel-jump-to-end (_start _end)
  "Move point to the end of the gptel conversation."
  (goto-char (point-max)))

(setq gptel-model 'gpt-5.5)
(global-set-key (kbd "C-c g g") #'gptel)
(global-set-key (kbd "C-c g s") #'gptel-send)
(global-set-key (kbd "C-c g m") #'gptel-menu)
(global-set-key (kbd "C-c g a") #'gptel-add-file)

(add-hook 'gptel-post-response-functions #'my-gptel-jump-to-end)

(require 'gptel)

(defun my-gptel-file-mode ()
  "Open .gpt files as gptel buffers."
  ;; Choose a normal major mode first.
  ;; You can use `markdown-mode', `org-mode', or `text-mode'.
  (text-mode)
  ;; Enable gptel's minor mode.
  (gptel-mode 1))

(add-to-list 'auto-mode-alist '("\\.gpt\\'" . my-gptel-file-mode))

(provide 'ai)
