/*
 Licensed to the Apache Software Foundation (ASF) under one
 or more contributor license agreements.  See the NOTICE file
 distributed with this work for additional information
 regarding copyright ownership.  The ASF licenses this file
 to you under the Apache License, Version 2.0 (the
 "License"); you may not use this file except in compliance
 with the License.  You may obtain a copy of the License at

 http://www.apache.org/licenses/LICENSE-2.0

 Unless required by applicable law or agreed to in writing,
 software distributed under the License is distributed on an
 "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
 KIND, either express or implied.  See the License for the
 specific language governing permissions and limitations
 under the License.
 */

//
//  AppDelegate.swift
//  SampleApp
//
//  Replaces the cordova-ios 8 template's AppDelegate.swift (stamped in by
//  scripts/updateAppDelegate.sh). Keep the template's structure: the class is
//  declared in the generated AppDelegate.h and implemented here.
//
//  App-level setup (push, analytics, etc.) belongs in didFinishLaunching.
//  Link handling does NOT: under the scene lifecycle UIKit routes universal
//  links and URL schemes to SceneDelegate.swift instead.
//

import SingularCordovaSdk
import UIKit

@main
#if compiler(>=6.1)
@objc @implementation
#else
@_objcImplementation
#endif
extension AppDelegate {
    open override func application(_ application: UIApplication,
                                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Hand launch options (e.g. a push notification payload) to the plugin
        // before JS calls init().
        SingularCordovaSdk.launchOptions = launchOptions as [AnyHashable: Any]?
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }

    // From the cordova-ios 8 template: use the scene configured in Info.plist.
    open override func application(_ application: UIApplication,
                                   configurationForConnecting connectingSceneSession: UISceneSession,
                                   options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }
}
