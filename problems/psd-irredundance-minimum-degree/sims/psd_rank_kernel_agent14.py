#!/usr/bin/env python3
"""Diagnostics for the rank/flat representative lemma and inactive core reduction.
Run alongside psd_internal_agent14.py, with NetworkX installed.
No empirical claim is used as a premise of the analytic proofs.
"""
from collections import Counter
from itertools import combinations_with_replacement
import random
import networkx as nx
from psd_internal_agent14 import bits, components, closures, exchange, rankN


def flat_sample(universe, closure, k):
    """Explicit recursion; the state is k partial flats, not target flats."""
    loops = closure(0)
    sample = 0
    seen = set()
    def visit(fs):
        nonlocal sample
        fs = tuple(sorted(fs))
        if fs in seen:
            return
        seen.add(fs)
        covered = 0
        for f in fs:
            covered |= f
        remain = universe & ~covered
        if not remain:
            return
        p = remain & -remain
        sample |= p
        for i in range(len(fs)):
            f = list(fs)
            f[i] = closure(f[i] | p)
            visit(f)
    visit((loops,) * k)
    return sample, len(seen)


def projective_test(q):
    # Explicit rank-three projective geometry: all points and all hyperplanes.
    points = [(1,a,b) for a in range(q) for b in range(q)]
    points += [(0,1,a) for a in range(q)] + [(0,0,1)]
    n=len(points); allv=(1<<n)-1
    lines=[sum(1<<j for j,y in enumerate(points)
               if sum(a*b for a,b in zip(x,y))%q==0) for x in points]
    def closure(s):
        out=allv
        for h in lines:
            if s & ~h == 0:
                out &= h
        return out
    flats=[0,allv,*lines,*[1<<i for i in range(n)]]
    sample,states=flat_sample(allv,closure,2)
    checked=0
    for a,b in combinations_with_replacement(flats,2):
        assert bool(allv & ~(a|b)) == bool(sample & ~(a|b))
        checked+=1
    print('PG(2,%d)'%q,'points',n,'sample',sample.bit_count(),
          'states',states,'flat-pair tests',checked)
    return checked


def greedy_extension(seed, candidates, rank, target):
    """Return selected candidate bits raising rank of seed to target."""
    s=seed; r=rank[s]; new=0
    for v in bits(candidates & ~seed):
        if r==target:
            break
        b=1<<v
        if rank[s|b]>r:
            new|=b; s|=b; r+=1
    assert r==target,(seed,candidates,target,r)
    return new


def is_cyclic(s, rank):
    return all(rank[s ^ (1<<v)]==rank[s] for v in bits(s))


def witness(a,x,i,rank,adj,edges):
    if x & ~a or not is_cyclic(a,rank):
        return False
    if rank[a]-rank[a^x]<x.bit_count()-i.bit_count():
        return False
    h=adj.copy()
    for e in bits(i):
        u,v=edges[e]; h[u]^=1<<v; h[v]^=1<<u
    cs=list(components(a,h))
    return all(any(c & ((1<<edges[e][0])|(1<<edges[e][1])) ==
                   ((1<<edges[e][0])|(1<<edges[e][1])) for c in cs)
               for e in bits(i))


def core_data(w,rank,twin):
    classes=[]; remaining=w
    while remaining:
        v=(remaining&-remaining).bit_length()-1
        cls=remaining&twin[v]; classes.append(cls); remaining ^= cls
    reps=sum(c&-c for c in classes)
    cyclic_reps=sum(1<<v for v in bits(reps) if rank[reps^(1<<v)]==rank[reps])
    core=0; others=[]; doubles=[]
    for cls in classes:
        if cls & cyclic_reps:
            core |= cls
        else:
            others.append((cls&-cls).bit_length()-1)
            doubles.append(cls.bit_count()>=2)
    return core,others,doubles


