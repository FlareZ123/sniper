#!/usr/bin/env python3
"""Exact standard-library certificate for the half-trilobite construction."""
from itertools import combinations

# Ellingham-Horton 54-graph; edge list in the SageMath labeling.
D = {0:[1,11,15],1:[2,47],2:[3,13],3:[4,8],4:[5,15],5:[6,10],6:[7,30],7:[8,12],8:[9],9:[10,29],10:[11],11:[12],12:[13],13:[14],14:[48,15],16:[17,21,28],17:[24,29],18:[19,23,30],19:[20,31],20:[32,21],21:[33],22:[23,27,28],23:[29],24:[25,30],25:[26,31],26:[32,27],27:[33],28:[31],32:[52],33:[53],34:[35,39,46],35:[42,47],36:[48,37,41],37:[49,38],38:[50,39],39:[51],40:[41,45,46],41:[47],42:[48,43],43:[49,44],44:[50,45],45:[51],46:[49],50:[52],51:[53],52:[53]}
MARK = {0,2,14,19,25,28,37,43,49}

def neighbors(n, edges):
    g = [set() for _ in range(n)]
    for i,j in edges:
        assert 0 <= i < n and 0 <= j < n and i != j and j not in g[i]
        g[i].add(j); g[j].add(i)
    return g

def check_host():
    n = 54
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
    assert len(A) == len(B) == 27 and n+6*len(MARK) == 108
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
    visit(set(A), (1<<27)-1)
    assert count == 24352 and len(partitions) == 2868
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
    print('fragment: 8192 internal masks x 8 exterior masks, all boundary assertions passed')

if __name__ == '__main__':
    check_fragment()
    check_host()
    print('PASS')
