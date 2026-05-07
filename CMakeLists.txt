cmake_minimum_required(VERSION 3.16)

project(WireMachineComponent VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(appWireMachineComponent
    main.cpp
)

qt_add_qml_module(appWireMachineComponent
    URI WireMachineComponent
    VERSION 1.0
    QML_FILES
        Main.qml
        QML_FILES MainLayout.qml
        QML_FILES MachineCard.qml
        QML_FILES MainProgressBar.qml
        QML_FILES SubProgressBar.qml
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appWireMachineComponent PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appWireMachineComponent
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appWireMachineComponent
    PRIVATE Qt6::Quick
)

include(GNUInstallDirs)
install(TARGETS appWireMachineComponent
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
