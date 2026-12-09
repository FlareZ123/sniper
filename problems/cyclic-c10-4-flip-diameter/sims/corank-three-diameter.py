"""Check the explicit extremal pair and coordinate conflict rule for C(2m,2m-4)."""
from collections import deque
from itertools import combinations, product
from math import comb
import sys


def bits(mask):
    while mask:
        b = mask & -mask
        yield b.bit_length() - 1
        mask ^= b


def check(m):
    assert m >= 3
    n = 2*m
    k = comb(m, 2)
    coords = list(product(range(m), repeat=2))
    index = {p: i for i, p in enumerate(coords)}
    faces = []
    for e, o in coords:
        start = 2*e
        zero_edges = {start, 2*o+1}
        v = 0
        face = []
        for t in range(n):
            p = (start+t) % n
            if v:
                face.append(p)
            if p in zero_edges:
                assert v == 0
            else:
                v ^= 1
        assert v == 0 and len(face) == m-1
        faces.append(tuple(sorted(face)))
    ix = {f:i for i, f in enumerate(faces)}
    assert len(ix) == m*m
    adj = [0]*len(coords)
    for missing in combinations(range(n), 2):
        rest = [j for j in range(n) if j not in missing]
        a,b = tuple(rest[::2]),tuple(rest[1::2])
        if a in ix and b in ix:
            i,j = ix[a],ix[b]
            adj[i] |= 1<<j
            adj[j] |= 1<<i
    for i,(e,o) in enumerate(coords):
        js = {index[((o+eta)%m,(e-eps)%m)]
              for eta,eps in product(range(2),repeat=2)} - {i}
        assert adj[i] == sum(1<<j for j in js)
    r = m//2
    if m%2:
        A = sum(1<<i for i,(e,o) in enumerate(coords) if (o-e)%m >= m-r)
        B = sum(1<<i for i,(e,o) in enumerate(coords) if (o-e)%m < r)
    else:
        A = sum(1<<i for i,(e,o) in enumerate(coords)
                if (o-e)%m > r or ((o-e)%m == r and e >= r))
        B = sum(1<<i for i,(e,o) in enumerate(coords)
                if (o-e)%m < r-1 or ((o-e)%m == r-1 and e < r))
    assert not A&B and A.bit_count()==B.bit_count()==k
    assert all(not adj[i]&A for i in bits(A))
    assert all(not adj[i]&B for i in bits(B))
    full = (1<<(m*m))-1
    C = full ^ A ^ B
    D={A:0}; Q=deque([A]); capped={A}; P=deque([A])
    barrier=(m-1)//2
    def neighbors(v):
        for i in bits(full ^ v):
            c=v&adj[i]
            if c.bit_count()==1:
                yield v^c^(1<<i)
    while Q:
        v=Q.popleft()
        for w in neighbors(v):
            if w not in D:
                D[w]=D[v]+1;Q.append(w)
    while P:
        v=P.popleft()
        for w in neighbors(v):
            if w not in capped and (w&C).bit_count()<barrier:
                capped.add(w);P.append(w)
    assert len(D)==(m+2)*2**(m-1)-2*m
    assert D[B]==(m*m-1)//2 and B not in capped
    print(f'm={m} vertices={len(D)} witness_distance={D[B]} '
          f'barrier={barrier} below_barrier_component={len(capped)}',flush=True)

if __name__=='__main__':
    for m in map(int,sys.argv[1:] or range(3,13)):
        check(m)
