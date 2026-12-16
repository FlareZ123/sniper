"""Exact finite witnesses for the cycle-block classification (Agent 3)."""
import itertools as I
from collections import Counter
from functools import lru_cache

def edge_types(x,y,perm):
    counts=Counter(zip(x,y))
    out=[]
    for omit in (-1,0,1,2):
        if any(counts[a,perm[a]] for a in range(3) if a!=omit):
            continue
        if omit>=0:
            a,b=[a for a in range(3) if a!=omit]
            if not counts[a,perm[b]] or not counts[b,perm[a]]:
                continue
        out.append(omit)
    return out

def triangles():
    rows=sorted(set(I.permutations([0,0,1,1,2,2])))
    assert len(rows)==90
    a=(0,0,1,1,2,2)
    ident=(0,1,2)
    twist=(1,2,0)
    witnesses={}
    for b in rows:
        opts1=edge_types(a,b,ident)
        if not opts1:
            continue
        for c in rows:
            opts2=edge_types(b,c,ident)
            opts3=edge_types(c,a,twist)
            for profile in I.product(opts1,opts2,opts3):
                witnesses.setdefault(profile,tuple(zip(a,b,c)))
    expected=set(I.product(range(-1,3),repeat=3))
    assert set(witnesses)==expected
    for om,law in witnesses.items():
        assert len(law)==6
        for i in range(3):
            assert all(sum(x[i]==j for x in law)==2 for j in range(3))
            p=ident if i<2 else twist
            j=(i+1)%3
            for label in range(3):
                if label!=om[i]:
                    assert all(not(x[i]==label and x[j]==p[label]) for x in law)
            if om[i]>=0:
                u,v=[k for k in range(3) if k!=om[i]]
                assert any(x[i]==u and x[j]==p[v] for x in law)
                assert any(x[i]==v and x[j]==p[u] for x in law)
    print("PASS closing-3-cycle triangle profiles",len(witnesses))

def profiles(sizes):
    n=len(sizes)
    masks=sorted(range(1,1<<n),key=lambda m:(-m.bit_count(),m))
    def rec(rem,i,cs):
        if not any(rem):
            lists=[[] for _ in rem]
            for a,m in enumerate(cs):
                for v in range(n):
                    if m>>v&1:
                        lists[v].append(a)
            yield tuple(map(tuple,lists))
            return
        if i==len(masks):
            return
        m=masks[i]
        vs=[v for v in range(n) if m>>v&1]
        for k in range(min(rem[v] for v in vs)+1):
            yield from rec(tuple(x-k if m>>v&1 else x for v,x in enumerate(rem)),i+1,cs+(m,)*k)
    yield from rec(sizes,0,())

def four_cycle_law(L):
    sizes=tuple(map(len,L))
    offsets=[sum(sizes[:i]) for i in range(4)]
    sols=[]
    for row in I.product(*(range(s) for s in sizes)):
        if all(L[i][row[i]]!=L[(i+1)%4][row[(i+1)%4]] for i in range(4)):
            sols.append((row,tuple(offsets[i]+row[i] for i in range(4))))
    by0=[[p for p in sols if p[0][0]==a] for a in range(sizes[0])]
    @lru_cache(None)
    def rec(rem):
        if not any(rem):
            return ()
        a=next(i for i in range(sizes[0]) if rem[i])
        for row,idx in by0[a]:
            if all(rem[i] for i in idx):
                r=list(rem)
                for i in idx:
                    r[i]-=1
                witness=rec(tuple(r))
                if witness is not None:
                    return (row,)+witness
        return None
    return rec(tuple(6//s for s in sizes for _ in range(s)))

def four_cycles():
    for sizes in [(3,3,2,2),(3,2,3,2)]:
        count=0
        for L in profiles(sizes):
            count+=1
            W=four_cycle_law(L)
            assert W is not None,(sizes,L)
            assert len(W)==6
            for v,s in enumerate(sizes):
                assert all(sum(row[v]==c for row in W)==6//s for c in range(s))
            assert all(L[i][row[i]]!=L[(i+1)%4][row[(i+1)%4]] for row in W for i in range(4))
        assert count==296
        print("PASS ordinary C4",sizes,count)

if __name__=="__main__":
    triangles()
    four_cycles()
