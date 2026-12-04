#!/usr/bin/env python3
"""Exact small-margin counts, overlap moments and reference-kernel checks.
Finite diagnostics, not premises of asymptotic proof. Standard library only.
"""
from collections import Counter
from decimal import Decimal, localcontext
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, product
from math import comb, factorial, prod

@lru_cache(None)
def fact(n): return factorial(n)


def count4_moments(n,c):
    """Four-column tables via multiplicities of six possible row types."""
    c1,c2,c3,c4=c
    W=0; raw=[0]*5
    for a in range(min(c1,c2)+1):
        for b in range(min(c1-a,c3)+1):
            v=(a,b,c1-a-b,n-c4-a-b,c2-n+c4+b,c3-n+c4+a)
            if min(v)<0 or sum(v)!=n: continue
            w=fact(n)//prod(fact(x) for x in v)
            S=n-2*(c1+c2-2*a)
            W+=w
            for j in range(5): raw[j]+=w*S**j
    return W, tuple(F(x,W) for x in raw) if W else ()


def count(n,c):
    if n<0 or min(c)<0 or max(c)>n or sum(c)*2!=n*len(c): return 0
    c=tuple(sorted(c)); d=tuple(n-x for x in reversed(c))
    return count_canonical(n,min(c,d))


@lru_cache(None)
def count_canonical(n,c):
    m=len(c)
    if n==0: return 1
    if m==4: return count4_moments(n,c)[0]
    groups=list(Counter(c).items()); total=0
    for k in product(*(range(v+1) for _,v in groups)):
        if sum(k)!=m//2: continue
        d=[]; weight=1
        for (x,v),a in zip(groups,k):
            if (x==0 and a) or (x==n and a!=v): weight=0; break
            weight*=comb(v,a); d.extend([x-1]*a+[x]*(v-a))
        if weight: total+=weight*count(n-1,d)
    return total


def fall(n,k): return prod(range(n-k+1,n+1))


def overlap_moments(n,c):
    """S=n-2(c1+c2)+4 n11; compute exact factorial moments of n11."""
    if len(c)==4: return count4_moments(n,c)
    m=len(c); w=count(n,c); assert w>0
    inc=[tuple(int(j in a) for j in range(m-2))
         for a in combinations(range(m-2),m//2-2)]
    polys={(0,)*(m-2):1}; fm=[F(1)]
    for k in range(1,5):
        pp=Counter()
        for a,v in polys.items():
            for b in inc: pp[tuple(x+y for x,y in zip(a,b))]+=v
        polys=pp
        t=sum(v*count(n-k,(c[0]-k,c[1]-k)+tuple(x-y for x,y in zip(c[2:],a)))
              for a,v in polys.items())
        fm.append(F(fall(n,k)*t,w))
    ordinary=[F(1),fm[1],fm[2]+fm[1],fm[3]+3*fm[2]+fm[1],
              fm[4]+6*fm[3]+7*fm[2]+fm[1]]
    const=n-2*(c[0]+c[1])
    raw=tuple(sum(comb(j,k)*const**(j-k)*4**k*ordinary[k]
                  for k in range(j+1)) for j in range(5))
    return w,raw


def centered(raw,center,k):
    return sum(comb(k,j)*(-center)**(k-j)*raw[j] for j in range(k+1))


def dec(x): return Decimal(x.numerator)/Decimal(x.denominator)


def margin_diagnostics():
    cases={4: [8,16,32,64,128,256], 6:[8,12,16,24,32], 8:[8,12,16]}
    print('M N transfers max N^3|log ratio - approximation| '
          'max N|mean-center| max |Var S-leading| max |E(S-center)^3|/N')
    for m,ns in cases.items():
        ds=[d for d in combinations_with_replacement(range(-2,3),m) if sum(d)==0]
        if m>4:
            ds=[d for d in ds if d in [tuple([0]*m),tuple([-2]*(m//2)+[2]*(m//2)),
                    tuple([-1]*(m//2)+[1]*(m//2)),tuple([-2,-1]+[0]*(m-4)+[1,2]),
                    tuple([-2]+[0]*(m-2)+[2]),tuple([-1,-1]+[0]*(m-3)+[2])]]
        for n in ns:
            maxerr=Decimal(0); maxmean=maxvar=maxthird=F(0); ct=0
            for d in ds:
                c=tuple(n//2+x for x in d); base=count(n,c); assert base>0
                pairs=set()
                for i,j in combinations(range(m),2):
                    a,b=c[j],c[i]; rem=tuple(x for k,x in enumerate(c) if k not in (i,j))
                    pairs.add((a,b)+rem)
                for cp in pairs:
                    a,b=cp[:2]; w,raw=overlap_moments(n,cp); assert w==base
                    mu0=F(-n,m-1); var=raw[2]-raw[1]**2
                    maxmean=max(maxmean,n*abs(raw[1]-mu0))
                    maxvar=max(maxvar,abs(var-F(n*m*(m-2),(m-1)**2)))
                    maxthird=max(maxthird,abs(centered(raw,mu0,3))/n)
                    if a>=n//2+2 or b<=n//2-2: continue
                    cnew=(a+1,b-1)+cp[2:]; wnew=count(n,cnew); dq=2*(a-b+1)
                    pred=-F(2*(m-1)*(n-1),m*n*n)*dq
                    with localcontext() as ctx:
                        ctx.prec=70
                        err=abs((Decimal(wnew)/Decimal(w)).ln()-dec(pred))*n**3
                    maxerr=max(maxerr,err);ct+=1
            print(m,n,ct,f'{maxerr:.7f}',f'{float(maxmean):.7f}',
                  f'{float(maxvar):.7f}',f'{float(maxthird):.7f}',flush=True)


def reference_checks():
    r=4; cols=[]
    for pos in combinations(range(r),r//2):
        cols.append(tuple(1 if i in pos else -1 for i in range(r)))
    D=[[sum(a*b for a,b in zip(x,y)) for y in cols] for x in cols];h=len(cols)
    a=F(r,r-1);m2=F(r*r,r-1);mx=F(r**3,(r-1)**2)
    for i,j in product(range(h),repeat=2):
        assert F(sum(D[i][j]*D[j][k]*D[k][i] for k in range(h)),h)==a*D[i][j]**2
    # Disjoint pair and triangle, with a sixth dummy; use scaled integer kernels.
    sums=[0]*4
    for inds in product(range(h),repeat=6):
        i,j,k,l,m,n=inds
        P=D[i][j]**2*m2.denominator-m2.numerator
        X=D[k][l]*D[l][m]*D[m][k]*mx.denominator-mx.numerator
        T=sum(D[inds[u]][inds[v]] for u,v in combinations(range(6),2))
        for q in range(4): sums[q]+=P*X*T**q
    assert sums==[0]*4,sums
    sh1=sum((D[i][j]**2-m2)*(D[i][k]*D[k][l]*D[l][i]-mx)
            for i,j,k,l in product(range(h),repeat=4))
    assert sh1==0
    sh2=F(sum((D[i][j]**2-m2)*(D[i][j]*D[j][k]*D[k][i]-mx)
              for i,j,k in product(range(h),repeat=3)),h**3)
    vp=F(sum((D[i][j]**2-m2)**2 for i,j in product(range(h),repeat=2)),h*h)
    assert sh2==a*vp
    print('Reference conditional projection, degree-0..3 disjoint cancellation, shared-one and shared-two identities: exact PASS.',flush=True)

if __name__=='__main__':
    reference_checks()
    margin_diagnostics()
