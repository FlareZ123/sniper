#!/usr/bin/env python3
"""Finite diagnostics of the two analytic exceptional monochromatic-core gadgets.
Not an exhaustive proof of the unbounded theorem. Colour c=0, e=1, f=2.
"""
from itertools import combinations, permutations

def target(m):
    n=m+2; x,y,p,u=0,1,2,3
    H=[[None]*n for _ in range(n)]
    for i,j in combinations(range(n),2):
        if i==x: col=0 if j==p else 1
        elif i==y: col=2
        else: col=0
        H[i][j]=H[j][i]=col
    return H

def check(m,b):
    H=target(m); n=len(H); x,y,p,u=0,1,2,3
    R=(p,u) if b==0 else (y,p)
    W=tuple(i for i in range(n) if i not in R)
    cross={w:(1 if w==y else 0) if b==0 else (0 if w==x else 2) for w in W}
    d=2; a=1
    assert H[R[0]][R[1]]==b
    assert all(H[i][j]!=d or any(H[i][k]!=H[j][k] for k in range(n) if k not in (i,j))
               for i,j in combinations(range(n),2))
    cuts=0; tries=0
    for s in range(3):
        for S in combinations(range(n),s):
            if s==2 and H[S[0]][S[1]]!=a: continue
            V=tuple(v for v in range(n) if v not in S)
            for mask in range(1,(1<<len(V))-1):
                A=tuple(v for i,v in enumerate(V) if mask>>i&1)
                B=tuple(v for i,v in enumerate(V) if not mask>>i&1)
                col={v:H[v][A[0]] for v in B}
                if any(H[v][w]!=col[v] for v in B for w in A): continue
                cuts+=1
                for root in permutations(R,s):
                    opts={v:tuple(w for w in W if cross[w]==col[v] and
                                  all(H[v][z]==H[w][r] for z,r in zip(S,root))) for v in B}
                    if any(not opts[v] for v in B): continue
                    tries+=1
                    order=sorted(B,key=lambda v:len(opts[v])); assign={}
                    gen=set(range(3,n))-set(R)
                    def rec(i):
                        if i==len(order): return True
                        v=order[i]; unused_generic=False
                        for w in opts[v]:
                            if w in gen and w not in assign.values():
                                if unused_generic: continue
                                unused_generic=True
                            if all(H[v][z]==(d if w==r else H[w][r]) for z,r in assign.items()):
                                assign[v]=w
                                if rec(i+1): return True
                                del assign[v]
                        return False
                    if rec(0): raise AssertionError((m,b,A,B,S,root,assign))
    return cuts,tries

if __name__=='__main__':
    total=[0,0]
    for m in range(6,13):
        for b in (0,2):
            c,t=check(m,b); total[0]+=c; total[1]+=t
            print(f'm={m} b={b} uniform partitions={c} nonempty profile domains={t} PASS',flush=True)
    assert total==[179768,14]
    print('TOTAL',total,'PASS')
