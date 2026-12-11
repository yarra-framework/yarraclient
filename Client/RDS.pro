#-------------------------------------------------
#
# Project created by QtCreator 2011-12-12T17:01:16
#
#-------------------------------------------------

QT += core widgets gui xml svg

DEFINES += YARRA_APP_RDS
#DEFINES += NETLOGGER_DISABLE_DOMAIN_VALIDATION

TARGET    = RDS
TEMPLATE  = app
RESOURCES = rds.qrc
# RC_FILE is generated from rds.rc.in -- see the version resource block at the end.

INCLUDEPATH += qtsingleapplication/src
include(qtsingleapplication/src/qtsingleapplication.pri)

SOURCES += main.cpp \
        rds_configurationwindow.cpp \
        rds_runtimeinformation.cpp \
        rds_global.cpp \
        rds_operationwindow.cpp \
        rds_configuration.cpp \
        rds_network.cpp \
        rds_log.cpp \
        rds_raid.cpp \
        rds_processcontrol.cpp \
        rds_activitywindow.cpp \
        rds_debugwindow.cpp \
        rds_anonymizeVB17.cpp \
        rds_copydialog.cpp \
        rds_checksum.cpp \
        ../NetLogger/netlogger.cpp \
    rds_iconwindow.cpp \
    rds_exechelper.cpp \
    rds_mailbox.cpp \
    rds_mailboxwindow.cpp \
    rds_mailboxmessage.cpp

HEADERS  += rds_configurationwindow.h \
            rds_runtimeinformation.h \
            rds_global.h \
            rds_operationwindow.h \
            rds_configuration.h \
            rds_network.h \
            rds_log.h \
            rds_raid.h \
            rds_processcontrol.h \
            rds_activitywindow.h \
            rds_debugwindow.h \
            rds_anonymizeVB17.h \
            rds_copydialog.h \
            main.h \
            rds_checksum.h \
            ../NetLogger/netlogger.h \
            ../NetLogger/netlog_events.h \
    rds_iconwindow.h \
    rds_exechelper.h \
    rds_mailbox.h \
    rds_mailboxwindow.h \
    rds_mailboxmessage.h

FORMS    += rds_configurationwindow.ui \
            rds_operationwindow.ui \
            rds_activitywindow.ui \
            rds_debugwindow.ui \
            rds_copydialog.ui \
    rds_iconwindow.ui \
    rds_mailboxwindow.ui

#-------------------------------------------------
# Windows version resource (VERSIONINFO).
#
# rds.rc.in is expanded into OUT_PWD/rds.rc with the version parsed from
# RDS_VERSION in rds_global.h (single source of truth) and the git commit
# (suffixed -dirty if Client/ or NetLogger/ have uncommitted changes).
# QMAKE_SUBSTITUTES only rewrites rds.rc when its content changes, so the
# resource is recompiled exactly when the version or commit changes.
#-------------------------------------------------

# Version string, e.g. 0.66 or 0.65b2.1
RDS_HDR_LINES = $$cat($$PWD/rds_global.h)
RDS_VER_STR   = $$join(RDS_HDR_LINES)
RDS_VER_STR  ~= s/^.*$${LITERAL_HASH}defineRDS_VERSION//
RDS_VER_STR  ~= s/^[^0-9]*//
RDS_VER_STR  ~= s/[^0-9a-zA-Z.].*$//
isEmpty(RDS_VER_STR): error("Could not parse RDS_VERSION from rds_global.h")

# Numeric FILEVERSION a,b,c,d: letters act as separators (0.65b2.1 -> 0,65,2,1)
RDS_VER_PARTS = $$RDS_VER_STR
RDS_VER_PARTS ~= s/[a-zA-Z]+/./g
RDS_VER_PARTS = $$split(RDS_VER_PARTS, .)
RDS_VER_PARTS += 0 0 0 0
RDS_VER_NUM   = $$member(RDS_VER_PARTS, 0, 3)
RDS_VER_NUM   = $$join(RDS_VER_NUM, ",")

# Git commit + dirty flag
RDS_GIT_DESC = $$system(git -C $$system_quote($$PWD) rev-parse --short=7 HEAD 2>NUL)
isEmpty(RDS_GIT_DESC) {
    RDS_GIT_DESC = unknown
    warning("git not available; version resource will say 'git unknown'")
} else {
    RDS_GIT_DIRTY = $$system(git -C $$system_quote($$PWD) status --porcelain --untracked-files=no -- . ../NetLogger 2>NUL)
    !isEmpty(RDS_GIT_DIRTY): RDS_GIT_DESC = $${RDS_GIT_DESC}-dirty

    # Re-run qmake (cheap) when HEAD moves or the index changes...
    RDS_GIT_DIR = $$system(git -C $$system_quote($$PWD) rev-parse --absolute-git-dir 2>NUL)
    for(f, $$list(HEAD logs/HEAD index)) {
        exists($$RDS_GIT_DIR/$$f): QMAKE_INTERNAL_INCLUDED_FILES += $$RDS_GIT_DIR/$$f
    }
}
# ...and when any project source changes, so -dirty and RDS_VERSION stay current.
for(f, $$list($$SOURCES $$HEADERS $$FORMS)) {
    QMAKE_INTERNAL_INCLUDED_FILES += $$absolute_path($$f, $$PWD)
}

RDS_RC_ICON = $$PWD/rds.ico

rds_rc.input  = $$PWD/rds.rc.in
rds_rc.output = $$OUT_PWD/rds.rc
QMAKE_SUBSTITUTES += rds_rc
RC_FILE = $$OUT_PWD/rds.rc

message("RDS version resource: $$RDS_VER_STR ($$RDS_VER_NUM), git $$RDS_GIT_DESC")

include(../Other/sign.pri)
