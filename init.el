;;; init.el -- Main configuration -*- lexical-binding: t; -*-

;;; ---------------------------------------------------------------------------
;;; Custom file settings
;;; ---------------------------------------------------------------------------
;; Keep auto-generated customization settings (`custom-set-variables') 
;; out of your main init file so it stays clean and hand-editable.
(setq custom-file
      (expand-file-name "custom.el" user-emacs-directory))

;; Load custom.el quietly if it exists, otherwise do nothing.
(when (file-exists-p custom-file)
  (load custom-file nil 'nomessage))

;;; Initial Default Directory
(dired "~/Programming")

;;; ---------------------------------------------------------------------------
;;; Backup & Autosave management
;;; ---------------------------------------------------------------------------
;; Create dedicated directories once, if they don't exist yet.
(let ((backup-dir   (expand-file-name "backups"   user-emacs-directory))
      (autosave-dir (expand-file-name "autosaves" user-emacs-directory)))
  (unless (file-exists-p backup-dir)   (make-directory backup-dir   t))
  (unless (file-exists-p autosave-dir) (make-directory autosave-dir t)))

;; --- Backups (`foo.txt~`) ---------------------------------------------------
;; Store all backup files in ~/.config/emacs/backups/ instead of littering
;; project directories (keeps git clean).
(setq backup-directory-alist
      `((".*" . ,(expand-file-name "backups" user-emacs-directory))))

;; Copy files instead of renaming them, preserving hard links and permissions.
(setq backup-by-copying t)

;; Control how backup versions are rotated and saved:
(setq delete-old-versions t)    ;; Automatically delete excess old backups
(setq kept-new-versions 6)      ;; Keep the 6 newest backup versions
(setq kept-old-versions 2)      ;; Keep the 2 oldest backup versions
(setq version-control t)        ;; Use version numbers for backup filenames

;; --- Autosaves (`#foo.txt#`) -----------------------------------------------
;; Store all autosave files in ~/.config/emacs/autosaves/.
;; The `\\1` captures the original path so autosaves of files with the same
;; basename in different directories don't collide.
(setq auto-save-file-name-transforms
      `((".*" ,(expand-file-name "autosaves/" user-emacs-directory) t)))

;; Also redirect the *index* file Emacs uses to recover autosaves.
(setq auto-save-list-file-prefix
      (expand-file-name "autosaves/.saves-" user-emacs-directory))

;; Save an autosave after 5 seconds of idle time (default is 30).
(setq auto-save-timeout 5)

;; Save an autosave every 200 input events (default is 300).
(setq auto-save-interval 200)

;; Don't create .#foo.txt lockfiles (collaborative-editing safety net,
;; but they litter repos and confuse git).
(setq create-lockfiles nil)

;;; ---------------------------------------------------------------------------
;;; Theme & UI tweaks
;;; ---------------------------------------------------------------------------
;; Load your preferred color theme.
(load-theme 'gruber-darker t)

(global-set-key (kbd "C-x g") 'magit-status)

;; Double-check that all GUI chrome elements remain hidden.
(tool-bar-mode -1)
(scroll-bar-mode -1)
(menu-bar-mode -1)

;; Highlight matching opening/closing parentheses `(`, `)`, `{`, `}`.
(show-paren-mode 1)

;; Automatically insert closing pairs when typing quotes or brackets.
(electric-pair-mode 1)

;; Skip the welcome splash screen and open straight to the scratch buffer.
(setq inhibit-startup-screen t)

;; Safety net: If graphical, ensure the default font is applied.
(when (display-graphic-p)
  (set-face-attribute 'default nil :font "Iosevka-20"))

;;; ---------------------------------------------------------------------------
;;; Completion & Navigation helpers
;;; ---------------------------------------------------------------------------
;; Enable Ido mode for fast, interactive buffer and file switching.
(ido-mode 1)

;;; ---------------------------------------------------------------------------
;;; Indentation & Programming Defaults
;;; ---------------------------------------------------------------------------
;; Configure C/C++ mode indentation styles and offsets.
(setq-default c-basic-offset 4
              c-default-style '((java-mode . "java")
                                (awk-mode  . "awk")
                                (other     . "bsd")
                                ))

;;; ---------------------------------------------------------------------------
;;; Line numbers
;;; ---------------------------------------------------------------------------
;; Enable relative line numbering, which makes Vim-style line jumps easier.
(setq display-line-numbers-type 'relative)
(global-display-line-numbers-mode 1)

;; Always show the current cursor line and column number in the mode line.
(column-number-mode 1)

(add-to-list 'auto-mode-alist '("\\.tsx\\'" . tsx-ts-mode))

(defun duplicate-line-and-newline ()
  (interactive)
  (deactivate-mark)
  (duplicate-line)
  (next-line))

(global-set-key (kbd "C-x C-,") 'duplicate-line-and-newline)

(require 'multiple-cursors)

(global-set-key (kbd "C-S-c C-S-c") 'mc/edit-lines)

(global-set-key (kbd "C->") 'mc/mark-next-like-this)
(global-set-key (kbd "C-<") 'mc/mark-previous-like-this)
(global-set-key (kbd "C-c C-<") 'mc/mark-all-like-this)

(require 'ansi-color)

(defun my-colorize-compilation-buffer ()
  (let ((inhibit-read-only t))
    (ansi-color-apply-on-region compilation-filter-start (point))))

(add-hook 'compilation-filter-hook #'my-colorize-compilation-buffer)

;; Use go-ts-mode and display tabs as 4 spaces wide
(add-to-list 'auto-mode-alist '("\\.go\\'" . go-ts-mode))
(add-hook 'go-ts-mode-hook (lambda ()
                             (setq tab-width 4)
                             (setq go-ts-mode-indent-offset 4)))

;;; Org file
(setq org-agenda-files '("~/Note/org"))
(global-set-key (kbd "C-c c") 'org-agenda)


;;; init.el ends here