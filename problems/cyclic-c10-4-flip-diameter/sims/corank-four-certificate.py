#!/usr/bin/env python3
"""Exact certificates for C(11,6) and C(13,8), standard library only.

Run: python corank-four-certificate.py
Optional exhaustive extremal-pair classification: --classify
Internal-face indexing: lexicographically ordered cyclically separated tuples.
"""
from collections import Counter, defaultdict
from itertools import combinations
from math import comb
import argparse


def graph(n, m):
    faces = [
        t for t in combinations(range(n), m)
        if all(b-a > 1 for a,b in zip(t,t[1:])) and t[-1]-t[0] < n-1
    ]
    fmask = [sum(1<<v for v in t) for t in faces]
    conflicts = [0]*len(faces)
    for i,a in enumerate(fmask):
        for j in range(i):
            b = fmask[j]
            if a & b:
                continue
            bits = [bool(a>>v & 1) for v in range(n) if (a|b)>>v & 1]
            if all(x != y for x,y in zip(bits,bits[1:]+bits[:1])):
                conflicts[i] |= 1<<j
                conflicts[j] |= 1<<i
    k = comb(n-m-1,m-1)
    root = sum(1<<i for i,t in enumerate(faces) if 0 in t)
    assert root.bit_count() == k
    states, ids, edges, profiles = [root], {root:0}, [], []
    for state in states:
        row, p = [], [0]*n
        assert state.bit_count() == k
        for i,a in enumerate(conflicts):
            if state>>i & 1:
                assert not (state & a)
                for v in faces[i]:
                    p[v] += 1
            else:
                h = state & a
                if h.bit_count() == 1:
                    nxt = state ^ h ^ (1<<i)
                    if nxt not in ids:
                        ids[nxt] = len(states)
                        states.append(nxt)
                    row.append(ids[nxt])
        edges.append(row)
        profiles.append(tuple(p))
    assert all(i in edges[j] for i,row in enumerate(edges) for j in row)
    return faces, states, ids, edges, profiles


def bfs(edges, source):
    dist = [-1]*len(edges)
    dist[source] = 0
    queue = [source]
    for v in queue:
        for w in edges[v]:
            if dist[w] < 0:
                dist[w] = dist[v]+1
                queue.append(w)
    assert len(queue) == len(edges)
    return dist


def dominance_pairs(profiles, M):
    """Every unordered pair with combined incidence <= M at every label."""
    n, N = len(profiles[0]),len(profiles)
    levels = []
    for v in range(n):
        by = [bytearray((N+7)//8) for _ in range(M+1)]
        for i,p in enumerate(profiles):
            x = p[v]
            if x <= M:
                by[x][i//8] |= 1<<(i%8)
        acc, row = 0,[]
        for buf in by:
            acc |= int.from_bytes(buf,"little")
            row.append(acc)
        levels.append(row)
    out = []
    for i,p in enumerate(profiles):
        if max(p) > M:
            continue
        candidates = (1<<N) - (1<<(i+1))
        for v in sorted(range(n), key=lambda v:-p[v]):
            candidates &= levels[v][M-p[v]]
            if not candidates:
                break
        while candidates:
            b = candidates & -candidates
            candidates ^= b
            out.append((i,b.bit_length()-1))
    return out


def orbit_reps(n, faces, states, ids, pairs):
    ix = {t:i for i,t in enumerate(faces)}
    perms = [
        [ix[tuple(sorted((s*v+a)%n for v in t))] for t in faces]
        for a in range(n) for s in (1,-1)
    ]
    def map_state(state, perm):
        out = 0
        while state:
            b = state & -state
            state ^= b
            out |= 1<<perm[b.bit_length()-1]
        return ids[out]
    seen, reps = set(), []
    pairset = set(pairs)
    for i,j in pairs:
        if (i,j) in seen:
            continue
        orb = {
            tuple(sorted((map_state(states[i],p),map_state(states[j],p))))
            for p in perms
        }
        assert orb <= pairset
        seen |= orb
        reps.append((min(orb),len(orb)))
    assert seen == pairset
    return reps


def classify(n, faces, states, ids, edges, profiles, D, k):
    pairs = dominance_pairs(profiles,2*k-D)
    reps = orbit_reps(n,faces,states,ids,pairs)
    # Group representatives by BFS root; never keep every BFS vector in RAM.
    by_source = defaultdict(list)
    for (i,j),size in reps:
        by_source[i].append((j,size))
    counts = Counter()
    for i,targets in by_source.items():
        d = bfs(edges,i)
        for j,size in targets:
            counts[d[j]] += size
    print("classification",n,D,"pairs",len(pairs),"orbits",len(reps),"distance counts",dict(sorted(counts.items())))
    return counts


def verify(n,m,expected,witness,diameter,do_classify):
    faces,states,ids,edges,profiles = graph(n,m)
    k = comb(n-m-1,m-1)
    census = (len(states),sum(map(len,edges))//2)
    assert census == expected
    assert all(sum(p) == m*k for p in profiles)
    # Independently check the finite fan-distance property at label 0;
    # cyclic symmetry of separated faces and alternation covers every label.
    d = bfs(edges,0)
    assert all(x == k-p[0] for x,p in zip(d,profiles))
    bound = 2*k - (2*m*k+n-1)//n
    a,b = map(ids.__getitem__,witness)
    assert bfs(edges,a)[b] == diameter
    print("C",n,2*m-2,"census",census,"fan bound",bound,"witness distance",diameter)
    if n == 13:
        assert bound == 43 and n*27-2*m*k == 1
        # Equality at 43 forces exactly one combined incidence 26,
        # with all other incidences 27. Hash these complement profiles.
        index = defaultdict(list)
        for i,p in enumerate(profiles):
            index[p].append(i)
        pairs = []
        for i,p in enumerate(profiles):
            for v in range(n):
                target = tuple(27-x-int(j==v) for j,x in enumerate(p))
                pairs.extend((i,j) for j in index.get(target,()) if j>i)
        assert len(pairs)==len(set(pairs))==13
        assert set(pairs)==set(dominance_pairs(profiles,27))
        reps = orbit_reps(n,faces,states,ids,pairs)
        assert len(reps)==1 and reps[0][1]==13
        assert all(bfs(edges,i)[j]==40 for i,j in pairs)
        print("all 13 possible distance-43 pairs have distance 40")
        bound -= 1
    assert bound == diameter
    if do_classify:
        counts = classify(n,faces,states,ids,edges,profiles,diameter,k)
        assert counts[diameter] == (572 if n==11 else 65988)
    print("exact diameter",diameter)


if __name__ == "__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--classify",action="store_true")
    args=parser.parse_args()
    verify(11,4,(3278,9405),(27021597788602344,280921807257600),25,args.classify)
    verify(13,5,(35789,130806),(1237940039321446163254606792,48355851794002257391910913),42,args.classify)
