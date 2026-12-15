#!/usr/bin/env python3
"""A132: exact shared/critical candidate lists and matching certificate.
Uses literal per-ternary states and exact integer distances; no SAT solver needed.
Exhaustive over the three states of each variable when there are <= --max-vars.
Random generation is only a regression, not an all-order proof.
"""
from collections import defaultdict, Counter
from itertools import combinations
import argparse, random
from critical_lca_132 import Instance, random_instance

def ordinary_pairs(g, z,p,q,w):
    d=max(g.lca_depth(p,q),g.lca_depth(p,w),g.lca_depth(q,w))
    for h in range(d+1,g.h[p]+1):
        yield g.anc[p][h],g.anc[q][h]
        yield g.anc[p][h],g.anc[w][h]

def exact_pairs(g, variables):
    K=set()
    for z,p,q,w in variables:
        K.update(tuple(sorted(pair)) for pair in ordinary_pairs(g,z,p,q,w))
        K.update(tuple(sorted(pair)) for pair in g.crit(z,p,q,w))
    return sorted(K)

def minimal_regions(items):
    # items=(region, tuple of literal pairs)
    out=[]
    for region,literals in sorted(items,key=lambda t:(len(t[0]),sorted(t[0]))):
        if not any(r <= region for r,_ in out):
            out.append((region,literals))
    return out

def shared_clauses(g,base,variables,full=False):
    items=[]
    all_sinks=set(range(g.np,g.n))
    fixed=base|all_sinks if full else base
    for x,y in combinations(range(g.np),2):
        if g.h[x]!=g.h[y] or g.separated(fixed,x,y):continue
        X,Y=g.desc[x],g.desc[y];U=X|Y
        if U & base:continue
        if full and g.touch[x]!=g.touch[y]:continue
        common=g.touch[x]&g.touch[y]
        L=[];auto=False
        for j,(z,p,q,w) in enumerate(variables):
            if z not in common:continue
            n=(q in U)+(w in U)
            assert n
            if n==2:auto=True;break
            L.append((j,1 if q in U else 2))
        if not auto and L:items.append((frozenset(U),tuple(sorted(L))))
    return minimal_regions(items)

def support_clauses(g,base,variables):
    triggers=defaultdict(set)
    for j,(z,p,q,w) in enumerate(variables):
        for x,y in g.crit(z,p,q,w):
            if not g.separated(base,x,y):triggers[x].add(j)
    items=[]
    for x,js in triggers.items():
        X=g.desc[x]
        if X & base:continue
        if any(z in base and len(g.sinks[z-g.np])==3 for z in g.touch[x]):continue
        if any(q in X or w in X for z,p,q,w in variables):continue
        L=tuple((j,0) for j,(z,p,q,w) in enumerate(variables) if p in X)
        assert L and js<={j for j,t in L}
        items.append((frozenset(X),L))
    return minimal_regions(items)

def match(clauses,nvar):
    # Two indistinguishable capacity slots per variable; literals incident
    # to each variable must be distinct across clauses.
    seen=Counter(lit for _,L in clauses for lit in L)
    assert max(seen.values(),default=0)<=1
    owner=[-1]*(2*nvar)
    def augment(i,seen):
        for j,t in clauses[i][1]:
            for slot in (2*j,2*j+1):
                if slot in seen:continue
                seen.add(slot)
                if owner[slot]<0 or augment(owner[slot],seen):
                    owner[slot]=i
                    return True
        return False
    if not all(augment(i,set()) for i in range(len(clauses))):return None
    take=[set() for _ in range(nvar)]
    for slot,i in enumerate(owner):
        if i>=0:
            j=slot//2
            t=next(t for jj,t in clauses[i][1] if jj==j)
            take[j].add(t)
    for s in take:
        for t in (0,1,2):
            if len(s)<2:s.add(t)
    return tuple(next(t for t in (0,1,2) if t not in s) for s in take)

def marks(base,variables,omit):
    M=set(base)
    for j,(z,p,q,w) in enumerate(variables):
        M.update(v for t,v in enumerate((z,q,w)) if t!=omit[j])
    return M

def satisfied(clauses,omit):
    return all(any(omit[j]!=t for j,t in L) for _,L in clauses)

