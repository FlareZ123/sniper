#!/usr/bin/env python3
"""Fixed matching, marked-neighborhood overlap, and maximum-clique hit bounds."""
from functools import lru_cache
from math import comb
from collections import Counter

def C(n,k):return comb(n,k) if 0<=k<=n else 0

@lru_cache(None)
def states(r,q,u,v):
    return tuple(range(max(0,u+v-r),min(u,v)+1))

@lru_cache(None)
def allowed(r,q,u,v,p,w,s):
    """Max possible rank-s switch sets hitting >=w marked nonneighbors."""
    best=-1
    for a in range(max(p,u-(r-q)),min(u,q,q-v+p)+1):
        P=a-p;N=v-p;Z=q-P-N
        if min(P,N,Z)<0:continue
        b=sum(C(P,i)*C(N,j)*C(Z,s-i-j) for i in range(P+1)
              for j in range(N+1) if r-u+i-j>=w)
        best=max(best,b)
    assert best>=0,(r,q,u,v,p,w,s)
    return best

@lru_cache(None)
def class_count(u,v,p,s,lo,hi):
    """Among switch sets in Q_B, count those with K_B degree in [lo,hi]."""
    return sum(C(p,j)*C(v-p,s-j) for j in range(p+1) if lo<=u-j<=hi)

def check(qmax=3):
    total=0;tested=0
    for q in range(1,qmax+1):
        r=q+1;full=(1<<r)-1
        optional=[(i,j)for i in range(q)for j in range(r)if i!=j]
        for code in range(1<<len(optional)):
            adj=[full^(1<<i) for i in range(q)]
            for k,(i,j) in enumerate(optional):
                if code>>k&1:adj[i]^=1<<j
            common=[full]*(1<<q)
            for S in range(1,1<<q):
                b=S&-S;common[S]=common[S^b]&adj[b.bit_length()-1]
            g=Counter(S.bit_count()for S in range(1<<q)if common[S].bit_count()+S.bit_count()==r)
            for L in range(1<<r):
                u=L.bit_count()
                for R in range(1<<q):
                    v=R.bit_count();p=(L&R).bit_count();assert p in states(r,q,u,v)
                    D=Counter((S.bit_count(),(common[S]&L).bit_count()) for S in range(1<<q) if S&R==S)
                    omega=max(s+k for s,k in D)
                    w=min(r-omega,q-v)
                    if w<=0:continue
                    tested+=1
                    for s in range(q+1):
                        assert g[s]<=allowed(r,q,u,v,p,w,s),(r,q,L,R,w,s,g[s])
                        for lo in range(u+1):
                            for hi in range(lo,u+1):
                                actual=sum(D[s,k]for k in range(lo,hi+1))
                                h=class_count(u,v,p,s,lo,hi)
                                assert g[s]-C(q,s)+h<=actual<=C(q,s)-g[s]+h,(r,q,L,R,w,s,lo,hi)
                        for k in range(u+1):
                            assert class_count(u,v,p,s,k,k)==sum(1 for S in range(1<<q) if S&R==S and S.bit_count()==s and u-(S&L).bit_count()==k)
                    total+=1
    print('EXACT MARK MATCHING PASS',total,'tested',tested,flush=True)

if __name__=='__main__':
    import sys
    check(int(sys.argv[1])if len(sys.argv)>1 else 3)
