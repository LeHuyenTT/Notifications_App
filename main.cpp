#include <QGuiApplication>
#include <QObject>
#include <QQmlApplicationEngine>
#include <QQmlContext>

// include header file
#include "Common/constant.h"
#include "Logger/inc/logger.h"
#include "MVC/Controller/inc/NotiController.h"
#include "SocketIO/inc/NotiCtrl.h"

// STD Library
#include <iostream>

int main(int argc, char *argv[]) {
    QGuiApplication       app(argc, argv);
    QQmlApplicationEngine engine;

    // <======================== START BOOTING APP ========================>
    LOG(LogLevel::INFO, "Start app");

    // register object C++
    engine.rootContext()->setContextProperty("NotiController", NotiController::getInstance());
    engine.rootContext()->setContextProperty("NotiService", &NotiCtrl::getInstance());

    engine.load(QUrl(QStringLiteral("qrc:/main.qml")));

    return app.exec();
}
