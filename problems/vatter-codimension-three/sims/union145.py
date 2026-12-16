#!/usr/bin/env python3
"""Reference exact witness-union algorithm and marked-lift component counter.
The manuscript's asymptotically faster deletion-key comparison is not needed
by this reference. All counts use exact Python integers.
"""
from bisect import bisect_left
from collections import defaultdict, Counter
from itertools import combinations, combinations_with_replacement, permutations, product
from math import factorial
import argparse


def active(b, x, y):
    return x == len(b) or y not in (b[x], b[x] + 1)


def restrict(Q, ids):
    ranks = sorted(Q[i][2] for i in ids)
    return tuple((Q[i][0], Q[i][1], ranks.index(Q[i][2])) for i in ids)


def minimal_witnesses(b, k):
    """Use explicit deletion classes and direct range-query scans for the reference."""
    m = len(b)
    B = {r: set() for r in range(2, k + 1)}
    for r in range(2, min(k, m) + 1):
        classes = defaultdict(list)
        for E in combinations(range(m), r):
            V = tuple(sorted(b[e] for e in E)); S = set(E)
            key = tuple(v - bisect_left(V, v) for i, v in enumerate(b) if i not in S)
            classes[key].append((E, V))
        ds = tuple(combinations_with_replacement(range(r+1), r))
        dxs = tuple(d for d in ds if d[0] == 0)
        for members in classes.values():
            for E, V in members:
                z = [V.index(b[e]) for e in E]
                for dx in dxs:
                    X = [e - j + dx[j] for j, e in enumerate(E)]
                    for dy in ds:
                        Y = [v - j + dy[j] for j, v in enumerate(V)]
                        Q = tuple((X[j], Y[z[j]], z[j]) for j in range(r))
                        if Q in B[r] or not all(active(b, x, y) for x, y, _ in Q):
                            continue
                        if any(restrict(Q, I) in B[t] for t in range(2, r)
                               for I in combinations(range(r), t)):
                            continue
                        if any(all(bisect_left(D, x) == q for x, q in zip(X, dx))
                               and all(bisect_left(W, y) == q for y, q in zip(Y, dy))
                               for D, W in members):
                            B[r].add(Q)
    return B


def local_cells(b, k):
    m = len(b)
    return sorted({(x,y) for e,v in enumerate(b)
                   for x in range(max(0,e-k), min(m,e+k)+1)
                   for y in range(max(0,v-k), min(m,v+k)+1)
                   if active(b,x,y)})


def codes(cells, u):
    """Every code on cells exactly once, including repeated cells."""
    # Iterate x-ordered cell lists (ties resolved by arbitrary point order).
    # A given x,y list may carry different permutations of z in tied y blocks.
    rows = sorted({x for x,y in cells})
    byrow = {x:[y for xx,y in cells if xx == x] for x in rows}
    for X in combinations_with_replacement(rows, u):
        for Y in product(*(byrow[x] for x in X)):
            groups = [[i for i in range(u) if Y[i] == y] for y in sorted(set(Y))]
            for inside in product(*(permutations(g) for g in groups)):
                rank = [0]*u
                for z, i in enumerate(i for g in inside for i in g): rank[i] = z
                yield tuple((X[i], Y[i], rank[i]) for i in range(u))


def union_weight(Q, B):
    u = len(Q)
    edges = [sum(1 << i for i in I) for r in range(2, u+1)
             for I in combinations(range(u), r) if restrict(Q, I) in B[r]]
    # Signed subset-union DP. Include empty family with +1 and negate full union.
    d = {0:1}
    for e in edges:
        f = d.copy()
        for q,w in d.items(): f[q|e] = f.get(q|e,0)-w
        d = f
    return -d.get((1<<u)-1,0)


def row_patterns(pins, s):
    """Equality classes of s labelled new variables and existing pinned blocks."""
    pins = tuple(sorted(pins.items()))
    # blocks have pinned coordinate or None, and old/new multiplicities
    def go(a, coords, old, ns):
        if len(a) == s:
            w = 1
            for o,n in zip(old,ns): w *= factorial(o+n)//factorial(o)
            yield tuple(a), tuple(coords), w
            return
        for i in range(len(coords)):
            ns[i] += 1
            yield from go(a+[i], coords, old, ns)
            ns[i] -= 1
        yield from go(a+[len(coords)],coords+[None],old+[0],ns+[1])
    yield from go([], [p for p,c in pins], [c for p,c in pins], [0]*len(pins))


