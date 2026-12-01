;;; tools.el -*- lexical-binding: t; -*-

;;; Bookmarks
(use-package bookmark
  :ensure nil
  :custom
  (bookmark-save-flag 1)
  (bookmark-default-file
   (locate-user-emacs-file "bookmarks")))
(provide 'tools)
;;; tools.el ends here
