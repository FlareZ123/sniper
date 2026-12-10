#!/usr/bin/env python3
"""Finite illustrations for A31's exact reductions (not exhaustive proofs)."""
from itertools import combinations, product
from math import isqrt
import random


def rank(xs):
    p = {}
    for x in xs:
        while x:
            j = x.bit_length() - 1
            if j in p:
                x ^= p[j]
            else:
                p[j] = x
                break
    return len(p)


def rows_of(cols):
    out = [0] * max(cols, default=0).bit_length()
    for j,c in enumerate(cols):
        while c:
            b = c & -c; out[b.bit_length()-1] |= 1 << j; c ^= b
    return out


def independent_rows(rows):
    p = {}
    basis = []
    for original in rows:
        x = original
        while x:
            j = x.bit_length() - 1
            if j in p:
                x ^= p[j]
            else:
                p[j] = x
                basis.append(original)
                break
    return basis


def lambda_exact(cols):
    rows = independent_rows(rows_of(cols))
    code = [0]
    for r in rows:
        code += [r ^ x for x in code]
    p = {}
    for original in sorted(code, key=int.bit_count):
        x = original
        while x:
            j = x.bit_length() - 1
            if j in p:
                x ^= p[j]
            else:
                p[j] = x
                if len(p) == len(rows):
                    return original.bit_count()
                break
    assert not rows
    return 0


def wheel_lift(cols):
    assert len(cols) >= 2 and len(set(cols)) == len(cols) and all(cols)
    r = max(cols).bit_length()
    us = [1 << (r + 2*i) for i in range(len(cols))]
    vs = [u << 1 for u in us]
    out = []
    for i, (c, u, v) in enumerate(zip(cols, us, vs)):
        out.extend([u, v, u ^ v, c, c ^ u, c ^ v, v ^ us[(i+1) % len(cols)]])
    assert len(out) == 7*len(cols) and len(set(out)) == len(out) and all(out)
    return out


def three_connected(cols, exhaustive=True, seed=31):
    n = len(cols)
    total = rank(cols)
    rng = random.Random(seed)
    masks = range(1, 1 << (n-1)) if exhaustive else [rng.randrange(1, (1 << n)-1) for _ in range(5000)]
    count = 0
    for mask in masks:
        X = [c for i,c in enumerate(cols) if (mask >> i) & 1]
        Y = [c for i,c in enumerate(cols) if not ((mask >> i) & 1)]
        if not X or not Y:
            continue
        assert rank(X)+rank(Y)-total >= min(2, len(X), len(Y))
        count += 1
    return count


def dirac_cycle(n, forbidden):
    G = set(tuple(sorted(e)) for e in forbidden)
    adj = [{j for j in range(n) if i != j and tuple(sorted((i,j))) not in G} for i in range(n)]
    assert min(map(len,adj))*2 >= n
    P = [0]
    while True:
        used = set(P)
        opts = adj[P[-1]] - used
        if opts:
            P.append(min(opts)); continue
        opts = adj[P[0]] - used
        if opts:
            P.insert(0,min(opts)); continue
        k = len(P)
        i = next(i for i in range(k-1) if P[i+1] in adj[P[0]] and P[i] in adj[P[-1]])
        cyc = P[:i+1] + P[:i:-1]
        assert len(cyc) == k and all(cyc[(j+1)%k] in adj[cyc[j]] for j in range(k))
        if k == n:
            return [tuple(sorted((cyc[j],cyc[(j+1)%k]))) for j in range(k)]
        j = next(j for j in range(k) if adj[cyc[j]] - used)
        # Start immediately after cyc[j] and end at cyc[j], then extend.
        P = cyc[j+1:] + cyc[:j+1] + [min(adj[cyc[j]]-used)]


def cycle_matrix(n, G):
    H = dirac_cycle(n,G)
    assert len(set(H)) == n and not (set(H)&set(G))
    marker = 1 << n
    cols = [marker]
    for u,v in H:
        c = (1 << u) ^ (1 << v)
        cols.extend((c,c^marker))
    cols.extend((1 << u) ^ (1 << v) ^ marker for u,v in G)
    assert len(set(cols))==len(cols) and max(c.bit_count() for c in cols)<=3
    assert max(r.bit_count() for r in rows_of(cols)[:-1])<=7
    return cols


def cut_opt(n,G):
    return max(sum(((x>>u)^(x>>v))&1 for u,v in G) for x in range(1<<n))


def random_cubic(n, rng):
    while True:
        stubs = [v for v in range(n) for _ in range(3)]
        rng.shuffle(stubs)
        E = [tuple(sorted((stubs[j],stubs[j+1]))) for j in range(0,3*n,2)]
        if all(u!=v for u,v in E) and len(set(E))==len(E):
            return E


def torus_edges(d):
    s = isqrt(d-1)+1 if d else 0
    E = []
    for x,y in product(range(s),repeat=2):
        u=x*s+y
        for X,Y in [(x+2*y,y),(x+2*y+1,y),(x,y+2*x),(x,y+2*x+1)]:
            v=(X%s)*s+Y%s
            if u!=v:
                E.append((u,v))
    return s*s,E


