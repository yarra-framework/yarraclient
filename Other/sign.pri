#-------------------------------------------------
# Code signing for release builds.
#
# The scanner's Device Guard policy only runs binaries signed with the
# "Numaris/X IDEA Code" certificate, so release builds are signed right
# after linking (QMAKE_POST_LINK). Usage, in a .pro file:
#
#     include(../Other/sign.pri)
#
# Configured through environment variables, read when qmake runs (so re-run
# qmake after changing them), to keep machine paths and keys out of git:
#
#   YARRA_SIGN_PFX   path to the .pfx (signing is skipped if this is unset)
#   YARRA_SIGNTOOL   path to signtool.exe (default: signtool.exe on PATH)
#
# Set them system-wide (setx) or in Qt Creator under
# Projects > Build Environment. If YARRA_SIGN_PFX is set, signing errors
# fail the build rather than producing an unsigned exe.
#-------------------------------------------------

CONFIG(release, debug|release) {
    YARRA_SIGN_PFX = $$(YARRA_SIGN_PFX)
    YARRA_SIGNTOOL = $$(YARRA_SIGNTOOL)
    isEmpty(YARRA_SIGNTOOL): YARRA_SIGNTOOL = signtool.exe

    isEmpty(YARRA_SIGN_PFX) {
        message("$$TARGET: YARRA_SIGN_PFX not set; release build will NOT be signed")
    } else {
        !exists($$YARRA_SIGN_PFX): error("YARRA_SIGN_PFX points to a missing file: $$YARRA_SIGN_PFX")

        !isEmpty(QMAKE_POST_LINK): QMAKE_POST_LINK += $$escape_expand(\\n\\t)
        QMAKE_POST_LINK += $$shell_quote($$shell_path($$YARRA_SIGNTOOL)) sign /fd SHA256 \
                           /f $$shell_quote($$shell_path($$YARRA_SIGN_PFX)) $(DESTDIR_TARGET)

        message("$$TARGET: release build will be signed with $$YARRA_SIGN_PFX")
    }
}
