#!/usr/bin/env python3
"""Finite diagnostics for shared-port path masks and alternating collapse.
Exact deletion-state enumeration and exact cut-orientation search; no dependencies.
The astronomical theorem threshold is NOT tested by the small alternation trials.
"""
from itertools import combinations, product
from collections import defaultdict
import random, argparse


def subsets(n, d):
    for z in range(min(n,d)+1):
        for v in combinations(range(n),z):
            yield sum(1<<j for j in v)


def positions(x):
    while x:
        t=x&-x; x^=t; yield t.bit_length()-1


def cover(edges, D=0):
    """Independent exact enumeration of a minimum residual vertex cover."""
    es=[(1<<u)|(1<<v) for u,v,w in edges if not D&((1<<u)|(1<<v))]
    if not es:return 0
    vs=sorted(set(v for e in es for v in positions(e)))
    for s in range(len(vs)+1):
        for js in combinations(vs,s):
            H=sum(1<<j for j in js)
            if all(H&e for e in es):return s
    raise AssertionError('no cover')


class Module:
    def __init__(self,bag_sizes,links,entries):
        self.sizes=bag_sizes; self.n=len(links); self.v=sum(bag_sizes)
        self.links=links; self.entries=entries # (root, end=0/1, neighbor bitmask, capacity)
        assert len(bag_sizes)==self.n+1
        self.caps=tuple(sum(w for u,v,w in es) for es in links)
        self.b=tuple(cover(es) for es in links)
        self.ends=[x[2] for x in entries]
        self.dels={}
        for K in range(1<<len(entries)):
            D=0
            for j in positions(K):D|=self.ends[j]
            self.dels[K]=D

    def actual(self,d):
        costs={}
        for H in subsets(self.v,d):
            K=sum(1<<j for j,e in enumerate(self.ends) if e&~H==0)
            blocked=[i for i,es in enumerate(self.links) if all(H&((1<<u)|(1<<v)) for u,v,w in es)]
            p,q=(blocked[0],blocked[-1]) if blocked else (-1,-1)
            z=(K,p,q); costs[z]=min(H.bit_count(),costs.get(z,d+1))
        return costs

    def events(self,d):
        """One event per module: none, singleton, consecutive pair, or extreme pair."""
        costs={}
        for K,D in self.dels.items():
            base=D.bit_count()
            if base>d:continue
            b=[cover(es,D) for es in self.links]
            def add(p,q,c):
                if base+c<=d:
                    z=(K,p,q); costs[z]=min(base+c,costs.get(z,d+1))
            add(-1,-1,0)
            for i in range(self.n):
                add(i,i,b[i])
                if i+1<self.n:add(i,i+1,cover(self.links[i]+self.links[i+1],D))
            # Fixed pairs indexed only by two residual budget values.
            for l in range(d-base+1):
                ps=[i for i in range(self.n) if b[i]<=l]
                if not ps:continue
                for r in range(d-base-l+1):
                    qs=[i for i in range(self.n) if b[i]<=r]
                    if qs and qs[-1]>=ps[0]+2:
                        add(ps[0],qs[-1],b[ps[0]]+b[qs[-1]])
        return costs

    def components(self,d):
        active=set();flags=set()
        for i in range(self.n-1):
            z=cover(self.links[i]+self.links[i+1]);
            if z<=d and z<self.b[i]+self.b[i+1]:active.add(i)
        for K,D in self.dels.items():
            if D.bit_count()>d:continue
            for i in range(self.n):
                for J in ((i,), (i,i+1) if i+1<self.n else ()):
                    if not J:continue
                    es=sum((self.links[j] for j in J),[])
                    u,v=cover(es),cover(es,D)
                    if v+D.bit_count()<=d and v<u:
                        flags.update(J)
                        if len(J)==2:active.add(i)
        out=[]
        for i in range(self.n):
            if i==0 or i-1 not in active:out.append([])
            out[-1].append(i)
        return [(C,bool(flags.intersection(C))) for C in out]

    def compressed(self,d,rich=0):
        """Exact prior dominant collapse; optional empirical rich collapse at N=rich."""
        groups=[];caps=[];rc=0;dc=0;fixed=0
        for C,F in self.components(d):
            cm=min(self.caps[i] for i in C);bm=min(self.b[i] for i in C)
            dominant=any(self.caps[i]==cm and self.b[i]==bm for i in C)
            js=[];seen_c=False
            for i in C:
                if self.caps[i]==cm:seen_c=True
                if self.b[i]==bm and (not js or seen_c):js.append(i);seen_c=False
            do_rich=not F and not dominant and rich>0 and len(js)>=rich
            collapse=not F and (dominant or do_rich)
            if collapse:
                groups.append((C,F,True,[len(caps)])); caps.append(cm)
                dc+=int(dominant and len(C)>1);rc+=int(do_rich)
            else:
                groups.append((C,F,False,list(range(len(caps),len(caps)+len(C)))))
                caps.extend(self.caps[i] for i in C)
            fixed+=F
        costs={}
        for K,D in self.dels.items():
            base=D.bit_count()
            if base>d:continue
            for p,q in [(-1,-1)]+[(i,j) for i in range(len(caps)) for j in range(i,len(caps))]:
                J=set() if p<0 else {p,q};cost=base
                for C,F,collapsed,inds in groups:
                    mask=J.intersection(inds)
                    if not mask:continue
                    if collapsed:cost+=min(self.b[i] for i in C)
                    else:
                        es=sum((self.links[C[inds.index(j)]] for j in mask),[])
                        cost+=cover(es,D if F else 0)
                if cost<=d:costs[K,p,q]=cost
        return tuple(caps),costs,(dc,rc,fixed)