def make_system(equations,n):
    # Equations are (tuple of DISTINCT variable indices, right-hand bit).
    count = [sum(i in S for S,b in equations) for i in range(n)]
    blocks=[]; boundary=[]; occurrences=[[] for _ in range(n)]; nv=0
    for d in count:
        size,E=torus_edges(d)
        blocks.append(list(range(nv,nv+size)))
        boundary.extend((nv+u,nv+v) for u,v in E for _ in range(3))
        nv+=size
    ncopy=nv
    used=[0]*n
    chains=[]; reduced=[]
    for S,b in equations:
        if not S:
            if b:
                z=nv; nv+=1
                chains.extend([((z,),0),((z,),1)])
                reduced.append(((),1))
            continue
        inds=[]
        for i in S:
            inds.append(blocks[i][used[i]]); used[i]+=1
        reduced.append((tuple(inds),b))
        prev=None
        for v in inds:
            z=nv; nv+=1
            chains.append(((v,z) if prev is None else (prev,v,z),0))
            prev=z
        chains.append(((prev,),b))
    equalities=[]
    for u,v in boundary:
        z=nv; nv+=1
        equalities.extend([((u,z),0),((z,v),0)])
    return ncopy,nv,chains,equalities,reduced,boundary,blocks


def fail(eqs,x):
    return sum((sum((x>>i)&1 for i in S)&1)!=b for S,b in eqs)


def make_matrix(equations,n):
    ncopy,nv,chains,eqs,reduced,boundary,blocks=make_system(equations,n)
    marker=1<<(nv+24)
    cols=[marker]
    cols.extend(sum(1<<i for i in S) ^ (marker if b else 0) for S,b in chains+eqs)
    for i in range(nv,nv+24):
        cols.extend((1<<i,(1<<i)^marker))
    assert all(cols) and len(set(cols))==len(cols)
    assert max(c.bit_count() for c in cols)<=4
    assert max(r.bit_count() for r in rows_of(cols)[:-1])<=25
    return cols,marker,(ncopy,nv,chains,eqs,reduced,boundary,blocks)


def main():
    # Exact gadget and equality identities, and exhaustive small lift spaces.
    checked=0; partitions=0
    for cols in [[1,2],[1,2,3],[1,2,4],[1,2,3,4],[1,2,3,4,5]]:
        ext=wheel_lift(cols)
        old=lambda_exact(cols); new=lambda_exact(ext)
        assert 3*old<=new<=max(3*old,4)
        if old>=2: assert new==3*old
        partitions+=three_connected(ext,exhaustive=len(cols)==2)
        checked+=1
    print('PASS wheel: full code-space',checked,'bases; partitions',partitions,'(all for N=2; sampled otherwise)')
    rng=random.Random(31020261210)
    cycle_count=0
    for n in (8,10,12,14):
        for _ in range(20):
            G=random_cubic(n,rng); cols=cycle_matrix(n,G)
            assert lambda_exact(cols)==n+1+len(G)-cut_opt(n,G)
            cycle_count+=1
    G=[(i,j) for a in (0,4) for i,j in combinations(range(a,a+4),2)]
    assert lambda_exact(cycle_matrix(8,G))==8+1+len(G)-cut_opt(8,G)
    print('PASS cycle: full code-space',cycle_count+1,'cubic instances including disjoint K4s')
    # All boundary cuts on small tori, plus parity chain exact enumeration.
    cut_count=0
    for s in (1,2,3,4):
        N,E=torus_edges(s*s)
        for mask in range(1<<N):
            q=mask.bit_count()
            if q>N//2: continue
            b=sum(((mask>>u)^(mask>>v))&1 for u,v in E)
            assert 8*b>=3*q and 3*b>=q
            cut_count+=1
    print('PASS torus:',cut_count,'cuts (s=1..4; finite illustration of spectral bound)')
    chain_count=0
    for ell in range(1,7):
        for x in range(1<<ell):
            for rhs in (0,1):
                cost=[]
                for z in range(1<<ell):
                    prev=0; w=0
                    for j in range(ell):
                        p=(z>>j)&1; w+=p!= (prev^((x>>j)&1)); prev=p
                    w+=prev!=rhs; cost.append(w)
                assert min(cost)==((x.bit_count()&1)!=rhs)
                chain_count+=1
    print('PASS parity chains:',chain_count,'fixed occurrence assignments')
    ncp_count=0; projected=0; rows_count=0
    for _ in range(200):
        n=rng.randrange(1,4); m=rng.randrange(0,5)
        E=[(tuple(i for i in range(n) if rng.randrange(2)),rng.randrange(2)) for _ in range(m)]
        cols,marker,S=make_matrix(E,n)
        ncopy,nv,chains,eqs,reduced,boundary,blocks=S
        assert ncopy<=12
        old=min(fail(E,x) for x in range(1<<n))
        def objective(x):
            return fail(reduced,x)+sum(((x>>u)^(x>>v))&1 for u,v in boundary)
        assert min(objective(x) for x in range(1<<ncopy))==old
        # Round arbitrary occurrence assignments; exact reduced objective dominates.
        for x in range(1<<ncopy):
            y=sum((sum((x>>v)&1 for v in B)*2>len(B))<<i for i,B in enumerate(blocks))
            assert fail(E,y)<=objective(x)
            projected+=1
        ext=wheel_lift(cols)
        assert max(c.bit_count() for c in ext)<=5
        assert max(r.bit_count() for r in rows_of(ext)[:marker.bit_length()-1])<=75
        for _ in range(5):
            x=rng.getrandbits(marker.bit_length()-1)|marker
            w=sum((x&c).bit_count()&1 for c in cols)
            assert w==25+fail(chains+eqs,x)
            assert sum((x&c).bit_count()&1 for c in ext)==3*w
            rows_count+=1
        ncp_count+=1
    print('PASS NCP:',ncp_count,'systems,',projected,'literal occurrence assignments rounded,',rows_count,'matrix marked-weight checks')

if __name__=='__main__':
    main()
