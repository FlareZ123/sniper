#!/usr/bin/env python3
"""Exact negative-surplus atomic certificate and literal graph counts.
Uses the ear generator in terminal_deficit_678.py (Agent45, pinned in proof).
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations
from terminal_deficit_678 import census, edges_of, canonical, comp, subdiv


def valid_counts(adj):
    out = [0, 0, 0]
    for selection in range(1 << (len(adj) - 2)):
        for j, roots in enumerate((1, 2, 3)):
            mask = (selection << 2) | roots
            reached = front = roots
            while front:
                x = front & -front
                front ^= x
                new = adj[x.bit_length()-1] & mask & ~reached
                reached |= new
                front |= new
            out[j] += reached == mask
    return tuple(out)


def graph(n, edges):
    a = [0] * n
    for u, v in edges:
        assert u != v
        a[u] |= 1 << v
        a[v] |= 1 << u
    return a


def canon(adj):
    return canonical(tuple(tuple((a >> j) & 1 for j in range(len(adj))) for a in adj))


def atomic_check():
    atoms = [(p,d,a) for p,d,a in census() if d in (6,8)]
    assert Counter((p,d) for p,d,_ in atoms) == {(8,6):40, (6,8):8, (8,8):144}
    counts = Counter()
    maxima = defaultdict(lambda: Fraction(-1))
    winners = defaultdict(set)
    for p,d,a in atoms:
        es = edges_of(a); n = len(a); m = len(es)
        if sum(a[0]) < 2 or sum(a[1]) < 2:
            continue
        mins = sum(mult if e == (0,1) else mult-1 for e,mult in Counter(es).items())
        for r in ((5,6) if d == 6 else (p-4,p-3)):
            if r < n-2+mins:
                continue
            for ls in comp(r-(n-2)+m,m):
                if any(es[i] == es[i-1] and ls[i] < ls[i-1] for i in range(1,m)):
                    continue
                if any(e == (0,1) and l == 1 for e,l in zip(es,ls)):
                    continue
                direct = [e for e,l in zip(es,ls) if l == 1]
                if len(set(direct)) != len(direct):
                    continue
                adj = subdiv(a,ls); u,v,b = valid_counts(adj)
                score = Fraction(8*u+v+8*b,8*(1<<r)); key = (d,p,r)
                counts[key] += 1
                if score > maxima[key]:
                    maxima[key] = score; winners[key].clear()
                if score == maxima[key]:
                    winners[key].add(canon(adj))
    assert counts == {(6,8,5):12,(6,8,6):81,(8,6,3):2}
    assert dict(maxima) == {(6,8,5):Fraction(63,32),(6,8,6):Fraction(235,128),(8,6,3):Fraction(135,64)}
    core = graph(5,[(0,2),(0,3),(0,4),(1,3),(1,4),(2,3),(2,4)])
    assert winners[(8,6,3)] == {canon(core)} and valid_counts(core) == (8,7,8)
    for key in sorted(counts):
        print('D,p,r',key,'cases',counts[key],'max weighted',maxima[key],'ordered winners',len(winners[key]))
    diamond = [(0,2),(0,3),(1,2),(1,3),(2,3)]
    scores = {}
    for r in (3,4):
        scores[r] = []
        for ls in comp(r-2+5,5):
            es = []; x = 4
            for (u,v),l in zip(diamond,ls):
                for _ in range(l-1):
                    es.append((u,x)); u=x; x+=1
                es.append((u,v))
            scores[r].append(sum(valid_counts(graph(x,es))))
    assert len(scores[3]) == 5 and set(scores[3]) == {21}
    assert len(scores[4]) == 15 and max(scores[4]) == 38
    print('D3 subdivided diamonds: r=3 all 5 scores 21; r=4 max 38 of 15')


def count_cycles(adj):
    def dfs(s,v,seen,length):
        c = int(length >= 3 and bool(adj[v] & (1<<s)))
        cand = adj[v] & ~seen & ~((1<<(s+1))-1)
        while cand:
            x=cand & -cand; cand^=x
            c += dfs(s,x.bit_length()-1,seen|x,length+1)
        return c
    c = sum(dfs(s,s,1<<s,1) for s in range(len(adj)))
    assert c%2 == 0
    return c//2


def count_connected(adj):
    ans = 0
    for mask in range(1,1<<len(adj)):
        front = reached = mask & -mask
        while front:
            x=front & -front; front^=x
            new=adj[x.bit_length()-1] & mask & ~reached
            reached|=new; front|=new
        ans += reached == mask
    return ans


def test_literal():
    cases = Counter()
    for C in range(7,13):
        T = C*(C+1)//2; n=C+3
        def check(name, es, d, N):
            a = graph(n,es)
            assert count_cycles(a) == d and count_connected(a) == N, (name,C)
            cases[name] += 1
        r=C-3; Y=list(range(2,2+r)); B=list(range(2+r,n))
        check('lower1',[(h,i) for h in (0,1) for i in Y]+[(2,3),(4,5)]+list(combinations([0]+B[:3],2))+[(0,B[3])],T+1,33*2**(C-3)+C-9)
        for y in range(1,C-3):
            t=C-3-y
            Y=list(range(3,3+y)); Z=list(range(3+y,C)); B=list(range(C,n))
            for k in range(3):
                if y<2*k or t<2*(2-k):continue
                es=[(h,i) for h in (0,1) for i in Y]+[(h,i) for h in (0,2) for i in Z]+[(1,2)]
                es += [(Y[2*i],Y[2*i+1]) for i in range(k)]+[(Z[2*i],Z[2*i+1]) for i in range(2-k)]
                es += list(combinations([0]+B,2))
                N=33*2**(C-3)-7*(2**y+2**t)+C-2
                assert N < 33*2**(C-3)+C-9
                check('lower1-s3',es,T+1,N)
        # Upper e=C: universal u, C4 in A-u, and m=C-5 leaves at v.
        B=list(range(C,n)); Y=list(range(5,C))
        check('upper0',[(0,1),(0,2),(0,3),(0,4),(1,3),(1,4),(2,3),(2,4)]+[(h,i) for h in (0,1) for i in Y]+list(combinations([0]+B,2)),T+C,135*2**(C-5)+C+8)
        # Upper e=C-1: direct terminal edge, one internal edge, triangle exterior.
        Y=list(range(2,C+1)); B=list(range(C+1,n))
        check('upper1',[(0,1),(2,3)]+[(h,i) for h in (0,1) for i in Y]+list(combinations([0]+B,2)),T+C-1,9*2**(C-1)+C+3)
        # Upper e=C-2: central- or spoke-subdivided diamond, no exterior.
        Y=list(range(5,n)); twins=[(h,i) for h in (0,1) for i in Y]
        check('upper2-central',[(0,2),(0,3),(1,2),(1,3),(2,4),(3,4)]+twins,T+C-2,21*2**(C-2)+C+3)
        check('upper2-spoke',[(0,4),(4,2),(0,3),(1,2),(1,3),(2,3)]+twins,T+C-2,21*2**(C-2)+C+1)
    # Full residual cone-cost catalogues on at most four base vertices.
    for s,expected in [(2,{0,1}),(3,{0,1,3,7}),(4,{0,1,2,3,6,7,12,13,22,37})]:
        pairs=list(combinations(range(1,s+1),2)); costs=Counter(); shapes=defaultdict(set)
        for bits in range(1<<len(pairs)):
            es=[e for i,e in enumerate(pairs) if bits>>i&1]
            d=count_cycles(graph(s+1,[(0,j) for j in range(1,s+1)]+es)); costs[d]+=1
            shapes[d].add(tuple(sorted(graph(s+1,es)[i].bit_count() for i in range(1,s+1))))
        assert set(costs) == expected
        if s==4:assert shapes[7] == {(0,2,2,2)}
    print('PASS literal graph counts',sorted(cases.items()),'total',sum(cases.values()),'and three complete cone-cost catalogues')


if __name__ == '__main__':
    atomic_check()
    test_literal()
