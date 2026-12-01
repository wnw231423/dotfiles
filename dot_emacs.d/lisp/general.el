;;; general.el  -*- lexical-binding: t; -*-
;;; This file contains some general configurations

;;; Automatic file headers for elisp files
(use-package autoinsert
  :ensure nil
  :init
  (auto-insert-mode 1)
  :config
  (setq auto-insert-query nil)
  (define-auto-insert
    "\\.el\\'"
    (lambda ()
      (insert
       (format ";;; %s -*- lexical-binding: t; -*-\n\n"
	       (file-name-nondirectory buffer-file-name))))))

;;; Store backup and auto-save files in dedicated directories.
(setq backup-directory-alist
      `(("." . ,(expand-file-name "backups/" user-emacs-directory))))

(setq auto-save-file-name-transforms
      `((".*" ,(expand-file-name "auto-save/" user-emacs-directory) t)))

;; Create directories if they do not exist.
(make-directory (locate-user-emacs-file "backup/") t)
(make-directory (locate-user-emacs-file "auto-save/") t)

;;; Delete the selected text upon text insertion
;;; Emacs does not do this by default
(use-package delsel
  :ensure nil
  :hook (after-init . delete-selection-mode))

;;; dired
(use-package nerd-icons-dired
  :ensure t
  :hook
  (dired-mode . nerd-icons-dired-mode))

(use-package dired
  :ensure nil
  :commands (dired)
  :hook
  ((dired-mode . dired-hide-details-mode)
   (dired-mode . hl-line-mode))
  :config
  (setq dired-recursive-copies 'always)
  (setq dired-recursive-deletes 'always)
  (setq delete-by-moving-to-trash t)
  (setq dired-dwim-target t))

(use-package dired-subtree
  :ensure t
  :after dired
  :bind
  ( :map dired-mode-map
    ("<tab>" . dired-subtree-toggle)
    ("TAB" . dired-subtree-toggle)
    ("<backtab>" . dired-subtree-remove)
    ("S-TAB" . dired-subtree-remove))
  :config
  (setq dired-subtree-use-backgrounds nil))

(use-package trashed
  :ensure t
  :commands (trashed)
  :config
  (setq trashed-action-confirmer 'y-or-n-p)
  (setq trashed-use-header-line t)
  (setq trashed-sort-key '("Date deleted" . t))
  (setq trashed-date-format "%Y-%m-%d %H:%M:%S"))

;;; Window management
(use-package ace-window
  :ensure t
  :bind
  ("C-x o" . ace-window)
  :config
  (setq aw-keys '(?1 ?2 ?3 ?4 ?5 ?6 ?7 ?8 ?9)))

;;; Smart line navigation
(use-package mwim
  :ensure t
  :bind
  (("C-a" . mwim-beginning-of-code-or-line)
   ("C-e" . mwim-end-of-code-or-line)))

;;; Smooth scrolling
(pixel-scroll-precision-mode 1)

;;; Which-key
(use-package which-key
  :ensure nil
  :custom
  (which-key-idle-delay 0.5)
  :config
  (which-key-mode 1))

;;; Quick navigation
(use-package avy
  :ensure t
  :bind
  (;; Jump to text match a sequence of characters
   ("M-j" . avy-goto-char-timer)
   ;; Jump directly to a visible line
   ("M-g l" . avy-goto-line))
  :custom
  (avy-timeout-seconds 0.5))

(provide 'general)
;;; general.el ends here