def reconstruct(a,x,i,rank,adj,edges,cl,twin):
    """Check the general replacement proof with fixed genuine cyclic core.

    Use all candidate vertices as the pool (not a speed benchmark). Force a
    different valid choice wherever possible, preserving the explicit rank and
    positive adjacency constraints from the proof. Q is the expanded fixed
    cyclic domain; extra complement-basis positions may be lost in final core.
    """
    n=len(adj); allv=(1<<n)-1; d=rank[allv]; w=a^x
    core,b0,doubles=core_data(w,rank,twin)
    h=rank[core]
    flat=sum(1<<v for v in range(n) if rank[core|1<<v]==h)
    Q=flat&~x
    assert rank[Q]==h and is_cyclic(Q,rank)
    b0mask=sum(1<<v for v in b0)
    assert rank[Q|b0mask]==h+len(b0)
    q=rank[a]-rank[w]
    p=greedy_extension(Q|b0mask,x,rank,h+len(b0)+q)
    E=greedy_extension(Q|b0mask|p,allv&~x,rank,d)
    B=b0+list(bits(E)); nb=len(b0)
    doubles += [False]*E.bit_count()
    fullpos=set(range(len(B)))
    tests=[(fullpos,p)]
    for v in bits(x):
        px=greedy_extension(Q|b0mask,x^(1<<v),rank,h+nb+q)
        tests.append((fullpos,px))
    for j in range(nb):
        if not doubles[j]:
            pb=greedy_extension(Q|(b0mask^(1<<B[j])),x,rank,h+nb+q)
            tests.append((fullpos-{j},pb))
    pairs=[(j,k) for j in range(nb) for k in range(j+1,nb) if adj[B[j]]&(1<<B[k])]
    xedges=[adj[v]&x for v in b0]
    comps=list(components(Q,adj))
    attaches=[[c for c in comps if adj[v]&c] for v in b0]
    changed=0
    for j in range(len(B)):
        old=B[j]
        for candidate in sorted(range(n),key=lambda v:v==old):
            bit=1<<candidate
            if bit&(x|Q) or any(candidate==B[k] for k in fullpos-{j}):
                continue
            if doubles[j] and (twin[candidate]&~x).bit_count()<2:
                continue
            B[j]=candidate
            if any(rank[Q|xs|sum(1<<B[k] for k in pos)]!=d for pos,xs in tests):
                continue
            if j<nb and (xedges[j]&~adj[candidate] or any(not adj[candidate]&c for c in attaches[j])):
                continue
            if any(not adj[B[u]]&(1<<B[v]) for u,v in pairs):
                continue
            changed+=candidate!=old
            break
        else:
            raise AssertionError('no valid replacement')
    bmask=sum(1<<v for v in B)
    assert rank[Q|bmask]==h+len(B)
    A=x|Q|bmask
    for j in range(nb):
        if doubles[j]:
            spare=twin[B[j]]&~A
            assert spare
            A|=spare&-spare
    C=allv^cl[allv^A]
    assert x&~C==0 and Q&~C==0 and all(C&(1<<B[j]) for j in range(nb))
    assert witness(C,x,i,rank,adj,edges)
    core2,_,_=core_data(C^x,rank,twin)
    assert rank[core2]<=h
    return h,changed, C!=a


def check(g,stats,limit=None):
    n=len(g); allv=(1<<n)-1
    adj=[sum(1<<j for j in g[i]) for i in range(n)]
    cl=closures(adj)
    if not exchange(cl,n):
        return False
    rank=rankN(cl,n)
    twin=[sum(1<<u for u in range(n) if adj[u]|1<<u==adj[v]|1<<v) for v in range(n)]
    cyc=[a for a in range(1<<n) if cl[allv^a]==allv^a]
    edges=list(g.edges); ends=[(1<<u)|(1<<v) for u,v in edges]
    bad=[]; frontier=[(0,0,-1)]; size=0
    stats['bases']+=1
    while frontier and (limit is None or size<limit):
        size+=1; new=[]
        for i,x,last in frontier:
            for e in range(last+1,len(edges)):
                ii=i|1<<e; xx=x|ends[e]
                if any(ii&b==b for b in bad):
                    continue
                wit=[a for a in cyc if witness(a,xx,ii,rank,adj,edges)]
                if not wit:
                    new.append((ii,xx,e)); continue
                bad.append(ii)
                a=min(wit,key=lambda a:(rank[core_data(a^xx,rank,twin)[0]],a.bit_count(),a))
                h,changed,changedC=reconstruct(a,xx,ii,rank,adj,edges,cl,twin)
                internal=all(twin[u]&(1<<v) for e in bits(ii) for u,v in [edges[e]])
                stats['minimal']+=1
                stats['genuine-core-rank-'+str(h)]+=1
                stats['replacement-positions-changed']+=changed
                stats['changed-residuals']+=changedC
                if not internal:
                    stats['cross-minimal']+=1
                    if h:
                        stats['cross-requires-genuine-core']+=1
                elif h:
                    stats['internal-requires-genuine-core']+=1
        frontier=new
    return True


def main():
    projective_test(7); projective_test(11)
    base=[]; stats=Counter()
    for g in nx.graph_atlas_g():
        if len(g)>=3 and nx.is_biconnected(g) and check(g,stats):
            base.append(g)
    print('biconnected atlas',dict(stats))
    rng=random.Random(921371); stats=Counter();seen=set()
    for _ in range(30):
        g=rng.choice(base).copy()
        for _ in range(rng.randint(1,3)):
            u=rng.randrange(len(g));v=len(g)
            g.add_edges_from((v,w) for w in [u,*g[u]])
        code=tuple(sum(1<<j for j in g[i]) for i in range(len(g)))
        if code in seen:
            continue
        seen.add(code); check(g,stats,limit=3)
    print('random true-twin expansions (frontier through 3)',dict(stats))
    rng=random.Random(30131); stats=Counter();seen=set()
    for _ in range(50):
        g=rng.choice(base).copy()
        for _ in range(rng.randint(1,3)):
            u,v=rng.choice(list(g.edges));w=len(g)
            g.remove_edge(u,v);g.add_edges_from([(u,w),(w,v)])
        code=tuple(sum(1<<j for j in g[i]) for i in range(len(g)))
        if code in seen:
            continue
        seen.add(code); check(g,stats,limit=3)
    print('random subdivisions (frontier through 3)',dict(stats))
    print('PASS')

if __name__=='__main__':
    main()
