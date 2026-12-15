"""Exact degree-dual certificate for bipartite K_{2,3}-free q=4 graphs.

No numerical optimization or floating point in verification. The graph and
probability arguments (including the read-two inequality) are in the proof.
"""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations_with_replacement
from math import isqrt

P, U = Q(4,25), Q(31,100)
T = 1-P
D = 30
A = Q(14,25)  # universal upper bound on the conditional read-two factor
B = Q(161,500) # upper bound on the read-two factor for source degree >= D
SCALE = 10**8
# These rounded-up degree-stub potentials are rational, not fitted at run time.
NUM = [8709466, 2804455, 903042, 623862, 683834, 208358,
       60146, 17757, 5124, 1456, 414, 123, 42, 19, 12,
       11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 11]

@lru_cache(None)
def F1(n):
    return 1-T**n

@lru_cache(None)
def F2(n):
    if n < 2:
        return Q(0)
    return 1-T**n-n*P*T**(n-1)

@lru_cache(None)
def factor_sq(d,r):
    """Squared L2 norm after integrating private flags, d-1 total flags."""
    assert 0 <= r <= d-1
    theta = min(Q(1), U/F2(d))
    private = d-1-r
    return theta**2 * (T**r*F2(private)**2 +
            (r*P*T**(r-1)*F1(private)**2 if r else 0) + F2(r))

@lru_cache(None)
def sqrt_upper(q):
    """Rational ceiling of sqrt(q), with denominator SCALE."""
    a = q.numerator*SCALE*SCALE
    b = q.denominator
    n = isqrt(a//b)
    if n*n*b < a:
        n += 1
    assert n*n*b >= a
    return Q(n,SCALE)

@lru_cache(None)
def directed(receiver,source):
    # A vertex of degree receiver needs at least receiver-1 removals.
    # Of the selected receiver-1 neighbors, each has at most receiver-2 shared flags.
    r = min(receiver-2,source-1)
    return T*sqrt_upper(factor_sq(source,r))**(receiver-1)

def main():
    assert len(NUM)==D-3
    lam={d:Q(NUM[d-3],SCALE) for d in range(3,D)}
    assert A*A>=U
    assert F2(D)>=U and U/F2(D)<=B
    # For any degree d>=D, set lambda_d=T*A^(d-1).
    # Finite-to-tail and tail-to-tail cases follow analytically from A and B.
    assert all(lam[d]>=T*B**(d-1) for d in lam)
    for i,j in combinations_with_replacement(lam,2):
        assert lam[i]+lam[j]>=directed(i,j)+directed(j,i),(i,j)
    e={d:P-min(U,F2(d))+d*lam[d] for d in lam}
    # d*A^(d-1) decreases for d>=D, since A*(d+1)/d<1.
    assert A*(D+1)<D
    tail=P-U+D*T*A**(D-1)
    assert all(v<=e[10] for d,v in e.items() if d>10)
    assert tail<=e[10]
    assert all(e[d]>=e[d+1] for d in range(3,10))
    total=sum(e[d] for d in range(3,11))
    assert total < -Q(1,20),total
    print('PASS', len(lam)*(len(lam)+1)//2, 'finite degree-pair inequalities; analytic tail checked')
    print('eight-bin signed degree bound:',total, '< -1/20')
    print('2-domination bound: gamma_2 < n/2 - M/40')

if __name__=='__main__':
    main()
