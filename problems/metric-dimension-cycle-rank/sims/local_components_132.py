#!/usr/bin/env python3
"""A132 exact component-local certificates, one-free extension, and DAG test."""
from collections import Counter
from itertools import product
import argparse, random
from critical_lca_132 import Instance, random_instance
from ternary_matching_132 import ordinary_pairs

def lists(g,variables):
    return [sorted(set(tuple(sorted(pair)) for pair in list(ordinary_pairs(g,*v))+list(g.crit(*v)))) for v in variables]

def all_sep(g,M,K):
    return all(g.separated(M,*p) for p in K)

def component_cert(g,base,variables,F,K):
    unseen=set(range(g.n));fixed=set(base);residual=[];holes=[];local_counts=Counter()
    while unseen:
        a=min(unseen);C={a};Q=[a]
        for v in Q:
            for w in F[v]:
                if w not in C:C.add(w);Q.append(w)
        unseen-=C
        e=sum(len(F[v]) for v in C)//2
        sinks=[v for v in C if v>=g.np]
        V=[j for j,(z,p,q,w) in enumerate(variables) if z in C]
        def ok(M):return all(all_sep(g,M,K[j]) for j in V)
        # When base contains enough marks to cover all vertices of a tree,
        # at least one is a gate. In this generator any base pure mark in F
        # is a pure gate or comes from the cotree edges of a gate sink.
        if e>=len(C) or (C&base and (C&set(range(g.np))&base)):
            M=C;assert ok(M);fixed|=M;local_counts['full_components']+=1;continue
        if not V:
            fixed.update(sinks);local_counts['binary_only']+=1;continue
        if len(sinks)==1:
            assert len(C)==3 and len(V)==1
            residual.extend(V);local_counts['isolated_ternaries']+=1;continue
        w=next(u for u in C if u<g.np and len(F[u])>=2 and any(len(F[t])==2 for t in F[u]))
        M=C-{w}
        if ok(M):
            fixed|=M;holes.append(w);local_counts['local_pure_hole']+=1;continue
        j=next(j for j in V if not all_sep(g,M,K[j]))
        z,p,q,v=variables[j]
        assert w in (q,v)
        M=C-{z}
        assert ok(M),(g.par,g.sinks,variables,C,w,z,K[j])
        fixed|=M;holes.append(z);local_counts['local_sink_exchange']+=1
    assert all(all_sep(g,fixed,K[j]) for j in range(len(variables)) if j not in residual)
    return fixed,residual,holes,local_counts

def triple(v):z,p,q,w=v;return z,q,w

def state(v,o):return {x for i,x in enumerate(triple(v)) if i!=o}

def dep_graph(g,M,V,variables,K):
    adj={j:set() for j in V}
    for j in V:
        for x,y in K[j]:
            if g.separated(M,x,y):continue
            cnt={i:sum(g.separated({v},x,y) for v in triple(variables[i])) for i in V if i!=j}
            if any(k>=2 for k in cnt.values()):continue
            adj[j].update(i for i,k in cnt.items() if k==1)
    return adj

def dag_cert(g,M,V,variables,K,adj):
    left=set(V);out=set(M);assigned={}
    while left:
        j=next((j for j in sorted(left) if not adj[j]&left),None)
        if j is None:return None
        temp=out|{u for i in left-{j} for u in triple(variables[i])}
        assert all(all_sep(g,temp,K[i]) for i in range(len(variables)) if i!=j)
        o=next((o for o in range(3) if all_sep(g,temp|state(variables[j],o),K[j])),None)
        assert o is not None
        out|=state(variables[j],o);left.remove(j);assigned[j]=o
    assert g.drs(out)
    return assigned

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--trials',type=int,default=30000)
    ap.add_argument('--seed',type=int,default=1325846)
    ap.add_argument('--max-vars',type=int,default=7)
    args=ap.parse_args();rng=random.Random(args.seed);C=Counter();seen=set()
    def save(kind,g,parents,b,data=None):
        if kind not in seen:
            seen.add(kind);print('WITNESS',kind,dict(par=g.par,sinks=g.sinks,parents=parents,b=b,data=data),flush=True)
    for trial in range(args.trials):
        g=random_instance(rng,16,10)
        if g is None or not g.valid:continue
        C['graphs']+=1
        for _ in range(3):
            parents=[rng.choice(s) for s in g.sinks];b=rng.randrange(1,g.n)
            base,variables,F=g.choices(parents,b);K=lists(g,variables)
            C['gates']+=1
            fixed,V,holes,local=component_cert(g,base,variables,F,K)
            C.update(local);C['local_candidate_lists']+=len(variables)-len(V)
            if not V:
                assert g.drs(fixed);C['no_isolated_DRS']+=1;continue
            if len(V)>args.max_vars:continue
            # Verify local completion with each free component and arbitrary
            # outside states, including temporary full outside triples.
            for j in V:
                others=[i for i in V if i!=j]
                trials=[tuple(3 for _ in others)]
                if len(others)<=3:trials+=list(product(range(3),repeat=len(others)))
                else:trials += [tuple(rng.randrange(4) for _ in others) for __ in range(16)]
                for os in trials:
                    M=set(fixed)
                    for i,o in zip(others,os):
                        M.update(triple(variables[i]) if o==3 else state(variables[i],o))
                    if not all(all_sep(g,M,K[i]) for i in range(len(variables)) if i!=j):continue
                    C['one_free_tests']+=1
                    good=[all_sep(g,M|state(variables[j],o),K[j]) for o in range(3)]
                    assert any(good),(g.par,g.sinks,parents,b,variables,j,M,good)
                    if good[0] and not any(good[1:]):
                        C['one_free_requires_drop']+=1;save('one_free_requires_drop',g,parents,b,(j,os))
            if len(V)==1:C['one_isolated_theorem']+=1
            adj=dep_graph(g,fixed,V,variables,K)
            ans=dag_cert(g,fixed,V,variables,K,adj)
            if ans is not None:
                C['acyclic_DRS']+=1;continue
            C['cyclic_dependency']+=1
            yes=False;good=0
            for os in product(range(3),repeat=len(V)):
                M=set(fixed)
                for j,o in zip(V,os):M|=state(variables[j],o)
                pred=all(all_sep(g,M,K[j]) for j in V)
                assert pred==g.drs(M)
                C['cyclic_states']+=1;yes|=pred;good+=pred
            if not yes:
                C['fixed_local_cert_residual_infeasible']+=1
                save('fixed_local_cert_residual_infeasible',g,parents,b,(V,holes,adj))
            else:
                C['cyclic_feasible']+=1
                save('cyclic_feasible',g,parents,b,(V,holes,adj,good))
    print('COUNTS',dict(sorted(C.items())),flush=True)
    assert C['local_candidate_lists'] and C['one_free_tests'] and C['no_isolated_DRS']
    print('PASS exact component and one-free finite regressions; cyclic infeasibility is scoped to the fixed local marks')

if __name__=='__main__':main()
