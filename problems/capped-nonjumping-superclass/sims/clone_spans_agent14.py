#!/usr/bin/env python3
"""Finite diagnostics for the near-clone span theorem; Python stdlib only.

Checks exact active-row two-column witnesses, inclusive depth, ordered OR
compression, literal inside/outside canonical-interval pair partition, sharp
families, and integer clipped sampling arithmetic. Not a substitute for the
analytic weighted cutting bound or a proof of asymptotic complexity.
"""
from collections import defaultdict
from itertools import product
from math import isqrt
from random import Random


def diagfree(M):
    if not M:
        return True
    for i, a in enumerate(M):
        for b in M[i+1:]:
            plus = False
            for x, y in zip(a, b):
                if x > y:
                    plus = True
                elif x < y and plus:
                    return False
    return True


def compositions(p):
    for mask in range(1 << (p-1)):
        endpoints = [0]+[i for i in range(1,p) if mask>>(i-1)&1]+[p]
        yield [list(range(a,b)) for a,b in zip(endpoints,endpoints[1:])]


def canonical(l, r, q):
    """Disjoint maximal nodes of the padded binary tree for [l,r)."""
    N = 1 << (q-1).bit_length()
    l += N; r += N
    out = []
    while l < r:
        if l & 1:
            out.append(l); l += 1
        if r & 1:
            r -= 1; out.append(r)
        l //= 2; r //= 2
    return out


def nodecols(node,q):
    N = 1 << (q-1).bit_length()
    size = N >> (node.bit_length()-1)
    l = (node-(1 << (node.bit_length()-1)))*size
    return tuple(range(l,min(l+size,q)))


def pivot_witness(H, active, c):
    L = [H[i] & set(range(c+1)) for i in active]
    R = [{j for j in H[i] if j >= c} for i in active]
    assert all(L) and all(R)
    n=len(active)
    for i in range(n):
        for j in range(i+1,n):
            assert L[j] <= L[i] or R[i] <= R[j]
    k=0
    while True:
        assert all(L[k] <= L[i] for i in range(k))
        j=next((j for j in range(k+1,n) if not R[k] <= R[j]),None)
        if j is None:
            break
        k=j
    l=min(L[k]); r=max(R[k])
    assert all(l in H[active[i]] for i in range(k+1))
    assert all(r in H[active[i]] for i in range(k,n))
    return k,l,r


def test_grouping(M, groups, require_ordered=False):
    p,q=len(M),len(M[0]); m=len(groups)
    assert sorted(i for g in groups for i in g)==list(range(p))
    A=[tuple(max(M[i][c] for i in g) for c in range(q)) for g in groups]
    if require_ordered:
        assert diagfree(A)
    if not diagfree(A):
        return 0
    H=[set() for _ in range(p)]; gid={}; spans={}; D=0; witnesses=0
    for k,g in enumerate(groups):
        for i in g:
            gid[i]=k
            H[i]={c for c in range(q) if A[k][c] and not M[i][c]}
            if H[i]: spans[i]=(min(H[i]),max(H[i])+1)
        h=max(sum(c in H[i] for i in g) for c in range(q))
        D+=max(0,2*h-1)
        for c in range(q):
            active=[i for i in sorted(g) if i in spans and spans[i][0]<=c<spans[i][1]]
            if active:
                k0,l,r=pivot_witness(H,active,c)
                assert k0+1<=h and len(active)-k0<=h
                assert len(active)<=2*h-1
                witnesses+=1
    inside=defaultdict(list); outside=defaultdict(list)
    for i in range(p):
        if i in spans:
            l,r=spans[i]
            for node in canonical(l,r,q): inside[node].append(i)
            for a,b in ((0,l),(r,q)):
                for node in canonical(a,b,q): outside[node].append(i)
        else:
            for node in canonical(0,q,q): outside[node].append(i)
    all_pairs=set(); edge_pairs=set(); expected={(i,c) for i in range(p) for c in range(q) if M[i][c]}
    for is_inside, nodes in ((False,outside),(True,inside)):
        depth_rows=defaultdict(int); depth_cols=defaultdict(int)
        for node,rows in nodes.items():
            cols=nodecols(node,q)
            assert cols and len(set(rows))==len(rows)
            depth=node.bit_length()-1
            depth_rows[depth]+=len(rows); depth_cols[depth]+=len(cols)
            if is_inside:
                assert len(rows)<=min(p,D)
                assert all(spans[i][0]<=cols[0] and cols[-1]<spans[i][1] for i in rows)
            else:
                assert all(M[i][c]==A[gid[i]][c] for i in rows for c in cols)
                assert len({tuple(M[i][c] for c in cols) for i in rows})<=m
            for i in rows:
                for c in cols:
                    assert (i,c) not in all_pairs
                    all_pairs.add((i,c))
            # Exact simple row-type partition; the analytic theorem substitutes
            # an optimal/small geometric partition for this local diagnostic.
            bypattern=defaultdict(list)
            for i in rows:
                bypattern[tuple(c for c in cols if M[i][c])].append(i)
            for cs,rs in bypattern.items():
                for i in rs:
                    for c in cs:
                        assert (i,c) not in edge_pairs and M[i][c]
                        edge_pairs.add((i,c))
        assert all(v<=(2 if is_inside else 4)*p for v in depth_rows.values())
        assert all(v<=q for v in depth_cols.values())
    assert len(all_pairs)==p*q and edge_pairs==expected
    return witnesses


