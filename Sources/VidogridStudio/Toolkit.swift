import Foundation

public enum VidogridStudioToolkit {
    public static func estimateTargetBitrateKbps(durationSec: Double, targetSizeMB: Double, audioKbps: Int = 128) -> Int {
        guard durationSec > 0, targetSizeMB > 0 else { return 0 }
        let videoKbps = ((targetSizeMB * 8192.0 * 0.96) / durationSec) - Double(audioKbps)
        return max(120, Int(floor(videoKbps)))
    }

    public static func reconcileCredits(perSecondCost: Int, durationSec: Int, succeeded: Bool) -> Int {
        guard succeeded else { return 0 }
        return max(0, perSecondCost * min(15, max(1, durationSec)))
    }
}
