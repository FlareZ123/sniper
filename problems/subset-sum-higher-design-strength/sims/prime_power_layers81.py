#!/usr/bin/env python3
"""Exact diagnostics for primitive-direction odd cyclic prime-power layer exclusion.
Analytic proof in prime-power-layer-obstruction-agent81.md; no finite cutoff.
"""
from math import comb, gcd
from random import Random

def B(n,k):
    return comb(n,k) if 0<=k<=n else 0

def T(q,k,x,y):
    """Unweighted triangle: t>=1, i,j>=0, t+i+j=k, ty+i-j=x (mod q)."""
    ans=0
    for t in range(1,k+1):
        j=((t*y+k-t-x)*pow(2,-1,q))%q if q>1 else 0
        if j<=k-t: ans+=1+(k-t-j)//q
    return ans

def layer(n,p,q,k,x,y):
    d=q//p
    return sum((-1)**l*B(n//q,l)*(q*T(q,k-q*l,x,y)-d*T(d,k-q*l,x,y))
               for l in range(k//q+1))

def carry(q,k,x,y):
    r=k%q; inv=pow(2,-1,q); a=[0]*3
    for t in range(1,q):
        i=((r-t+x-t*y)*inv)%q
        j=((r-t-x+t*y)*inv)%q
        d=(t+i+j-r)//q
        assert 0<=d<=2
        a[d]+=1
    return a

def run():
    rng=Random(81); align=gap=bound=raw=margin=0
    for q in (3,5,7,9,11,13,25,27,49,81,125):
        for _ in range(60):
            k=q*rng.randrange(1,5)-1; x=q*rng.randrange(10); y=rng.randrange(q)
            a=carry(q,k,x,y)
            assert a==[(q-1)//2,(q-1)//2,0]
            assert T(q,k,x,y)==T(q,k,x,0)
            align+=1
    for p,e in [(3,3),(3,4),(3,5),(5,3),(5,4),(7,3),(11,3),(13,3)]:
        n=p**e
        for _ in range(150):
            k=rng.randrange(2,(n-3)//2+1); x=rng.randrange(n)
            q=p
            while (k+1)%q==x%q==0:q*=p
            d=q//p; m=n//q; s,r=divmod(k,q)
            if q>k:
                total=sum(gcd(t,n)*sum(1 for j in range(k-t+1) if (k-t-2*j-x)%gcd(t,n)==0) for t in range(1,k+1))
                assert total==k*(k+1)//2
                vals={T(n,k,x,y) for y in range(n) if y not in (1,n-1)}
                assert len(vals)>1
                raw+=1
                continue
            if s>=1 and q<n and m>=3:
                if x%q: y,z=1+q,q-1
                else:y,z=0,1+q
                actual=abs(layer(n,p,q,k,x,y)-layer(n,p,q,k,x,z))
                assert actual>=q*d*B(m-3,s-1)
                gap+=1
            Q=q
            while Q<=k:
                M=n//Q; S=k//Q; y=rng.randrange(n)
                assert abs(layer(n,p,Q,k,x,y))<=2*Q*Q*B(M,S)
                bound+=1; Q*=p
    for p in (3,5,7,11,13,17,19,23,29,31,37,43,61,97):
        for m in (p**j for j in range(2,7)):
            if m<1000*p:continue
            for s in (3,4,5,6,7,8,9,10):
                if s>(m-1)//2:continue
                if s<=5:
                    assert B(m-3,s-1)>32*p*m
                else:
                    L=m-m//p-3; h=s-1-s//p
                    assert 3<=h<=(L+1)//2
                    assert B(L,3)*2>9*p*m*m
                margin+=1
            L=m-m//p-3; s=(m-1)//2; h=s-1-s//p
            assert 3<=h<=(L+1)//2
            assert B(L,3)*2>9*p*m*m
            margin+=1
    print(f'PASS {align} aligned carries, {gap} leading gaps, {bound} layer bounds, {raw} raw exclusions, {margin} scalar margins')

if __name__=='__main__': run()
