"""Exact finite diameters in the next even-dimensional corank family."""
from collections import defaultdict, deque
from itertools import combinations
from math import comb
import sys

CASES = {
    3: (42, 84, 5, 4355, 1136),
    4: (357, 825, 13, 566280215, 104599296),
    5: (3278, 9405, 25, 19001691294662895, 1194103182981120),
    6: (35789, 130806, 42, 1711987717379334790438717919, 658714634250508249673449472),
    7: (499900, 2333750, 67, 310253746144724666429863515948679732134023,
        386640527613105341984406542838240901061728),
}


def bits(v):
    while v:
        b = v & -v
        yield b.bit_length()-1
        v ^= b


def check(m):
    n = 2*m+1
    k = comb(m+1, 3)
    expected_v, expected_e, diameter, A, B = CASES[m]
    # Lexicographic zero-edge triples, whose cyclic gaps must all be odd.
    defects = [D for D in combinations(range(n),3)
               if all(((D[(i+1)%3]-D[i])%n)%2 for i in range(3))]
    S = []
    for D in defects:
        bit = 0
        face = []
        for i in range(n):
            x = (D[0]+i)%n
            if bit:
                face.append(x)
            if x in D:
                assert bit == 0
            else:
                bit ^= 1
        assert bit == 0 and len(face) == m-1
        S.append(tuple(sorted(face)))
    ix = {f:i for i,f in enumerate(S)}
    assert len(ix)==len(S)==n*m*(m+1)//6
    adj = [0]*len(S)
    # Every conflict is an alternating partition after omitting three labels.
    for omit in combinations(range(n),3):
        L = [j for j in range(n) if j not in omit]
        a,b = tuple(L[::2]),tuple(L[1::2])
        if a in ix and b in ix:
            i,j = ix[a],ix[b]
            adj[i] |= 1<<j
            adj[j] |= 1<<i
    full = (1<<len(S))-1
    fans = [sum(1<<i for i,t in enumerate(S) if v in t) for v in range(n)]
    assert all(f.bit_count()==k for f in fans)
    V = [fans[0]]
    I = {V[0]:0}
    E = []
    # Traverse all triangulations, using proven connectedness; a legal flip
    # inserts one absent face and removes its unique conflicting face.
    for v in V:
        nei = []
        for j in bits(full^v):
            x = v&adj[j]
            if x.bit_count()==1:
                w = v^x^(1<<j)
                if w not in I:
                    I[w] = len(V)
                    V.append(w)
                nei.append(I[w])
        E.append(nei)
    assert len(V)==expected_v and sum(map(len,E))==2*expected_e

    def bfs(i):
        ds = [-1]*len(V)
        ds[i] = 0
        Q = deque([i])
        while Q:
            a = Q.popleft()
            for b in E[a]:
                if ds[b]<0:
                    ds[b] = ds[a]+1
                    Q.append(b)
        assert -1 not in ds
        return ds

    # Finite fan upper bound, independent of the candidate general theorem.
    assert all(d==k-(v&fans[0]).bit_count() for v,d in zip(V,bfs(0)))
    cap = (2*(m-1)*k+n-1)//n
    upper = 2*k-cap
    assert bfs(I[A])[I[B]]==diameter
    if m==6:
        assert upper==diameter+1 and cap*n-2*(m-1)*k==1
        # A pair not bounded by 42 via a fan must have degree sum 27
        # everywhere except one vertex with 26; rotate the deficit to zero.
        lookup = defaultdict(list)
        seqs = [tuple((v&f).bit_count() for f in fans) for v in V]
        for i,s in enumerate(seqs):
            lookup[s].append(i)
        target = (26,)+(27,)*12
        exceptions = set()
        for i,s in enumerate(seqs):
            t = tuple(x-y for x,y in zip(target,s))
            for j in lookup.get(t,()):
                if i!=j:
                    exceptions.add(tuple(sorted((i,j))))
        assert len(exceptions)==1
        for i,j in exceptions:
            d=bfs(i)[j]
            assert d==40 and (V[i]&V[j]).bit_count()==1
            print('unique exceptional pair at fixed deficit:',V[i],V[j],
                  'distance',d,flush=True)
    else:
        assert diameter==upper
    print(f'C({n},{2*m-4}): vertices={len(V)} edges={expected_e} '
          f'diameter={diameter} raw_fan_bound={upper}',flush=True)

if __name__=='__main__':
    for m in map(int,sys.argv[1:] or CASES):
        check(m)
