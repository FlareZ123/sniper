#!/usr/bin/env python3
"""Exact small-case test of extreme-dominance refinement; imports prior checker."""
import importlib.util
from pathlib import Path
_prior=Path(__file__).with_name("alternating-chain-check-agent35.py")
if not _prior.exists():_prior=Path(__file__).with_name("alternating_chain_check.py")
_spec=importlib.util.spec_from_file_location("prior",_prior);_mod=importlib.util.module_from_spec(_spec);_spec.loader.exec_module(_mod)
Module,cover,decision,random_module,short_counterexample=(_mod.Module,_mod.cover,_mod.decision,_mod.random_module,_mod.short_counterexample)
from itertools import product, combinations
from collections import defaultdict
import random, argparse


def refine(M,d):
    n=M.n; fixed=set(); active=set(); extremes={}; dropped=0
    for K,D in M.dels.items():
        rem=d-D.bit_count()
        if rem<0:continue
        b=[cover(es,D) for es in M.links]
        table={}
        for u,v in product(range(rem+1),repeat=2):
            P=[i for i in range(n) if b[i]<=u];Q=[i for i in range(n) if b[i]<=v]
            if not P or not Q or P[0]>=Q[-1]:continue
            p,q=P[0],Q[-1];cost=cover(M.links[p]+M.links[q],D)
            if cost<=rem:table[p,q]=cost;fixed.update((p,q))
        extremes[K]=table
        for i in range(n):
            if b[i]<=rem and b[i]<M.b[i]:fixed.add(i)
            if i+1==n:continue
            c=cover(M.links[i]+M.links[i+1],D)
            if c>rem:continue
            if any(p<=i and q>=i+1 and z<=c for (p,q),z in table.items()):
                dropped+=1;continue
            active.add(i)
            if c<cover(M.links[i]+M.links[i+1]):fixed.update((i,i+1))
    groups=[]
    for i in range(n):
        if i==0 or i-1 not in active:groups.append([])
        groups[-1].append(i)
    return [(C,bool(fixed.intersection(C))) for C in groups],extremes,dropped


def compressed(M,d):
    groups,extremes,dropped=refine(M,d);f={};caps=[];letters=[];dominant_count=0
    for C,F in groups:
        mc=min(M.caps[i] for i in C);mb=min(M.b[i] for i in C)
        collapse=not F and any(M.caps[i]==mc and M.b[i]==mb for i in C)
        if collapse:
            j=len(caps);caps.append(mc)
            for i in C:f[i]=j
            letters.append((C,F,True));dominant_count+=len(C)>1
        else:
            for i in C:f[i]=len(caps);caps.append(M.caps[i])
            letters.append((C,F,False))
    states={}
    for K,D in M.dels.items():
        base=D.bit_count();rem=d-base
        if rem<0:continue
        def add(p,q,c):
            if c<=rem:
                z=(K,p,q);states[z]=min(states.get(z,d+1),base+c)
        add(-1,-1,0)
        for (p,q),c in extremes[K].items():add(f[p],f[q],c)
        for C,F,collapse in letters:
            if collapse:
                add(f[C[0]],f[C[0]],min(M.b[i] for i in C));continue
            for i in C:add(f[i],f[i],cover(M.links[i],D if F else 0))
            for i,j in zip(C,C[1:]):add(f[i],f[j],cover(M.links[i]+M.links[j],D if F else 0))
    return tuple(caps),states,(dropped,dominant_count,max((len(C) for C,F in groups if F),default=0),max((len(C) for C,F in groups),default=0))


def long_family(n):
    # B A^n B, where A=(2,2), B=(3,1), common ports along every adjacent pair.
    links=[];N=n+2
    for i in range(N):
        links.append([(3*i,3*(i+1),3)] if i in (0,N-1) else [(3*i,3*(i+1),1),(3*i+1,3*(i+1)+1,1)])
    return Module([3]*(N+1),links,[(0,0,1<<2,1),(1,1,1<<(3*N+2),1)])


def main(seed,trials):
    rng=random.Random(seed);st=defaultdict(int)
    for t in range(trials):
        a=rng.randrange(2,5);k=rng.randrange(2,min(a,4)+1);m=rng.randrange(1,4)
        core=[(u,v,rng.randrange(k)) for u,v in combinations(range(a),2) if rng.random()<.30]
        mods=[random_module(rng,a,k,rng.randrange(0,6)) for _ in range(m)]
        R=rng.randrange(1,1<<a) if rng.random()<.25 else (1<<a)-1
        elig=[X for X in range(1,1<<a) if X&R]
        actual=[M.actual(k-1) for M in mods];ref=[compressed(M,k-1) for M in mods]
        x=decision(a,core,mods,[M.caps for M in mods],actual,k,elig)
        y=decision(a,core,mods,[r[0] for r in ref],[r[1] for r in ref],k,elig)
        assert x==y,(t,x,y)
        st['contexts']+=1;st['yes']+=x;st['modules']+=m
        st['actual_states']+=sum(len(s) for s in actual);st['refined_states']+=sum(len(r[1]) for r in ref)
        st['dominated_adjacent_events']+=sum(r[2][0] for r in ref);st['nontrivial_dominant_collapses']+=sum(r[2][1] for r in ref)
    M=short_counterexample();C,S,_=compressed(M,3)
    assert decision(4,[],[M],[C],[S],4,list(range(1,16)))
    for n in (4,8,16,32,64,128):
        M=long_family(n);old=M.components(3);new,E,z=refine(M,3)
        assert len(old)==1 and len(old[0][0])==n+2 and max(len(C) for C,F in new)==1,(n,old,new)
        st['unbounded_nondominant_family_cases']+=1
    for key in sorted(st):print(key,st[key])
    print('PASS: exact extreme-dominance refinement and strict long-family separation; short independent-minima obstruction preserved.')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--seed',type=int,default=351543);p.add_argument('--trials',type=int,default=500);a=p.parse_args();main(a.seed,a.trials)
