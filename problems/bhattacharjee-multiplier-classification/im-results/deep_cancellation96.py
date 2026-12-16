#!/usr/bin/env python3
"""Exact certificates for the ternary h=2 cancellation-growth theorem.
No external packages. The proof in deep-cancellation-agent96.md is unbounded;
this script tests arithmetic and optionally replays the actual huge exponents.
"""
from fractions import Fraction
import argparse
import math


def valuation(n):
    assert n != 0
    v = 0
    while n % 3 == 0:
        v += 1
        n //= 3
    return v, n


class AP:
    def __init__(self, precision):
        self.Q = precision
        self.mod = 3 ** precision
        self.phi = 2 * self.mod // 3
        self.inv4 = pow(4, -1, self.mod)
        self.pref = [1] * (self.mod + 1)
        for i in range(self.mod):
            self.pref[i + 1] = self.pref[i] * (i if i % 3 else 1) % self.mod
        assert self.pref[-1] == self.mod - 1

    def unit_interval(self, start, n):
        """Product of nonmultiples of 3 in a length-n consecutive interval."""
        start %= self.mod
        cycles, tail = divmod(n, self.mod)
        u = 1 if cycles % 2 == 0 else self.mod - 1
        end = start + tail
        if end <= self.mod:
            u *= self.pref[end] * pow(self.pref[start], -1, self.mod)
        else:
            u *= self.pref[-1] * pow(self.pref[start], -1, self.mod)
            u *= self.pref[end - self.mod]
        return u % self.mod

    def prod(self, n, c):
        """(v_3, stripped unit modulo 3^Q) of prod_{i=0}^{n-1}(4i+c)."""
        assert n >= 0 and c > 0
        v, u = 0, 1
        while n:
            start = c * self.inv4 % self.mod
            r = -c % 3  # 4 = 1 mod 3
            k = 0 if r >= n else (n - 1 - r) // 3 + 1
            u = u * self.unit_interval(start, n) % self.mod
            u = u * pow(4, (n - k) % self.phi, self.mod) % self.mod
            v += k
            n, c = k, (4 * r + c) // 3
        return v, u

    def ratio(self, n, c):
        """R(n,c) = prod_{i=0}^{n-1}(4i+c) / prod_{i=1}^{n}4i."""
        a, u = self.prod(n, c)
        b, v = self.prod(n, 4)
        assert a >= b
        return a - b, u * pow(v, -1, self.mod) % self.mod

    def residue(self, n, c):
        e, u = self.ratio(n, c)
        return 0 if e >= self.Q else 3 ** e * u % self.mod


def shift(c):
    return (c + 4 * (-c % 3)) // 3


def stable_exponent(jmax, Q, L=0):
    """Any even total exponent >= Q-1+s has stabilized at precision Q."""
    s = 0
    for j in range(1, jmax + 1):
        c, i = j, 0
        while c > 4:
            c = shift(c)
            i += 1
        s = max(s, i)
    K = max(0, Q - 1 + s - L)
    return K + (L + K) % 2


def sqrt_minus_two(Q):
    w = 1
    for t in range(1, Q):
        p = 3 ** t
        w = next(w + d * p for d in range(3) if ((w + d * p) ** 2 + 2) % (3 * p) == 0)
    return w


def terms(ap, r, W=1, L=0, sign=1):
    """c_j = normalized log term / 3^(3W), for an actual tied r."""
    Q, mod = ap.Q, ap.mod
    w = sign * sqrt_minus_two(Q)
    moments = (2, w, 0, w, -2, -w, 0, -w)
    J = 2 * (Q + 3 * W)
    out = []
    for j in range(1, J + 1):
        mj = moments[j % 8]
        if not mj:
            continue
        v, u = ap.ratio(3 ** L * r * j, j)
        d, j0 = valuation(j)
        e = W * (j - 1) - 3 * W + v - d
        assert e >= 0, (r, W, L, j, e)
        val = 0 if e >= Q else ((-1) ** (j + 1) * mj * r * pow(j0, -1, mod) * u * 3 ** e) % mod
        out.append((j, val))
    return out


