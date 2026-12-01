#!/usr/bin/env python3
"""Exact standard-library certificate for the half-trilobite construction."""
from itertools import combinations

# Georges-Kelmans graph; incidence labeling from 25 triples.
D = {0: [25, 26, 38], 1: [25, 29, 35], 2: [29, 30, 34], 3: [25, 27, 30], 4: [28, 29, 31], 5: [30, 31, 33], 6: [31, 32, 37], 7: [28, 32, 33], 8: [27, 28, 34], 9: [26, 27, 35], 10: [33, 34, 35], 11: [26, 36, 46], 12: [32, 36, 42], 13: [36, 37, 38], 14: [39, 40, 47], 15: [40, 41, 43], 16: [38, 41, 42], 17: [42, 43, 49], 18: [41, 44, 49], 19: [40, 44, 48], 20: [39, 44, 45], 21: [37, 39, 46], 22: [45, 46, 47], 23: [43, 45, 48], 24: [47, 48, 49]}
MARK = {11,12,23,24,29,30,34,36,48}

def neighbors(n, edges):
    g = [set() for _ in range(n)]
    for i,j in edges:
        assert 0 <= i < n and 0 <= j < n and i != j and j not in g[i]
        g[i].add(j); g[j].add(i)
    return g

def check_host():
    n = 50
    g = neighbors(n, [(i,j) for i,ns in D.items() for j in ns])
    assert all(len(s) == 3 for s in g)
    for k in range(3):
        for deleted in combinations(range(n), k):
            target = set(range(n)) - set(deleted)
            seen = {min(target)}; stack = list(seen)
            while stack:
                for j in (g[stack.pop()] & target) - seen:
                    seen.add(j); stack.append(j)
            assert seen == target, deleted
    color = {0:0}; stack = [0]
    while stack:
        i = stack.pop()
        for j in g[i]:
            if j not in color:
                color[j] = 1-color[i]; stack.append(j)
            assert color[i] != color[j]
    A = [i for i in range(n) if color[i] == 0]
    B = [i for i in range(n) if color[i] == 1]
    assert len(A) == len(B) == 25 and n+6*len(MARK) == 104
    index = {v:i for i,v in enumerate(B)}
    masks = {v:sum(1<<index[w] for w in g[v]) for v in A}
    match = [-1]*n; count = 0; partitions = set()
    def visit(remaining, free):
        nonlocal count
        if not remaining:
            count += 1
            unseen = set(range(n)); cycles = []
            while unseen:
                seen = {min(unseen)}; stack = list(seen)
                while stack:
                    v = stack.pop()
                    for w in g[v]:
                        if w != match[v] and w not in seen:
                            seen.add(w); stack.append(w)
                assert len(seen)%2 == 0
                cycles.append(frozenset(seen)); unseen -= seen
            partitions.add(frozenset(cycles))
            assert any((len(C)+6*len(C & MARK))%4 != 0 for C in cycles), match
            return
        v = min(remaining, key=lambda x:((masks[x] & free).bit_count(),x))
        options = masks[v] & free
        while options:
            bit = options & -options; options ^= bit
            w = B[bit.bit_length()-1]; match[v] = w; match[w] = v
            visit(remaining-{v}, free^bit)
    visit(set(A), (1<<25)-1)
    assert count == 11024 and len(partitions) == 1228
    print('host: cubic, bipartite, 3-connected; all',count,'perfect matchings checked,',len(partitions),'distinct cycle partitions')

def check_fragment():
    # p=0,1,2; q=3,4,5; r=6,7,8; a=9,b=10; twins=11,12.
    edges = [(i,i+3) for i in range(6)]
    edges += [(i,9) for i in range(3)] + [(i,10) for i in range(3,6)]
    edges += [(i,j) for i in range(6,9) for j in (11,12)]
    g = neighbors(13,edges); masks = [sum(1<<j for j in ns) for ns in g]
    mx = {}; mn = {}
    for s in range(1<<13):
        p=s&7; w=s.bit_count()
        deg=[(m&s).bit_count() for m in masks]
        cycle_ok=all(not(s>>i&1) or deg[i]==2 for i in range(3,13))
        dom_ok=all(deg[i]>=1+(s>>i&1) for i in range(3,13))
        for e in range(8):
            d=[deg[i]+(e>>i&1) for i in range(3)]
            if cycle_ok and all(not(s>>i&1) or d[i]==2 for i in range(3)):
                mx[p,e]=max(mx.get((p,e),-1),w)
            if dom_ok and all(d[i]>=1+(s>>i&1) for i in range(3)):
                mn[p,e]=min(mn.get((p,e),14),w)
    for p in range(8):
        for e in range(8):
            i=(p&e).bit_count(); j=(p&~e).bit_count()
            expected={(0,0):6,(0,2):8,(2,0):7}.get((i,j),-1)
            assert mx.get((p,e),-1)==expected, (p,e)
            if (p,e) in mn:
                adj=2*mn[p,e]-p.bit_count()+e.bit_count()
                assert adj>=15
                tight=(i==1 and (p|e).bit_count()==2 and (p^e).bit_count()==1)
                assert (adj==15)==tight, (p,e,adj)
            else:
                assert not(i==1 and (p|e).bit_count()==2 and (p^e).bit_count()==1)
    for p in range(8):
        for e in range(8):
            if (p & e).bit_count() == 2 and (p ^ e).bit_count() == 1:
                assert 2*mn[p,e]-p.bit_count()+e.bit_count() <= 17
    print('fragment: 8192 internal masks x 8 exterior masks, all boundary assertions passed')

if __name__ == '__main__':
    check_fragment()
    check_host()
    print('PASS')
