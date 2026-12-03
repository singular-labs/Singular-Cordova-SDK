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
//  SceneDelegate.swift
//  SampleApp
//
//  Forwards the scene universal-link entry points into the Singular plugin.
//
//  Under the scene lifecycle (cordova-ios 8) UIKit stops calling the
//  AppDelegate's application:continueUserActivity: and application:openURL:,
//  and strips the URL out of launchOptions. Links arrive here instead, so this
//  file holds the link entry points that used to live in AppDelegate.m.
//  App-level setup stays in AppDelegate.swift.
//

import Cordova
import SingularCordovaSdk
import UIKit

class SceneDelegate: CDVSceneDelegate {

    /// A link that launched the app arrives in `connectionOptions`, not in
    /// `launchOptions`. This is the same call as the warm path below: the plugin
    /// works out which case it is. Here it only stashes, because JS has not called
    /// init() yet and the SDK has no credentials to start with.
    override func scene(_ scene: UIScene,
                        willConnectTo session: UISceneSession,
                        options connectionOptions: UIScene.ConnectionOptions) {
        if let userActivity = connectionOptions.userActivities.first {
            log("willConnectTo - userActivity \(userActivity.webpageURL?.absoluteString ?? "nil")")
            SingularCordovaSdk.startSessionWithUserActivity(userActivity)
        } else {
            log("willConnectTo - no universal link")
        }

        // CDVSceneDelegate does not forward connectionOptions.userActivities
        // anywhere, which is why the launching activity has to be captured here.
        super.scene(scene, willConnectTo: session, options: connectionOptions)
    }

    /// Universal / Singular Links while the app is already running.
    override func scene(_ scene: UIScene, continue userActivity: NSUserActivity) {
        log("continueUserActivity - \(userActivity.webpageURL?.absoluteString ?? "nil")")
        SingularCordovaSdk.startSessionWithUserActivity(userActivity)

        super.scene(scene, continue: userActivity)
    }

    /// URL scheme links. CDVSceneDelegate's willConnectTo also routes the launching
    /// URL through here, so this covers both cold launch and warm resume.
    override func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
        let url = URLContexts.first?.url
        log("openURLContexts - \(url?.absoluteString ?? "nil")")
        if let url {
            SingularCordovaSdk.startSessionWithOpenUrl(url)
        }

        super.scene(scene, openURLContexts: URLContexts)
    }

    // Every override calls super: CDVSceneDelegate republishes these callbacks as
    // CDVPluginContinueUserActivityNotification for other plugins, and skipping
    // super would silently break them.

    private func log(_ message: String) {
        NSLog("[SingularScene] %@", message)
    }
}
