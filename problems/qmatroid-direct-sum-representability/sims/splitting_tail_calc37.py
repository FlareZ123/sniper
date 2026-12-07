"""Exact sufficient first-odd threshold from splitting-tail-agent37.md.
No float operations, no probabilistic search, no external dependencies.
q must be a prime power, h the smaller rank-one block height, slack>=1.
"""
from math import comb, factorial
from fractions import Fraction

def ceil_log_ratio(a, b, q):
    assert a > 0 and b > 0 and q >= 2
    lo, hi = -1, max(1, a.bit_length())
    while hi-lo>1:
        k=(lo+hi)//2
        if b*q**k>=a: hi=k
        else: lo=k
    return hi

def threshold(q,h=4,slack=1):
    assert q>=2 and h>=2 and slack>=1
    N=(q**(2*h-2)-1)//(q*q-1)
    lam=Fraction(N,q**slack*(q-1))
    if lam<1: return (h,N,0,0,'union bound')
    J=(N*q+q-2)//(q-1)
    Q=q**(slack+1); pn=(Q-1)**J; pd=Q**J
    def passes(R):
        return 4*lam.numerator**R*pd<=factorial(R)*lam.denominator**R*pn
    L=-(-lam.numerator//lam.denominator)
    # The proof ensures 4(L+1)+8 passes. Predicate is increasing once R>=lambda.
    lo,hi=L//2,2*(L+1)+4
    assert passes(2*hi)
    while hi-lo>1:
        mid=(lo+hi)//2
        if passes(2*mid): hi=mid
        else: lo=mid
    R=2*hi; T=R-1
    assert passes(R)
    c=comb(N+T,T)
    bcol=T*T+ceil_log_ratio(32*T*T*c*pd,pn,q)
    brow=2*T*T+ceil_log_ratio(4*2**T*c*pd,pn,q)
    b=max(h,min(bcol,brow))
    assert (q**(b-T*T)*pn>=32*T*T*c*pd if bcol<=brow else q**(b-2*T*T)*pn>=4*2**T*c*pd)
    return b,N,J,R,'columns' if bcol<=brow else 'rows'

if __name__=='__main__':
    assert threshold(5)[0]==13453
    assert threshold(7)[0]==44094
    for q in (2,3,4,5,7,8,9,11,13,16): print(q,threshold(q))
