#!/usr/bin/env python3
"""Finite diagnostics for the mixed circular / bounded-clique theorem.

Uses exhaustive small-instance recognition and shuffles, NOT its FPT MSO DP.
"""
from itertools import combinations
from random import Random
import argparse
from outerplanar_window_agent10 import prepare, exact_generic, interval_masks
from circular_bond_agent10 import bonds, order_for_bonds, orientations, random_graph


def incompatible(a,b,full):
    return all((a&b,a&(full^b),(full^a)&b,(full^a)&(full^b)))


def split_components(bb,full):
    adj=[{j for j,t in enumerate(bb) if incompatible(s,t,full)} for s in bb]
    unseen=set(range(len(bb))); out=[]
    while unseen:
        todo={min(unseen)}; comp=set()
        while todo:
            i=todo.pop()
            if i in comp:continue
            comp.add(i); todo|=adj[i]-comp
        unseen-=comp; out.append(sorted(comp))
    return adj,out


def cliques(ids,adj):
    yield ()
    for i in ids:
        for tail in cliques([j for j in ids if j>i and j in adj[i]],adj):
            yield (i,)+tail


def atom_partition(n,ss):
    atoms={}
    for v in range(n):
        sig=tuple(bool(t&(1<<v)) for t in ss)
        atoms[sig]=atoms.get(sig,0)|(1<<v)
    return list(atoms.values())


def outside_shore(t,ss,atoms,full):
    # Exactly one shore is inside an atom, independently of representative.
    contained=[x for x in (t,full^t) if any(x&a==x for a in atoms)]
    assert len(contained)==1
    a=full^contained[0]
    for s in ss:
        assert a&s and a&(full^s)
    return a


def rooted_orientation(bb,K,full):
    rooted=[full^t if t&1 else t for t in bb]
    return frozenset(t if any(rooted[i]&t==rooted[i] for i in K) else full^t
                     for t in rooted)


def circular_order(n,ss,atoms,full):
    nn=len(atoms); ff=(1<<nn)-1
    masks=[sum(1<<j for j,a in enumerate(atoms) if s&a) for s in ss]
    o=order_for_bonds(nn,ff,masks)
    if o is None:return None
    order=tuple(v for j in o for v in range(n) if atoms[j]&(1<<v))
    pos={v:i for i,v in enumerate(order)}
    def move(s):return sum(1<<pos[v] for v in range(n) if s&(1<<v))
    assert all(move(s) in interval_masks(n) for s in ss)
    return order


def test_abstract(rng,trials,stats):
    for _ in range(trials):
        n=rng.randrange(3,10); full=(1<<n)-1
        bb=rng.sample(list(range(1,full,2)),rng.randrange(min(15,(1<<(n-1))-1)+1))
        adj,comps=split_components(bb,full)
        for C in comps:
            ss=[bb[i] for i in C]; atoms=atom_partition(n,ss)
            outside={j:outside_shore(t,ss,atoms,full) for j,t in enumerate(bb) if j not in C}
            if len(C)>1:
                for s in ss:
                    assert not any(s&a==s or (full^s)&a==full^s for a in atoms)
            for K in cliques(C,adj):
                if not K:continue
                allowed=rooted_orientation(bb,K,full)
                assert set(outside.values())<=allowed
                assert all(a&b for a,b in combinations(allowed,2))
                stats['abstract_orientations']+=1
            stats['abstract_components']+=1


def circular_candidates(n,edges,full,cost,r,bb,C,atoms,order,stats):
    pos={v:i for i,v in enumerate(order)}
    def move(s):return sum(1<<pos[v] for v in range(n) if s&(1<<v))
    def back(s):return sum(1<<v for v in range(n) if s&(1<<pos[v]))
    newedges=[(*sorted((pos[u],pos[v])),w) for u,v,w in edges]
    newcost=[cost[back(s)] for s in range(full+1)]
    newbb=[move(s) for s in bb]; newatoms=[move(s) for s in atoms]
    for a,b in combinations(range(n),2):
        aa=next(A for A in newatoms if A&(1<<a)); ab=next(A for A in newatoms if A&(1<<b))
        if aa==ab:continue
        fixed=[]; variable=[]
        for j,s in enumerate(newbb):
            a_in=bool(s&(1<<a)); b_in=bool(s&(1<<b))
            if a_in==b_in:
                fixed.append(s if a_in else full^s)
            else:
                x=s if a_in else full^s
                if x&aa==x:
                    assert j not in C; fixed.append(full^x)
                elif (full^x)&ab==full^x:
                    assert j not in C; fixed.append(x)
                else:
                    assert j in C; variable.append(s)
        assert all(back(t)==outside_shore(bb[j],[bb[i] for i in C],atoms,full)
                   for t,j in zip([t for t in fixed if any(back(t) in (bb[j],full^bb[j]) for j in range(len(bb)) if j not in C)],
                                  [j for j in range(len(bb)) if j not in C]))
        for cells,mask in orientations(n,newedges,a,b,r,newcost,variable,stats):
            assert len(cells)==len(variable)
            yield frozenset(back(t) for t in fixed+[s if (mask>>z)&1 else full^s for z,(i,j,s) in enumerate(cells)])


