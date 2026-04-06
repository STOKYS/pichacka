cmake_minimum_required(VERSION 3.16)

project(pichacka VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(apppichacka
    main.cpp
)

qt_add_qml_module(apppichacka
    URI pichacka
    QML_FILES
        Main.qml
        DayComponent.qml
        MonthComponent.qml
    RESOURCES qml.qrc
)

if(ANDROID)
    set_target_properties(apppichacka PROPERTIES
        QT_ANDROID_PACKAGE_SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/android"
        QT_ANDROID_PACKAGE_NAME "io.idk.apppichacka"
        QT_ANDROID_TARGET_SDK_VERSION 34
        QT_ANDROID_VERSION_CODE 10
        QT_ANDROID_VERSION_NAME "1.0"
    )
endif()

target_link_libraries(apppichacka
    PRIVATE Qt6::Quick
)

include(GNUInstallDirs)
install(TARGETS apppichacka
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
