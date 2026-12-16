#!/usr/bin/env python3
"""Exact certificate for the six-color cyclic strip construction.
Only Python's standard library. Run without -O: assertions are checks.
"""
from collections import Counter
from itertools import product

B = (
    '000121110200021200010201',
    '000121011121000201110121',
    '000212220102000201022201',
)
L = len(B[0])
assert L == 24 and all(len(w) == L and set(w) <= set('012') for w in B)
C = tuple(map(int, ''.join(B)))
N = len(C)


def neighbors(u):
    t, p = divmod(u, L)
    for e in (-1, 1):
        if 0 <= p+e < L:
            yield u+e, 0
        else:
            for v in range(3):
                if v != t:  # consecutive source letters differ
                    yield L*v+(p+e)%L, e


A = [list(neighbors(u)) for u in range(N)]
S = [(u, v) for u in range(N) for v in range(N) if (u-v)%2 == 0]
G = {(u,v): [(x,y,a,b) for (x,a),(y,b) in product(A[u],A[v])
              if (C[x]-C[y]-C[u]+C[v])%3 == 0] for u,v in S}
assert len(S) == 2592
seen = set()
comps = []
exceptional = []
for z in S:
    if z in seen:
        continue
    q = [z]
    seen.add(z)
    pot = {z:(0,0)}
    cycles = set()
    for w in q:
        i,j = pot[w]
        for x,y,a,b in G[w]:
            v = (x,y)
            if v not in pot:
                pot[v] = (i+a,j+b)
                q.append(v)
                seen.add(v)
            else:
                k,l = pot[v]
                if (i+a,j+b) != (k,l):
                    cycles.add((i+a-k,j+b-l))
    h = (C[z[0]]-C[z[1]])%3
    comps.append((h,len(q),bool(cycles)))
    if cycles:
        assert h == 0 and all(a == b for a,b in cycles)
        exceptional.append(pot)
    else:
        for coord in (0,1):
            vals = [p[coord] for p in pot.values()]
            assert max(vals)-min(vals) <= 1
assert len(comps) == 979 and len(exceptional) == 1
E = exceptional[0]
assert len(E) == 542 and all((u,u) in E for u in range(N))
offset = E[0,0][1]-E[0,0][0]
P = {z:j-i-offset for z,(i,j) in E.items()}
assert Counter(P.values()) == {-1:94,0:354,1:94}
assert all(P[u,u] == 0 for u in range(N))
assert all(P[u,v] == -P[v,u] for u,v in P)
assert all(v%L != 0 for (u,v),p in P.items() if p == -1)
for z,p in P.items():
    for x,y,a,b in G[z]:
        assert P[x,y]-p == b-a
print('abstract graph:', len(S), 'states;', len(comps), 'components;',
      len(E), 'exceptional states; potential', sorted(Counter(P.values()).items()))

# Zero displacement: equal physical columns are not allowed in this graph.
Z = {z for z,p in P.items() if p != 0 or z[0]%L != z[1]%L}
seen = set()
zero_components = 0
for z in Z:
    if z in seen:
        continue
    q = [z]
    f = {z:0}
    seen.add(z)
    for w in q:
        for x,y,a,b in G[w]:
            v = (x,y)
            if v not in Z:
                continue
            if v not in f:
                f[v] = f[w]+a
                q.append(v)
                seen.add(v)
            else:
                assert f[v] == f[w]+a
    assert max(f.values())-min(f.values()) <= 1
    zero_components += 1
print('zero displacement:', zero_components, 'bounded components')


def squarefree(n):
    w = ['']
    for k in range(1,n+1):
        w = [s+a for s in w for a in '012'
             if all((s+a)[-2*p:-p] != (s+a)[-p:]
                    for p in range(1,k//2+1))]
    return w


# Mismatch crossing: first block indices -1,0,1, second indices
# -2,-1,0,1,2 after subtracting the constant displacement.
barriers = 0
for a,b in product(squarefree(3), squarefree(5)):
    if a[1] == b[2]:
        continue
    barriers += 1
    states = {(i,z) for i in (-1,0,1) for z,p in P.items()
              if z[0]//L == int(a[i+1]) and z[1]//L == int(b[i+p+2])
              and (i != -1 or z[0]%L == L-1)
              and (i != 1 or z[0]%L == 0)}
    q = [w for w in states if w[0] == -1]
    seen = set(q)
    for i,z in q:
        assert i != 1, (a,b)
        for x,y,e,f in G[z]:
            w = (i+e,(x,y))
            if w in states and w not in seen:
                q.append(w)
                seen.add(w)
assert barriers == 240
print('mismatch barriers:', barriers, 'PASS')

# All 7/4^+-free words through length 17. Test the minimal forbidden
# period-p suffix of length p+floor(3p/4)+1 on each extension.
W = [['']]
for n in range(1,18):
    good = []
    for s,a in product(W[-1],'012'):
        t = s+a
        if all(t[-k:] != t[-k-p:-p] for p in range(1,n)
               if (k:=3*p//4+1)+p <= n):
            good.append(t)
    W.append(good)
assert list(map(len,W)) == [1,3,6,12,18,30,42,60,78,108,144,186,240,312,420,528,678,888]


def finite_factor(s):
    """Every ordered distinct-column component has separated projections."""
    c = tuple(map(int,''.join(B[int(a)] for a in s)))
    n = len(c)
    seen = set()
    count = 0
    for i in range(n):
        for j in range(i+2,n,2):
            if (i,j) in seen:
                continue
            h = (c[i]-c[j])%3
            q = [(i,j)]
            seen.add((i,j))
            amax,bmin = i,j
            for u,v in q:
                amax = max(amax,u)
                bmin = min(bmin,v)
                for x,y in product((u-1,u+1),(v-1,v+1)):
                    if 0 <= x < y < n and (c[x]-c[y])%3 == h and (x,y) not in seen:
                        q.append((x,y))
                        seen.add((x,y))
            assert amax+1 < bmin, (s,i,j,amax,bmin)
            count += 1
    return count


jobs = 0
components = 0
for s in W[4]:
    components += finite_factor(s)
    jobs += 1
print('four-block factors:', jobs, 'PASS')
counts = []
for d in range(2,9):
    for R in range(d-1,3*d//4+2):
        n = R+d+2
        assert n <= 17
        q = [s for s in W[n] if all(s[i] == s[i+d] for i in range(1,R))]
        for s in q:
            components += finite_factor(s)
            jobs += 1
        counts.append((d,R,len(q)))
        print('target',d,R,len(q),'PASS')
assert counts == [(2,1,30),(2,2,12),(3,2,18),(3,3,6),(4,3,18),(4,4,12),
                  (5,4,0),(6,5,6),(7,6,0),(8,7,12)]
assert jobs == 132
print('PASS: all', jobs, 'finite factors;', components, 'separated components')
