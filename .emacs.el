(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)
(global-display-line-numbers-mode 1)
;;(display-line-numbers-type t)


(unless (file-exists-p "~/.emacs-saves/")
  (make-directory "~/.emacs-saves/"))
(setq auto-save-file-name-transforms
      `((".*" "~/.emacs-saves/" t)))

(unless (file-exists-p "~/.emacs-locks/")
  (make-directory "~/.emacs-locks/"))
(setq lock-file-name-transforms
      '(("\\`/.*/\\([^/]+\\)\\'" "~/.emacs-locks/\\1" t)))

(desktop-save-mode 1)
(add-to-list 'default-frame-alist `(font . ,"Consolas-13"))
;;(ido-mode 1)
;;(ido-everywhere 1)

(use-package ivy :ensure)
(ivy-mode 1)
(use-package magit :ensure)

(use-package multiple-cursors :ensure)

(global-set-key (kbd "C-S-c C-S-c") 'mc/edit-lines)
(global-set-key (kbd "C->") 'mc/mark-next-like-this)
(global-set-key (kbd "C-<") 'mc/mark-previous-like-this)
(global-set-key (kbd "C-c C-<") 'mc/mark-all-like-this)


(defun my/indent-buffer ()
  "Indents the entire buffer."
  (interactive)
  (indent-region (point-min) (point-max)))

(defun my/indent-ws-cleanup-buffer ()
  "Indents the entire buffer and cleans up whitespaces."
  (interactive)
  (my/indent-buffer)
  (whitespace-cleanup))

(add-hook 'c-mode-hook
          (lambda () (add-hook 'before-save-hook 'my/indent-ws-cleanup-buffer nil t))
          )
;;(add-hook 'before-save-hook 'my/indent-buffer)

(global-set-key (kbd "C-,") 'duplicate-line)

(setq custom-file "~/.emacs.d/custom.el")
(load-file custom-file)
