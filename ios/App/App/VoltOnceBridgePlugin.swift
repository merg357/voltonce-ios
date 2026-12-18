import Foundation
import UIKit
import WebKit
import Capacitor
import StoreKit

/// VoltOnceBridgePlugin — iOS counterpart of the Android shell's native
/// surface for VoltOnce: Electrician Calc: `AndroidBridge` (setSubScreen,
/// openStore for the cross-promo card, getInstallInfo) + `ReviewBridge`
/// (Play In-App Review). A document-start user script defines these
/// objects with the exact JS-facing names/signatures the shipped web
/// core calls. VoltOnce is a $0.99 PAID-UPFRONT app with NO in-app
/// purchases: the filed Android core carries no billing surface at all
/// (billing-string sweep of the signed AAB/APK: pro_unlock / BILLING /
/// billingclient / BillingBridge all 0), so this plugin ships NO
/// StoreKit purchase code and NO BillingBridge — there is nothing to
/// buy, restore, or unlock; every calculator is included.
/// openStore hands a sibling's package to the App Store: the sibling
/// names are not bundle IDs on iOS, so the native side opens an App
/// Store search for the sibling's slug (the RuckLog/RentLog pattern);
/// our own package maps to SKStoreReviewController like the Android
/// review fallback. ReviewBridge.requestReview maps to
/// SKStoreReviewController, with the result pushed through
/// `window.__onReviewResult` like the Android shell. Safe-area insets
/// are pushed through `window.__setInsets`, mirroring the Android
/// shell's CSS-var transport. `getInstallInfo` returns this install's
/// first-launch timestamp for both fields (the core does not call it
/// today; kept for contract parity with the Android shell).
@objc(VoltOnceBridgePlugin)
public class VoltOnceBridgePlugin: CAPPlugin, CAPBridgedPlugin {

    public let identifier = "VoltOnceBridgePlugin"
    public let jsName = "VoltOnceBridge"
    public let pluginMethods: [CAPPluginMethod] = [
        CAPPluginMethod(name: "openStore", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "reviewRequest", returnType: CAPPluginReturnPromise)
    ]

    private static let shimJS = #"""
(function(){
  if (window.AndroidBridge) return;
  function plugin(){ return window.Capacitor && window.Capacitor.Plugins && window.Capacitor.Plugins.VoltOnceBridge; }
  function callNative(name, opts){ var p = plugin(); if (p && p[name]) { try { var r = p[name](opts || {}); if (r && r.catch) r.catch(function(){}); } catch(e){} } }
  var fiKey = 'voltonce_ios_first_install';
  var fi = 0;
  try { fi = parseInt(localStorage.getItem(fiKey) || '0', 10) || 0; if (!fi) { fi = Date.now(); localStorage.setItem(fiKey, String(fi)); } } catch(e){ fi = Date.now(); }
  window.__voInstallInfo = JSON.stringify({firstInstallTime: fi, lastUpdateTime: fi});
  window.AndroidBridge = {
    setSubScreen: function(sub){ window.__voSubScreen = sub; },
    openStore: function(pkg){ callNative('openStore', {pkg: pkg || ''}); },
    getInstallInfo: function(){ return window.__voInstallInfo; }
  };
  window.Android = window.AndroidBridge;
  window.ReviewBridge = {
    requestReview: function(){ callNative('reviewRequest', {}); }
  };
  // Safe-area insets -> the page's __setInsets transport (Android parity).
  function probeInsets(){ try {
    var d = document.createElement('div');
    d.style.cssText = 'position:fixed;top:0;left:0;width:0;visibility:hidden;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)';
    (document.documentElement || document.body).appendChild(d);
    var cs = getComputedStyle(d);
    var t = parseFloat(cs.paddingTop) || 0, b = parseFloat(cs.paddingBottom) || 0;
    d.remove();
    if (window.__setInsets) window.__setInsets(Math.round(t), Math.round(b));
  } catch(e){} }
  document.addEventListener('DOMContentLoaded', function(){ probeInsets(); setTimeout(probeInsets, 600); });
  window.addEventListener('resize', probeInsets);
})();
"""#

    override public func load() {
        if let webView = bridge?.webView {
            webView.configuration.userContentController.addUserScript(
                WKUserScript(source: VoltOnceBridgePlugin.shimJS, injectionTime: .atDocumentStart, forMainFrameOnly: true))
        }
        NotificationCenter.default.addObserver(self, selector: #selector(appDidBecomeActive),
                                               name: UIApplication.didBecomeActiveNotification, object: nil)
    }

    @objc private func appDidBecomeActive() {
        eval("window.__onNativeResume&&window.__onNativeResume()")
    }

    private func eval(_ js: String) {
        DispatchQueue.main.async { [weak self] in
            self?.bridge?.webView?.evaluateJavaScript(js, completionHandler: nil)
        }
    }

    // MARK: - AndroidBridge.openStore (cross-promo card)

    @objc func openStore(_ call: CAPPluginCall) {
        let pkg = call.getString("pkg") ?? ""
        DispatchQueue.main.async {
            if pkg == Bundle.main.bundleIdentifier {
                if let scene = self.bridge?.viewController?.view.window?.windowScene {
                    SKStoreReviewController.requestReview(in: scene)
                }
            } else if !pkg.isEmpty {
                let term = pkg.split(separator: ".").last.map(String.init) ?? pkg
                if let url = URL(string: "https://apps.apple.com/search?term=\(term)") {
                    UIApplication.shared.open(url, options: [:], completionHandler: nil)
                }
            }
        }
        call.resolve()
    }

    // MARK: - ReviewBridge (gated in-app review prompt)

    @objc func reviewRequest(_ call: CAPPluginCall) {
        DispatchQueue.main.async { [weak self] in
            if let scene = self?.bridge?.viewController?.view.window?.windowScene {
                SKStoreReviewController.requestReview(in: scene)
            }
            self?.eval("window.__onReviewResult&&window.__onReviewResult(true)")
        }
        call.resolve()
    }
}
