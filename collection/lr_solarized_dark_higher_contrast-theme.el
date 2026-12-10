;; -*- lexical-binding: t; -*-

(deftheme lr_solarized_dark_higher_contrast "Solarized Dark Higher Contrast theme, generated from the Solarized Dark Higher Contrast terminal profile")

(let* ((class '((class color) (min-colors 89)))
       (solarized_dark_higher_contrast-colors
        '(
          (bg           . "#001e27")
          (fg           . "#9cc2c3")
          (cursor       . "#f34b00")
          (cursor-txt   . "#001e27")
          (selection    . "#003748")
          (black        . "#003748")
          (grey         . "#006488")
          (red          . "#d11c24")
          (green        . "#6cbe6c")
          (yellow       . "#f34b00")
          (brown        . "#006488")
          (blue         . "#2176c7")
          (magenta      . "#c61c6f")
          (cyan         . "#259286")
          (white        . "#9cc2c3")
          (bg-1         . "#003748")
          (bg+1         . "#003748")
          (bg+2         . "#003748")
          (bg+3         . "#003748")
          (bg+4         . "#003748")
          (red-1        . "#d11c24")
          (red+1        . "#f5163b")
          (fg+1         . "#9cc2c3")
          (fg+2         . "#9cc2c3")
          (niagara-2    . "#003748")
          (niagara-1    . "#003748")
          (niagara      . "#2176c7")
          (quartz       . "#259286")
          (wisteria     . "#c61c6f")
          ))

       ;; Helper to safely get color or 'unspecified
       (safe-get-color (lambda (key) (or (cdr (assoc key solarized_dark_higher_contrast-colors)) 'unspecified))))

  (custom-theme-set-variables
   'lr_solarized_dark_higher_contrast
   '(frame-background-mode (quote dark)))

    (custom-theme-set-faces 'lr_solarized_dark_higher_contrast

   ;; Basic faces
   `(default                                 ((,class :background ,(funcall safe-get-color 'bg) :foreground ,(funcall safe-get-color 'fg))))
   `(cursor                                  ((,class :background ,(funcall safe-get-color 'cursor) :foreground ,(funcall safe-get-color 'cursor-txt))))
   `(region                                  ((,class :background ,(funcall safe-get-color 'selection))))
   `(highlight                               ((,class :background ,(funcall safe-get-color 'selection))))
   `(fringe                                  ((,class :background ,(funcall safe-get-color 'bg))))
   `(minibuffer-prompt                       ((,class :foreground ,(funcall safe-get-color 'yellow) :weight bold)))

   ;; Line number faces - main color for current line
   `(line-number                             ((,class :foreground ,(funcall safe-get-color 'grey) :inherit default)))
   `(line-number-current-line                ((,class :foreground ,(funcall safe-get-color 'yellow) :inherit default :weight bold)))
   `(line-number-major-tick                  ((,class :foreground ,(funcall safe-get-color 'grey) :inherit default)))
   `(line-number-minor-tick                  ((,class :foreground ,(funcall safe-get-color 'grey) :inherit default)))

   ;; Font lock faces - carefully tuned for Gruber-darker style
   `(font-lock-bracket-face                  ((,class :foreground ,(funcall safe-get-color 'fg))))
   `(font-lock-builtin-face                  ((,class :foreground ,(funcall safe-get-color 'yellow))))
   `(font-lock-comment-face                  ((,class :foreground ,(funcall safe-get-color 'brown) :slant italic)))
   `(font-lock-comment-delimiter-face        ((,class :foreground ,(funcall safe-get-color 'brown))))
   `(font-lock-constant-face                 ((,class :foreground ,(funcall safe-get-color 'blue))))
   `(font-lock-delimiter-face                ((,class :foreground ,(funcall safe-get-color 'fg))))
   `(font-lock-doc-face                      ((,class :foreground ,(funcall safe-get-color 'brown) :slant italic)))
   `(font-lock-doc-string-face               ((,class :foreground ,(funcall safe-get-color 'brown) :slant italic)))
   `(font-lock-doc-markup-face               ((,class :foreground ,(funcall safe-get-color 'brown) :weight bold)))
   `(font-lock-function-call-face            ((,class :foreground ,(funcall safe-get-color 'magenta) :weight bold)))
   `(font-lock-function-name-face            ((,class :foreground ,(funcall safe-get-color 'magenta))))
   `(font-lock-keyword-face                  ((,class :foreground ,(funcall safe-get-color 'yellow) :weight bold)))
   `(font-lock-negation-char-face            ((,class :foreground ,(funcall safe-get-color 'yellow))))
   `(font-lock-number-face                   ((,class :foreground ,(funcall safe-get-color 'fg))))
   `(font-lock-operator-face                 ((,class :foreground ,(funcall safe-get-color 'fg))))
   `(font-lock-preprocessor-face             ((,class :foreground ,(funcall safe-get-color 'blue))))
   `(font-lock-property-name-face            ((,class :foreground ,(funcall safe-get-color 'blue))))
   `(font-lock-punctuation-face              ((,class :foreground ,(funcall safe-get-color 'brown))))
   `(font-lock-regexp-grouping-backreference ((,class :foreground ,(funcall safe-get-color 'brown))))
   `(font-lock-regexp-grouping-backslash     ((,class :foreground ,(funcall safe-get-color 'brown))))
   `(font-lock-regexp-grouping-construct     ((,class :foreground ,(funcall safe-get-color 'brown))))
   `(font-lock-reference-face                ((,class :foreground ,(funcall safe-get-color 'blue))))
   `(font-lock-string-face                   ((,class :foreground ,(funcall safe-get-color 'green))))
   `(font-lock-type-face                     ((,class :foreground ,(funcall safe-get-color 'quartz) :weight bold)))
   `(font-lock-variable-name-face            ((,class :foreground ,(funcall safe-get-color 'fg))))
   `(font-lock-variable-use-face             ((,class :foreground ,(funcall safe-get-color 'fg))))
   `(font-lock-warning-face                  ((,class :foreground ,(funcall safe-get-color 'red) :weight bold)))

   ;; Modeline faces - Gruber-darker style
   `(mode-line                               ((,class :background ,(funcall safe-get-color 'bg) :foreground ,(funcall safe-get-color 'fg))))
   `(mode-line-inactive                      ((,class :background ,(funcall safe-get-color 'bg))))
   `(mode-line-highlight                     ((,class :background ,(funcall safe-get-color 'yellow) :weight bold)))
   `(mode-line-emphasis                      ((,class :weight bold)))
   `(mode-line-buffer-id                     ((,class :foreground ,(funcall safe-get-color 'yellow) :weight bold)))

   ;; Whitespace
   `(whitespace-space                        ((,class :background ,(funcall safe-get-color 'bg) :foreground ,(funcall safe-get-color 'black))))
   `(whitespace-tab                          ((,class :background ,(funcall safe-get-color 'bg) :foreground ,(funcall safe-get-color 'black))))
   `(whitespace-hspace                       ((,class :background ,(funcall safe-get-color 'bg) :foreground ,(funcall safe-get-color 'black))))
   `(whitespace-line                         ((,class :background ,(funcall safe-get-color 'grey) :foreground ,(funcall safe-get-color 'red))))
   `(whitespace-newline                      ((,class :background ,(funcall safe-get-color 'bg) :foreground ,(funcall safe-get-color 'black))))
   `(whitespace-trailing                     ((,class :background ,(funcall safe-get-color 'red) :foreground ,(funcall safe-get-color 'red))))
   `(whitespace-empty                        ((,class :background ,(funcall safe-get-color 'yellow) :foreground ,(funcall safe-get-color 'yellow))))
   `(whitespace-indentation                  ((,class :background ,(funcall safe-get-color 'yellow) :foreground ,(funcall safe-get-color 'red))))
   `(whitespace-space-after-tab              ((,class :background ,(funcall safe-get-color 'yellow) :foreground ,(funcall safe-get-color 'yellow))))
   `(whitespace-space-before-tab             ((,class :background ,(funcall safe-get-color 'grey) :foreground ,(funcall safe-get-color 'black))))

   ;; Basic Coloring (additional)
   `(border                                  ((,class :background ,(funcall safe-get-color 'bg-1) :foreground ,(funcall safe-get-color 'bg+2))))
   `(vertical-border                         ((,class :foreground ,(funcall safe-get-color 'bg+2))))
   `(link                                    ((,class :foreground ,(funcall safe-get-color 'niagara) :underline t)))
   `(link-visited                            ((,class :foreground ,(funcall safe-get-color 'wisteria) :underline t)))
   `(match                                   ((,class :background ,(funcall safe-get-color 'bg+4))))
   `(shadow                                  ((,class :foreground ,(funcall safe-get-color 'bg+4))))
   `(secondary-selection                     ((,class :background ,(funcall safe-get-color 'bg+3))))
   `(trailing-whitespace                     ((,class :foreground ,(funcall safe-get-color 'black) :background ,(funcall safe-get-color 'red))))
   `(tooltip                                 ((,class :background ,(funcall safe-get-color 'bg+4) :foreground ,(funcall safe-get-color 'white))))

   ;; Compilation
   `(compilation-info                        ((,class :foreground ,(funcall safe-get-color 'green))))
   `(compilation-warning                     ((,class :foreground ,(funcall safe-get-color 'brown) :weight bold)))
   `(compilation-error                       ((,class :foreground ,(funcall safe-get-color 'red+1))))
   `(compilation-mode-line-fail              ((,class :foreground ,(funcall safe-get-color 'red) :weight bold)))
   `(compilation-mode-line-exit              ((,class :foreground ,(funcall safe-get-color 'green) :weight bold)))

   ;; Completion
   `(completions-annotations                 ((,class :inherit shadow)))

   ;; Custom
   `(custom-state                            ((,class :foreground ,(funcall safe-get-color 'green))))

   ;; Diff
   `(diff-removed                            ((,class :foreground ,(funcall safe-get-color 'red+1) :background unspecified)))
   `(diff-added                              ((,class :foreground ,(funcall safe-get-color 'green) :background unspecified)))

   ;; Dired + DiredFL
   `(dired-directory                         ((,class :foreground ,(funcall safe-get-color 'blue) :weight bold)))
   `(dired-header                            ((,class :foreground ,(funcall safe-get-color 'blue) :weight bold)))
   `(dired-ignored                           ((,class :foreground ,(funcall safe-get-color 'quartz))))
   `(dired-flagged                           ((,class :foreground ,(funcall safe-get-color 'red) :weight bold)))
   `(dired-mark                              ((,class :foreground ,(funcall safe-get-color 'yellow) :weight bold)))
   `(dired-marked                            ((,class :foreground ,(funcall safe-get-color 'yellow) :weight bold)))
   `(diredfl-dir-heading                     ((,class :foreground ,(funcall safe-get-color 'blue) :background unspecified :weight bold)))
   `(diredfl-dir-name                        ((,class :foreground ,(funcall safe-get-color 'quartz) :background unspecified :weight bold)))
   `(diredfl-file-name                       ((,class :foreground ,(funcall safe-get-color 'fg) :background unspecified)))
   `(diredfl-file-suffix                     ((,class :foreground ,(funcall safe-get-color 'grey) :background unspecified)))
   `(diredfl-dir-priv                        ((,class :foreground ,(funcall safe-get-color 'yellow) :background unspecified)))
   `(diredfl-exec-priv                       ((,class :foreground ,(funcall safe-get-color 'magenta) :background unspecified)))
   `(diredfl-other-priv                      ((,class :foreground ,(funcall safe-get-color 'grey) :background unspecified)))
   `(diredfl-rare-priv                       ((,class :foreground ,(funcall safe-get-color 'grey) :background unspecified)))
   `(diredfl-read-priv                       ((,class :foreground ,(funcall safe-get-color 'quartz) :background unspecified)))
   `(diredfl-link-priv                       ((,class :foreground ,(funcall safe-get-color 'grey) :background unspecified)))
   `(diredfl-no-priv                         ((,class :foreground ,(funcall safe-get-color 'grey) :background unspecified)))
   `(diredfl-write-priv                      ((,class :foreground ,(funcall safe-get-color 'yellow) :background unspecified)))
   `(diredfl-date-time                       ((,class :foreground ,(funcall safe-get-color 'yellow) :background unspecified)))
   `(diredfl-number                          ((,class :foreground ,(funcall safe-get-color 'quartz) :background unspecified)))
   `(diredfl-deletion                        ((,class :foreground ,(funcall safe-get-color 'red) :background unspecified :weight bold)))
   `(diredfl-deletion-file-name              ((,class :foreground ,(funcall safe-get-color 'red) :background unspecified :weight bold)))
   `(diredfl-ignored-file-name               ((,class :foreground ,(funcall safe-get-color 'grey) :background unspecified)))
   `(diredfl-symlink                         ((,class :foreground ,(funcall safe-get-color 'magenta) :background unspecified)))
   `(diredfl-flag-mark                       ((,class :foreground ,(funcall safe-get-color 'magenta) :background unspecified :weight bold)))
   `(diredfl-flag-mark-line                  ((,class :foreground ,(funcall safe-get-color 'magenta) :background unspecified :weight bold)))

   `(diredfl-executable-tag                 ((,class :foreground ,(funcall safe-get-color 'green) :background unspecified)))
   `(diredfl-tagged-autofile-name           ((,class :foreground ,(funcall safe-get-color 'magenta) :background unspecified)))
   `(diredfl-autofile-name                  ((,class :foreground ,(funcall safe-get-color 'magenta) :background unspecified)))
   `(diredfl-compressed-file-name           ((,class :foreground ,(funcall safe-get-color 'yellow) :background unspecified)))
   `(diredfl-compressed-file-suffix         ((,class :foreground ,(funcall safe-get-color 'grey) :background unspecified)))

   ;; Ido
   `(ido-first-match                         ((,class :foreground ,(funcall safe-get-color 'yellow))))
   `(ido-only-match                          ((,class :foreground ,(funcall safe-get-color 'brown) :weight bold)))
   `(ido-subdir                              ((,class :foreground ,(funcall safe-get-color 'niagara) :weight bold)))

   ;; Info
   `(info-xref                               ((,class :foreground ,(funcall safe-get-color 'niagara))))
   `(info-visited                            ((,class :foreground ,(funcall safe-get-color 'wisteria))))

   ;; Line Highlighting
   `(highlight-current-line-face             ((,class :background ,(funcall safe-get-color 'bg+1))))

   ;; Magit
   `(magit-branch                            ((,class :foreground ,(funcall safe-get-color 'niagara))))
   `(magit-diff-hunk-header                  ((,class :background ,(funcall safe-get-color 'bg+2))))
   `(magit-diff-file-header                  ((,class :background ,(funcall safe-get-color 'bg+4))))
   `(magit-log-sha1                          ((,class :foreground ,(funcall safe-get-color 'red+1))))
   `(magit-log-author                        ((,class :foreground ,(funcall safe-get-color 'brown))))
   `(magit-log-head-label-remote             ((,class :foreground ,(funcall safe-get-color 'green) :background ,(funcall safe-get-color 'bg+1))))
   `(magit-log-head-label-local              ((,class :foreground ,(funcall safe-get-color 'niagara) :background ,(funcall safe-get-color 'bg+1))))
   `(magit-log-head-label-tags               ((,class :foreground ,(funcall safe-get-color 'yellow) :background ,(funcall safe-get-color 'bg+1))))
   `(magit-log-head-label-head               ((,class :foreground ,(funcall safe-get-color 'fg) :background ,(funcall safe-get-color 'bg+1))))
   `(magit-item-highlight                    ((,class :background ,(funcall safe-get-color 'bg+1))))
   `(magit-tag                               ((,class :foreground ,(funcall safe-get-color 'yellow) :background ,(funcall safe-get-color 'bg))))
   `(magit-blame-heading                     ((,class :background ,(funcall safe-get-color 'bg+1) :foreground ,(funcall safe-get-color 'fg))))

   ;; Search
   `(isearch                                 ((,class :foreground ,(funcall safe-get-color 'black) :background ,(funcall safe-get-color 'fg+2))))
   `(isearch-fail                            ((,class :foreground ,(funcall safe-get-color 'black) :background ,(funcall safe-get-color 'red))))
   `(isearch-lazy-highlight-face             ((,class :foreground ,(funcall safe-get-color 'fg+1) :background ,(funcall safe-get-color 'niagara-1))))

   ;; Sh
   `(sh-quoted-exec                          ((,class :foreground ,(funcall safe-get-color 'red+1))))

   ;; Show Paren
   `(show-paren-match-face                   ((,class :background ,(funcall safe-get-color 'bg+4))))
   `(show-paren-mismatch-face                ((,class :background ,(funcall safe-get-color 'red-1))))

   ;; company-mode
   `(company-tooltip                         ((,class :foreground ,(funcall safe-get-color 'fg) :background ,(funcall safe-get-color 'bg+1))))
   `(company-tooltip-annotation              ((,class :foreground ,(funcall safe-get-color 'brown) :background ,(funcall safe-get-color 'bg+1))))
   `(company-tooltip-annotation-selection    ((,class :foreground ,(funcall safe-get-color 'brown) :background ,(funcall safe-get-color 'bg-1))))
   `(company-tooltip-selection               ((,class :foreground ,(funcall safe-get-color 'fg) :background ,(funcall safe-get-color 'bg-1))))
   `(company-tooltip-mouse                   ((,class :background ,(funcall safe-get-color 'bg-1))))
   `(company-tooltip-common                  ((,class :foreground ,(funcall safe-get-color 'green))))
   `(company-tooltip-common-selection        ((,class :foreground ,(funcall safe-get-color 'green))))
   `(company-scrollbar-fg                    ((,class :background ,(funcall safe-get-color 'bg-1))))
   `(company-scrollbar-bg                    ((,class :background ,(funcall safe-get-color 'bg+2))))
   `(company-preview                         ((,class :background ,(funcall safe-get-color 'green))))
   `(company-preview-common                  ((,class :foreground ,(funcall safe-get-color 'green) :background ,(funcall safe-get-color 'bg-1))))

   ;; Orderless
   `(orderless-match-face-0                  ((,class :foreground ,(funcall safe-get-color 'yellow))))
   `(orderless-match-face-1                  ((,class :foreground ,(funcall safe-get-color 'green))))
   `(orderless-match-face-2                  ((,class :foreground ,(funcall safe-get-color 'brown))))
   `(orderless-match-face-3                  ((,class :foreground ,(funcall safe-get-color 'quartz))))

))



(provide-theme 'lr_solarized_dark_higher_contrast)
