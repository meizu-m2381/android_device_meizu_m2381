/* SPDX-License-Identifier: Apache-2.0 */
package com.android.server.m2381;

public final class RefreshRateLockPolicyTest {
    private static void expect(boolean expected, boolean actual, String label) {
        if (actual != expected) {
            throw new AssertionError(label + ": expected " + expected + ", got " + actual);
        }
    }

    public static void main(String[] args) {
        final float defPeak = 120f;
        final float maxHz = 144f;

        // Standard peak refresh rates with VRR enabled (min=0).
        expect(false, RefreshRateLockPolicy.shouldDisableSwitching(60f, 0f, defPeak, maxHz, false, false), "60Hz");
        expect(false, RefreshRateLockPolicy.shouldDisableSwitching(90f, 0f, defPeak, maxHz, false, false), "90Hz");
        expect(false, RefreshRateLockPolicy.shouldDisableSwitching(120f, 0f, defPeak, maxHz, false, false), "120Hz");
        expect(true, RefreshRateLockPolicy.shouldDisableSwitching(144f, 0f, defPeak, maxHz, false, false), "144Hz");
        expect(true, RefreshRateLockPolicy.shouldDisableSwitching(144.00002f, 0f, defPeak, maxHz, false, false), "144.00002Hz");

        // Unset (NaN / <0) falls back to defaultPeakRefreshRate (120Hz); 0 / +Infinity unlocks peak to max (144Hz).
        expect(false, RefreshRateLockPolicy.shouldDisableSwitching(Float.NaN, 0f, defPeak, maxHz, false, false), "NaN peak");
        expect(false, RefreshRateLockPolicy.shouldDisableSwitching(-1f, 0f, defPeak, maxHz, false, false), "negative peak");
        expect(true, RefreshRateLockPolicy.shouldDisableSwitching(0f, 0f, defPeak, maxHz, false, false), "0 peak (unlimited)");
        expect(true, RefreshRateLockPolicy.shouldDisableSwitching(Float.POSITIVE_INFINITY, 0f, defPeak, maxHz, false, false), "+Inf peak");

        // Min refresh rate at or above 144Hz (or +Infinity) forces > 120.5Hz even when peak is lower.
        expect(true, RefreshRateLockPolicy.shouldDisableSwitching(120f, 144f, defPeak, maxHz, false, false), "min 144Hz");
        expect(true, RefreshRateLockPolicy.shouldDisableSwitching(120f, Float.POSITIVE_INFINITY, defPeak, maxHz, false, false), "+Inf min");
        expect(false, RefreshRateLockPolicy.shouldDisableSwitching(120f, Float.NaN, defPeak, maxHz, false, false), "NaN min");
        expect(false, RefreshRateLockPolicy.shouldDisableSwitching(120f, 120f, defPeak, maxHz, false, false), "fixed 120Hz");

        // Battery saver disables locking regardless of peak/min settings.
        expect(false, RefreshRateLockPolicy.shouldDisableSwitching(144f, 0f, defPeak, maxHz, true, false), "144Hz low power");
        expect(false, RefreshRateLockPolicy.shouldDisableSwitching(144f, 144f, defPeak, maxHz, true, false), "min 144Hz low power");

        // Doze / AOD disables locking so the panel can drop to 60Hz, and restores on wake.
        expect(false, RefreshRateLockPolicy.shouldDisableSwitching(144f, 0f, defPeak, maxHz, false, true), "144Hz dozing");
        expect(false, RefreshRateLockPolicy.shouldDisableSwitching(144f, 144f, defPeak, maxHz, false, true), "min 144Hz dozing");
        expect(true, RefreshRateLockPolicy.shouldDisableSwitching(144f, 0f, defPeak, maxHz, false, false), "144Hz awake");

        System.out.println("RefreshRateLockPolicyTest: all 18 cases passed");
    }
}
