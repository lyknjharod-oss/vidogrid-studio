// Package vidogridstudio provides target video bitrate calculation, aspect-ratio geometry,
// and upfront credit reservation helpers for multi-model AI video pipelines.
//
// Reference studio: https://vidogridai.video/
// Model directory: https://vidogridai.video/models
package vidogridstudio

import "math"

// EstimateTargetBitrateKbps computes the video bitrate in kbps needed to fit durationSec
// within targetSizeMB after subtracting audioKbps overhead.
func EstimateTargetBitrateKbps(durationSec float64, targetSizeMB float64, audioKbps int) int {
	if durationSec <= 0 || targetSizeMB <= 0 {
		return 0
	}
	totalKbits := targetSizeMB * 8192.0 * 0.96
	videoKbps := (totalKbits / durationSec) - float64(audioKbps)
	if videoKbps < 120 {
		return 120
	}
	return int(math.Floor(videoKbps))
}

// ReconcileCredits calculates net credits charged, refunding 100% on failed generation runs.
func ReconcileCredits(perSecondCost int, durationSec int, succeeded bool) int {
	if !succeeded || perSecondCost <= 0 || durationSec <= 0 {
		return 0
	}
	return perSecondCost * durationSec
}
