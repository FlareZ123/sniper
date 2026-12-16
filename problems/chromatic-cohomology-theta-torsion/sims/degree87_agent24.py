#!/usr/bin/env python3
"""Degree-(8,7) Dowker realization using a collapsed prism-boundary cylinder."""
from itertools import combinations
from collections import Counter, defaultdict
from sparse_direct_agent24 import presentation
from degree8_agent24 import octa_interface, literal

def blocks():
    F=[]; bd=[tuple(range(4)),tuple(range(12,16)),tuple(range(20,24))]; at={}
    for l in range(3):
        for a in combinations(range(4),3):
            if l==1 and a==(0,1,2):
                continue
            if l==0: at[len(F)]=[(0,a)]
            if l==2: at[len(F)]=[(1,a)]
            F.append(tuple(4*l+i for i in a)+tuple(4*(l+1)+i for i in a))
    q={4:16,8:16,5:17,9:17,6:18,10:19}
    H=[(4,5,6),(8,9,10),(4,5,8,9),(5,6,9,10),(4,6,8,10)]
    for h in H: F.append(tuple(h)+tuple(sorted({q[v] for v in h})))
    for a in combinations(range(4),3):
        at[len(F)]=[(2,a)]
        F.append(tuple(16+i for i in a)+tuple(20+i for i in a))
    assert len(F)==20 and sum(map(len,F))==122 and max(map(len,F))==7
    d=Counter(v for f in F for v in f)
    assert len(d)==24 and max(d.values())==8
    assert all(d[v]==3 for h in bd for v in h)
    for i,f in enumerate(F):
        hits=[j for j,h in enumerate(bd) if set(f)&set(h)]
        assert len(hits)<=1
        if hits:
            assert len(f)==6 and len(set(f)&set(bd[hits[0]]))==3
            assert len(at[i])==1
    tern=(F,bd,24,[-1,1,1],at)
    F=[]; at={}
    for j in range(2):
        for a in combinations(range(4),3):
            at[len(F)]=[(j,a)]
            F.append(tuple(4*j+i for i in a)+tuple(8+i for i in a))
    return {1:([(0,1,2,3)],[(0,1,2,3)],4,[1],{}),
            2:(F,[(0,1,2,3),(4,5,6,7)],12,[-1,1],at),
            3:tern}

BLOCKS=blocks()

def graph87(N):
    g,rel,k,b=presentation(N);req=defaultdict(list)
    for e,row in enumerate(rel):
        for j,(v,s) in enumerate(row): req[v].append((e,j,s))
    off={};size=0;maps={};lows={}
    for v in range(g):
        a=req[v];off[v]=size;size+=6 if len(a)==3 else 4
        for i,(e,j,s) in enumerate(a):
            _,_,_,S,_=BLOCKS[len(rel[e])];sgn=s*S[j]
            if len(a)==3:
                h,low=octa_interface(i,sgn);maps[e,j]=[off[v]+u for u in h]
                lows[e,j]={frozenset(off[v]+u for u in p):off[v]+q for p,q in low.items()}
            else:
                h=[0,1,2,3]
                if sgn==-1: h[0],h[1]=h[1],h[0]
                maps[e,j]=[off[v]+u for u in h]
    F=[]
    for e,row in enumerate(rel):
        cells,bd,n,S,at=BLOCKS[len(row)]
        M={u:w for j,h in enumerate(bd) for u,w in zip(h,maps[e,j])}
        for u in range(n):
            if u not in M: M[u]=size;size+=1
        for i,c in enumerate(cells):
            C={M[u] for u in c}
            for j,a in at.get(i,[]):
                if (e,j) in lows:
                    T={maps[e,j][r] for r in a}
                    match=[m for p,m in lows[e,j].items() if p<=T]
                    assert len(match)==1
                    C.add(match[0])
            assert len(C)<=7
            F.append(tuple(sorted(C)))
    d=Counter(v for f in F for v in f)
    assert len(d)==size==34*k+26*b+2 and max(d.values())<=8
    assert len(F)==36*k+28*b+1 and sum(map(len,F))==230*k+182*b-8
    assert all(d[off[v]+i]==8 for v,a in req.items() if len(a)==3 for i in range(6))
    return F,size

if __name__=="__main__":
    import sys
    Ns=list(map(int,sys.argv[1:])) or list(range(2,65))+[127,128,255,256,257,1000,65535,65536,2**32-1,2**64-59]
    for N in Ns:
        F,n=graph87(N);t,shape=literal(F);assert t==[N],(N,t,shape)
        print(N,n+len(F),sum(map(len,F)),max(Counter(v for c in F for v in c).values()),max(map(len,F)),shape,t,flush=True)
    print("PASS literal degree-(8,7) Dowker",len(Ns),flush=True)
