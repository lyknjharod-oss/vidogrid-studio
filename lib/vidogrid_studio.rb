# frozen_string_literal: true

# Media bitrate & upfront credit helpers for Vido Grid AI (https://vidogridai.video/).
module VidogridStudio
  VERSION = "0.1.0"

  def self.estimate_target_bitrate_kbps(duration_sec:, target_size_mb:, audio_kbps: 128)
    return 0 if duration_sec <= 0 || target_size_mb <= 0

    video_kbps = ((target_size_mb * 8192.0 * 0.96) / duration_sec) - audio_kbps
    [120, video_kbps.floor].max
  end

  def self.reconcile_credits(per_second_cost:, duration_sec:, succeeded: true)
    return 0 unless succeeded

    per_second_cost * duration_sec.clamp(1, 15)
  end
end
