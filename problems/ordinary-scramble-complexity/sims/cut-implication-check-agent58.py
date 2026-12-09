#!/usr/bin/env python3
"""Independent exact finite diagnostics for the two-hop implication theorem.

Uses all eligible connected vertex sets, including arbitrary nonmonotone
exterior-trace predicates, and direct compatibility of eggs vs the new
reference-cut certificate. Standard library only. Not an FPT implementation.
"""
from itertools import combinations
from functools import lru_cache
import random


def bits(x):
    while x:
        b = x & -x
        yield b.bit_length() - 1
        x ^= b


def components(mask, adj):
    while mask:
        c = todo = mask & -mask
        while todo:
            u = todo & -todo
            todo ^= u
            add = adj[u.bit_length() - 1] & mask & ~c
            c |= add
            todo |= add
        yield c
        mask ^= c


def quasi_kernel(vertices, out):
    if not vertices:
        return 0
    v = vertices & -vertices
    i = v.bit_length() - 1
    q = quasi_kernel(vertices & ~(v | out[i]), out)
    if any(out[j] & v for j in bits(q)):
        return q
    return q | v


def two_hop(q, out, domain):
    seen = q
    for _ in range(2):
        more = seen
        for i in bits(seen):
            more |= out[i] & domain
        seen = more
    return seen


def digraph_checks():
    total = 0
    for n in range(1, 5):
        arcs = [(i, j) for i in range(n) for j in range(n) if i != j]
        for mask in range(1 << len(arcs)):
            out = [0]*n
            for i in bits(mask):
                u, v = arcs[i]
                out[u] |= 1 << v
            domain = (1 << n) - 1
            q = quasi_kernel(domain, out)
            assert all(not (out[i] & q) for i in bits(q))
            assert two_hop(q, out, domain) == domain
            total += 1
    return total


def instance(n, edges, h, r, root, exterior=0, allowed=None):
    V = (1 << n)-1
    adj = [0]*n
    for u,v,w in edges:
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    assert list(components(V, adj)) == [V]
    cheap = [s for s in range(V+1) if sum(w for u,v,w in edges
             if ((s>>u)^(s>>v))&1) < r]
    nc = len(cheap)
    cutidx = {s:i for i,s in enumerate(cheap)}
    comp = [cutidx[V^s] for s in cheap]
    allcuts = (1<<nc)-1
    eggs = [e for e in range(1,V+1) if e & root and
            (allowed is None or (e & exterior) in allowed) and
            list(components(e,adj)) == [e]]
    ne = len(eggs)
    alleggs = (1<<ne)-1
    hs = [sum(1<<j for j in x) for x in combinations(range(n),h-1)]
    avoid = [sum(1<<i for i,e in enumerate(eggs) if not e & H) for H in hs]
    meet = [sum(1<<i for i,e in enumerate(eggs) if e&s) for s in cheap]
    inside = [sum(1<<i for i,e in enumerate(eggs) if e&s==e) for s in cheap]
    # Direct oracle: assign a compatible eligible egg to each deletion.
    conflict = [0]*ne
    for i in range(nc):
        for j in bits(inside[i]):
            conflict[j] |= inside[comp[i]]
    @lru_cache(None)
    def solve(pool, pending):
        if not pending:
            return ()
        # If some egg already selected then every deletion it avoids was removed.
        opts = min((avoid[i]&pool for i in bits(pending)), key=int.bit_count)
        for j in bits(opts):
            next_pending = pending
            for d in bits(pending):
                if avoid[d]&(1<<j):
                    next_pending &= ~(1<<d)
            sol = solve(pool & ~conflict[j], next_pending)
            if sol is not None:
                return (j,)+sol
        return None
    direct = solve(alleggs,(1<<len(hs))-1)
    # Compute relation (1) directly, using all eligible eggs (not just components).
    out = [0]*nc
    for i in range(nc):
        for j in range(nc):
            if i==j:
                continue
            pool = meet[i]&meet[comp[j]]
            if any(not (pool&a) for a in avoid):
                out[i] |= 1<<j
            if cheap[i]&cheap[j] == cheap[i]:
                assert out[i]&(1<<j), 'inclusion implication'
    for i in range(nc):
        for j in range(nc):
            if i!=j:
                assert bool(out[i]&(1<<j)) == bool(out[comp[j]]&(1<<comp[i]))
    # Enumerate exactly independent jointly-positive-admissible reference lists.
    # The joint property is hereditary, allowing prefix pruning.
    nonadj = [allcuts & ~(out[i]|(1<<i)) for i in range(nc)]
    for i in range(nc):
        for j in bits(out[i]):
            nonadj[j] &= ~(1<<i)
    beta = 0
    cert = False
    families = 0
    def enumerate_refs(q, avail, pool):
        nonlocal beta, cert, families
        if not all(pool&a for a in avoid):
            return
        if any(not (pool&inside[i]) for i in bits(q)):
            return
        families += 1
        beta=max(beta,q.bit_count())
        pos=two_hop(q,out,allcuts)
        if all(bool(pos&(1<<i)) != bool(pos&(1<<comp[i])) for i in range(nc)):
            cand=alleggs
            for i in bits(pos):
                cand &= meet[i]
            if all(cand&a for a in avoid):
                cert=True
        while avail:
            i=(avail&-avail).bit_length()-1
            avail &= ~(1<<i)
            enumerate_refs(q|(1<<i),avail&nonadj[i],pool&meet[i])
    enumerate_refs(0,allcuts,alleggs)
    assert cert == (direct is not None), (n,edges,h,r,root,exterior,allowed,beta)
    if direct is not None:
        chosen=sum(1<<i for i in set(direct))
        pos=sum(1<<i for i in range(nc) if inside[i]&chosen)
        assert all(bool(pos&(1<<i)) != bool(pos&(1<<comp[i])) for i in range(nc))
        assert all(not (out[i]&~pos) for i in bits(pos))
        q=quasi_kernel(pos,out)
        assert q.bit_count()<=beta
        assert all(not (out[i]&q) for i in bits(q))
        assert two_hop(q,out,allcuts)==pos
    return nc,ne,beta,families,direct is not None


