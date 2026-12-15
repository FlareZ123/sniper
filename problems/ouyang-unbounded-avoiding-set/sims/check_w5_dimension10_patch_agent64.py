#!/usr/bin/env python3
"""Exact finite combinatorial certificate for the W5 D=10 patch barrier.

No external dependencies. Enumerates all admissible cycle-plus-matching
combinatorial superstructures and detects 11-vertex dissociation sets, or
an obstruction to W5 geometry. See ../im-results/w5-dimension10-patch-agent64.md.
"""
from itertools import combinations, permutations

def cycle_patterns(n, k):
    full=(1<<n)-1
    patterns=[]
    for selected in combinations(range(n), k):
        m=sum(1<<i for i in selected)
        a=((m<<1)|(m>>(n-1)))&full
        b=((m>>1)|(m<<(n-1)))&full
        if not (m&a&b):
            patterns.append((m,m&~(a|b)))
    return patterns

def geometric_obstruction(edges, n):
    """Return a literal obstruction: 4-cycle or forced equal adjacent labels.

    Every 4-cycle is impossible in the W5 lattice. Each 6-cycle has equal
    alternating label multisets; distinct labels at adjacent edges force
    opposite edges to carry the same label. The union-find propagates only
    these required equalities.
    """
    adj=[[] for _ in range(n)]
    for i,(u,v) in enumerate(edges):
        adj[u].append((v,i))
        adj[v].append((u,i))
    if any(len({v for v,_ in adj[u]}&{v for v,_ in adj[w]})>=2
           for u in range(n) for w in range(u)):
        return "four"
    parent=list(range(len(edges)))
    def find(i):
        while parent[i]!=i:
            parent[i]=parent[parent[i]]
            i=parent[i]
        return i
    def merge(i,j):
        parent[find(i)]=find(j)
    def dfs(start, path, path_edges):
        u=path[-1]
        if len(path)==6:
            for v,e in adj[u]:
                if v==start and path[1]<path[-1]:
                    es=path_edges+[e]
                    for i in range(3):
                        merge(es[i],es[i+3])
            return
        for v,e in adj[u]:
            if v>start and v not in path:
                dfs(start,path+[v],path_edges+[e])
    for u in range(n):
        dfs(u,[u],[])
    for row in adj:
        roots=[find(e) for _,e in row]
        if len(set(roots))!=len(roots):
            return "six-opposite"
    return None

def one_cycle():
    n=20
    cycle=[(i,(i+1)%n) for i in range(n)]
    chords=[(i,(i+9)%n) for i in range(n)]
    patterns=cycle_patterns(n,11)
    assert len(patterns)==5120
    conflicts=[]
    for m,iso in patterns:
        bad=0
        for i,(a,b) in enumerate(chords):
            endpoints=(1<<a)|(1<<b)
            if m&endpoints==endpoints and iso&endpoints!=endpoints:
                bad|=1<<i
        conflicts.append(bad)
    # Every permitted set of chords is a matching, not necessarily maximal.
    count=bad=0
    bad_masks=[]
    def visit(i, used, mask):
        nonlocal count,bad
        if i==n:
            count+=1
            if any(not (mask&c) for c in conflicts):
                return
            bad+=1
            bad_masks.append(mask)
            edges=cycle+[e for j,e in enumerate(chords) if mask>>j&1]
            assert geometric_obstruction(edges,n) is not None,mask
            return
        visit(i+1,used,mask)
        a,b=chords[i]
        bits=(1<<a)|(1<<b)
        if not used&bits:
            visit(i+1,used|bits,mask|(1<<i))
    visit(0,0,0)
    assert count==15127 and bad==2
    assert set(bad_masks)=={0x55555,0xaaaaa}
    print("PASS one C20: 15127 chord matchings, 15125 occupations, 2 geometric obstructions",flush=True)

def two_cycles():
    p5=cycle_patterns(10,5)
    p6=cycle_patterns(10,6)
    assert len(p5)==102 and len(p6)==25
    cycle=[(10*j+i,10*j+(i+1)%10) for j in range(2) for i in range(10)]
    count=full_good=four=six=0
    for p in permutations(range(5)):
        for q in permutations(range(5)):
            # Every full cross matching joins opposite bipartition classes.
            mp=tuple(y for i in range(5) for y in (2*p[i]+1,2*q[i]))
            # Pull cycle-2 masks back to cycle-1 indices under mp.
            inverse=[0]*10
            for i,j in enumerate(mp):
                inverse[j]=1<<i
            pull=[0]*1024
            for m in range(1,1024):
                b=m&-m
                pull[m]=pull[m^b]|inverse[b.bit_length()-1]
            good=False
            singleton_conflicts=0
            for A,B in ((p6,p5),(p5,p6)):
                for ma,ia in A:
                    for mb,ib in B:
                        bad=ma&pull[mb]&~(ia&pull[ib])
                        if bad==0:
                            good=True
                            break
                        if bad&(bad-1)==0:
                            singleton_conflicts|=bad
                    if good:
                        break
                if good:
                    break
            count+=1
            if good:
                full_good+=1
                continue
            # Every one-edge deletion admits an 11-set. Therefore so does
            # every proper submatching of this full matching.
            assert singleton_conflicts==1023,(mp,singleton_conflicts)
            edges=cycle+[(i,10+mp[i]) for i in range(10)]
            why=geometric_obstruction(edges,20)
            assert why is not None,mp
            if why=="four":
                four+=1
            else:
                assert why=="six-opposite"
                six+=1
    assert (count,full_good,four,six)==(14400,13060,1320,20)
    print("PASS two C10: 14400 full matchings; 13060 occupations; 1320 four-cycle and 20 six-cycle obstructions; every proper submatching passes",flush=True)

if __name__=="__main__":
    one_cycle()
    two_cycles()
    print("PASS W5 D=10 finite geometric spectral-patch barrier",flush=True)