def choose_count(ap, seed=26, W=1, L=0, B=1):
    """Q=M+1; find n >= Q, count 2Bn, exact excess valuation M=Q-1."""
    Q, mod = ap.Q, ap.mod
    assert Q >= 2 and B % 3
    J = 2 * (Q + 3 * W)
    K0 = stable_exponent(J, Q, L)
    base = terms(ap, seed, W, L, 1)
    sign = 1 if sum(c for j, c in base) % 3 == 0 else -1
    base = terms(ap, seed, W, L, sign)
    R = {j: ap.residue(10 * 3 ** (L + K0) * j, j) for j, _ in base}
    assert R[1] % 9 == 4 and R[4] == 1
    # Nonunit terms disappear for n >= Q. All surviving U_j are 1 mod 3.
    data = [(j, c, pow(R[j], 2 * B, mod)) for j, c in base if R[j] % 3]
    assert all(U % 3 == 1 for _, _, U in data)
    assert next(U for j, _, U in data if j == 1) % 9 != 1
    assert all(c % 3 == 0 for j, c, U in data if j not in (1, 4))
    def F(n):
        return sum(c * pow(U, n, mod) for _, c, U in data) % mod
    assert F(0) % 3 == 0
    n = 0
    for t in range(Q - 2):
        p = 3 ** t
        candidates = [n + d*p for d in range(3) if F(n+d*p) % (9*p) == 0]
        assert len(candidates) == 1
        n = candidates[0]
    step = 3 ** (Q - 2)
    candidates = [n + d*step for d in range(3) if F(n+d*step) % mod != 0]
    assert len(candidates) == 2
    n = candidates[0]
    period = 3 ** (Q - 1)
    n += max(0, (Q - n + period - 1) // period) * period
    v, _ = valuation(F(n))
    assert v == Q - 1
    return sign, n, K0, F(n)


def actual_exponent(seed, count, Q, W, L, K0):
    J = 2 * (Q + 3 * W)
    r = seed
    K = K0
    for _ in range(count):
        K += 2
        while 3 ** (K - Q + 1) <= 4 * r * J + J:
            K += 2
        r += 10 * 3 ** K
    return r, K


def direct_unit(n,c,mod):
    f = Fraction(math.prod(4*i+c for i in range(n)), math.prod(4*i for i in range(1,n+1)))
    a,u = valuation(f.numerator)
    b,v = valuation(f.denominator)
    return a-b, u * pow(v,-1,mod) % mod


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--max-excess',type=int,default=6)
    parser.add_argument('--replay-through',type=int,default=4)
    args=parser.parse_args()
    ap=AP(4)
    for n in range(1,61):
        for c in range(1,21):
            assert ap.ratio(n,c)==direct_unit(n,c,ap.mod)
    assert ap.ratio(26,1)[0]==3
    assert ap.ratio(10,1)[0]==0 and ap.ratio(10,1)[1]%9==4
    print('1200 direct rational AP comparisons PASS; seed and generator PASS')
    for M in range(1,args.max_excess+1):
        ap=AP(M+1)
        sign,n,K0,expected=choose_count(ap)
        print(f'M={M} orbit={sign:+d} count={2*n} K0={K0} residual={expected} mod={ap.mod}',end='')
        if M<=args.replay_through:
            r,K=actual_exponent(26,2*n,ap.Q,1,0,K0)
            assert r%6==2 and ap.ratio(r,1)[0]==3
            f=sum(c for j,c in terms(ap,r,sign=sign))%ap.mod
            g=sum(c for j,c in terms(ap,r,sign=-sign))%ap.mod
            assert f==expected and valuation(f)[0]==M and g%3
            print(f' actual exponent max block K={K}, both logs PASS',end='')
        print()

if __name__=='__main__':
    main()
