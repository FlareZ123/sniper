#!/usr/bin/env python3
"""Exact finite-period compression test, using stationary integer-base carry matrices."""
from collections import Counter, deque
from math import gcd
from functools import reduce
from spectrum18 import classify, subsets, graph_live, mul, matvec

def matrices(a,b,cap=100000):
    ds=subsets(a)
    if len(set(ds))!=len(ds): raise ValueError('repeated indexed digit')
    D=set(ds); q=max(D)//(b-1)+1
    rows=tuple(tuple(int(b*s+e-t in D) for s in range(q) for t in range(q)) for e in range(b))
    S=graph_live(rows,b,q);rows=tuple(tuple(row[s*q+t] for s in S for t in S) for row in rows);q=len(S)
    I=tuple(int(i==j) for i in range(q) for j in range(q))
    W={I};Q=deque(W)
    while Q:
        F=Q.popleft()
        for A in rows:
            G=mul(F,A,q)
            if max(G,default=0)>1:raise ValueError('stationary finite collision')
            if G not in W:
                W.add(G);Q.append(G)
                if len(W)>cap:raise OverflowError('matrix monoid cap')
    return S,rows,I

def length_sets(rows,I,q,flagged,cap=100000):
    """List every distinct exact-length set up to its first repeat."""
    X=frozenset({(I,False)}) if flagged else frozenset({I})
    seen={};out=[];b=len(rows)
    n=0
    while X not in seen:
        seen[X]=n;out.append(X)
        if len(out)>cap:raise OverflowError('length-set cap')
        if flagged:
            X=frozenset((mul(F,A,q),f or e!=b-1) for F,f in X for e,A in enumerate(rows))
        else:X=frozenset(mul(F,A,q) for F in X for A in rows)
        n+=1
    return out,seen[X]

def coeff(a):
    c=Counter({0:1})
    for w in a:
        c=c+Counter({s+w:k for s,k in c.items()})
    return c

def exact_compressed(a,b,prefix,N,P):
    if N<0 or P<=0:raise ValueError('invalid lengths')
    Q=b**P-1;scale=b**N*Q
    return tuple([scale*w for w in prefix]+[w*b**(N-i)*Q for i in range(1,N+1) for w in a]+[w*b**(P-j) for j in range(1,P+1) for w in a])

def seek(a,b,prefix=(),K=6,cap=100000):
    orig=classify(a,b,K,cap,prefix=prefix)
    if orig['status']!='exact':return orig
    target=set(orig['spectrum']); S,rows,I=matrices(a,b,cap);q=len(S)
    A,ap=length_sets(rows,I,q,False,cap)
    B,bp=length_sets(rows,I,q,True,cap)
    c=coeff(prefix)
    # The first flagged length state is uniquely empty-period-only (all flags false).
    for N,X in enumerate(A):
        for P,Y in enumerate(B):
            if P==0:continue
            vset={matvec(F,tuple(G[i*q+i] for i in range(q)),q) for F in X for G,f in Y if f}
            counts=set()
            for v in vset:
                z=Counter()
                for s,k in zip(S,v):
                    if k:
                        for h,n in c.items():z[h+s]+=k*n
                counts.update(z.values())
                if counts-target:break
            if counts==target:
                w=exact_compressed(a,b,prefix,N,P);g=reduce(gcd,w);w=tuple(t//g for t in w)
                return {'status':'exact finite compression','spectrum':sorted(counts),'N':N,'P':P,'weights':w,'prefix_length_sets':len(A),'period_length_sets':len(B),'cycles_begin':(ap,bp)}
    return {'status':'no periodic compression','spectrum':sorted(target),'prefix_length_sets':len(A),'period_length_sets':len(B),'cycles_begin':(ap,bp)}

if __name__=='__main__':
    for a,b,h in [((2,3),4,()),((2,3),4,(1,1)),((3,4,10),8,()),((6,7,28),8,()),((2,5),4,()),((3,12,18),8,(4,4)),((3,17),6,())]:
        print(a,b,h,seek(a,b,h),flush=True)
