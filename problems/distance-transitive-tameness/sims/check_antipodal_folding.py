#!/usr/bin/env python3
"""Finite diagnostics for the antipodal quotient theorem (not the proof).
Run with Python 3, NumPy and SciPy. All distances and costs are integers.
"""
from collections import Counter, deque
from itertools import combinations, product
from math import comb
import numpy as np
from scipy.optimize import linear_sum_assignment

stats = Counter()


def layers(N, dist, x, y):
    d = dist(x, y)
    ans = tuple([u for u in N(x) if dist(u, y) == d + i] for i in (-1, 0, 1))
    assert sum(map(len, ans)) == len(N(x))
    return ans


def matching(L, R, dist, target):
    assert len(L) == len(R)
    if not L:
        return []
    C = np.array([[int(dist(u, v) != target) for v in R] for u in L], dtype=np.int64)
    i, j = linear_sum_assignment(C)
    assert C[i, j].sum() == 0, (len(L), target)
    stats['perfect_matchings'] += 1
    stats['witness_matrix_entries'] += C.size
    return [(L[a], R[b]) for a, b in zip(i, j)]


def transport(N, dist, x, y, g, m, p):
    d, v = dist(x, y), len(N(x))
    # Endpoint numerator h and common per-neighbor numerator w.
    for h, w in [(0, 1), (1, 2), (1, 1), (3, 1), (v+1, 1)]:
        L, R = [x]*h + list(N(x))*w, [y]*h + list(N(y))*w
        C = np.array([[dist(u, z) for z in R] for u in L], dtype=np.int64)
        i, j = linear_sum_assignment(C)
        expected = (h+v*w)*d-w*(2*g+m) if d >= 2 else abs(h-w)+p*w
        assert C[i,j].sum() == expected, (d, v, g, m, p, h, w)
        stats['integer_transport_checks'] += 1


def fold_pair(N, dist, fiber, x, y, D, expected=None):
    d, e = dist(x, y), D//2
    assert 1 <= d <= e
    def pi(u): return min(fiber(u))
    def QN(u): return sorted({pi(v) for v in N(u)})
    def qdist(u,v): return min(dist(u,z) for z in fiber(v))
    X,Y = pi(x),pi(y)
    assert qdist(X,Y) == d
    assert len(QN(X)) == len(N(x)) and len(QN(Y)) == len(N(y))
    L,R = layers(N,dist,x,y),layers(N,dist,y,x)
    QL,QR = layers(QN,qdist,X,Y),layers(QN,qdist,Y,X)
    counts = tuple(map(len,QL))
    g,m,p = map(len,L)
    assert counts == (g,m,p) if d < e else counts == ((g+p,m,0) if D%2==0 else (g,m+p,0))
    if expected is not None:
        assert counts == expected, (D,d,counts,expected)
    assert tuple(map(len,QR)) == counts
    # Old middle witnesses. Full matching is the hypothesis on the base.
    for u,v in matching(L[1],R[1],dist,d-1):
        assert qdist(pi(u),pi(v)) == d-1
    if d < e and not (D%2==0 and d==e-1):
        for u,v in matching(L[2],R[2],dist,d):
            assert qdist(pi(u),pi(v)) == d
    # Lift the negative matching from other fibers at the boundary.
    far = [z for z in fiber(y) if z != y]
    if D%2==1 and d==e:
        union_l, union_r = set(),set()
        for z in far:
            assert dist(x,z)==d+1
            A,B = layers(N,dist,x,z)[0],layers(N,dist,z,x)[0]
            assert not (union_l & set(A))
            assert not (union_r & {pi(v) for v in B})
            union_l.update(A); union_r.update(pi(v) for v in B)
            for u,v in matching(A,B,dist,d-1):
                assert qdist(pi(u),pi(v)) == d-1
            stats['odd_terminal_blocks'] += 1
        assert union_l==set(L[2]) and union_r=={pi(v) for v in R[2]}
    if d==e-1:
        # Even D: full zero matching; odd D: full distance-(d+1) matching.
        for z in far:
            assert dist(x,z)==D-d
            A,B=layers(N,dist,x,z)[0],layers(N,dist,z,x)[0]
            assert set(A)==set(L[2]) and {pi(v) for v in B}=={pi(v) for v in R[2]}
            for u,v in matching(A,B,dist,D-d-2):
                assert qdist(pi(u),pi(v))==d+D%2
            stats['penultimate_boundary_lifts'] += 1
    # Direct, independent quotient witness matrices and exact transport.
    matching(QL[1],QR[1],qdist,d-1)
    matching(QL[2],QR[2],qdist,d)
    if d>=2:
        matching(QL[0],QR[0],qdist,d-2)
    transport(QN,qdist,X,Y,*counts)
    stats['pair_cases'] += 1


