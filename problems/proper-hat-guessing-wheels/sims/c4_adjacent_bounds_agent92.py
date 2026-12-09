"""Exact necessary inequalities for arbitrary proper C4 strategies.
No solver, float arithmetic, or claim of matching lower bounds.
"""
from fractions import Fraction
from math import comb

def bip(q,s):
    n=q-1
    return 2*max(n-s,0)**2+2*n*max(n-1-s,0)**2 <= n*n+n*(n-1)**2

def adj(q,s):
    n=q-1
    A=n-1-s
    return A<=0 or n-s*n//A<=2*s*q//n

def stability(q,s):
    n=q-1
    A=n-1-s
    B=n-2*s-2
    k0=n*(n-1-2*s)
    mu=s*q
    if B<=0: return True
    I=(n-s)**2+n*(n-1-s)**2
    L0=max(0,-(-(I-s*n*n)//(n-s)))
    slack=2*A*mu-n*k0
    return (L0<=mu and slack>=0 and
        B*k0*k0*mu<=B*A*A*((L0+n*n)*mu-L0*n*n)+(n*A*k0+k0*k0)*slack)

def poly(r):
    return 3*r**4-16*r**3+22*r**2-8*r+1

def shifted(a,b):
    # integer coefficients of b**4 * P((z+a)/b)
    c=[1,-8,22,-16,3]
    return [sum(c[j]*b**(4-j)*comb(j,i)*a**(j-i) for j in range(i,5)) for i in range(5)]

if __name__=="__main__":
    assert poly(Fraction("3.397305"))<0<poly(Fraction("3.397306"))
    assert shifted(339731,100000)==[27354779038022963,58008723732258692,666799942498,2476772,3]
    assert all(x>0 for x in shifted(339,100)[1:])
    assert (Fraction(339731,100000)-2)**2<2
    assert not adj(12,3) and not adj(19,5)
    # For q=4s+1 the prior bipartite bound rules out q and larger
    # (s>=2, palette monotonicity); enough to scan through 4s.
    for s,expected in [(2,8),(3,11),(5,18),(40,137),(52,178),(100,341),(1000,3399),(10000,33975)]:
        assert not bip(4*s+1,s)
        old=max(q for q in range(2,4*s+1) if bip(q,s))
        new=max(q for q in range(2,4*s+1) if bip(q,s) and adj(q,s) and stability(q,s))
        assert new==expected
        print("budget",s,"prior",old,"new upper bound",new)
