#!/usr/bin/env python3
"""Exact standard-library certificate for the half-trilobite construction."""
from itertools import combinations, permutations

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
    match = [-1]*n; count = 0; partitions = set(); minbad = n
    def visit(remaining, free):
        nonlocal count, minbad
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
            bad = sum((len(C)+6*len(C & MARK))%4 != 0 for C in cycles)
            assert bad >= 2 and bad % 2 == 0, match
            minbad = min(minbad, bad)
            return
        v = min(remaining, key=lambda x:((masks[x] & free).bit_count(),x))
        options = masks[v] & free
        while options:
            bit = options & -options; options ^= bit
            w = B[bit.bit_length()-1]; match[v] = w; match[w] = v
            visit(remaining-{v}, free^bit)
    visit(set(A), (1<<25)-1)
    assert count == 11024 and len(partitions) == 1228 and minbad == 2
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
    for types in [(0,0,3),(1,1,3),(1,2,3)]:
        for t in set(permutations(types)):
            p=sum((x>>1)<<i for i,x in enumerate(t))
            e=sum((x&1)<<i for i,x in enumerate(t))
            assert 2*mn[p,e]-p.bit_count()+e.bit_count() == 16
    print('fragment: 8192 internal masks x 8 exterior masks, all boundary assertions passed')


# Witness masks in sorted-neighbor port order, after the deterministic expansion below.
FRAGMENT_0 = [-1,1,1,1,1,0,1,0,1,0,1,1,0,1,1,0,0,1,1,0,1,3436,6870,3506,3508,3289,7077,6870,3289,3433,3290,7014,3290,3506,7059,7077,3290,3433,7014,6987,6870,1,0,3508,0,3289,6861,1,0,1,3290,0,6870,3508,1,0,0,6870,1,3290,3436,1,0,1,7014,1,6987,3433,0,7077,3508,0,3289,0,1,6861,7059,3289,0,6861,0,1,6870,3433,3506,1,7059,0,0,7077,7059,6870,0,3289,0,1,6870,3289,7077,0,3506,1,0,6987]
FRAGMENT_1 = [-1,3290,6870,6861,6861,6987,3290,3290,3949,6861,3433,7059,3290,3506,3290,3289,3508,7059,6861,7077,3508,0,0,0,0,0,1,1,1,1,0,0,1,1,1,0,0,1,0,1,1,3290,7077,1,7014,1,0,3506,3506,3508,1,7059,0,0,7077,6861,7077,0,3508,1,0,6987,7059,3290,0,3289,0,1,6870,1,0,7077,1,3433,6987,0,0,1,3290,0,6870,3508,1,1,0,3289,0,3508,6870,1,0,0,6861,1,3436,3290,1,0,1,6987,1,7014,3506,0]
FULL_0 = [1,0,0,0,0,0,1,1,1,0,1,1,1,0,0,1,1,0,0,0,0,7077,3508,7014,3290,6870,3433,3290,6861,3506,3433,7077,7059,6870,3436,7014,7059,6861,6870,3508,3433,1,1,3506,1,3433,7014,0,0,0,6861,1,3436,3290,1,0,1,3290,0,6870,3508,1,1,0,3508,0,3289,6870,1,3436,7014,1,6987,1,0,3433,6987,3290,1,6870,0,1,3508,3450,3433,1,7077,0,0,7059,3289,7077,0,6987,1,0,6987,3290,7014,1,6987,1,0,3506]

def expanded_host():
    g = {i: set(ns) for i,ns in enumerate(neighbors(50, [(i,j) for i,ns in D.items() for j in ns]))}
    next_id = 50
    for u in sorted(MARK):
        ns = sorted(g[u])
        for v in ns: g[v].remove(u)
        del g[u]
        q = {i: next_id+i-1 for i in range(1,8)}
        next_id += 7
        for i in q: g[q[i]] = {q[j] for j in q if (i^j).bit_count() == 1}
        for v,k in zip(ns,(1,2,4)):
            g[v].add(q[k]); g[q[k]].add(v)
    relabel = {v:i for i,v in enumerate(sorted(g))}
    return [sorted(relabel[w] for w in g[v]) for v in sorted(g)]

def check_witnesses():
    G=expanded_host(); n=len(G)
    assert n==104 and all(len(ns)==3 for ns in G)
    color={0:1}; stack=[0]
    while stack:
        i=stack.pop()
        for j in G[i]:
            if j not in color: color[j]=1-color[i]; stack.append(j)
            assert color[i]!=color[j]
    assert len(color)==n
    E=[(i,i+3) for i in range(6)]+[(i,9) for i in range(3)]+[(i,10) for i in range(3,6)]+[(i,j) for i in range(6,9) for j in (11,12)]
    N=neighbors(13,E); masks=[sum(1<<j for j in ns) for ns in N]
    for deleted,side,states,total in [(0,0,FRAGMENT_0,1),(0,1,FRAGMENT_1,1),(-1,0,FULL_0,2)]:
        assert len(states)==n
        slack=0
        def bit_at(v,u):
            if v==deleted:return 0
            if color[v]!=side:return states[v]
            return (states[v]>>G[v].index(u))&1
        for v in range(n):
            if v==deleted:
                assert states[v]==-1
                continue
            s=states[v]; e=sum(bit_at(w,v)<<i for i,w in enumerate(G[v]))
            if color[v]==side:
                assert 0<=s<8192
                for i,m in enumerate(masks):
                    assert (s&m).bit_count()+((e>>i&1) if i<3 else 0)>=1+(s>>i&1)
                local=2*s.bit_count()+e.bit_count()-(s&7).bit_count()-15
            else:
                assert s in (0,1) and e.bit_count()>=1+s
                local=e.bit_count()-s-1
            assert local>=0
            slack+=local
            if deleted in G[v]:assert bit_at(v,deleted)==0
        assert slack==total
        print('witness deleted',deleted,'F side',side,'total slack',slack)

if __name__ == '__main__':
    check_fragment()
    check_host()
    check_witnesses()
    print('PASS')
