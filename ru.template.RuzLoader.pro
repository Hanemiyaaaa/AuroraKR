TARGET = ru.template.RuzLoader

CONFIG += \
    auroraapp

PKGCONFIG += \

SOURCES += \
    src/main.cpp \

HEADERS += \

DISTFILES += \
    qml/NetworkManager.qml \
    rpm/ru.template.RuzLoader.spec \

AURORAAPP_ICONS = 86x86 108x108 128x128 172x172

CONFIG += auroraapp_i18n

TRANSLATIONS += \
    translations/ru.template.RuzLoader.ts \
    translations/ru.template.RuzLoader-ru.ts \
