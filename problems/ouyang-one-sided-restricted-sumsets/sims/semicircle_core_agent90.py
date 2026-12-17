#!/usr/bin/env python3
"""Exact finite certificate for Agent90's mixed-energy core theorem, #6463.

Input: the complete rational 14-point model corpus at unsigned cap 21,
generated from the pinned models13-source.tar.gz archive as described in
the proof. No modular search, floating-point arithmetic, or witness data.
"""
import math
import sys
from collections import Counter, defaultdict
from itertools import combinations

def M(s,k):
    q,a=divmod(s,k)
    return k*q*(q-1)//2+a*q

def fourier_check():
    for m in range(16,25):
        n=16
        E=m*n+2*M(n*(m-1),m+n-4)
        # p*(E-121*m) > m*m*(n*n-121), for all p >=257.
        assert E-121*m>0
        assert 257*(E-121*m)>m*m*(n*n-121)
        if m>=23:
            assert E-144*m>0
            assert 257*(E-144*m)>m*m*(n*n-144)
    # The same independent mixed-energy bound gives a 15-point core
    # at n=17 under the separate normalization 17<=m<=24.
    for m in range(17,25):
        n=17
        E=m*n+2*M(n*(m-1),m+n-4)
        assert E-121*m>0
        assert 257*(E-121*m)>m*m*(n*n-121)
    print("FOURIER PASS")

def add(x,y): return (x[0]+y[0],x[1]+y[1])
def sub(x,y): return (x[0]-y[0],x[1]-y[1])
def det(x,y): return x[0]*y[1]-x[1]*y[0]
def primitive(x):
    g=math.gcd(*x)
    assert g
    z=(x[0]//g,x[1]//g)
    return z if z>(0,0) else (-z[0],-z[1])
def Dset(A): return {sub(x,y) for x in A for y in A}
def dirs(A): return {primitive(sub(x,y)) for x,y in combinations(A,2)}
def volume(A): return max((abs(det(x,y)) for x,y in combinations(A,2)),default=0)

def planar(U,cap):
    D=Dset(U); ru=(len(D)-1)//2; V=volume(D)
    assert V>0 and 15*V<257
    # Any modular outlier has at least 14-2*(cap-ru) core
    # incidences. In the case not already handled by the 3D/5D
    # determinant argument, all these incidences are rational.
    c=Counter(add(u,d) for u in U for d in D)
    cand=sorted(x for x,q in c.items() if x not in U and q>=14-2*(cap-ru))
    forbidden_core=dirs(D)
    forbidden_cross={x:{primitive(sub(sub(x,u),d)) for u in U for d in D
                        if sub(x,u)!=d} for x in cand}
    largest=0; ndirs=0; pairs=0
    for x,y in combinations(cand,2):
        pairs+=1
        T=Dset(U+[x,y])
        remaining=dirs(T)-forbidden_core-forbidden_cross[x]-forbidden_cross[y]
        # All point-difference directions are prohibited by injectivity.
        remaining-={primitive(v) for v in T if v!=(0,0)}
        largest=max(largest,volume(remaining))
        ndirs=max(ndirs,len(remaining))
    assert largest<257
    return ru,V,len(cand),pairs,ndirs,largest

def main(path):
    fourier_check()
    counts=Counter(); spans=defaultdict(int); stats=defaultdict(list)
    for line in open(path):
        a=list(map(int,line.split()))
        assert len(a)==43 and a[0] in (1,2)
        U=list(zip(a[1::3],a[2::3]))
        assert len(set(U))==14 and all(z==0 for z in a[3::3])
        d=a[0]
        if d==1:
            L=[x for x,y in U]
            assert all(y==0 for x,y in U) and min(L)==0 and math.gcd(*L)==1
            r=len({abs(x-y) for x,y in combinations(L,2)})
            spans[r]=max(spans[r],max(L))
        else:
            r,V,nc,np,nd,dm=planar(U,21)
            stats[r].append((V,nc,np,nd,dm))
        assert 13<=r<=21
        counts[d,r]+=1
    assert [counts[1,r] for r in range(13,22)]==[1,8,58,304,1334,5021,16838,51333,144697]
    assert [spans[r] for r in range(13,22)]==[13,15,17,19,21,23,26,30,34]
    assert [counts[2,r] for r in range(13,22)]==[0,0,0,0,0,0,1,1,12]
    assert stats[19]==[(12,8,28,10,60)]
    assert stats[20]==[(12,6,15,6,60)]
    assert sum(x[1] for x in stats[21])==6 and max(x[1] for x in stats[21])==1
    print("LINE",sorted(spans.items()))
    for r,rows in sorted(stats.items()):
        print("PLANAR",r,"models",len(rows),"max volume",max(x[0] for x in rows),
              "candidate pairs",sum(x[2] for x in rows),"max remaining determinant",max(x[4] for x in rows))
    print("CORE21 PASS: 219594 line models, 14 planar models, 43 outlier pairs.")

if __name__=="__main__":
    assert len(sys.argv)==2
    main(sys.argv[1])
