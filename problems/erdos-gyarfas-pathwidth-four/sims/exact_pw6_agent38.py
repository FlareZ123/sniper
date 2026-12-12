#!/usr/bin/env python3
"""Exact certificate for all three 106-vertex candidates (Agent 38)."""
from itertools import combinations
from build_106_cubic_candidates import close_terminals, split_degree_four

ORDER = [66,65,69,68,76,67,71,62,70,64,77,73,75,63,1,72,74,93,82,85,79,83,90,81,84,80,87,88,78,86,0,89,91,105,104,101,99,102,46,100,103,92,95,96,98,94,97,48,8,10,5,9,7,2,4,6,17,14,11,15,13,12,3,32,42,45,40,43,31,41,44,33,36,37,34,19,39,35,38,50,21,24,18,22,29,20,23,25,26,30,28,27,16,47,52,55,49,53,60,51,54,56,57,61,58,59]
C32 = [0,8,5,7,4,6,2,17,23,20,22,18,21,19,1,34,36,33,37,35,38,31,40,42,32,3,15,14,11,13,12,10]
ARMS = [set(range(16,31)), set(range(31,46)), set(range(63,78))]
BRANCHES = [
    [{16,27,30},{17,18,19,20,21,22,23,24,25},{26,28},{29}],
    [{31,40,42},{32,45},{33,34,35,36,37,38,39,44},{41,43}],
    [{63,74},{64,65,66,67,68,69,70,71,76,77},{72},{73,75}],
]
CORE = {0,1,2,3,8,9,10,12,*range(16,49),50,54,55,56,58,62,*range(63,78),80,84,85,86,88,89,90,93,97,98}

def bits(xs):
    return sum(1 << x for x in xs)

def components(adj, rem):
    while rem:
        todo = rem & -rem
        rem ^= todo
        comp = 0
        while todo:
            x = todo & -todo
            todo ^= x
            comp |= x
            new = adj[x.bit_length()-1] & rem
            rem ^= new
            todo |= new
        yield comp

def count_cycles(adj, L):
    n = len(adj)
    allv = (1 << n)-1
    count = 0
    for s in range(n):
        allow = allv ^ ((1 << (s+1))-1)
        def visit(v, used, depth):
            if depth == L:
                return int(bool(adj[v] & (1 << s)))
            choices = adj[v] & allow & ~used
            ans = 0
            while choices:
                x = choices & -choices
                choices ^= x
                ans += visit(x.bit_length()-1, used|x, depth+1)
            return ans
        count += visit(s,1<<s,1)
    assert count % 2 == 0
    return count // 2

def main():
    core = close_terminals()
    v = next(i for i,row in enumerate(core) if len(row)==4)
    ng = sorted(core[v])
    assert v==78 and ng==[87,91,101,104]
    graphs = [split_degree_four(core,v,p) for p in combinations(ng,2) if ng[0] in p]
    assert len(graphs)==3 and len(CORE)==72 and len(set.union(*ARMS))==45
    common = [set.intersection(*(g[x] for g in graphs)) & CORE if x in CORE else set() for x in range(106)]
    ca = list(map(bits,common))
    arms = list(map(bits,ARMS))
    for arm,branches in zip(ARMS,BRANCHES):
        assert set.union(*branches)==arm and sum(map(len,branches))==15
        assert all(len(list(components(ca,bits(b))))==1 for b in branches)
        assert all(any(common[u] & b for u in a) for a,b in combinations(branches,2))
    print('K4 minor certificates: 3 PASS')
    cuts = 0
    for middle in range(3):
        a,b = [j for j in range(3) if j!=middle]
        V = CORE-ARMS[middle]
        for k in range(3):
            for cut in combinations(sorted(V),k):
                cuts += 1
                assert any((c&arms[a]).bit_count()>=12 and (c&arms[b]).bit_count()>=12 for c in components(ca,bits(V-set(cut)))), (middle,cut)
    assert cuts == 4962
    print('common 72-vertex core: all 4962 two-deletion tests PASS')
    for j,g in enumerate(graphs):
        assert len(g)==106 and all(len(row)==3 and v not in row and all(v in g[w] for w in row) for v,row in enumerate(g))
        adj=list(map(bits,g))
        assert len(list(components(adj,(1<<106)-1)))==1
        assert sorted(ORDER)==list(range(106))
        s=0; sizes=[]
        for v in ORDER:
            s |= 1<<v
            sizes.append(sum(bool((s>>w)&1) and bool(adj[w]&~s) for w in range(106)))
        assert max(sizes)==6
        assert len(C32)==32 and len(set(C32))==32 and all(w in g[v] for v,w in zip(C32,C32[1:]+C32[:1]))
        counts = [count_cycles(adj,L) for L in (4,8,16)]
        assert counts==([0,0,0] if j==0 else [0,2,16])
        print(f'candidate {j}: width {max(sizes)}, cycles 4/8/16 {counts}, C32 PASS')

if __name__ == '__main__':
    main()
