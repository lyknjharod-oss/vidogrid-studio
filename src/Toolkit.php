<?php
declare(strict_types=1);

namespace VidogridStudio;

final class Toolkit
{
    public static function estimateTargetBitrateKbps(float $durationSec, float $targetSizeMb, int $audioKbps = 128): int
    {
        if ($durationSec <= 0.0 || $targetSizeMb <= 0.0) {
            return 0;
        }
        $videoKbps = (($targetSizeMb * 8192.0 * 0.96) / $durationSec) - $audioKbps;
        return max(120, (int) floor($videoKbps));
    }

    public static function reconcileCredits(int $perSecondCost, int $durationSec, bool $succeeded): int
    {
        return $succeeded ? max(0, $perSecondCost * min(15, max(1, $durationSec))) : 0;
    }
}
