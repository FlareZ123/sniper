#!/usr/bin/env python3
"""Independent count and terminal-color / curvature replay (standard-library Python)."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
import random, re, sys

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a): c[i]+=x
    for i,x in enumerate(b): c[i]+=x
    return c

def geom(n): return [1]*n

def prodpol(polys):
    p=[1]
    for q in polys: p=mul(p,q)
    return p

def ev(p,z):
    t=0
    for x in reversed(p): t=t*z+x
    return t

def make(l,pairs):
    s=l+4
    U=[geom(a+b-1) for a,b in pairs]
    A=[mul(geom(a-1),geom(b-1)) if min(a,b)>1 else [0] for a,b in pairs]
    V=[add([0]*(a-1)+geom(b),[0]*(b-1)+geom(a-1)) for a,b in pairs]
    # Positive telescoping expression, independent of signed division.
    P=mul(prodpol(U),geom(s))
    for i in range(5): P=add(P,[0]*s+prodpol(V[:i]+[A[i]]+U[i+1:]))
    while len(P)>1 and P[-1]==0:P.pop()
    M=l+sum(a+b for a,b in pairs);n=M-5
    assert len(P)==n-1 and P[0]==1 and min(P)>=0
    # Verify (1-z)h=prod U - z^s prod V coefficient by coefficient.
    R=add(prodpol(U),[0]*s+[-v for v in prodpol(V)])
    L=mul(P,[1,-1]); assert L==R
    return P,prodpol(U),[0]*s+prodpol(V),n

def direct_colors(q,l,pairs):
    # Fixed endpoint walk counts, derived by updating a single start-color row.
    def path(k):
        row=[1]+[0]*(q-1)
        for _ in range(k):
            total=sum(row);row=[total-x for x in row]
        return row[0],row[1]
    pair_counts=[]
    for bundle in [[l]]+[list(p) for p in pairs]:
        x=y=1
        for k in bundle:
            a,b=path(k);x*=a;y*=b
        pair_counts.append((x,y))
    ans=0
    # Enumerate literal assignments of the six hub colors; no transfer eigenvalues.
    # Fix hub zero by color symmetry, then multiply by q.
    for rest in product(range(q),repeat=5):
        v=(0,)+rest;t=1
        for i,(a,b) in enumerate(pair_counts):t*=a if v[i]==v[(i+1)%6] else b
        ans+=t
    return q*ans

def moments(poly,z):
    p=[a*z**j for j,a in enumerate(poly)];Z=sum(p)
    mu=sum(j*a for j,a in enumerate(p))/Z
    var=sum(j*j*a for j,a in enumerate(p))/Z-mu*mu
    return Z,mu,var

def counts():
    # Coefficient of Y^5 in prod_c (1-Y X^c)^(-number of types),
    # once for cap groups and once for unordered pair multisets.
    out=[]
    for use_pairs in [False,True]:
        f=[[0]*45 for _ in range(6)];f[0][0]=1
        for c in range(1,41):
            for _ in range((c+2)//2 if use_pairs else 1):
                for k in range(1,6):
                    for S in range(c,45):f[k][S]+=f[k-1][S-c]
        per={n:sum(f[5][S] for S in range(5,n-5)) for n in range(11,51)}
        # n=M-5=S+l+5, so S<=n-6.
        out.append(per)
    return out

def main():
    group,profiles=counts()
    if len(sys.argv)>1:
        log=open(sys.argv[1]).read()
        found={int(n):int(c) for n,c in re.findall(r'^order (\d+) groups (\d+)$',log,re.M)}
        assert found=={n:c for n,c in group.items() if c}
        m=re.search(r'^PASS groups (\d+).* unresolved 0$',log,re.M)
        assert m and int(m[1])==sum(group.values())
    print('GROUPS',sum(group.values()),'UNORDERED BUNDLE MULTISETS',sum(profiles.values()))
    rng=random.Random(36123551); colors=jets=0
    for _ in range(240):
        l=rng.randrange(1,12);pairs=[]
        for i in range(5):
            a=rng.randrange(1,7);b=rng.randrange(1,8)
            if a+b==2:b=2
            pairs.append((a,b))
        P,U,T,n=make(l,pairs)
        for q in (2,3,4):
            z=F(1,1-q)
            assert direct_colors(q,l,pairs)==(-1)**n*(1-z)*z**(-n)*ev(P,z)
            colors+=1
        for z in (F(1,3),F(2,3),F(7,8),F(23,25)):
            _,mu,var=moments(P,z);u,muU,varU=moments(U,z);t,muT,varT=moments(T,z)
            r=t/u;D=muT-muU;g=z/(1-z);d=n-1
            assert mu==g+muU-r*D/(1-r)
            F0=mu+var-d-1/(1-z)**2
            F1=muU+varU-d-1+r/(1-r)*(varU-varT-D)-r*D*D/(1-r)**2
            assert F0==F1
            pivot=F(rng.randrange(-3,50),2);A=F(1,4)
            gap=1/(1-z)**2-1/(1-A)**2
            B=lambda m,v:m+v-d-1+(m+g-pivot)**2+gap
            assert (1-r)*(F0+(mu-pivot)**2+gap)==B(muU,varU)-r*B(muT,varT)
            jets+=1
    print('PASS direct color counts',colors,'exact moment and tangent identities',jets)
if __name__=='__main__':main()
