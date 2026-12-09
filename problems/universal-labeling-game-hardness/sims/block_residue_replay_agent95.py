"""Deterministic replay of A95's linear block-graph strategy.
Diagnostic only; the theorem is analytic.
Run: python3 block_residue_replay_agent95.py
"""
from random import Random
from itertools import combinations
from collections import Counter

def replay(sizes, parents, k, rng, mode):
    n = 1
    blocks, children, par = [], [[]], [None]
    for size, x in zip(sizes, parents):
        assert 0 <= x < n and size >= 2
        B = [x] + list(range(n, n+size-1)); j = len(blocks)
        blocks.append(B); children[x].append(j)
        children.extend([] for _ in B[1:]); par.extend([j]*(size-1))
        n += size-1
    r = max(sizes); L = 2*r; q = k//L
    a = max(len(C)+(p is not None) for C,p in zip(children,par))
    assert k >= max(a,3*L)
    sums = [0]*n; done = [set() for _ in range(n)]
    fixed = {}; moves = 0
    stats = Counter()
    M = tuple(range(L,k+1,L))
    high = tuple(range(k-L+1,k+1))
    def move(u,v,t,center):
        nonlocal moves
        assert 1 <= t <= k and v not in done[u] and u != v
        for w,z in ((u,v),(v,u)):
            new = sums[w]+t
            assert new != sums[z], ('new edge',u,v,t,sums[u],sums[v])
            assert all(new != sums[p] for p in done[w]), ('old edge',w,new)
        if mode == 'random': w = rng.choice((u,v))
        elif mode == 'small': w = min((u,v),key=lambda x:(sums[x],rng.random()))
        elif mode == 'large': w = max((u,v),key=lambda x:(sums[x],rng.random()))
        elif mode == 'in': w = center if center in (u,v) else rng.choice((u,v))
        elif mode == 'out': w = (v if u==center else u) if center in (u,v) else rng.choice((u,v))
        elif mode == 'late':
            if center in (u,v):
                w = center if rng.randrange(7)==0 else (v if u==center else u)
            else: w = rng.choice((u,v))
        else: raise ValueError(mode)
        sums[w] += t; done[u].add(v); done[v].add(u); moves += 1
        return w
    for x,C in enumerate(children):
        A = sums[x]; c = A % L
        P = set(sums[v] for v in blocks[par[x]] if v!=x) if par[x] is not None else set()
        assert A not in P
        assert sum(p%L==c for p in P) <= (1 if c==0 else 2)
        if A==0:
            assert sum(p<=k for p in P)<=1 and sum(p%L==0 for p in P)<=1
        positive=[]; zero=[]
        for j in C:
            B=blocks[j][1:]
            for u,v in combinations(B,2):
                def good(w,t):
                    R=(sums[w]+t)%L
                    return R not in {0,c} and all(R!=sums[z]%L for z in B if z!=w and sums[z]>0)
                t=next(t for t in high if good(u,t) and good(v,t))
                move(u,v,t,x)
            pos=[v for v in B if sums[v]]; zs=[v for v in B if not sums[v]]
            assert len(zs)<=1 and len({sums[v]%L for v in pos})==len(pos)
            assert all(sums[v]%L not in (0,c) and 2*sums[v]>k for v in pos)
            if zs: assert sum(sums[v]<=k for v in pos)<=1
            fixed[j]={v:sums[v]%L for v in pos}
            positive.extend(pos); zero.extend(zs)
        had_inward=False
        for y in positive:
            S=sums[x]; t=max(t for t in M if S+t not in P)
            assert S%L==c
            w=move(x,y,t,x)
            if w==x: had_inward=True; stats['positive_inward']+=1
            else: assert sums[y]>k; stats['positive_outward']+=1
        low=any(sums[y]<=k for y in positive)
        if low: assert had_inward
        inc=iter(t for t in range(1,k+1) if t not in P)
        for y in zero:
            S=sums[x]
            if S==0:
                t=next(inc); stats['zero_initial']+=1
            elif S%L!=c:
                assert A==0 and c==0 and not had_inward and S<=k
                t=max(t for t in range(1,k+1) if t!=S and (S+t)%L==0 and S+t not in P)
                stats['zero_transient']+=1
            else:
                t=max(t for t in M if t!=S and S+t not in P)
                if low: assert S+t>k, ('boundary jump',k,L,S,t,P)
                stats['zero_multiple']+=1
            move(x,y,t,x)
        for j in C:
            B=blocks[j]
            assert len({sums[v] for v in B})==len(B)
            for y in B[1:]:
                if sums[y]==0:
                    assert sum(sums[v]<=k for v in B if v!=y)<=1
            assert all(sums[v]%L==res for v,res in fixed[j].items())
        if A: assert sums[x]%L==c
        if par[x] is not None:
            assert all(sums[v]%L==res for v,res in fixed[par[x]].items())
    assert all(len(done[v])==sum(len(B)-1 for B in blocks if v in B) for v in range(n))
    assert all(sums[u]!=sums[v] for B in blocks for u,v in combinations(B,2))
    return moves,stats

def fixture(r,a,rng):
    sizes=[r]+[rng.randint(2,r) for _ in range(a-1)]; parents=[0]*a
    n=1+sum(s-1 for s in sizes)
    for _ in range(rng.randrange(1,21)):
        x=rng.randrange(1,n); s=rng.randint(2,r)
        parents.append(x); sizes.append(s); n+=s-1
    return sizes,parents

def random_tree(r,b,rng):
    sizes=[]; parents=[]; n=1
    for _ in range(b):
        x=rng.randrange(n); s=rng.randint(2,r)
        sizes.append(s); parents.append(x); n+=s-1
    return sizes,parents

def main():
    rng=Random(9504136); moves=0; stats=Counter(); runs=0
    modes=('random','small','large','in','out','late')
    for i in range(420):
        r=rng.randint(2,12)
        a=rng.randint(1,10*r)
        sizes,parents=fixture(r,a,rng) if i%2 else random_tree(r,rng.randint(3,60),rng)
        counts=Counter(parents); degree=max(v+(u!=0) for u,v in counts.items())
        k=max(6*max(sizes),degree)+rng.randrange(0,8)
        for mode in modes:
            m,s=replay(sizes,parents,k,rng,mode); moves+=m;stats.update(s);runs+=1
    print('PASS',runs,'full games;',moves,'moves each checked in both orientations;',dict(stats))

if __name__=='__main__': main()
