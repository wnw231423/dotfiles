;;; init.el -*- lexical-binding: t; -*-

;;; Proxy
(setq url-proxy-services '(("no-proxy" . "^\\(192\\.168\\..*\\)")
			   ("http" . "127.0.0.1:7897")
			   ("https" . "127.0.0.1:7897")))

;;; Put auto-generated configurations in a separate file
(setq custom-file (locate-user-emacs-file "custom.el"))
(load custom-file :no-error-if-file-is-missing)

;;; Set up the package manager
(require 'package)
(package-initialize)

(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/"))

;;; Set up `use-package`
;;; Emacs version 29 has `use-package` built-in, but earlier versions need
;;; to install it manually
(when (< emacs-major-version 29)
  (unless (package-installed-p 'use-package)
    (unless package-archive-contents
      (package-refresh-contents))
    (package-install 'use-package)))

(add-to-list 'load-path
	     (locate-user-emacs-file "lisp"))

(require 'general)
(require 'ui)
(require 'completion)
(require 'writing)
(require 'coding)
(require 'tools)

;;; init.el ends here

