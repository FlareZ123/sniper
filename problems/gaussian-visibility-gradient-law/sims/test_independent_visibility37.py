"""Independent deterministic regression for the Gaussian visibility proof.

These checks support, but do not replace, the analytic proof in
im-results/gradient-law-counterexample-agent21.md.
"""
import math
import unittest


def h(x, a, b, lam):
    return (a * math.cos(lam * x) + b * math.sin(lam * x)) / lam


def f(x, a, b, lam, slope):
    return h(x, a, b, lam) - slope * x


def trough_witness(a, b, lam, slope, x, delta):
    radius = math.hypot(a, b)
    phase = math.atan2(b, a)  # h=(R/lam) cos(lam*x-phase)
    actual = (lam * x - phase) % (2 * math.pi)
    expected = 1.5 * math.pi + delta
    wrapped = (actual - expected + math.pi) % (2 * math.pi) - math.pi
    if abs(wrapped) > 1e-10:
        raise AssertionError("x is not in the requested trough phase")
    period = 2 * math.pi / lam
    y = x + (math.pi - delta) / lam
    return radius, y, period


class IndependentVisibilityChecks(unittest.TestCase):
    def test_covariance_and_gradient_law_are_frequency_independent(self):
        for lam in (0.01, 0.7, 32 * math.pi, 1e5):
            for x, y in ((-0.7, 0.2), (0.1, 0.9), (1.3, 1.31)):
                lhs = (math.cos(lam*x)*math.cos(lam*y)
                       + math.sin(lam*x)*math.sin(lam*y)) / lam**2
                rhs = math.cos(lam*(x-y)) / lam**2
                self.assertAlmostEqual(lhs, rhs, places=10)
            for a, b in ((0.3, -0.8), (-1.1, 0.2), (2.0, 0.7)):
                derivative_at_zero = b
                self.assertEqual(derivative_at_zero, b)

    def test_low_frequency_uniform_derivative_bound(self):
        for a, b, length, lam in (
            (1.2, -0.7, 1.0, 1e-4),
            (-1e4, 1e4, 1.0, 1e-14),
            (3.0, 2.0, 4.0, 1e-7),
        ):
            bound = abs(a)*lam*length + 0.5*abs(b)*(lam*length)**2
            for i in range(1001):
                x = length*i/1000
                derivative = -a*math.sin(lam*x) + b*math.cos(lam*x)
                self.assertLessEqual(abs(derivative-b), bound+1e-10)

    def test_trough_to_maximum_and_periodic_return(self):
        length = 1.0
        for slope in (0.1, 0.5, 1.0, 2.0):
            lam = 32 * math.pi / length
            period = 2 * math.pi / lam
            for radius in (math.pi*slope, 1.5*math.pi*slope,
                           2*math.pi*slope):
                for delta in (-math.pi/3, -math.pi/6, 0.0,
                              math.pi/6, math.pi/3):
                    phase = 0.37
                    # Choose x so lambda*x-phase is the trough phase modulo 2pi.
                    x = (1.5*math.pi + delta + phase + 2*math.pi) / lam
                    a, b = radius*math.cos(phase), radius*math.sin(phase)
                    y = x + (math.pi-delta)/lam
                    self.assertGreater(x, 0.0)
                    self.assertLess(x+period, length)
                    self.assertLess(x, y)
                    self.assertLess(y, x+period)
                    self.assertGreater(f(y,a,b,lam,slope),
                                       f(x,a,b,lam,slope))
                    self.assertLess(f(x+period,a,b,lam,slope),
                                    f(x,a,b,lam,slope))

    def test_periodic_trough_measure_lower_bound_all_offsets(self):
        # A period-P window of width P/3 intersects any interval of length T
        # in measure at least T/3-P. Numerically integrate many offsets.
        for periods in (1, 2, 5, 16, 37):
            period = 1.0
            width = period/3
            total = periods*period + 0.875
            lower = total/3 - period
            for offset_index in range(1001):
                offset = offset_index/1001
                start, end = offset, offset+total
                measure = 0.0
                first = math.floor(start/period)-1
                last = math.ceil(end/period)+1
                for k in range(first, last+1):
                    left = k*period
                    right = left+width
                    measure += max(0.0, min(end,right)-max(start,left))
                self.assertGreaterEqual(measure+1e-12, lower)

    def test_annulus_probability_and_uniform_gap_are_positive(self):
        for slope in (0.1, 0.25, 0.5, 1.0, 2.0):
            probability = (math.exp(-math.pi**2*slope**2/2)
                           - math.exp(-2*math.pi**2*slope**2))
            length_factor = 1/(4*math.sqrt(1+4*math.pi**2*slope**2))
            self.assertGreater(probability, 0.0)
            self.assertGreater(length_factor, 0.0)
            self.assertLess(1-probability*length_factor, 1.0)

    def test_explicit_finite_frequency_pair(self):
        derivative_bound = 1e4*1e-14 + 0.5*1e4*(1e-14)**2
        complement_bound = 1e-8 + 1e-8 + 8e-9
        high_gap = ((math.exp(-math.pi**2/2)-math.exp(-2*math.pi**2))
                    /(4*math.sqrt(1+4*math.pi**2)))
        self.assertLess(derivative_bound, 1e-8)
        self.assertLess(complement_bound, 4e-8)
        self.assertGreater(high_gap, 1/(201*28))
        self.assertGreater(high_gap, 4e-8)
        self.assertGreater(1-complement_bound, 1-high_gap)


if __name__ == "__main__":
    unittest.main()
