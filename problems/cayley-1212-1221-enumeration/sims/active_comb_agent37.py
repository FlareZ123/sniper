#!/usr/bin/env python3
"""Exact all-active endpoint-pair census and sharp comb constructions.

No numerical result is a premise of the proofs. Labels 1,...,k are
ranked increasingly. Root k is exterior. All endpoints are distinct.
"""
from itertools import permutations
from collections import Counter, defaultdict
from argparse import ArgumentParser


def endpoint_data(opens, closes):
    k = len(opens)
    f = {a: i for i, a in enumerate(opens)}
    l = {a: i for i, a in enumerate(closes)}
    assert opens[0] == closes[-1] == k
    parents = {}
    for a in range(1, k):
        containers = [b for b in range(1, k+1)
                      if f[b] < f[a] and l[a] < l[b]]
        if any(b < a for b in containers):
            return None
        parents[a] = min(containers)
    sides = {}
    for a, p in parents.items():
        if all(f[a] < f[b] for b in range(1, p) if b != a):
            sides[a] = 'L'
        elif all(l[a] > l[b] for b in range(1, p) if b != a):
            sides[a] = 'R'
        else:
            return None
    return f, l, parents, sides


def marker_word(opens, closes, parents, sides):
    """Place each witness marker immediately inside its exposed endpoint."""
    ev = []
    for a in opens:
        ev.append((a, 'F'))
        if sides.get(a) == 'L':
            ev.append((a, 'M'))
    cut = len(ev)
    for a in closes:
        if sides.get(a) == 'R':
            ev.append((a, 'M'))
        ev.append((a, 'L'))
    # Convert witness markers to their actual event labels.
    word = [parents[a] if t == 'M' else a for a, t in ev]
    return ev, word, cut


def verify(opens, closes, data, literal=True):
    f, l, p, sides = data
    k = len(opens)
    depths = {k: 0}
    for a in range(k-1, 0, -1):
        depths[a] = 1 + depths[p[a]]
    D = max(depths.values())
    children = {a: [] for a in range(1, k+1)}
    for a, b in p.items():
        children[b].append(a)
    branch = [a for a in children if len(children[a]) == 2]
    assert max(map(len, children.values())) <= 2

    def ancestor(a, b):
        while a < b:
            a = p[a]
        return a == b

    assert all(ancestor(min(a,b), max(a,b)) for a in branch for b in branch)
    # In a prefix of active ranks, no more than two pending parents.
    for m in range(1, k):
        frontier = [a for a in range(1, m+1) if p[a] > m]
        assert len(frontier) <= 2
        left = min(range(1, m+1), key=f.get)
        right = max(range(1, m+1), key=l.get)
        assert set(frontier) <= {left, right}
    heights = {k: 1}
    for a in range(k-1, 0, -1):
        heights[a] = 1 + max(heights[b] for b in range(a+1,k+1)
                             if f[b] < f[a] and l[a] < l[b])
    H = max(heights.values()) - 1
    assert k-1 <= D*(D+3)//2
    assert H <= D*(D+1)//2
    assert D <= H if k > 1 else H == 0
    assert H + len(branch) <= k-1
    if literal:
        ev, word, cut = marker_word(opens, closes, p, sides)
        pos = {e:i for i,e in enumerate(ev)}
        assert len(ev) == 3*k-1 and len(pos) == len(ev)
        assert all(pos[a,'F'] < cut <= pos[a,'L'] for a in f)
        for a,b in p.items():
            m = pos[a,'M']
            assert pos[a,'F'] < m < pos[a,'L']
            assert all(not(pos[c,'F'] < m < pos[c,'L'])
                       for c in range(1,b) if c != a)
            # Exact latest-closing smaller witness.
            w = max((c for c in range(1,b)
                     if pos[c,'F'] < m < pos[c,'L']),
                    key=lambda c: pos[c,'L'])
            assert w == a
        # 1221 avoidance iff each smaller span contains at most one occurrence
        # of every larger label.
        for a in range(1,k+1):
            inside = Counter(word[pos[a,'F']+1:pos[a,'L']])
            assert all(c <= 1 for b,c in inside.items() if b > a)
    return D,H,len(branch)


def construction(D):
    opens, closes = [1], [1]
    k = 1
    for d in range(1,D+1):
        a = k
        for j in range(1,d+1):
            # All new side-chain intervals contain every proper old span,
            # but cross the old root A; B_{j+1} contains B_j.
            opens.insert(1, a+j)
            closes.append(a+j)
        k += d+1
        opens.insert(0,k)
        closes.append(k)
    return opens,closes


def endpoint_counts(N):
    """All-active endpoint pairs via the two-frontier succession rule."""
    if N == 0:
        return [1]
    u, v, counts = 1, {}, [1,1]
    for n in range(1,N):
        nv = defaultdict(int)
        for (a,b), c in v.items():
            for j in range(1,b+1):
                nv[a+1,j] += c
            for i in range(1,a+1):
                nv[i,b+1] += c
        for j in range(1,n+1):
            nv[1,j] += u
            nv[j,1] += u
        u, v = u + sum(v.values()), nv
        counts.append(u + sum(v.values()))
    return counts


def main():
    parser=ArgumentParser()
    parser.add_argument('--census',type=int,default=5)
    parser.add_argument('--depth',type=int,default=25)
    args=parser.parse_args()
    predicted = endpoint_counts(max(args.census, 15))
    total=accepted=0
    for n in range(1,args.census+1):
        k=n+1
        count=0
        for o in permutations(range(1,k)):
            opens=(k,)+o
            for c in permutations(range(1,k)):
                total+=1
                closes=c+(k,)
                data=endpoint_data(opens,closes)
                if data is not None:
                    verify(opens,closes,data)
                    count+=1
        assert count == predicted[n]
        accepted+=count
        print(f'n={n}: {count} feasible all-active endpoint pairs')
    print(f'PASS {total} endpoint pairs; {accepted} exact shielding reconstructions and recurrence comparisons')
    print('Endpoint recurrence E_0..E_15:', predicted[:16])
    for D in range(args.depth+1):
        o,c=construction(D)
        data=endpoint_data(o,c)
        assert data is not None
        d,h,b=verify(o,c,data)
        assert (d,h,b)==(D,D*(D+1)//2,D)
        assert len(o)-1==D*(D+3)//2
    print(f'PASS sharp constructions D=0..{args.depth}')

if __name__=='__main__':
    main()