def star_components(shared,nvar):
    inc=[[] for _ in range(nvar)]
    for i,(_,L) in enumerate(shared):
        for j,t in L:inc[j].append(i)
    for a in inc:assert len(a)<=2
    adj=[[] for _ in shared];half=[0]*len(shared)
    for a in inc:
        if len(a)==1:half[a[0]]+=1
        elif len(a)==2:
            u,v=a;adj[u].append(v);adj[v].append(u)
    visited=set();deficient=[]
    for v in range(len(shared)):
        if v in visited:continue
        Q=[v];visited.add(v)
        for u in Q:
            for w in adj[u]:
                if w not in visited:visited.add(w);Q.append(w)
        if sum(half[u] for u in Q)==0 and sum(len(adj[u]) for u in Q)==2*(len(Q)-1):
            # For full touched-set equality only, every deficient tree is a star.
            assert sum(len(adj[u])>1 for u in Q)<=1,(Q,adj,shared)
            deficient.append(len(Q)-1)
    return deficient

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--trials',type=int,default=20000)
    ap.add_argument('--seed',type=int,default=1325845)
    ap.add_argument('--max-vars',type=int,default=6)
    args=ap.parse_args();rng=random.Random(args.seed)
    C=Counter();examples={}
    def save(kind,g,parents,b,data=None):
        if kind not in examples:
            examples[kind]=1
            print('WITNESS',kind,dict(par=g.par,sinks=g.sinks,parents=parents,b=b,data=data),flush=True)
    seed=[Instance([-1,0,0,0],[(1,2,3)]),
          Instance([-1,0,0,0,0,1,1,2,3,4],[(5,7,8),(6,9)])]
    for trial in range(args.trials+len(seed)):
        g=seed[trial] if trial<len(seed) else random_instance(rng,14,9)
        if g is None or not g.valid:continue
        C['graphs']+=1
        for _ in range(3):
            parents=[rng.choice(s) for s in g.sinks];b=rng.randrange(1,g.n)
            base,variables,F=g.choices(parents,b)
            if len(variables)>args.max_vars:continue
            C['gates']+=1
            S=shared_clauses(g,base,variables)
            B=support_clauses(g,base,variables)
            SF=shared_clauses(g,base,variables,full=True)
            C['shared_clauses']+=len(S);C['support_clauses']+=len(B)
            C['full_shared_clauses']+=len(SF)
            ds=star_components(SF,len(variables))
            for d in ds:C['full_deficient_star_'+str(d)]+=1
            K=exact_pairs(g,variables)
            for z,p,q,w in variables:
                for x,y in ordinary_pairs(g,z,p,q,w):
                    D={v for v in (z,q,w) if g.separated({v},x,y)}
                    assert len(D)==1 and z not in D
                for x,y in g.crit(z,p,q,w):
                    assert {v for v in (z,q,w) if g.separated({v},x,y)}=={z}
            certificate=match(S+B,len(variables))
            if certificate is None:
                C['matching_fail']+=1
                save('matching_hall_failure',g,parents,b,(S,B))
            else:
                assert satisfied(S+B,certificate)
                M=g.max_marks(marks(base,variables,certificate),F,base)
                assert g.drs(M),(g.par,g.sinks,parents,b,S,B,certificate,M)
                C['matching_success']+=1
            brute_sat=False;exact_feasible=False;ordinary_feasible=False
            for st,M in g.literal_states(base,variables):
                omit=tuple((2,1,0)[s] for s in st)
                brute_sat|=satisfied(S+B,omit)
                M=g.max_marks(M,F,base)
                yes=g.drs(M)
                exact=all(g.separated(M,x,y) for x,y in K)
                assert exact==yes,(g.par,g.sinks,parents,b,st,M,K,exact,yes)
                C['exact_candidate_tests']+=1
                exact_feasible|=yes
                ordinary_feasible|=yes and 2 not in st
            assert brute_sat==(certificate is not None)
            if not exact_feasible:
                C['fixed_binary_all_states_fail']+=1
                save('fixed_binary_all_states_fail',g,parents,b)
            if not ordinary_feasible:
                C['all_ordinary_fail']+=1
                save('all_ordinary_fail',g,parents,b)
            if certificate is None and exact_feasible:C['hall_failure_repaired_by_actual_metric']+=1
    print('COUNTS',dict(sorted(C.items())),flush=True)
    assert C['matching_success'] and C['exact_candidate_tests']
    print('PASS exact finite regressions; no all-order assertion from sampling')

if __name__=='__main__':main()
