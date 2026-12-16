#!/usr/bin/env python3
"""Exact rational curvature enclosures for two C6 conditional-entropy obstructions.
Only the stated two finite witnesses are certified; no total-entropy obstruction.
"""
from fractions import Fraction as F

def log_unit(x, K=36):
    assert F(1) <= x <= 2
    z = (x-1)/(x+1)
    z2 = z*z
    term = z
    s = F(0)
    for k in range(K):
        s += 2*term/(2*k+1)
        term *= z2
    return s, s+2*term/((2*K+1)*(1-z2))

LOG2 = log_unit(F(2))

def log_interval(x):
    assert x>0
    k=0
    while x<1:
        x*=2
        k-=1
    while x>2:
        x/=2
        k+=1
    lo,hi=log_unit(x)
    if k>=0: return lo+k*LOG2[0], hi+k*LOG2[1]
    return lo+k*LOG2[1], hi+k*LOG2[0]

def jet(counts,p):
    f=[F(1)]+[F(0)]*5
    g=[F(0)]*6
    h=[F(0)]*6
    q=1-p
    for a,n in enumerate(counts,1):
        for _ in range(n):
            f,g,h = ([q*f[j]+p*f[(j-a)%6] for j in range(6)],
                     [q*g[j]+p*g[(j-a)%6]+p*(f[(j-a)%6]-f[j]) for j in range(6)],
                     [q*h[j]+p*h[(j-a)%6]+2*p*(g[(j-a)%6]-g[j]) for j in range(6)])
    assert sum(f)==1 and sum(g)==sum(h)==0
    return f,g,h

def project(jet,m):
    return tuple([sum(v[j::m]) for j in range(m)] for v in jet)

def deficit_curvature(jet):
    f,g,h=jet
    lo=hi=F(0)
    for a,b,c in zip(f,g,h):
        if a==0:
            assert b==c==0
            continue
        l,u=log_interval(a)
        lo += b*b/a + min(c*l,c*u)
        hi += b*b/a + max(c*l,c*u)
    return lo,hi

def main():
    cases=[((18,0,1,0,0),F(1,40),3), ((20,1,0,0,0),F(1,100),2)]
    for counts,p,m in cases:
        j=jet(counts,p)
        a,b=deficit_curvature(j)
        c,d=deficit_curvature(project(j,m))
        lo,hi=a-d,b-c
        # Directed decimal bounds are displayed, but decisions use exact rational inequalities.
        assert F(-1,10)<lo<=hi<F(-1,100)
        assert a>0  # Total entropy remains strictly concave at the witness.
        scale=10**9
        L=(lo.numerator*scale)//lo.denominator
        U=-((-hi.numerator*scale)//hi.denominator)
        print(counts,str(p),m,'conditional scaled deficit curvature in',f'[{L}/{scale}, {U}/{scale}]','total scaled deficit > 0')
if __name__=='__main__': main()
