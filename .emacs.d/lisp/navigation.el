;;; navigation.el

;; Move between windows with Meta + arrow keys
(global-set-key (kbd "C-M-<left>")  #'windmove-left)
(global-set-key (kbd "C-M-<right>") #'windmove-right)
(global-set-key (kbd "C-M-<up>")    #'windmove-up)
(global-set-key (kbd "C-M-<down>")  #'windmove-down)

(global-set-key (kbd "C-c <left>") 'windmove-swap-states-left)
(global-set-key (kbd "C-c <right>") 'windmove-swap-states-right)
(global-set-key (kbd "C-c <up>") 'windmove-swap-states-up)
(global-set-key (kbd "C-c <down>") 'windmove-swap-states-down)

(provide 'navigation)
