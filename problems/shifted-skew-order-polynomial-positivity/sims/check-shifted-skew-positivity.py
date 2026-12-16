#!/usr/bin/env python3
"""Exact independent checks of the shifted-skew linear coefficient theorem."""
from fractions import Fraction
from math import comb, factorial, lcm
from itertools import combinations

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def strict_parts(lam, mu=()):
    mu=mu+(0,)*(len(lam)-len(mu))
    def go(i, prev, p):
        if i==len(lam):
            yield p
        else:
            for k in range(mu[i], min(lam[i], max(0,prev-1))+1):
                yield from go(i+1,k,p+(k,))
    yield from go(0,lam[0]+1 if lam else 1,())

def direct(lam,mu):
    """Count strict chains of order ideals of the CELL POSET, not paths."""
    mu=mu+(0,)*(len(lam)-len(mu))
    cells=[(i,i+j) for i,a in enumerate(lam) for j in range(mu[i],a)]
    n=len(cells)
    if n==0:return Fraction(0)
    masks=[sum(1<<j for j,(h,k) in enumerate(cells)
               if (i==h and k<c) or (c==k and h<i)) for i,c in cells]
    ideals=[0]
    for j,need in enumerate(masks):
        ideals += [s|(1<<j) for s in ideals if s&need==need]
    ideals.sort(key=int.bit_count)
    pre=[[i for i in range(j) if ideals[i]&x==ideals[i]] for j,x in enumerate(ideals)]
    v=[1]+[0]*(len(ideals)-1)
    D=lcm(*range(1,n+1));out=0
    for k in range(1,n+1):
        v=[sum(v[i] for i in js) for js in pre]
        out+=(-1)**(k-1)*v[-1]*(D//k)
    return Fraction(out,D)

def R_triangular(lam,mu):
    l=len(lam);r=len(mu);f=l-r
    w=[0]*l
    if f<2:return [0]*lam[0]
    for i in range(l-1,r,-1):
        j=i-r
        w[i]=(-1)**(j-1)-sum(w[k]*C(lam[k]-1+k-r-j,lam[k]-1) for k in range(i+1,l))
    for j in range(r-1,-1,-1):
        i=j+1
        w[i]=-sum(w[k]*C(lam[k]-mu[j]+k-j-1,lam[k]-mu[j]) for k in range(i+1,l) if lam[k]>=mu[j])
    coeff=[0]*lam[0]
    for i,p1 in enumerate(lam):
        p=p1-1;d=i-r
        if d<=0:
            for k in range(-d+1):coeff[p-k]+=w[i]*(-1)**k*C(-d,k)
        else:
            for k in range(p+1):coeff[k]+=w[i]*C(d+p-k-1,d-1)
    return coeff

def R_count(lam,mu):
    l=len(lam);r=len(mu);N=l-r-1
    R=[0]*lam[0]
    if N<1:return R
    M=lam[r+1]-1
    for k in range(M+1):
        c=0
        for length in range(min(k,N-1)+1):
            for rev in combinations(range(k),length):
                a=rev[::-1]
                if all(t<=lam[r+2+j]-1 for j,t in enumerate(a)):c+=1
        assert 1<=c<=2**k
        R[k]+=c
        if not r:continue
        for s in range(r):
            if k<mu[-1]-1:continue
            j0=r-s-1
            def count(j,last):
                if j<j0:return 1
                return sum(count(j-1,a) for a in range(max(last+1,mu[j]-1),lam[j+2]))
            H=count(r-2,k) if s else 1
            p=lam[r-s]-1-s
            for a in range(s+1):R[p+a]-=c*H*(-1)**a*C(s,a)
    return R

def beta(a,b):
    assert a>=0 and b>=0
    return Fraction(factorial(a)*factorial(b),factorial(a+b+1))

def formula(lam,mu):
    if not lam:return Fraction(0)
    l=len(lam);r=len(mu);padded=mu+(0,)*(l-r)
    rows=[i for i in range(l) if lam[i]>padded[i]]
    if not rows:return Fraction(0)
    if rows!=list(range(rows[0],rows[-1]+1)) or any(lam[i+1]<padded[i] for i in rows[:-1]):return Fraction(0)
    if rows[0]>0 or rows[-1]<l-1:
        return formula(lam[rows[0]:rows[-1]+1],tuple(x for x in padded[rows[0]:rows[-1]+1] if x))
    if r==l:return beta(lam[0]-mu[-1]-l,l-1)
    R=R_triangular(lam,mu)
    assert R==R_count(lam,mu),(lam,mu,R,R_count(lam,mu))
    A=lam[0]-r-1
    ans=beta(A,r)+sum(v*(beta(A,r+k)-2*beta(A+1,r+k)) for k,v in enumerate(R))
    assert ans>0,(lam,mu,ans)
    return ans

def test(maxpart=7):
    checked=0;connected=0
    for mask in range(1,1<<maxpart):
        lam=tuple(k for k in range(maxpart,0,-1) if mask>>(k-1)&1)
        for p in strict_parts(lam):
            mu=tuple(k for k in p if k)
            if mu==lam:continue
            a=direct(lam,mu);b=formula(lam,mu)
            assert a==b,(lam,mu,a,b)
            checked+=1;connected+=a>0
    print(f'PASS: {checked} nonempty shifted skew shapes with largest outer part <= {maxpart}; {connected} connected; all exact linear coefficients agree')

if __name__=='__main__':
    import sys
    test(int(sys.argv[1]) if len(sys.argv)>1 else 7)
