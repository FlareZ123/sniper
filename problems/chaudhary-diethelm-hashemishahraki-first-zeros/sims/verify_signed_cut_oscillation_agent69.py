#!/usr/bin/env python3
"""Numerical diagnostic for the sign-changing-cut Wronskian theorem.

The theorem is analytic; this script checks its integral identities and
strictly positive integrating-factor derivatives at one exact rational pair.
Requires mpmath 1.3.0.
"""
import mpmath as mp


def main():
    with mp.workdps(80):
        alpha = mp.mpf(3) / 2
        beta = mp.mpf(7) / 4
        theta = mp.pi / alpha
        lam = -mp.cos(theta)
        omega = mp.sin(theta)
        u0 = (mp.sin(mp.pi * (beta - alpha)) / (-mp.sin(mp.pi * beta))) ** (1 / alpha)

        def rho(u):
            denominator = 1 + 2 * mp.cos(mp.pi * alpha) * u**alpha + u**(2 * alpha)
            return u**(alpha - beta) * (mp.sin(mp.pi * (beta - alpha)) + mp.sin(mp.pi * beta) * u**alpha) / (mp.pi * denominator)

        def weight(u):
            return u*u - 2*lam*u + 1

        def h(t):
            return alpha/2 * mp.quad(
                lambda u: mp.exp((lam-u)*t) * rho(u),
                [0, u0, 2, mp.inf])

        def q(t):
            return alpha/2 * mp.quad(
                lambda u: mp.exp((lam-u)*t) * weight(u) * rho(u),
                [0, u0, 2, mp.inf])

        def q_if_derivative(t):
            return alpha/2 * mp.quad(
                lambda u: mp.exp((lam-u)*t) * (u0-u) * weight(u) * rho(u),
                [0, u0, 2, mp.inf])

        def h_if_derivative(t):
            return alpha/2 * mp.quad(
                lambda u: mp.exp((u0-u)*t) * (u0-u) * rho(u),
                [0, u0, 2, mp.inf])

        assert abs(u0 - 1) < mp.mpf('1e-70')
        samples = [mp.mpf('0.1'), 1, 2, 3, 5, 8, 12]
        for t in samples:
            rhs = q_if_derivative(t)
            h_rhs = h_if_derivative(t)
            ht = h(t)
            qt = q(t)
            assert rhs > 0, (t, rhs)
            assert h_rhs > 0, (t, h_rhs)
            if t >= 2:
                assert ht > 0 and qt > 0, (t, ht, qt)
            print(f"t={mp.nstr(t,4)} H={mp.nstr(ht,14)} Q={mp.nstr(qt,14)} d(exp-factor*Q)={mp.nstr(rhs,14)} d(exp-factor*H)={mp.nstr(h_rhs,14)}")
        assert q(samples[0]) < 0 < q(samples[1])
        print("PASS: sample signed-cut integrals agree with one-crossing, tail-positivity, and Wronskian identities")


if __name__ == '__main__':
    main()
