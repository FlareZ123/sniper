"""Finite high-precision regression of corrected duals and the double-pole kernel.
Not a proof of the analytic basis classification.
"""
import mpmath as mp
mp.mp.dps = 50
TOL = mp.mpf('1e-23')
CHECKS = 0

def close(got, expected, label):
    global CHECKS
    err = abs(got - expected)
    if err > TOL * max(1, abs(expected)):
        raise AssertionError(f'{label}: error={mp.nstr(err, 15)}, got={mp.nstr(got, 15)}')
    CHECKS += 1

def integrate(fun):
    return mp.quad(fun, [0, mp.mpf('0.25'), mp.mpf('0.5'), mp.mpf('0.75'), 1])

def e1(b, z):
    return mp.hyp1f1(1, b, z) / mp.gamma(b)

def ehalf(b, z):
    return e1(b, z*z) + z*e1(b + mp.mpf('0.5'), z*z)

def uhalf(b, w, x):
    s = w*x
    return s**(b-1) * (e1(b, s) + mp.sqrt(s)*e1(b+mp.mpf('0.5'), s))

def fractional_neutral():
    # a=1/2, gamma=b=3/4, delta=5/4, zeta=3/2, p=2.
    a, gamma, b = mp.mpf('0.5'), mp.mpf('0.75'), mp.mpf('0.75')
    nodes = []
    for n in (1, 3):
        guess = mp.log(a) + 2j*mp.pi*n
        w = mp.findroot(lambda v: mp.exp(v)*mp.erfc(-mp.sqrt(v))-1,
                        (guess, guess + mp.mpf('0.1')))
        nodes += [w, mp.conj(w)]
    for i, wi in enumerate(nodes):
        zi = mp.sqrt(wi)
        close(ehalf(1, zi), 1, f'fractional characteristic {i}')
        close(integrate(lambda x: uhalf(gamma, wi, x)*(1-x)**(b-1)),
              0, f'fractional hyperplane {i}')
        # w^(a-1) E_(a,1)'(sqrt(w)) at a characteristic root.
        di = 2 + 2/(mp.sqrt(mp.pi)*zi)
        for j, wj in enumerate(nodes):
            value = integrate(lambda x: uhalf(gamma, wi, x)*uhalf(b, wj, 1-x))
            close(value, di if i == j else 0, f'fractional pairing {i},{j}')
    print('fractional neutral: PASS', flush=True)

def e2(b, z):
    return mp.hyp1f2(1, b/2, (b+1)/2, z/4)/mp.gamma(b)

def f2(b, y):
    return y**(b-1)*e2(b, -y*y)

def simple_second_order(shift):
    gamma = mp.mpf('1.25')
    # Shifted delta=3.5, b=1.5; unshifted delta=2.25; p=2.
    b = mp.mpf('1.5') if shift else mp.mpf('2.25')
    zeta = gamma+b if shift else gamma+b-2
    rs = []
    for n in (2, 4):
        guess = mp.pi*(n+zeta/2)
        r = mp.findroot(lambda rr: f2(zeta, rr), (guess, guess+mp.mpf('0.15')))
        rs.append(r)
    for i, ri in enumerate(rs):
        close(f2(zeta, ri), 0, f'second-order characteristic {shift},{i}')
        di = -f2(zeta-1, ri)/2  # F_zeta' = F_(zeta-1), here zeta>1.
        if shift:
            close(integrate(lambda x: f2(gamma, ri*x)*(1-x)**(b-1)),
                  0, f'shifted hyperplane {i}')
        for j, rj in enumerate(rs):
            value = integrate(lambda x: f2(gamma, ri*x)*f2(b, rj*(1-x)))
            close(value, ((-1 if shift else 1)*di) if i == j else 0,
                  f'second-order pairing {shift},{i},{j}')
    print(f'second-order simple, shift={shift}: PASS', flush=True)

def primal(c, r, x, derivative):
    # d/dy[y^(c-1)E_(2,c)(-y^2)] = F_(c-1)(y).
    return x*f2(c-1, r*x) if derivative else f2(c, r*x)

def double_second_order():
    # a=2, gamma=5/4, b=7/4, delta=15/4, zeta=3.
    gamma, b = mp.mpf('1.25'), mp.mpf('1.75')
    rs = [2*mp.pi, 4*mp.pi]
    for i, ri in enumerate(rs):
        for k in (0, 1):
            close(integrate(lambda x: primal(gamma, ri, x, k)*(1-x)**(b-1)),
                  0, f'double hyperplane {i},{k}')
            for j, rj in enumerate(rs):
                for l in (0, 1):
                    value = integrate(lambda x: primal(gamma, ri, x, k)*primal(b, rj, 1-x, l))
                    expect = mp.mpf('0.25') if i == j and k != l else 0
                    close(value, expect, f'double pairing {i},{k},{j},{l}')
    print('second-order double projection: PASS', flush=True)

if __name__ == '__main__':
    fractional_neutral()
    simple_second_order(False)
    simple_second_order(True)
    double_second_order()
    print(f'PASS: {CHECKS} high-precision finite regression checks (not analytic proof)')