def random_checks():
    rng=random.Random(5820261204)
    result={'cases':0,'cheap_shores':0,'eligible_eggs':0,'independent_admissible_lists':0,
            'largest_beta':0,'yes':0,'no':0,'zero_edge_cases':0,'nonmonotone_trace_cases':0}
    for i in range(360):
        n=rng.randrange(3,8)
        e={}
        # Connected spanning tree first, then random extra adjacencies.
        for v in range(1,n):
            e[(rng.randrange(v),v)]=rng.randrange(1,4)
        for u,v in combinations(range(n),2):
            if rng.random()<0.22:
                e[u,v]=rng.randrange(1,4)
        q=0
        if i%7==0 and n>=4:
            pair=rng.choice(list(e))
            e[pair]=0
            q=1
        h=rng.randrange(2,min(n,4)+1)
        r=rng.randrange(1,h-q+1)
        root=(1<<n)-1 if i%3==0 else rng.randrange(1,1<<n)
        exterior=0
        allowed=None
        if i%5==0:
            exterior=sum(1<<v for v in rng.sample(range(n),min(3,n)))
            allowed={m for m in range(1<<n) if m&exterior==m and rng.random()<0.6}
        data=instance(n,[(u,v,w) for (u,v),w in sorted(e.items())],h,r,root,exterior,allowed)
        nc,ne,beta,families,yes=data
        result['cases']+=1
        result['cheap_shores']+=nc
        result['eligible_eggs']+=ne
        result['independent_admissible_lists']+=families
        result['largest_beta']=max(result['largest_beta'],beta)
        result['yes' if yes else 'no']+=1
        result['zero_edge_cases']+=bool(q)
        result['nonmonotone_trace_cases']+=allowed is not None
    return result


def ring_checks():
    # Check the unbounded-beta example's joint positivity for every <=2 deletion.
    count=0
    for m in range(2,31):
        n=2*m+1
        N=2*n
        V=(1<<N)-1
        adj=[0]*N
        for i in range(n):
            u,v=2*i,2*i+1
            adj[u]|=1<<v;adj[v]|=1<<u
            w=(2*(i+1))%N
            adj[v]|=1<<w;adj[w]|=1<<v
        Q=[sum(3<<(2*((i+j)%n)) for j in range(m+1)) for i in range(0,2*m-1,2)]
        for s,t in combinations(Q,2):
            assert (s&~t).bit_count()>=4 and (t&~s).bit_count()>=4 and s&t
        for j in range(3):
            for H in combinations(range(N),j):
                mask=sum(1<<v for v in H)
                assert any(all(c&s for s in Q) for c in components(V^mask,adj))
                count+=1
    return count


def planted_cases():
    out=[]
    for m in (2,3):
        n=2*m+1
        edges=[(2*i,2*i+1,3) for i in range(n)]
        edges += [(2*i+1,2*((i+1)%n),1) for i in range(n)]
        result=instance(2*n,edges,3,3,(1<<(2*n))-1)
        assert result[-1] and result[2]>=m
        out.append(('ring',n,result))
    for L in range(2,7):
        # Two heavy triangles with two disjoint attachment paths.
        n=6+2*(L-1); V=(1<<n)-1
        edges=[(u,v,5) for cluster in ((0,1,2),(3,4,5)) for u,v in combinations(cluster,2)]
        paths=[(0,*range(6,6+L-1),3),(1,*range(6+L-1,n),4)]
        edges += [(u,v,1) for path in paths for u,v in zip(path,path[1:])]
        adj=[0]*n
        for u,v,w in edges:
            adj[u]|=1<<v;adj[v]|=1<<u
        T=(1<<6)-1; B=7
        domain=[]
        for s in range(1<<n):
            if s&T!=B: continue
            if sum(w for u,v,w in edges if ((s>>u)^(s>>v))&1)>=5: continue
            if not all(c&T for c in components(s,adj)):continue
            if not all(c&T for c in components(V^s,adj)):continue
            domain.append(s)
        assert len(domain)==L*L
        antichain=[B|sum(1<<v for v in paths[0][1:i+1])|sum(1<<v for v in paths[1][1:L-i]) for i in range(L)]
        assert all(s in domain for s in antichain)
        assert all(s&t not in (s,t) for s,t in combinations(antichain,2))
        # Verify the cheap intercell cover construction for every pair.
        for s,t in combinations(domain,2):
            for S,T0 in ((s,t),(t,s)):
                cells=(S&T0,S&~T0,V^S)
                cross=[(u,v) for u,v,w in edges if any((1<<u)&c for c in cells) and not any(((1<<u)|(1<<v))&c==((1<<u)|(1<<v)) for c in cells)]
                assert len(cross)<=4
        # A jointly positive singleton exists, with internal vertices on both paths.
        s=B|(1<<paths[0][1])|(1<<paths[1][1])
        assert s in domain
        for H in combinations(range(n),4):
            mask=sum(1<<v for v in H)
            assert any(c&T and c&s for c in components(V^mask,adj))
        out.append(('width-separation',L,len(domain),L))
    return out


if __name__=='__main__':
    print('digraphs',digraph_checks(),flush=True)
    print(random_checks(),flush=True)
    print('ring deletion cases',ring_checks(),flush=True)
    print('planted cases',planted_cases(),flush=True)
