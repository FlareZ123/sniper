"""Exact bounded-image-square extension of Agent63's convex CDF certificate.
Run from sims directory; reuses only the checked rational dual data.
"""
from fractions import Fraction as F
from verify_mixed_cdf63 import verify_rows, j_numer, S, G


def base(x,d,s,K):
    a=x*x/d; l=1-x+F(s-1,s)*a*x
    return a*l*l/K+2/x


def deriv(x,d,s,K):
    a=x*x/d; l=1-x+F(s-1,s)*a*x
    return (2*x/d*l*l+2*a*l*(3*F(s-1,s)*x*x/d-1))/K-2/x**2


def check(d,s,K):
    # l is positive and increasing for x>=2; hence base is convex.
    assert 8*F(s-1,s)/d>1
    assert 12*F(s-1,s)/d>1
    assert F(226,100)**2>d
    gaps=[]
    for k in range(104):
        lo=F(800+k,400)
        if lo*lo>d: break
        mid=lo+F(1,800)
        J=max(F(0),F(j_numer(k),1536*S*G))
        g=base(mid,d,s,K)-abs(deriv(mid,d,s,K))/800+J-1
        assert g>0,(d,k,g)
        gaps.append(g)
    assert gaps and F(800+len(gaps),400)**2>d
    print('d=',d,'s=',s,'K=',K,'intervals=',len(gaps),'min_gap=',min(gaps), 'float=',float(min(gaps)))


if __name__=='__main__':
    assert verify_rows()==259
    check(F(119,25),7,7)
    check(F(106,25),4,16)
    print('PASS: both bounded-image-square exclusions')
