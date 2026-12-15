"""Exact ambient inverse-Z reconstruction; no third-party dependencies."""
from functools import lru_cache
from itertools import combinations, product
from collections import defaultdict
from fractions import Fraction
from math import prod
import random

@lru_cache(None)
def G(n,k,q):
    if not 0 <= k <= n:return 0
    if k==0 or k==n:return 1
    return G(n-1,k-1,q)+q**k*G(n-1,k,q)
def u(n,q):return q**(n*(n-1)//2)
@lru_cache(None)
def P(n,q):return tuple(G(n,i,q)*u(i,q)*u(n-i,q) for i in range(n+1))
@lru_cache(None)
def K(R,b,i,q):
    if not 0<=i<=R:return 0
    i=min(i,R-i)
    if b==0:return P(R,q)[i]
    if i==0:return (-1)**b*u(R-b,q)
    if i<b:return 0
    m=R-b
    return u(i-b,q)*(G(m,i,q)*G(i-1,b,q)*u(m-i,q)-G(m,i-b,q)*G(m-i+b-1,b-1,q)*u(m-i+1,q))

def check_kernels():
    checked=0
    for q in (2,3,4,5,7):
        for b in range(13):
            prev=[]
            for m in range(17):
                d=b+m
                low=[(-1)**d*(int(m==i==0)-sum(G(m,k,q)*(-1)**(b+k)*prev[k][i] for k in range(m) if i<len(prev[k]))) for i in range(d//2+1)]
                seq=low+low[:(d+1)//2][::-1]
                assert seq==[K(d,b,i,q) for i in range(d+1)]
                prev.append(seq)
                for i in range(d+1):
                    # Independent closed polynomial kernel, using full PG convolution.
                    c=0
                    for a in range(min(b,m)+1):
                        p=P(m-a,q)
                        c+=(-1)**(b+a)*G(m,a,q)*((p[i-a] if 0<=i-a<len(p) else 0)+(p[i-b] if a!=b and 0<=i-b<len(p) else 0))
                    assert seq[i]==c
                    if b:
                        x=Fraction(1,q**i);y=Fraction(1,q**(d-i))
                        num=Fraction(1,q**(b*d))*prod((1-q**l*x)*(1-q**l*y) for l in range(1,b))*(2-q**b-x-y+Fraction(q**b,q**d))
                        den=prod(1-Fraction(q**l,q**d) for l in range(b))*prod(1-Fraction(1,q**l) for l in range(1,b+1))
                        assert num/den==Fraction(c,P(d,q)[i])
                    checked+=1
    print('kernel coefficient checks',checked)

def canonical(v,q):
    first=next((x for x in v if x),0)
    if not first:return None
    inv=pow(first,-1,q)
    return tuple(x*inv%q for x in v)

@lru_cache(None)
def ambient(q,R):
    # All RREF subspaces, projective-point masks, over prime fields.
    points=sorted({canonical(v,q) for v in product(range(q),repeat=R)}-{None})
    pos={v:i for i,v in enumerate(points)}
    spaces=[]
    for d in range(R+1):
        for piv in combinations(range(R),d):
            free=[(i,j) for i,p in enumerate(piv) for j in range(p+1,R) if j not in piv]
            for values in product(range(q),repeat=len(free)):
                rows=[[int(j==p) for j in range(R)] for p in piv]
                for (i,j),v in zip(free,values):rows[i][j]=v
                mask=0
                for c in product(range(q),repeat=d):
                    v=canonical(tuple(sum(c[i]*rows[i][j] for i in range(d))%q for j in range(R)),q)
                    if v is not None:mask|=1<<pos[v]
                spaces.append((d,mask))
    assert len(set(spaces))==len(spaces)==sum(G(R,d,q) for d in range(R+1))
    return tuple(points),tuple(spaces)

def direct(q,R,E):
    _,spaces=ambient(q,R)
    # Each flat trace is assigned the rank of the smallest subspace realizing it.
    ranks={}
    for d,T in spaces:ranks.setdefault(E&T,d)
    if ranks[E]!=R:return None
    L=sorted((r,F) for F,r in ranks.items())
    mu=[];Q=[];Y=[]
    for j,(r,F) in enumerate(L):
        below=[k for k,(_,A) in enumerate(L[:j]) if A&F==A]
        col={k:-sum(mu[l].get(k,0) for l in below if l>=k) for k in below}
        col[j]=1;mu.append(col)
        if r==0:Q.append((1,));Y.append((1,));continue
        high=[0]*(r+1)
        for k in below:
            shift=r-L[k][0]
            for i,v in enumerate(Q[k]):high[i+shift]+=(-1)**shift*col[k]*v
        Y.append(tuple(high[max(i,r-i)] for i in range(r+1)))
        Q.append(tuple(Y[-1][i]-high[i] for i in range((r+1)//2)))
        assert Q[-1][0]==(-1)**r*col[0]
    source=defaultdict(int);index={F:j for j,(_,F) in enumerate(L)}
    deficiency=0
    for d,T in spaces:
        F=E&T;r=ranks[F];deficiency=max(deficiency,d-r)
        for a,v in enumerate(Q[index[F]]):
            i=r-a
            if i<=d//2:source[d,i]+=(-1)**r*v
    answer=tuple(sum(h*K(R-2*i,d-2*i,j-i,q) for (d,i),h in source.items()) for j in range(R+1))
    assert answer==Y[-1],(q,R,E,source,answer,Y[-1])
    return deficiency

def check_restrictions():
    rng=random.Random(781215);counts=defaultdict(int)
    for q,R in ((2,3),(2,4),(3,3),(2,5),(3,4)):
        points,_=ambient(q,R);N=len(points);full=(1<<N)-1
        samples=range(1<<N) if N<=15 else [full,0]+[sum((rng.random()<p)<<i for i in range(N)) for p in (.2,.35,.5,.65,.8,.9,.98) for _ in range(25)]
        for E in samples:
            d=direct(q,R,E)
            if d is not None:counts[q,R,d]+=1
        print('restriction checks',q,R,sorted((d,c) for (a,b,d),c in counts.items() if (a,b)==(q,R)),flush=True)
    print('spanning restrictions',sum(counts.values()))

if __name__=='__main__':
    check_kernels();check_restrictions();print('PASS')