def mixed_candidates(n,edges,full,cost,r,bb,adj,comps,descriptions,bound,stats):
    # Empty rooted-minimal clique.
    yield rooted_orientation(bb,(),full)
    for C,(atoms,order,omega) in zip(comps,descriptions):
        if order is not None and len(C)>1:
            yield from circular_candidates(n,edges,full,cost,r,bb,C,atoms,order,stats)
        else:
            assert omega<=bound or len(C)==1
            for K in cliques(C,adj):
                if K:yield rooted_orientation(bb,K,full)


def graph_case(n,edges,h,r,roots,ell,stats,verify):
    full,adj,cost,cuts,opts=prepare(n,edges,h,r,roots)
    bb=bonds(full,adj,cuts)
    small=[s for s in bb if min(s.bit_count(),(full^s).bit_count())<=ell]
    large=[s for s in bb if s not in small]
    ia,comps=split_components(large,full)
    desc=[]; bound=0
    for C in comps:
        ss=[large[i] for i in C]; atoms=atom_partition(n,ss)
        order=circular_order(n,ss,atoms,full)
        omega=max(map(len,cliques(C,ia)))
        if order is None:
            bound=max(bound,omega); stats['noncircular_components']+=1
        elif len(C)>1:stats['circular_components']+=1
        desc.append((atoms,order,omega))
    if bound and any(o is not None and len(C)>1 for C,(a,o,w) in zip(comps,desc)):
        stats['mixed_instances']+=1
    ans=exact_generic(full,cuts,opts)
    result=False; seen=set()
    for allowed in mixed_candidates(n,edges,full,cost,r,large,ia,comps,desc,bound,stats):
        if allowed in seen:continue
        seen.add(allowed)
        if not result:
            filtered=[[e for e in row if all(e&s for s in allowed)] for row in opts]
            result=exact_generic(full,small,filtered)
        if result and not verify:break
    if verify:
        for K in cliques(list(range(len(large))),ia):
            assert rooted_orientation(large,K,full) in seen
            stats['covered_consistent']+=1
    assert ans==result,(n,edges,h,r,roots,ell,ans,result)
    stats['decisions']+=1; stats['yes']+=ans
    stats['small_bonds']+=len(small);stats['large_bonds']+=len(large)


def glued_cycle_clique(n):
    # K4 and a cycle meet at vertex 0, so bond incompatibility components split.
    cycle=[0]+list(range(4,n)); assert len(cycle)>=3
    return [(u,v,1) for u,v in combinations(range(4),2)]+[(u,v,1) for u,v in zip(cycle,cycle[1:]+cycle[:1])]


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--trials',type=int,default=800);ap.add_argument('--abstract',type=int,default=1500);args=ap.parse_args()
    rng=Random(101543); stats=dict.fromkeys(('abstract_components','abstract_orientations','decisions','yes','small_bonds','large_bonds','circular_components','noncircular_components','mixed_instances','covered_consistent','shuffles'),0)
    test_abstract(rng,args.abstract,stats)
    for tr in range(args.trials):
        if tr%10==0:
            n=rng.randrange(7,11); edges=glued_cycle_clique(n); r=5;h=rng.randrange(r,n+1);ell=rng.randrange(2)
        else:
            n=rng.randrange(3,10);edges=random_graph(n,rng);h=rng.randrange(1,n+1);r=rng.randrange(1,h+1);ell=rng.randrange(3)
        roots=rng.randrange(1,1<<n) if tr%3==0 else (1<<n)-1
        graph_case(n,edges,h,r,roots,ell,stats,tr<120)
    print('PASS',stats)

if __name__=='__main__':main()
