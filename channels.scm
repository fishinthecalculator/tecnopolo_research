;; Guix channels for obtaining real Google Chrome (nonguix), plus the local guix channel.
;;
;; Canonical (for machines where gitlab.com works for guix's git):
;;   nonguix url = "https://gitlab.com/nonguix/nonguix"
;; In THIS environment guix time-machine gets HTTP 504 on the remote channel fetch, so we
;; point nonguix at a local clone (/tmp/nonguix-test) and pin guix to the installed commit.
;;
;; Usage:
;;   guix time-machine -C channels.scm -- shell google-chrome -- google-chrome --headless=new ...
;;
;; NOTE: google-chrome downloads the proprietary Chrome binary from dl.google.com.
;; Prefer the open routes first (ANAC BDNCP, TED, EUR-Lex) — see AGENTS.md §9.
(cons* (channel
        (name 'nonguix)
        (url "file:///tmp/nonguix-test")
        (commit "2bd10bd1021455050cd0889e265ed715b9c872d6")
        (introduction
         (make-channel-introduction
          "897c1a470da759236cc11798f4e0a5f7d4d59fbc"
          (openpgp-fingerprint
           "2A39 3FFF 68F4 EF7A 3D29  12AF 6F51 20A0 22FB B2D5"))))
       (list (channel
              (name 'guix)
              (url "https://git.guix.gnu.org/guix.git")
              (branch "master")
              (commit "5ceffb60e55b86920fd720817dd24b0e1f900ac1")
              (introduction
               (make-channel-introduction
                "9edb3f66fd807b096b48283debdcddccfea34bad"
                (openpgp-fingerprint
                 "BBB0 2DDF 2CEA F6A8 0D1D  E643 A2A0 6DF2 A33A 54FA"))))))
