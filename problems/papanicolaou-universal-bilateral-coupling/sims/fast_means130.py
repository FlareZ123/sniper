"""Sparse exact formal Riccati means, via downward-closed return degrees."""
from itertools import product
from collections import defaultdict
from math import gcd
from laurent_short_returns13 import rows, dot

def means_fast(S,N):
    ds=(N+1)//2
    ret=[m for n in range(1,ds+1) for m in rows(n) if dot(m,S)==0]
    allowed={u for m in ret for u in product(*(range(v+1) for v in m)) if any(u)}
    C={}
    for m in sorted(allowed,key=lambda x:(sum(x),x)):
        d=sum(m); max_t=N-2*d+1
        freq=dot(m,S)
        if d==1:
            vals=[-1]
            for t in range(1,max_t+1):vals.append(-freq*vals[-1])
        else:
            vals=[0]*(max_t+1)
            # Both orientations occur in the Riccati square.
            for u in product(*(range(v+1) for v in m)):
                if not any(u) or u==m:continue
                v=tuple(a-b for a,b in zip(m,u))
                if u>v:continue
                A,B=C[u],C[v]
                mult=1 if u==v else 2
                for t in range(max_t+1):
                    vals[t]-=mult*sum(A[j]*B[t-j] for j in range(t+1))
            for t in range(1,max_t+1):vals[t]-=freq*vals[t-1]
        C[m]=vals
    H=[{} for _ in range(N+1)]
    for m in ret:
        i=2*sum(m)-1
        for t,c in enumerate(C[m]):
            if c:H[i+t][m]=c
    return H

def inputs_fast(S,N):
    F=[{(1,1,1,1):1,(0,0,0,0):-1}]
    for h in means_fast(S,N):
        if not h:continue
        assert len({t[:3] for t in h})==len(h)
        m=tuple(min(t[i] for t in h) for i in range(3));d=gcd(*h.values())
        F.append({tuple(t[i]-m[i] for i in range(3))+(0,):v//d for t,v in h.items()})
    return F

if __name__=='__main__':
    from laurent_short_returns13 import means
    from random import Random
    from time import monotonic
    rng=Random(130)
    t0=monotonic();cnt=0
    for _ in range(200):
        s=tuple(sorted(rng.sample([i for i in range(-50,51) if i],4)))
        N=rng.randrange(7,22)
        A=means(s,N);B=means_fast(s,N)
        assert A==B,(s,N,A,B)
        cnt+=1
    print('independent exact recurrence matches',cnt,'supports in',monotonic()-t0,'s')
