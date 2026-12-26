//! Zero-dependency video bitrate, aspect-ratio resolution, and upfront credit helpers
//! maintained alongside [Vido Grid AI Video Generator](https://vidogridai.video/).
//!
//! ## Live Studio References
//! - [Vido Grid AI Video Generator](https://vidogridai.video/)
//! - [Text to Video Studio](https://vidogridai.video/text-to-video)
//! - [Image to Video Studio](https://vidogridai.video/image-to-video)
//! - [Supported Video & Image Models](https://vidogridai.video/models)

/// Computes target video bitrate in `kbps` to fit `duration_sec` inside `target_size_mb`.
pub fn estimate_target_bitrate_kbps(duration_sec: f64, target_size_mb: f64, audio_kbps: u32) -> u32 {
    if duration_sec <= 0.0 || target_size_mb <= 0.0 {
        return 0;
    }
    let total_kbits = target_size_mb * 8192.0 * 0.96;
    let video_kbps = (total_kbits / duration_sec) - (audio_kbps as f64);
    if video_kbps < 120.0 { 120 } else { video_kbps.floor() as u32 }
}

/// Returns net credits deducted for a clip (`0` if `succeeded` is `false`).
pub fn reconcile_credits(per_second_cost: u32, duration_sec: u32, succeeded: bool) -> u32 {
    if !succeeded { 0 } else { per_second_cost.saturating_mul(duration_sec.clamp(1, 15)) }
}
