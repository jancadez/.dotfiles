;;; -*- lexical-binding: t; -*-
(setq native-comp-async-report-warnings-errors 'silent)
(setq frame-inhibit-implied-resize t)
(setq load-prefer-newer t)
(setq initial-scratch-message nil)

(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)

(setq inhibit-startup-screen t
      inhibit-startup-message t
      inhibit-startup-echo-area-message t)

;; (add-to-list 'default-frame-alist '(font . "JetBrainsMono Nerd Font-18"))
(add-to-list 'default-frame-alist '(font . "Iosevka Nerd Font-18"))

(add-to-list 'default-frame-alist
             '(background-color . "#181818"))
(add-to-list 'default-frame-alist
             '(foreground-color . "#E4E4EF"))

(setq initial-frame-alist default-frame-alist)
