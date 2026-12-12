#!/usr/bin/env python3
"""NC-partition dynamic programs for positroid rank profiles and rank-budget optimization.
Input: n, total rank, gap costs U[i][j] (rank minus rank of complement of
open clockwise interval (i,j)); for i=j the gap is E-{i}.
No oracle calls inside the DP. The exhaustive test uses decorated permutations.
"""
import random,sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[4]/"problems"/"benedetti-dochtermann-knauer-li-positroid-retract"/"sims"))
from check import generate

def gap_costs(n,r,rank):
    E=(1<<n)-1
    U=[[None]*n for _ in range(n)]
    for i in range(n):
        g=0;k=(i+1)%n
        for _ in range(n):
            U[i][k]=r-rank[E^g]
            g|=1<<k;k=(k+1)%n
    return U

def profile(n,r,U,allowed=None):
    """min rank for each cardinality, with witness mask; allowed is a mask."""
    if allowed is None:allowed=(1<<n)-1
    F={};G={};empty={0:(0,0)}
    def ff(a,b):return empty if a>b else F[a,b]
    def put(T,k,c,m):
        if k not in T or c<T[k][0]:T[k]=(c,m)
    for L in range(1,n+1):
        for a in range(n-L+1):
            b=a+L-1;H={}
            if (allowed>>b)&1 and (allowed>>a)&1:
                if a==b:H[1]=(0,1<<a)
                else:
                    for p in range(a,b):
                        for k1,(c1,m1) in G[a,p].items():
                            for k2,(c2,m2) in ff(p+1,b-1).items():
                                put(H,k1+k2+1,c1+c2-U[p][b],m1|m2|1<<b)
            G[a,b]=H
            T=dict(ff(a+1,b))
            for c in range(a,b+1):
                for k1,(c1,m1) in G[a,c].items():
                    for k2,(c2,m2) in ff(c+1,b).items():
                        put(T,k1+k2,c1+c2+r-U[c][a],m1|m2)
            F[a,b]=T
    return ff(0,n-1)

def budget(n,r,U,w,allowed=None):
    """Max weight by rank upper bound. Exact partition cost first, then prefix maxima."""
    if allowed is None:allowed=(1<<n)-1
    F={};G={};empty={0:(0,0)}
    def ff(a,b):return empty if a>b else F[a,b]
    def put(T,c,v,m):
        if -r<=c<=r and (c not in T or v>T[c][0]):T[c]=(v,m)
    for L in range(1,n+1):
        for a in range(n-L+1):
            b=a+L-1;H={}
            if (allowed>>b)&1 and (allowed>>a)&1:
                if a==b:H[0]=(w[a],1<<a)
                else:
                    for p in range(a,b):
                        for c1,(v1,m1) in G[a,p].items():
                            for c2,(v2,m2) in ff(p+1,b-1).items():
                                put(H,c1+c2-U[p][b],v1+v2+w[b],m1|m2|1<<b)
            G[a,b]=H
            T=dict(ff(a+1,b))
            for c in range(a,b+1):
                for c1,(v1,m1) in G[a,c].items():
                    for c2,(v2,m2) in ff(c+1,b).items():
                        put(T,c1+c2+r-U[c][a],v1+v2,m1|m2)
            F[a,b]=T
    T=ff(0,n-1)
    assert all(c>=0 for c in T)
    return [max((vm for c,vm in T.items() if c<=q),key=lambda vm:vm[0]) for q in range(r+1)]

def test(nmax):
    rng=random.Random(261234);total=0;weighted=0;fixed=0
    for n in range(1,nmax+1):
        records=generate(n)
        for bs,*_ in records:
            r=bs[0].bit_count();R=[max((s&b).bit_count() for b in bs) for s in range(1<<n)];U=gap_costs(n,r,R)
            for allowed in ((1<<n)-1,rng.randrange(1<<n)):
                P=profile(n,r,U,allowed)
                expected={k:min(R[s] for s in range(1<<n) if s&~allowed==0 and s.bit_count()==k) for k in range(allowed.bit_count()+1)}
                assert {k:c for k,(c,m) in P.items()}==expected,(n,bs,allowed,P,expected)
                assert all(R[m]==c and m&~allowed==0 and m.bit_count()==k for k,(c,m) in P.items())
                assert P[allowed.bit_count()][0]==R[allowed]
                fixed+=1
            for w in ([1]*n,[rng.randrange(-9,10) for _ in range(n)]):
                V=budget(n,r,U,w)
                weights=[sum(w[i] for i in range(n) if (s>>i)&1) for s in range(1<<n)]
                assert [v for v,m in V]==[max(weights[s] for s in range(1<<n) if R[s]<=q) for q in range(r+1)]
                assert all(R[m]<=q and weights[m]==v for q,(v,m) in enumerate(V))
                weighted+=r+1
            total+=1
        print(n,'positroids',len(records),'total',total,'profile checks',fixed,'rank budget checks',weighted,flush=True)
if __name__=='__main__':test(int(sys.argv[1]) if len(sys.argv)>1 else 6)
