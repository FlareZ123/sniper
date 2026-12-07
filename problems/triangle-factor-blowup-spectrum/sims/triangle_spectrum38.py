#!/usr/bin/env python3
"""Exact independent graph-incidence checks for the universal triangle spectrum."""
from collections import defaultdict
from itertools import combinations
from math import gcd


def circuit(gens):
    assert gens and all(m > 0 for m in gens)
    eqs = []
    size = len(gens)
    def add(u, v):
        nonlocal size
        w, z = size, size + 1
        size += 2
        eqs.extend([(u, v, z), (w, z)])
        return w
    outputs = []
    for i, m in enumerate(gens):
        w = i
        for bit in bin(m)[3:]:
            w = add(w, w)
            if bit == '1':
                w = add(w, i)
        outputs.append(w)
    w = outputs[0]
    for v in outputs[1:]:
        w = add(w, v)
    eqs.append((w,))
    return size, eqs


def encode(gens):
    nvar, eqs = circuit(gens)
    occurrences = [[] for _ in range(nvar)]
    for e, row in enumerate(eqs):
        for j in row:
            occurrences[j].append(e)
    assert all(occurrences)
    parts = []
    def vertex(part):
        v = len(parts)
        parts.append(part % 3)
        return v
    H = [[vertex(k) for k in range(3)] for e in eqs]
    triangles = []
    inputs = []
    for j, es in enumerate(occurrences):
        r = len(es)
        L = [[vertex(k+1) for k in range(3)] for i in es]
        R = [[vertex(k+2) for k in range(3)] for i in es]
        triangles.extend(tuple(sorted(row)) for row in L + R)
        if j < len(gens):
            inputs.append(len(triangles))
        for i, e in enumerate(es):
            for k in range(3):
                triangles.append(tuple(sorted((H[e][k], L[i][k], R[(i+k)%r][k]))))
    assert len(set(triangles)) == len(triangles)
    adj = [set() for _ in parts]
    for tri in triangles:
        assert len({parts[v] for v in tri}) == 3
        for a,b in combinations(tri,2):
            assert b not in adj[a]
            adj[a].add(b); adj[b].add(a)
    actual = {(a,b,c) for a, ns in enumerate(adj) for b in ns if a < b
              for c in ns & adj[b] if b < c}
    assert actual == set(triangles)
    assert max(map(len,adj)) <= 6
    assert len(set(parts.count(k) for k in range(3))) == 1
    seen = {0}; todo = [0]
    while todo:
        for v in adj[todo.pop()] - seen:
            seen.add(v); todo.append(v)
    assert len(seen) == len(parts)
    g = sum(m.bit_length()-1 + m.bit_count()-1 for m in gens) + len(gens)-1
    assert len(parts) == 36*g+9
    return len(parts), triangles, inputs


def exact_vectors(n, triangles, t):
    """Independent exact enumeration on graph vertex-triangle incidence only."""
    inc = [[] for _ in range(n)]
    for i, tri in enumerate(triangles):
        for v in tri: inc[v].append(i)
    def solve(lo, hi):
        changed = True
        while changed:
            changed = False
            for row in inc:
                sl = sum(lo[i] for i in row)
                sh = sum(hi[i] for i in row)
                if sl > t or sh < t: return
                for i in row:
                    a = max(lo[i], t - (sh-hi[i]))
                    b = min(hi[i], t - (sl-lo[i]))
                    if a > b: return
                    if a != lo[i] or b != hi[i]:
                        lo[i],hi[i] = a,b
                        changed = True
        undecided = [i for i in range(len(lo)) if lo[i] < hi[i]]
        if not undecided:
            assert all(sum(lo[i] for i in row)==t for row in inc)
            yield tuple(lo)
            return
        i = min(undecided, key=lambda k: hi[k]-lo[k])
        for v in range(lo[i],hi[i]+1):
            a,b = lo[:],hi[:]; a[i]=b[i]=v
            yield from solve(a,b)
    yield from solve([0]*len(triangles), [t]*len(triangles))


def factorizations(gens,t):
    if not gens:
        if t==0: yield ()
        return
    for v in range(t//gens[0]+1):
        for tail in factorizations(gens[1:],t-v*gens[0]):
            yield (v,)+tail


def lift(n,triangles,vec,t):
    next_id = [0]*n
    factor = []
    for tri,c in zip(triangles,vec):
        for _ in range(c):
            factor.append(tuple((v,next_id[v]) for v in tri))
            for v in tri: next_id[v]+=1
    assert next_id == [t]*n
    clones = [v for tri in factor for v in tri]
    assert len(clones) == n*t and len(set(clones)) == n*t


def main():
    sets = [(1,), (2,), (3,), (7,), (2,3), (3,5), (4,6,9), (2,2), (1,3,5), (5,7,9), (6,10,15)]
    checks = count = 0
    for gens in sets:
        n, tris, inputs = encode(gens)
        for t in range(13):
            expected = set(factorizations(gens,t))
            seen = set()
            for vec in exact_vectors(n,tris,t):
                y=tuple(vec[i] for i in inputs)
                assert y not in seen
                seen.add(y); lift(n,tris,vec,t); count+=1
            assert seen==expected,(gens,t,seen,expected)
            checks+=1
    for h in range(1,21):
        n,_,_ = encode((2**h,))
        assert n==36*h+9
    print(f'PASS: {checks} exact incidence-spectrum/factorization cases; {count} vectors lifted; 20 exponential families')

if __name__ == '__main__': main()