def solve(clauses):
    clauses=tuple(clauses); seen=set()
    def dfs(one,zero):
        while True:
            start=one,zero
            if start in seen:return False
            best=None
            for clause in clauses:
                if any(not (p&~one or n&~zero) for p,n in clause):continue
                opts=[(p,n) for p,n in clause if not (p&zero or n&one)]
                if not opts:seen.add(start);return False
                if len(opts)==1:
                    p,n=opts[0];one|=p;zero|=n
                elif best is None or len(opts)<len(best):best=opts
            if (one,zero)==start:break
        if best is None:return True
        if any(dfs(one|p,zero|n) for p,n in best):return True
        seen.add((one,zero));return False
    return dfs(0,0)


def decision(a,core,mods,caps,states,k,eligible):
    """Exact orientation constraints on all one-transition cheap cuts.
    States are independently produced by actual vertex deletion or abstract masks.
    """
    offsets=[];n=a
    for C in caps:offsets.append(n);n+=len(C)+1
    ALL=(1<<n)-1;R=(1<<a)-1
    cuts=[]
    for A in range(1,1<<a,2): # root 0 on the first shore
        base=sum(w for u,v,w in core if ((A>>u)^(A>>v))&1)
        if base>=k:continue
        options=[]
        for M,C,o in zip(mods,caps,offsets):
            ln=len(C)+1;full=(1<<ln)-1;opts=[]
            for mask,ic in [(0,0),(full,0)]+[(z,C[i]) for i in range(ln-1) for z in ((1<<(i+1))-1,full^((1<<(i+1))-1))]:
                cost=ic+sum(w for u,s,N,w in M.entries if ((A>>u)^(mask>>(0 if s==0 else ln-1)))&1)
                if base+cost<k:opts.append((mask<<o,cost))
            options.append(opts)
        for opts in product(*options):
            if base+sum(c for m,c in opts)>=k:continue
            X=A
            for m,c in opts:X|=m
            if X!=ALL:cuts.append(X)
    cuts=tuple(set(cuts));req_cache={}
    def req(E):
        if E not in req_cache:
            p=q=0
            for i,X in enumerate(cuts):
                if not E&~X:p|=1<<i
                elif not E&X:q|=1<<i
            req_cache[E]=p,q
        return req_cache[E]
    def opts(H,local):
        choices=set()
        for X in eligible:
            if X&H:continue
            adj=[0]*n
            def edge(u,v):adj[u]|=1<<v;adj[v]|=1<<u
            for u,v,w in core:
                if (X>>u)&1 and (X>>v)&1:edge(u,v)
            for M,C,o,(K,p,q) in zip(mods,caps,offsets,local):
                for i in range(len(C)):
                    if i!=p and i!=q:edge(o+i,o+i+1)
                for j,(u,s,N,w) in enumerate(M.entries):
                    if X>>u&1 and not K>>j&1:edge(u,o+(0 if s==0 else len(C)))
            reached=0;todo=X&-X
            while todo:
                b=todo&-todo;todo^=b
                if b&reached:continue
                reached|=b;todo|=adj[b.bit_length()-1]&~reached
            if reached&R==X:
                v=req(reached)
                if v==(0,0):return frozenset([v])
                choices.add(v)
        return frozenset(choices)
    clauses=set()
    for H in subsets(a,k-1):
        rem=k-1-H.bit_count()
        lists=[[(z,c) for z,c in T.items() if c<=rem] for T in states]
        for zs in product(*lists):
            if sum(c for z,c in zs)>rem:continue
            choices=opts(H,[z for z,c in zs])
            if not choices:return False
            if (0,0) not in choices:clauses.add(choices)
    return solve(clauses)


