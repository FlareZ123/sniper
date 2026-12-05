#!/usr/bin/env python3
"""Exact reduced-chain ranks in all fields for capped pentagonal prism."""
from itertools import combinations
from collections import Counter
N,R=11,5; ALL=(1<<N)-1
E=[(i,(i+1)%5) for i in range(5)]+[(i+5,(i+1)%5+5) for i in range(5)]+[(i,i+5) for i in range(5)]+[(i,10) for i in range(5)]
adj=[0]*N
for u,v in E: adj[u]|=1<<v;adj[v]|=1<<u
def conn(S):
    seen=0;todo=S&-S
    while todo:
        x=todo&-todo;todo^=x;seen|=x;todo|=adj[x.bit_length()-1]&S&~seen
    return seen==S
F=[ALL^S for t in combinations(range(N),R) if conn(S:=sum(1<<i for i in t))]
def subfaces(facets):
    a=[set() for _ in range(max(x.bit_count() for x in facets)+1)]
    for f in facets:
        x=f
        while True:
            a[x.bit_count()].add(x)
            if not x:break
            x=(x-1)&f
    return [sorted(x) for x in a]

def boundary(a,b):
    # a are faces of cardinality k-1, b of cardinality k, with ascending orientations.
    idx={v:i for i,v in enumerate(a)}
    return [{idx[f^(1<<v)]:(-1)**((f&((1<<v)-1)).bit_count())
             for v in range(N) if f>>v&1} for f in b]

def ranks(C):
    """Integer elementary column elimination on unit pivots. Residuals are
    empty or a single ±2 entry, so ranks are exact over every field."""
    C=[dict(c) for c in C];unit=0
    while C:
        C=[c for c in C if c]
        if not C:break
        pivot=None
        # Favor sparse pivot columns, then sparse rows, deterministic order.
        for j,c in sorted(enumerate(C),key=lambda t:(len(t[1]),t[0])):
            row=next((i for i,a in sorted(c.items()) if abs(a)==1),None)
            if row is not None:pivot=(j,row);break
        if pivot is None:break
        j,row=pivot;P=C.pop(j);sgn=P[row];unit+=1
        for c in C:
            q=c.get(row,0)*sgn
            if not q:continue
            for i,a in P.items():
                b=c.get(i,0)-q*a
                if b:c[i]=b
                else:c.pop(i,None)
            assert row not in c
    C=[c for c in C if c]
    if not C:return unit,unit,False
    # A single nonzero column with all entries ±2 has rank 1 in odd characteristic, 0 in char2.
    assert len(C)==1 and set(map(abs,C[0].values()))=={2},C
    return unit+1,unit,True

def rank2_cycle(a,b):
    C=boundary(a,b);basis={}
    for j,c in enumerate(C):
        x=sum(1<<i for i in c);w=1<<j
        while x:
            i=x.bit_length()-1
            if i in basis:x^=basis[i][0];w^=basis[i][1]
            else:basis[i]=(x,w);break
        if not x:return [b[j] for j in range(len(b)) if w>>j&1]
    return []

def main():
    allfaces=subfaces(F);print('f-vector including empty',list(map(len,allfaces)))
    D=Counter();residual=[];bad2=[];total=0
    for k in range(6):
        for T in allfaces[k]:
            link=subfaces([f^T for f in F if f&T==T]);d=5-k
            assert len(link)==d+2
            ro=[0];r2=[0]
            for i in range(1,len(link)):
                a,b,res=ranks(boundary(link[i-1],link[i]));ro.append(a);r2.append(b)
                if res:residual.append((T,i,a,b))
                total+=1
            ro.append(0);r2.append(0)
            ho=[len(l)-ro[i]-ro[i+1] for i,l in enumerate(link)]
            h2=[len(l)-r2[i]-r2[i+1] for i,l in enumerate(link)]
            assert min(ho+h2)>=0
            assert not any(ho[:-1]),(T,ho)
            if any(h2[:-1]):bad2.append((T,h2))
            D[k]+=1
    cycle=rank2_cycle(allfaces[5],allfaces[6]); assert cycle
    ridge=Counter(f^(1<<v) for f in cycle for v in range(N) if f>>v&1)
    assert all(c%2==0 for c in ridge.values())
    print('link counts by cardinality',sorted(D.items()),'boundary matrices',total)
    print('residual nonunit rank pivots',residual)
    print('char2 non-CM links',bad2)
    print('explicit F2 top cycle',len(cycle),cycle)
    assert bad2 and bad2[0][0]==0
    print('PASS: CM exactly in characteristic != 2, hence nonshellable and not co-chordal')
if __name__=='__main__':main()
