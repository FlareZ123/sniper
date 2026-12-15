"""Deterministic sanity checks for the Gaussian graph visibility proof.

These tests check algebraic constants and representative trough witnesses. They
are not a replacement for the analytic argument in independent-review-B-agent18.md.
"""
import math
import unittest


def h(x, a, b, lam):
    return (a * math.cos(lam * x) + b * math.sin(lam * x)) / lam


def hp(x, a, b, lam):
    return -a * math.sin(lam * x) + b * math.cos(lam * x)


def f(x, a, b, lam, slope):
    return h(x, a, b, lam) - slope * x


class GaussianGraphVisibilityReviewTests(unittest.TestCase):
    def test_covariance_and_gradient_identity(self):
        lam = 1.7
        for x, y in ((0.1, 0.4), (-0.3, 0.8), (1.2, 1.7)):
            lhs = (math.cos(lam*x)*math.cos(lam*y)
                   + math.sin(lam*x)*math.sin(lam*y)) / lam**2
            self.assertAlmostEqual(lhs, math.cos(lam*(x-y)) / lam**2)
        for a, b in ((0.3, -0.8), (-1.1, 0.2), (2.0, 0.7)):
            self.assertAlmostEqual(hp(0.0, a, b, lam), b)

    def test_low_frequency_derivative_bound(self):
        a, b, slope, length, lam = 1.2, -0.7, 0.5, 1.0, 1e-4
        bound = abs(a)*lam*length + 0.5*abs(b)*(lam*length)**2
        for i in range(1001):
            x = length*i/1000
            self.assertLessEqual(abs(hp(x, a, b, lam)-b), bound+1e-12)
            self.assertLess(hp(x, a, b, lam)-slope, 0.0)

    def test_high_frequency_trough_witness(self):
        slope, length = 0.5, 1.0
        lam = 32.0*math.pi/length
        period = 2.0*math.pi/lam
        for radius in (math.pi*slope, 1.5*math.pi*slope, 2.0*math.pi*slope):
            for delta in (-math.pi/3, -math.pi/6, 0.0, math.pi/6, math.pi/3):
                theta = 0.37
                x = (1.5*math.pi + delta - theta + 2.0*math.pi*2)/lam
                self.assertGreater(x, 0.0)
                self.assertLess(x+period, length)
                a, b = radius*math.sin(theta), radius*math.cos(theta)
                y = x + (math.pi-delta)/lam
                self.assertLess(y, x+period)
                self.assertGreater(f(y,a,b,lam,slope), f(x,a,b,lam,slope))
                self.assertLess(f(x+period,a,b,lam,slope), f(x,a,b,lam,slope))

    def test_rayleigh_annulus_gives_strict_gap(self):
        for slope in (0.1, 0.25, 0.5, 1.0, 2.0):
            p = math.exp(-math.pi**2*slope**2/2.0)-math.exp(-2.0*math.pi**2*slope**2)
            c = 1.0/(4.0*math.sqrt(1.0+4.0*math.pi**2*slope**2))
            self.assertGreater(p, 0.0)
            self.assertGreater(c, 0.0)
            self.assertLess(1.0-p*c, 1.0)


    def test_explicit_finite_frequency_pair(self):
        # The low-frequency derivative perturbation is below the excluded
        # slope margin on the high-probability event G.
        derivative_bound = 1.0e4 * 1.0e-14 + 0.5 * 1.0e4 * (1.0e-14)**2
        self.assertLess(derivative_bound, 1.0e-8)

        # Two Gaussian tails plus the interval around B=1.
        complement_bound = 1.0e-8 + 1.0e-8 + 8.0e-9
        self.assertLess(complement_bound, 4.0e-8)

        # For lambda_f = 32*pi, the analytic Rayleigh-annulus loss
        # strictly separates the finite pair.
        m = 1.0
        high_gap = (
            math.exp(-math.pi**2 * m**2 / 2.0)
            - math.exp(-2.0 * math.pi**2 * m**2)
        ) / (4.0 * math.sqrt(1.0 + 4.0 * math.pi**2 * m**2))
        self.assertGreater(high_gap, 1.0 / (201.0 * 28.0))
        self.assertGreater(high_gap, 4.0e-8)
        self.assertGreater(1.0 - complement_bound, 1.0 - high_gap)

    def test_high_frequency_period_window_bound(self):
        length = 1.0
        period = 1.0 / 16.0
        self.assertLessEqual(period, length / 16.0)
        lower_measure = (length - period) / 3.0 - period
        self.assertGreaterEqual(lower_measure, length / 4.0)


if ( __name__ == "__main__" ):
    unittest.main()
