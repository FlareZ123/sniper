"""Independent integer interval checks for real-pole exceptional densities.
Finite corroboration, not a proof of the analytic monotonicity theorem.
"""
from fractions import Fraction
from math import gcd

def sign_at(n, d, k, bits=64):
    """Sign of the positive-real pole brace for even k, exact integers."""
    assert 0 < n < d and k >= 2 and k % 2 == 0
    div = gcd(n, d)
    n, d = n // div, d // div
    # y^(2k) = 1/g, g = sum_{j=0}^k (n/d)^(2j).
    G = sum(n**(2*j) * d**(2*(k-j)) for j in range(k+1))
    D = d**(2*k)
    M = 1 << bits
    threshold = D * M**(2*k)
    lo, hi = 0, M
    while hi-lo > 1:
        v = (lo+hi)//2
        if G*v**(2*k) < threshold:
            lo = v
        else:
            hi = v
    assert G*lo**(2*k) < threshold <= G*hi**(2*k)
    # E(y) = beta^k(1+beta)y^(k+1)+(1-beta^(k+2))y^2-(1-beta^k).
    # All variable coefficients positive, so bracket E by endpoints.
    a = n**k*(d+n)*d
    b = (d**(k+2)-n**(k+2))*M**(k-1)
    c = (d**k-n**k)*d*d*M**(k+1)
    def E(v):
        return a*v**(k+1)+b*v*v-c
    if E(lo)>0: return 1
    if E(hi)<0: return -1
    if bits < 256: return sign_at(n,d,k,bits*2)
    raise AssertionError(("inconclusive sign",n,d,k))

def isolate(k, D=1<<22):
    lo, hi = 1, D-1
    assert sign_at(lo,D,k)==-1 and sign_at(hi,D,k)==1
    while hi-lo>1:
        mid=(lo+hi)//2
        if sign_at(mid,D,k)<0: lo=mid
        else: hi=mid
    return Fraction(lo,D),Fraction(hi,D)

def run():
    # k=2 is nonexceptional; not used in the ordering argument.
    for n in range(1,20):
        assert sign_at(n,20,2)==1
    prev=None
    for k in range(4,82,2):
        lo,hi=isolate(k)
        assert prev is None or prev < lo
        # The strict comparison at the preceding bracket's right endpoint
        # independently establishes disjointness by certified signs.
        if prev is not None:
            assert sign_at(prev.numerator,prev.denominator,k)==-1
        prev=hi
        def p(beta):
            return beta/(1-beta+beta**2)
        print(f"k={k:2} beta in [{float(lo):.9f},{float(hi):.9f}] "
              f"p in [{float(p(lo)):.9f},{float(p(hi)):.9f}]")
    print("PASS: 19 level-2 positive signs, 39 disjoint dyadic root brackets, 38 adjacent strict-order checks")

if __name__=="__main__":
    run()