def assignment_count(m, rpins, cpins, edges):
    """Exact number of injective within-axis assignments with all edges active.
    Inclusion-exclusion over distinctness and the two forbidden offsets.
    The number of operations is bounded in terms of block count, not m.
    """
    R = len(rpins); N = R+len(cpins)
    pins = rpins+cpins
    equalities = [(i,j) for a,b in [(0,R),(R,N)] for i,j in combinations(range(a,b),2)
                  if pins[i] is None or pins[j] is None]
    result=0
    for mask in range(1<<len(equalities)):
        parent=list(range(N))
        def root(i):
            while parent[i]!=i: i=parent[i]
            return i
        for e,(i,j) in enumerate(equalities):
            if mask>>e&1: parent[root(i)]=root(j)
        ids={r:i for i,r in enumerate(sorted(set(root(j) for j in range(N))))}
        p=[None]*len(ids); valid=True
        for j,v in enumerate(pins):
            if v is not None:
                i=ids[root(j)]
                if p[i] is not None and p[i]!=v: valid=False;break
                p[i]=v
        if not valid:continue
        es=sorted({(ids[root(i)],ids[root(R+j)]) for i,j in edges})
        for opts in product((-1,0,1),repeat=len(es)):
            G=[[] for _ in p]; upper=[m]*len(p)
            sign=(-1)**mask.bit_count()
            for (i,j),q in zip(es,opts):
                if q<0:continue
                sign=-sign; upper[i]=m-1
                G[i].append((j,q));G[j].append((i,-q))
            delta={};count=1
            for start in range(len(p)):
                if start in delta:continue
                delta[start]=0; todo=[start]; lo=0;hi=m
                while todo:
                    i=todo.pop();di=delta[i]
                    lo=max(lo,-di);hi=min(hi,upper[i]-di)
                    if p[i] is not None:lo=max(lo,p[i]-di);hi=min(hi,p[i]-di)
                    for j,e in G[i]:
                        d=di+e
                        if j in delta:
                            if delta[j]!=d:lo,hi=1,0
                        else:delta[j]=d;todo.append(j)
                count*=max(0,hi-lo+1)
                if not count:break
            result+=sign*count
    return result


def lift(b,Q,s):
    m=len(b); ar=Counter(b[x] if x<m else m for x,y,z in Q); ac=Counter(y for x,y,z in Q)
    total=0
    for r, rp, rw in row_patterns(ar,s):
        for c, cp, cw in row_patterns(ac,s):
            total += rw*cw*assignment_count(m,rp,cp,list(zip(r,c)))
    assert total%factorial(s)==0
    return total//factorial(s)


def lift_direct(b,Q,s):
    m=len(b); A=[(x,y) for x in range(m+1) for y in range(m+1) if active(b,x,y)]
    ar=Counter(x for x,y,z in Q);ac=Counter(y for x,y,z in Q)
    total=0
    for pts in product(A,repeat=s):
        nr=Counter(x for x,y in pts);nc=Counter(y for x,y in pts)
        w=1
        for p,n in nr.items():w*=factorial(ar[p]+n)//factorial(ar[p])
        for p,n in nc.items():w*=factorial(ac[p]+n)//factorial(ac[p])
        total+=w
    assert total%factorial(s)==0
    return total//factorial(s)


def exact_count(b,k):
    B=minimal_witnesses(b,k);C=local_cells(b,k)
    # A_k may be independently evaluated by the same component algorithm.
    # Direct lift is faster for these small tests.
    answer=lift_direct(b,(),k)
    for u in range(2,k+1):
        for Q in codes(C,u):
            w=union_weight(Q,B)
            if w:answer-=w*lift(b,Q,k-u)
    return answer


def brute(b,k):
    G={tuple(b)}
    for _ in range(k):
        G={tuple(x+(x>=v) for x in p[:j])+(v,)+tuple(x+(x>=v) for x in p[j:])
           for p in G for j in range(len(p)+1) for v in range(len(p)+1)}
    return len(G)


def verify():
    import random
    rng=random.Random(145)
    for m in range(1,5):
        for b in permutations(range(m)):
            for k in (2,3):
                assert exact_count(b,k)==brute(b,k),(b,k)
            if m<=3 or b in (tuple(range(m)),tuple(range(m-1,-1,-1))):
                assert exact_count(b,4)==brute(b,4),(b,4)
        print('exact union',m,'PASS',flush=True)
    for m in range(1,8):
        b=tuple(rng.sample(range(m),m));cells=local_cells(b,3)
        for u,s in [(0,2),(1,2),(2,1),(3,0),(2,2)]:
            Q=next(codes(cells,u)) if u else ()
            assert lift(b,Q,s)==lift_direct(b,Q,s),(b,Q,s)
        print('component lift',m,'PASS',flush=True)
    # More pinned types with equal x, equal y, and all-distinct configurations.
    b=(2,0,3,1)
    A=local_cells(b,3)
    for Q in rng.sample(list(codes(A,2)),20):
        assert lift(b,Q,2)==lift_direct(b,Q,2),(b,Q)
    print('20 extra marked-lift types PASS')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--verify',action='store_true');p.add_argument('--k',type=int,default=3);p.add_argument('b',nargs='*',type=int)
    a=p.parse_args()
    if a.verify:verify()
    elif a.b:print(exact_count(tuple(a.b),a.k))
