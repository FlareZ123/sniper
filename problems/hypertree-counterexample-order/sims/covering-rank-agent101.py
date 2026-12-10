"""Exact necessary conditions for uniform pair coverings, Agent 101."""
from fractions import Fraction as F
from math import ceil

def parameters(v,k,lam):
    assert 2<=k<=v and lam>=1
    r=ceil(F(lam*(v-1),k-1))
    d=r*(k-1)-lam*(v-1)
    return r,d,r-lam

def thresholds(n,d):
    m=n+1
    A=F(d*d,n)
    out=[]
    for t in range(m//2+1,d+1):
        c=1+(d-t)//(2*t-m)
        K=max(F(((d-s)//(t-1))*(t-1)**2+
                ((d-s)%(t-1))**2,n-s) for s in range(d+1))
        out.append((c,A-K,K))
    return A,out

def feasible_profile(v,k,lam,b):
    """Return one surviving profile (not a covering), or None for exclusion.
    Called only in the regime 0<=d<n. All computations rational."""
    r,d,n=parameters(v,k,lam)
    assert 0<=d<n and b>0
    m=n+1
    Dh=d+k-1
    T=b*k-r*v
    A,R=thresholds(n,d)
    for g in range(max(0,v-T),min(v,b)+1):
        if g==b and n-d+g*min(0,F(lam)-F(r*r,b))>0:
            continue
        if g==b and b*lam<r*r-r+lam-d:
            continue
        for h in range(max(0,2*(v-g)-T),min(v-g,T)+1):
            if g+h==v and h!=T:
                continue
            if r*g+(r+1)*h+b*(v-g-h)<b*k:
                continue
            U=min(g*A,F(d,n)*h*Dh)
            for c,diff,K in R:
                U=min(U,g*K+min(g,h*c)*diff)
            if m*h-U>(b-g)*(m+Dh):
                continue
            neg=max(F(0),F(d,n)-F(1,2))*min(g*d,h*Dh)
            if m*(h-(b-g))>F(h*Dh,2)+neg:
                continue
            if max(F(1,2),F(d,n))*Dh<m and g+(h+1)//2>b:
                continue
            return g,h
    return None

def lower_bound(v,k,lam=1):
    r,d,n=parameters(v,k,lam)
    b=ceil(F(v*r,k))
    if not 0<=d<n:
        return b
    b=max(b,ceil(F(v*(r+1),k+1)))
    while feasible_profile(v,k,lam,b) is None:
        b+=1
    return b

if __name__=="__main__":
    examples=[(28,7,22),(29,7,23),(31,7,25),(34,7,31),(35,7,32),
              (33,8,23),(34,8,24),(35,8,25),(36,8,26),(40,9,26),
              (47,9,35),(36,10,18),(46,10,27)]
    for v,k,expected in examples:
        got=lower_bound(v,k)
        assert got>=expected,(v,k,got,expected)
        print(v,k,got)
