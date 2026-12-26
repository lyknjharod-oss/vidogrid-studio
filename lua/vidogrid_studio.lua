local M = {}

function M.estimate_target_bitrate_kbps(duration_sec, target_size_mb, audio_kbps)
  audio_kbps = audio_kbps or 128
  if duration_sec <= 0 or target_size_mb <= 0 then return 0 end
  local v = math.floor(((target_size_mb * 8192.0 * 0.96) / duration_sec) - audio_kbps)
  if v < 120 then return 120 end
  return v
end

function M.reconcile_credits(per_second_cost, duration_sec, succeeded)
  if not succeeded then return 0 end
  local d = math.max(1, math.min(15, duration_sec))
  return per_second_cost * d
end

return M
