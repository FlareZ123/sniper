#!/usr/bin/env python3
"""Exact arithmetic checks for the triangle-free plus-layer refinement of A98."""
from fractions import Fraction
from math import comb

def ceil_fraction(x):
    return -(-x.numerator // x.denominator)

def capacity(q, w):
    return max(q-w, w+1)

def layers(t):
    q, r = 6*t, 2*t
    plus, minus = [], []
    for j in range(1, r+1):
        a = 3**j*comb(r-1, j) + 3**(j-1)*comb(r-1, j-1)
        plus.append((q-1-2*j, a))
        if j >= 2:
            b = 2*3**(j-1)*comb(r-1, j-1)
            minus.append((q-2*j, b))
    return plus, minus

def check(t):
    q, N = 6*t, 16**t
    plus, minus = layers(t)
    assert plus[0] == (q-3, q-2)
    assert sum(a for _, a in plus) == N//2-1
    assert sum(b for _, b in minus) == N//2-2
    old = q-2 + sum(ceil_fraction(Fraction(q*a, capacity(q,w))) for w,a in plus[1:])
    new = q*(q-2)//3 + sum(ceil_fraction(Fraction(q*a, capacity(q,w))) for w,a in plus[1:])
    assert new-old == q*(q-2)//3-(q-2)
    minus_real = sum((Fraction(q*b, capacity(q,w)) for w,b in minus), Fraction())
    cmin = min(capacity(q,w) for w,_ in minus)
    Lminus = ceil_fraction(minus_real-Fraction(q,cmin))
    return old, new, Lminus, 1+new+Lminus

def check_first_layer_capacity(q):
    for mask in range(1 << q):
        d = mask.bit_count()
        if d <= q-3:
            compatible = [z for z in range(q) if d-((mask >> z)&1) == q-3]
            assert len(compatible) <= 3
            if compatible:
                assert d == q-3 and len(compatible) == 3

def main():
    for q in (12,18):
        check_first_layer_capacity(q)
    expected = {
        2: (193,223,196,420),
        3: (3304,3384,3355,6740),
        4: (54658,54812,55163,109976),
    }
    for t, want in expected.items():
        got = check(t)
        assert got == want, (t,got,want)
    for t in range(2,101):
        old,new,minus,B = check(t)
        assert new >= old and minus > 0 and B > old+minus
        if t in (2,3,4,5,10,20,50,100):
            print(f"t={t} q={6*t} old_Lplus={old} new_Lplus={new} Lminus={minus} B={B}")
    print("PASS exact plus/minus layer arithmetic t=2..100; exhaustive first-layer profile capacity q=12,18")

if __name__ == "__main__":
    main()
