#!/usr/bin/env python3
"""A31 exact nine-class formula and independent resistance checks.
Requires mpmath only for fractional powers (70-digit diagnostics).
Run without arguments for 875 comparisons. The resistance matrices are
inverted over exact rational numbers; p=0,1 comparisons are exact.
"""
from fractions import Fraction
from itertools import combinations

def broom_formula(h,t,F,p,arith=None):
    if arith is None:
        from mpmath import mpf
        arith=mpf
    beta=arith(2)**(-p)
    two=1/beta
    h,t,F=arith(h),arith(t),arith(F)
    N=t-2
    W=(F+1)**p
    A=(h-1)**(p+1)
    B=(h-1)**(1-p)
    X=h**p+A
    Y=h**(-p)+B
    E=N*(N+1)/2
    return ((2/h)*((h-1)*(h-2)+(h-1)*((h/(h-1))**p+((h-1)/h)**p))
       +(beta*X+two*Y)*E+2*N/h*(beta*A+two*B)
       +(X/W+W*Y)*(t-1)+2/h*(A/W+W*B)
       +F*((X+Y)*t+2/h*(A+B))+(N**3-N)/3
       +(two/W+beta*W)*E+(two+beta)*F*(N*t-E)+F*(W+1/W)+2*F*(F-1))

def graph_data(h,t,F):
    n=h+t-1+F
    edges=list(combinations(range(h),2))
    edges += [(0,h)]+[(j,j+1) for j in range(h,h+t-2)]
    hub=h+t-2
    edges += [(hub,i) for i in range(h+t-1,n)]
    deg=[0]*n
    L=[[0]*n for _ in range(n)]
    for i,j in edges:
        deg[i]+=1
        deg[j]+=1
        L[i][j]-=1
        L[j][i]-=1
    for i,d in enumerate(deg):
        L[i][i]=d
    return deg,L

def exact_resist(h,t,F):
    deg,L=graph_data(h,t,F)
    n=len(deg)
    m=n-1
    a=[[Fraction(L[i][j]) for j in range(m)]
       +[Fraction(i==j) for j in range(m)] for i in range(m)]
    for i in range(m):
        k=next(k for k in range(i,m) if a[k][i])
        a[i],a[k]=a[k],a[i]
        p=a[i][i]
        a[i]=[x/p for x in a[i]]
        for k in range(m):
            if k!=i and a[k][i]:
                p=a[k][i]
                a[k]=[x-p*y for x,y in zip(a[k],a[i])]
    V=[x[m:]+[Fraction(0)] for x in a]+[[Fraction(0)]*n]
    return deg,[(i,j,V[i][i]+V[j][j]-2*V[i][j])
                for i,j in combinations(range(n),2)]

def check_formula():
    import mpmath as mp
    mp.mp.dps=70
    count=0
    worst=mp.mpf(0)
    for h in range(2,7):
        for t in range(3,8):
            for F in range(1,6):
                d,R=exact_resist(h,t,F)
                for p in [0,1]:
                    direct=sum((Fraction(d[i],d[j])**p+
                                Fraction(d[j],d[i])**p)*r for i,j,r in R)
                    assert broom_formula(h,t,F,p,Fraction)==direct
                    count+=1
                for ps in ['0.1','0.25','0.5','0.75','0.9']:
                    p=mp.mpf(ps)
                    w=[mp.mpf(x)**p for x in d]
                    direct=sum((w[i]/w[j]+w[j]/w[i])*
                               mp.mpf(r.numerator)/r.denominator for i,j,r in R)
                    err=abs(broom_formula(h,t,F,p)-direct)/max(1,direct)
                    worst=max(worst,err)
                    assert err<mp.mpf('1e-60')
                    count+=1
    return count,worst

if __name__=="__main__":
    print("PASS comparisons, max relative error:",*check_formula())
