#!/usr/bin/env python3
"""High-precision diagnostic for the near-unit first complex-zero transition.

This is numerical corroboration only. The accompanying manuscript gives the
analytic contour/jet argument and explicitly separates it from this replay.
Requires mpmath 1.3.0.
"""
import mpmath as mp


def series_derivative(a, b, t, order, cutoff):
    terms = []
    for n in range(cutoff + 1):
        q = a*n + b - 1
        falling = mp.mpf(1)
        for j in range(order):
            falling *= q-j
        terms.append((-1)**n * falling * t**(q-order) / mp.gamma(a*n+b))
    return mp.fsum(terms)


def sample(log_inverse_epsilon, offset):
    L = mp.mpf(log_inverse_epsilon)
    epsilon = mp.exp(-L)
    kappa0 = 2-mp.sqrt(2)
    kappa = kappa0*(1-2*mp.log(L)/L) + mp.mpf(offset)
    alpha = 1+epsilon
    eta = kappa*epsilon/L
    beta = alpha+eta
    initial = L+2*mp.log(L)-mp.log(1-kappa)
    cutoff = int(5*float(initial)+120)

    f0 = lambda t: series_derivative(alpha,beta,t,0,cutoff)
    f1 = lambda t: series_derivative(alpha,beta,t,1,cutoff)
    r = mp.findroot(f0, initial, df=f1)

    # At the real zero, f(t)=exp(-t)-P(t), so P=exp(-r)>0.
    P = mp.exp(-r)-f0(r)
    P1 = -mp.exp(-r)-f1(r)
    P2 = mp.exp(-r)-series_derivative(alpha,beta,r,2,cutoff)
    log_curvature = P2/P-(P1/P)**2
    u = eta*r/epsilon

    # Locate the first conjugate pair near t=r +/- 2*pi*i.
    z0 = -2*mp.pi*1j
    z = mp.findroot(lambda w: f0(r+w), (z0,z0+mp.mpf('0.01')*(1+1j)))
    zero_in_E_plane = -(r+z)**alpha
    displacement = mp.re(zero_in_E_plane)+r**alpha
    return kappa,u,r,log_curvature*r*r,z,displacement


def main():
    with mp.workdps(140):
        cases = ((30,'-0.02','0.06'),
                 (50,'-0.02','0.04'),
                 (80,'-0.02','0.03'))
        for L, lower_offset, upper_offset in cases:
            lower = sample(L,lower_offset)
            upper = sample(L,upper_offset)
            assert lower[3] > 0 and mp.re(lower[4]) > 0 and lower[5] < 0
            assert upper[3] < 0 and mp.re(upper[4]) < 0 and upper[5] > 0
            assert abs(lower[5]) > 0 and abs(upper[5]) > 0
            print(
                f'L={L}: kappa=({mp.nstr(lower[0],9)}, '
                f'{mp.nstr(upper[0],9)}); '
                f'u=({mp.nstr(lower[1],9)}, {mp.nstr(upper[1],9)}); '
                f'r^2(log P)\'\' = ({mp.nstr(lower[3],8)}, '
                f'{mp.nstr(upper[3],8)}); '
                f'Re(t-r)=({mp.nstr(mp.re(lower[4]),9)}, '
                f'{mp.nstr(mp.re(upper[4]),9)}); '
                f'E-plane displacement=({mp.nstr(lower[5],9)}, '
                f'{mp.nstr(upper[5],9)})'
            )
        print('PASS: first-pair crossing is consistent with the log-log shifted scale')


if __name__ == '__main__':
    main()