def sharp_family(h):
    if h==1:
        M=[(0,0),(1,1)]
        assert diagfree(M)
        return M,0
    # Left columns: L0,L1,...,L_{h-1}; right columns: R0,...,R_{h-1}.
    H=[{0,h+i} for i in range(h)] + [{j}|set(range(h,2*h)) for j in range(1,h)]
    M=[tuple(int(c not in x) for c in range(2*h)) for x in H]
    assert diagfree(M)
    assert max(sum(c in x for x in H) for c in range(2*h))==h
    assert all(min(x)<=h-1<=max(x) for x in H)
    return M,h-1


def dense_distinct(N,m):
    assert 2<=m<=N//2
    a=N-m
    M=[tuple(int(i!=c) for c in range(a))+(1,)*m for i in range(a)]
    M += [(1,)*a+tuple(int(c==m-1-i) for c in range(m)) for i in range(m)]
    groups=[[a+i]+list(range(i,a,m)) for i in range(m)]
    assert diagfree(M)
    assert len(set(M))==N and len(set(zip(*M)))==N
    assert sum(not x for row in M for x in row)==a+m*(m-1)
    for g in groups:
        assert all(sum(not M[i][c] for i in g)<=1 and any(M[i][c] for i in g) for c in range(N))
    return M,groups


def icbrt(x):
    lo,hi=0,1
    while hi**3<=x: hi*=2
    while lo+1<hi:
        mid=(lo+hi)//2
        if mid**3<=x: lo=mid
        else: hi=mid
    return lo


def ceildiv(a,b): return (a+b-1)//b


def schedule(p,q,n,g):
    assert p>=1 and q>=1 and 1<=n<=q and g>=1
    E3=p*p*q*n
    r0floor=icbrt(E3//(q*g)**3)
    s0floor=icbrt(E3//(p*g)**3)
    if r0floor>=2 and s0floor>=2:
        r,s=r0floor,s0floor
        assert 1<=r<n and s>=1
        assert (q*r*g)**3<=E3 and (p*s*g)**3<=E3
        assert n<=8*r*s*s*g**3
        cap=ceildiv(ceildiv(n,r),s*s)
        assert cap<=8*g**3+2
        return 0
    if p>=q:
        assert s0floor<2
        r=p//q
        assert q*r<=p and r>=1
        if r>=n: return 1
        assert q*n>p
        cap=ceildiv(n,r)
        assert p*(cap-1)<=2*q*n
        assert cap<=16*g**3+1
        return 2
    assert r0floor<2
    r=1; s=min(q//p,isqrt(n)+(isqrt(n)**2<n))
    assert s>=1 and p*s<=q
    cap=ceildiv(n,s*s)
    assert q*q*(cap-1)<=4*n*p*p
    assert cap<=32*g**3+1
    return 3


def main():
    matrices=groupings=witnesses=0
    for p,q in ((1,4),(2,4),(3,4),(4,3),(4,4)):
        for bits in product((0,1),repeat=p*q):
            M=[bits[i*q:(i+1)*q] for i in range(p)]
            if not diagfree(M): continue
            matrices+=1
            for groups in compositions(p):
                witnesses+=test_grouping(M,groups,True); groupings+=1
    for h in range(1,31):
        M,c=sharp_family(h)
        witnesses+=test_grouping(M,[list(range(len(M)))],True)
        groupings+=1
    for N,m in ((16,4),(32,8),(64,16),(128,32),(256,64)):
        M,groups=dense_distinct(N,m)
        witnesses+=test_grouping(M,groups); groupings+=1
    rng=Random(14); cases=[0]*4
    for p in range(1,41):
        for q in range(1,41):
            for n in range(1,q+1):
                for g in (1,2,3,5): cases[schedule(p,q,n,g)]+=1
    for _ in range(100000):
        p=rng.randrange(1,10**18); q=rng.randrange(1,10**18)
        if rng.randrange(2): p=max(1,p//10**rng.randrange(18))
        if rng.randrange(2): q=max(1,q//10**rng.randrange(18))
        n=rng.randrange(1,q+1); g=rng.randrange(1,30)
        cases[schedule(p,q,n,g)]+=1
    print(f'PASS matrices={matrices} groupings={groupings} two_column_witnesses={witnesses} schedule_cases={cases} total_schedules={sum(cases)}')

if __name__=='__main__': main()
