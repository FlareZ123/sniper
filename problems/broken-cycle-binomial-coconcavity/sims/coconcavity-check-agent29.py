"""Exact finite witness to Lundow-Markstrom (2006), Conjecture 2.2.
Only Python standard library is needed. No floating point is used.
The graph is the one-vertex sum of 50 copies of C77 wedged with K14.
"""
from math import comb
from fractions import Fraction


def conv(a, b, stop=None):
    n = len(a) + len(b) - 1
    if stop is not None:
        n = min(n, stop+1)
    c = [0]*n
    for i, x in enumerate(a):
        if i >= n:
            break
        for j, y in enumerate(b[:n-i]):
            c[i+j] += x*y
    return c


def power_prefix(a, m, kmax):
    b = [a[0]**m]
    for k in range(1, kmax+1):
        t = sum(((m+1)*j-k)*a[j]*b[k-j]
                for j in range(1, min(k,len(a)-1)+1))
        q, r = divmod(t, k*a[0])
        assert r == 0 and q >= 0
        b.append(q)
    return b


def check_small():
    a = conv([1,4,6,3], [1,3,2])
    assert a == [1,7,20,29,21,6]
    assert Fraction(sum(i*x for i,x in enumerate(a)), sum(a)*5) == Fraction(62,105)
    left = [105**5*x-84*comb(5,i)*43**(5-i)*62**i for i,x in enumerate(a)]
    assert left == [-21*x for x in conv([1,-2,1],[-19719353,-54397341,-19141509,18012578])]
    lo, hi = Fraction(12,5), Fraction(5,2)
    C = lambda z: 18012578*z**3-19141509*z*z-54397341*z-19719353
    assert C(lo) < 0 < C(hi)
    der = 3*18012578*lo**2-2*19141509*hi-54397341
    gap = lo*21*(lo-1)**2*der/(105**5*sum(x*hi**i for i,x in enumerate(a)))
    assert der > 0 and gap == Fraction(42973989824,69005302734375) > Fraction(1,2000)


def check_finite():
    a = [comb(77,i) for i in range(76)]+[76]
    for j in range(1,14):
        a = conv(a,[1,j])
    m, j = 50, 164
    N, A = (len(a)-1)*m, sum(a)
    p = Fraction(sum(i*x for i,x in enumerate(a)), (len(a)-1)*A)
    assert N == 4450
    assert p == Fraction(89395868380469581694092409791,161552988515471547818095632360)
    rev = a[::-1]
    b = power_prefix(rev,m,j+1)
    # Independent truncated repeated multiplication.
    b2 = [1]
    for _ in range(m):
        b2 = conv(b2,rev,j+1)
    assert b == b2
    u,v = p.numerator,p.denominator
    D,H = v**N,A**m
    def M(k):
        return b[k]*D+comb(N,k)*u**(N-k)*(v-u)**k*H
    left, center, right = (M(k) for k in [j-1,j,j+1])
    diff = left*right-center*center
    assert diff>0
    print("EXACT PASS: order",N+1,"edge count",N-j,
          "center bits",center.bit_length(),"positive difference bits",diff.bit_length())


if __name__ == "__main__":
    check_small()
    check_finite()