def bit_graphs():
    for k in range(3,10):
        n=2*k; full=(1<<n)-1
        fiber=lambda u: (u,u^full)
        def JN(u):
            return [u^(1<<i)^(1<<j) for i in range(n) if u>>i&1 for j in range(n) if not(u>>j&1)]
        def HN(u):
            return [u^(1<<i)^(1<<j) for i,j in combinations(range(n),2)]
        raw=lambda u,v: (u^v).bit_count()//2
        for d in range(1,k//2+1):
            # Canonical orbit representatives. S_n acts transitively on pairs.
            a=(1<<k)-1
            b=((1<<(k-d))-1)|(((1<<d)-1)<<k)
            g=d*d; p=(k-d)**2; m=2*d*(k-d)
            expected=(g,m,p) if d<k//2 else ((g+p,m,0) if k%2==0 else (g,m+p,0))
            fold_pair(JN,raw,fiber,a,b,k,expected)
            g=comb(2*d,2); p=comb(n-2*d,2); m=(2*d)*(n-2*d)
            expected=(g,m,p) if d<k//2 else ((g+p,m,0) if k%2==0 else (g,m+p,0))
            fold_pair(HN,raw,fiber,0,(1<<(2*d))-1,k,expected)
    # Source-known folded cubes as regression.
    for n in range(3,13):
        full=(1<<n)-1
        N=lambda u: [u^(1<<i) for i in range(n)]
        dist=lambda u,v:(u^v).bit_count()
        for d in range(1,n//2+1):
            fold_pair(N,dist,lambda u:(u,u^full),0,(1<<d)-1,n)


def all_distances(adj):
    out={}
    for u in adj:
        ds={u:0}; q=deque([u])
        while q:
            a=q.popleft()
            for b in adj[a]:
                if b not in ds:
                    ds[b]=ds[a]+1; q.append(b)
        assert len(ds)==len(adj)
        out[u]=ds
    return out


def explicit_cover(adj, key, D):
    ds=all_distances(adj)
    fibers={}
    for u in adj: fibers.setdefault(key(u),[]).append(u)
    fiber=lambda u:fibers[key(u)]
    dist=lambda u,v:ds[u][v]
    N=lambda u:adj[u]
    radial={}
    for x in adj:
        assert max(ds[x].values())==D
        assert set(fiber(x))=={x}|{z for z in adj if dist(x,z)==D}
        for F in fibers.values():
            vals=sorted(dist(x,z) for z in F)
            d=vals[0]
            assert vals==([d]+[D-d]*(len(F)-1) if 2*d<D else [d]*len(F))
            stats['fiber_metric_checks']+=1
        for y in adj:
            d=dist(x,y)
            cnt=tuple(sum(dist(x,z)==d+i for z in N(y)) for i in (-1,0,1))
            assert cnt==radial.setdefault(d,cnt)
            stats['base_distance_regularity_checks']+=1
    x=min(adj)
    for d in range(1,D//2+1):
        y=next(y for y in adj if dist(x,y)==d)
        fold_pair(N,dist,fiber,x,y,D)


def large_fibers():
    # Incidence graph of affine points and nonvertical lines: antipodal q-cover of K(q,q), D=4.
    for q in (2,3,5,7):
        V=list(product(range(2),range(q),range(q)))
        adj={v:[] for v in V}
        for a,b,s in product(range(q),repeat=3):
            x=(0,a,b); y=(1,s,(b-s*a)%q)
            adj[x].append(y); adj[y].append(x)
        explicit_cover(adj,lambda u:u[:2],4)
    # Symplectic voltage q-cover of K(q^2), D=3 (arbitrary multiplicity, odd terminal).
    for q in (2,3,5):
        V=list(product(range(q),repeat=3)); adj={u:[] for u in V}
        for x,y,t in V:
            for a,b in product(range(q),repeat=2):
                if (a,b)!=(x,y):
                    adj[x,y,t].append((a,b,(t+x*b-y*a)%q))
        explicit_cover(adj,lambda u:u[:2],3)


if __name__=='__main__':
    bit_graphs(); large_fibers()
    print(dict(sorted(stats.items())))
    print('PASS: all literal integer diagnostics')
