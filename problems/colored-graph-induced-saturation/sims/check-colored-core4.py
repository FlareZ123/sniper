#!/usr/bin/env python3
"""Exact bounded-core checker for 4-color Conjecture 8.6 partial theorem.
See the accompanying proof for the complete reduction. Colors 0 -> 1.
None is an unknown color; a successful obstruction holds for every filling.
"""
from itertools import combinations, product

def subsets2(s):
    s=tuple(s)
    yield ()
    yield from ((x,) for x in s)
    yield from combinations(s,2)

def compatible(x,y):
    return x is None or y is None or x==y

def possible_cuts(H,groups,B,M,c):
    V=set(range(len(H)))
    for side in subsets2(sorted(groups[c]|set(range(M,B)))):
        if not side: continue
        S=set(side)
        must={w for v in S for w in V-S if H[v][w] not in (None,c)}
        if len(must)>2: continue
        for extra in subsets2(sorted(V-S-must)):
            R=tuple(sorted(must|set(extra)))
            if len(R)>2 or S|set(R)==V: continue
            if len(R)==2 and H[R[0]][R[1]] not in (None,0): continue
            yield S,R,V-S-set(R)

def vector_block(H,cut,u,v):
    S,R,T=cut
    if not R: return False
    labels=set(range(len(H)))-{u,v}
    for order in [(u,v),(v,u)]:
        def fits(x):
            return any(all(compatible(H[x][r],H[w][z]) for r,z in zip(R,order))
                       for w in labels)
        if all(map(fits,S)) or all(map(fits,T)): return False
    return True

def has_gadget(H,groups,B,M):
    cuts=[list(possible_cuts(H,groups,B,M,c)) for c in range(4)]
    for u,v in combinations(range(len(H)),2):
        if H[u][v]!=1: continue
        for cutlist in cuts:
            if all(vector_block(H,cut,u,v) for cut in cutlist): return True
    return False

def run(U):
    arrangements=cores=0
    for sizes in product((1,2),repeat=4):
        t=sizes.count(2)
        if t>2: continue
        groups=[]; M=0
        for s in sizes:
            groups.append(set(range(M,M+s))); M+=s
        for e in range(3-(t==2)):
            B=M+e; N=B+U
            if N<8 and U<3: continue
            C=set(range(B)); extras=set(range(M,B)); V=set(range(N))
            choices=[[set(r) for r in subsets2(sorted(C-S))] for S in groups]
            def sep_options(i,rs):
                if i==4:
                    if (set().union(*rs)&extras)==extras: yield rs
                    return
                for r in choices[i]:
                    if all(groups[j]<=r or groups[i]<=rs[j] for j in range(i)):
                        yield from sep_options(i+1,rs+[r])
            for rs in sep_options(0,[]):
                arrangements+=1
                H=[[None]*N for _ in range(N)]
                okay=True
                def setcolor(x,y,c):
                    nonlocal okay
                    if H[x][y] not in (None,c): okay=False
                    H[x][y]=H[y][x]=c
                for c in range(4):
                    for x in groups[c]:
                        for y in V-groups[c]-rs[c]: setcolor(x,y,c)
                    if len(rs[c])==2: setcolor(*sorted(rs[c]),0)
                if not okay: continue
                free=[(x,y) for x,y in combinations(range(B),2) if H[x][y] is None]
                for colors in product(range(4),repeat=len(free)):
                    for (x,y),c in zip(free,colors): H[x][y]=H[y][x]=c
                    cores+=1
                    assert has_gadget(H,groups,B,M), (sizes,e,U,rs,H)
    print(f'U={U} arrangements={arrangements} cores={cores} PASS')
    return arrangements,cores

if __name__=='__main__':
    assert [run(u) for u in (1,2,3)]==[(0,0),(80,32),(426,54)]