def random_module(rng,a,k,n,alternating=False,shared_end=True):
    sizes=[3]*(n+1);offset=[3*i for i in range(n+1)];links=[]
    for i in range(n):
        if alternating:
            links.append([(offset[i],offset[i+1],3)] if i%2 else [(offset[i],offset[i+1],1),(offset[i]+1,offset[i+1]+1,1)])
        else:
            c=rng.randrange(1,k);es=[]
            for _ in range(c):
                u=offset[i]+rng.randrange(2);v=offset[i+1]+rng.randrange(2)
                es.append((u,v,1))
            links.append(es)
    entries=[]
    for side in (0,1):
        o=offset[0 if side==0 else -1]
        for u in rng.sample(range(a),rng.randrange(1,min(a,3)+1)):
            N=sum(1<<(o+j) for j in (rng.sample(range(3),rng.randrange(1,3)) if shared_end else [2]))
            entries.append((u,side,N,rng.randrange(1,k+1)))
    return Module(sizes,links,entries)


def short_counterexample():
    # Agent23's (2,2),(3,1),(2,2) independent-minima obstruction.
    # Separate internal ports in four bags; exact recorded end attachment incidences.
    sizes=[4,3,3,4]; links=[[(2,4,1),(3,5,1)],[(6,7,3)],[(8,10,1),(9,11,1)]]
    entries=[(1,0,1<<0,1),(3,0,1<<1,2),(0,0,1<<1,1),(2,1,1<<12,1),(0,1,1<<13,3)]
    return Module(sizes,links,entries)


def artificial(M,d):
    caps=(min(M.caps),);states={}
    for K,D in M.dels.items():
        b=D.bit_count()
        if b<=d:states[K,-1,-1]=b
        if b+min(M.b)<=d:states[K,0,0]=b+min(M.b)
    return caps,states


def main(seed,trials,rich_trials):
    rng=random.Random(seed);stats=defaultdict(int)
    for t in range(trials):
        a=rng.randrange(2,5);k=rng.randrange(2,min(a,4)+1);m=rng.randrange(1,4)
        core=[(u,v,rng.randrange(k)) for u,v in combinations(range(a),2) if rng.random()<.30]
        mods=[random_module(rng,a,k,rng.randrange(0,5)) for _ in range(m)]
        R=rng.randrange(1,1<<a) if rng.random()<.25 else (1<<a)-1
        eligible=[X for X in range(1,1<<a) if X&R]
        caps=[M.caps for M in mods];actual=[M.actual(k-1) for M in mods]
        event=[M.events(k-1) for M in mods]
        compressed=[M.compressed(k-1) for M in mods]
        x=decision(a,core,mods,caps,actual,k,eligible)
        y=decision(a,core,mods,caps,event,k,eligible)
        z=decision(a,core,mods,[v[0] for v in compressed],[v[1] for v in compressed],k,eligible)
        assert x==y==z,(t,x,y,z)
        stats['random_contexts']+=1;stats['actual_yes']+=x
        stats['actual_states']+=sum(len(s) for s in actual)
        stats['event_states']+=sum(len(s) for s in event)
        stats['nonadjacent_actual_states']+=sum(q>=p+2 and p>=0 for T in actual for K,p,q in T)
        stats['fixed_components']+=sum(v[2][2] for v in compressed)
        stats['dominant_collapses']+=sum(v[2][0] for v in compressed)
    for t in range(rich_trials):
        a=4;k=4;m=1+t%2
        core=[(u,v,rng.randrange(k)) for u,v in combinations(range(a),2) if rng.random()<.18]
        mods=[random_module(rng,a,k,rng.choice([5,7,9]),True,False) for _ in range(m)]
        eligible=list(range(1,1<<a))
        actual=[M.actual(k-1) for M in mods];caps=[M.caps for M in mods]
        artificial_states=[artificial(M,k-1) for M in mods]
        x=decision(a,core,mods,caps,actual,k,eligible)
        y=decision(a,core,mods,[v[0] for v in artificial_states],[v[1] for v in artificial_states],k,eligible)
        assert not y or x,('reverse rich transfer',t,x,y)
        stats['small_rich_contexts']+=1;stats['small_rich_actual_yes']+=x
        stats['small_rich_disagreements']+=x!=y
    M=short_counterexample();eligible=list(range(1,16));a=k=4
    x=decision(a,[],[M],[M.caps],[M.actual(k-1)],k,eligible)
    C,S=artificial(M,k-1);y=decision(a,[],[M],[C],[S],k,eligible)
    assert x and not y,(x,y)
    stats['short_minima_counterexample_replayed']=1
    for key in sorted(stats):print(key,stats[key])
    print('PASS: exact event/dominant models; short counterexample; reverse rich transfer. Small rich comparison is exploratory.')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--seed',type=int,default=351542);p.add_argument('--trials',type=int,default=500);p.add_argument('--rich-trials',type=int,default=100);a=p.parse_args();main(a.seed,a.trials,a.rich_trials)
