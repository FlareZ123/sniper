#!/usr/bin/env python3
"""Exact four-root norm census for the nonunit-leading degree-40 sparse branch."""
from itertools import combinations
from collections import Counter
from math import gcd,isqrt

def bareiss(a):
    a=[r[:] for r in a];n=len(a);sign=prev=1
    for k in range(n-1):
        if a[k][k]==0:
            j=next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None:return 0
            a[k],a[j]=a[j],a[k];sign=-sign
        p=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                v=a[i][j]*p-a[i][k]*a[k][j];assert v%prev==0;a[i][j]=v//prev
            a[i][k]=0
        prev=p
    return sign*a[-1][-1]

def norm(c,phi):
    n=len(phi)-1;columns=[]
    for i in range(n):
        p=[0]*i+c[:]
        while len(p)>n:
            v=p.pop();j=len(p)-n
            for k in range(n):p[j+k]-=v*phi[k]
        columns.append(p+[0]*(n-len(p)))
    return abs(bareiss(list(map(list,zip(*columns)))))

def phi39():
    # Phi_39 = Phi_13(X^3)/Phi_13(X), both monic.
    a=[int(i%3==0) for i in range(37)];b=[1]*13;q=[0]*25
    for i in range(24,-1,-1):
        q[i]=a[i+12]
        for j in range(13):a[i+j]-=q[i]*b[j]
    assert not any(a);return q

def census(m,a,b,phi):
    norms={}
    for i,j in combinations(range(1,m),2):
        c=[0]*m
        for e,s in [(a*i+b*j,1),(a*j+b*i,-1),(b*j,-1),(b*i,1),(a*j,1),(a*i,-1)]:c[e%m]+=s
        norms[i,j]=norm(c,phi)
    counts=Counter()
    for i,j,k in combinations(range(1,m),3):
        # All three columns nonzero; repeated values in either nonconstant column or ratio impossible.
        t=(0,i,j,k)
        if any(len({s*l%m for l in t})!=4 for s in (a,b,a-b)):continue
        g=gcd(norms[i,j],norms[i,k],norms[j,k],norms[j-i,k-i]);assert g>0
        counts[g]+=1
    return dict(sorted(counts.items()))

def factor(n):
    p=2;out={}
    while p*p<=n:
        while n%p==0:out[p]=out.get(p,0)+1;n//=p
        p=3 if p==2 else p+2
    if n>1:out[n]=out.get(n,0)+1
    return out

if __name__=='__main__':
    for m,a,b,phi in [(39,32,33,phi39()),(13,6,7,[1]*13)]:
        c=census(m,a,b,phi);print(m,c,flush=True)
        assert c==({169:5648,13351:48,4826809:220,74926657:24} if m==39 else {2197:220})
        for g,n in c.items():print(g,factor(g),n,flush=True)

def residual(p,z,m=39,a=32,b=33):
    zz=[pow(z,i,p) for i in range(m)]
    assert pow(z,m,p)==1 and len(set(zz))==m
    def det(i,j):return sum(s*zz[e%m] for e,s in [(a*i+b*j,1),(a*j+b*i,-1),(b*j,-1),(b*i,1),(a*j,1),(a*i,-1)])%p
    zeros={(i,j) for i,j in combinations(range(1,m),2) if det(i,j)==0}
    return [(i,j,k) for i,j,k in combinations(range(1,m),3) if all(len({s*l%m for l in (0,i,j,k)})==4 for s in (a,b,a-b)) and all((s,t) in zeros for s,t in ((i,j),(i,k),(j,k)))]

if __name__=='__main__':
    for p,g in [(79,3),(443353,10)]:
        assert all(p%d for d in range(2,isqrt(p)+1))
        z=pow(g,(p-1)//39,p)
        got=residual(p,z);assert not got
        print('residual',p,z,got,flush=True)
    print('PASS: all nonunit-leading branches')
