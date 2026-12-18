import UIKit
import Capacitor

/// Bridge view controller for VoltOnce. Registers the app-local
/// VoltOnceBridgePlugin plugin before the page loads.
class ViewController: CAPBridgeViewController {
    override func capacitorDidLoad() {
        bridge?.registerPluginInstance(VoltOnceBridgePlugin())
    }
}
