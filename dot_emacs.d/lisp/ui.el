;;; ui.el  -*- lexical-binding: t; -*-
;;; This file contains all configurations about UI
;;; (a.k.a what it looks like)

(menu-bar-mode -1)
(scroll-bar-mode 1)
(tool-bar-mode -1)

;;; Line numbers
(global-display-line-numbers-mode 1)

;; Use absolute line numbers by default
(setq-default display-line-numbers-type t)

;; Use relative line numbers in prog-modes
(add-hook 'prog-mode-hook
	 (lambda ()
	   (setq-local display-line-number-type 'relative)))

;;; Fonts
(let ((mono-spaced-font "Monospace")
      (proportionately-spaced-font "Sans"))
  (set-face-attribute 'default nil :family mono-spaced-font :height 150)
  (set-face-attribute 'fixed-pitch nil :family mono-spaced-font :height 1.0)
  (set-face-attribute 'variable-pitch nil :family proportionately-spaced-font :height 1.0))

;;; Theme
(use-package ef-themes
  :ensure t
  :config
  (setq modus-themes-mixed-fonts t)
  (setq modus-themes-italic-constructs t)
  (load-theme 'ef-dark t))

;;; Icon fonts
;;; To make this setup work, please `M-x` and `nerd-icons-install-ofnts`
(use-package nerd-icons
  :ensure t)

(provide 'ui)
;;; ui.el ends here
