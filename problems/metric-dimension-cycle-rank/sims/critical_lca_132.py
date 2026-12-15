#!/usr/bin/env python3
"""Exact graph regression for A132's critical-LCA and one-exposed theorems.
No floating point, no SAT solver trust. Also reports genuine restricted
all-ordinary / all-fixed-binary witnesses; it is not an exhaustive theorem
for unbounded order.
"""
from collections import deque
from itertools import combinations, product
import argparse, random

def bfs(adj, a, removed=-1):
    d=[-1]*len(adj); d[a]=0; q=deque([a])
    while q:
        v=q.popleft()
        for w in adj[v]:
            if w != removed and d[w]<0:
                d[w]=d[v]+1; q.append(w)
    return d

class Instance:
    def __init__(self, par, sinks):
        self.par=tuple(par); self.np=len(par); self.sinks=tuple(tuple(s) for s in sinks)
        self.n=self.np+len(sinks); self.adj=[[] for _ in range(self.n)]
        self.h=[0]*self.n
        for v in range(1,self.np):
            self.h[v]=self.h[par[v]]+1
            self.edge(v,par[v])
        for z,s in enumerate(sinks,self.np):
            self.h[z]=self.h[s[0]]+1
            assert len(s) in (2,3) and len(set(s))==len(s)
            assert all(self.h[u]+1==self.h[z] for u in s)
            for u in s:self.edge(u,z)
        self.valid=all(len(s)>=2 for s in self.adj) and all(
            all(d>=0 for v,d in enumerate(bfs(self.adj,0 if j else 1,j)) if v!=j)
            for j in range(self.n))
        if not self.valid:return
        self.D=[bfs(self.adj,v) for v in range(self.n)]
        assert self.D[0]==self.h
        self.anc=[]
        for v in range(self.np):
            a=[v]
            while a[-1]!=0:a.append(par[a[-1]])
            self.anc.append(a[::-1])
        self.desc=[{w for w in range(self.np) if v in self.anc[w]} for v in range(self.np)]
        self.touch=[{z for z,s in enumerate(sinks,self.np) if set(s)&D} for D in self.desc]
        self.pairs=list(combinations(range(self.n),2))
        self.bits=[sum(1<<j for j,(x,y) in enumerate(self.pairs)
                       if self.D[x][t]-self.h[x]!=self.D[y][t]-self.h[y])
                   for t in range(self.n)]
        self.full=(1<<len(self.pairs))-1
    def edge(self,v,w):
        self.adj[v].append(w);self.adj[w].append(v)
    def cover(self,M):
        b=0
        for t in M:b|=self.bits[t]
        return b
    def drs(self,M):return self.cover(M)==self.full
    def separated(self,M,x,y):
        return any(self.D[x][t]-self.h[x]!=self.D[y][t]-self.h[y] for t in M)
    def lca_depth(self,p,q):
        return max(i for i,(v,w) in enumerate(zip(self.anc[p],self.anc[q])) if v==w)
    def choices(self,parents,b):
        base={0,b}; variables=[]; F=[[] for _ in range(self.n)]
        for z,s in enumerate(self.sinks,self.np):
            p=parents[z-self.np]; co=tuple(v for v in s if v!=p)
            for v in co:F[z].append(v);F[v].append(z)
            if z==b:base.update(co)
            elif len(co)==1:base.add(z)
            else:variables.append((z,p,*co))
        assert base&set(range(1,self.np))
        return base,variables,F
    def max_marks(self,marks,F,base):
        # Actual endpoint orientation exists for every returned component set:
        # root a tree at the chosen hole, or orient a cycle + attached trees.
        M=set(marks); unseen=set(range(self.n))
        while unseen:
            a=min(unseen); C={a}; Q=[a]
            for v in Q:
                for w in F[v]:
                    if w not in C:C.add(w);Q.append(w)
            unseen-=C
            e=sum(len(F[v]) for v in C)//2
            assert e>=len(C)-1
            if e>=len(C):M|=C;continue
            H=C-M
            if H:
                hole=min(H,key=lambda v:(v<self.np,v))
                M|=C-{hole}
            else:
                assert C&{0,next(iter(base-{0}))} or C&base
                # Original marks came from literal endpoints plus gates,
                # so a fully marked tree necessarily contains a gate.
        return M
    def crit(self,z,p,q,w):
        d=self.lca_depth(q,w);e=max(self.lca_depth(p,q),self.lca_depth(p,w))
        a=self.anc[q][d]
        for h in range(e+1,d+2):
            x=self.anc[p][h];u=self.anc[a][h-1]
            yield x,u
            for y in range(1,self.np):
                if self.par[y]==u and y!=x and q not in self.desc[y] and w not in self.desc[y]:
                    yield x,y
    def clause_ok(self,M):
        # Direct coverage of all same-height pairs sharing a ternary.
        for x,y in combinations(range(self.np),2):
            if self.h[x]!=self.h[y]:continue
            if (self.desc[x]|self.desc[y])&M:continue
            if any(len(self.sinks[z-self.np])==3 for z in self.touch[x]&self.touch[y]):
                if not self.separated(M,x,y):return False
        return True
    def exposed(self,M,z):
        return all(t in M and (len(s)==2 or sum(v in M for v in s)>=2)
                   for t,s in enumerate(self.sinks,self.np) if t!=z)
    def literal_states(self,base,variables):
        opts=[({z,q},{z,w},{q,w}) for z,p,q,w in variables]
        for st in product(range(3),repeat=len(opts)):
            M=set(base)
            for i,j in enumerate(st):M|=opts[i][j]
            yield st,M

def random_instance(rng,maxp,maxs):
    np=rng.randint(3,maxp)
    # Prefer broad levels but also generate arbitrary-depth branching.
    par=[-1]
    hh=[0]
    for v in range(1,np):
        cand=[u for u in range(v) if hh[u]<4]
        p=rng.choice(cand) if rng.random()<.75 else 0
        par.append(p);hh.append(hh[p]+1)
    pool=[]
    for h in range(1,5):
        row=[v for v in range(np) if hh[v]==h]
        pool+=list(combinations(row,2))+list(combinations(row,3))
    if not pool:return None
    if rng.random()<.55:
        # Exact one-ternary / several-binary cases.
        ts=[s for s in pool if len(s)==3];bs=[s for s in pool if len(s)==2]
        if not ts or not bs:return None
        sinks=[rng.choice(ts)]+[rng.choice(bs) for _ in range(rng.randint(0,maxs-1))]
    else:
        sinks=[rng.choice(pool) for _ in range(rng.randint(1,maxs))]
    g=Instance(par,sinks)
    return g if g.valid else None

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--trials',type=int,default=20000)
    ap.add_argument('--seed',type=int,default=1325844)
    args=ap.parse_args();rng=random.Random(args.seed)
    counts=dict(graphs=0,gates=0,one_exposed=0,single_graphs=0,
                one_exposed_both_ordinary_fail=0,critical=0,
                critical_bad=0,critical_empty=0,critical_ancestry=0,
                fixed_binary_fail=0,ordinary_fail=0)
    witnesses={}
    def save(key,g,parents,b,st=None):
        if key not in witnesses:
            witnesses[key]=(g.par,g.sinks,tuple(parents),b,st)
            print('WITNESS',key,witnesses[key],flush=True)
    examples=[Instance([-1,0,0,0],[(1,2,3)]),
              Instance([-1,0,0,0,0,1,1,2,3,4],[(5,7,8),(6,9)])]
    for trial in range(args.trials+len(examples)):
        g=examples[trial] if trial<len(examples) else random_instance(rng,12,8)
        if g is None or not g.valid:continue
        counts['graphs']+=1
        if sum(len(s)==3 for s in g.sinks)==1:counts['single_graphs']+=1
        for _ in range(3):
            parents=[rng.choice(s) for s in g.sinks]
            b=rng.randrange(1,g.n);base,variables,F=g.choices(parents,b)
            counts['gates']+=1
            # One exposed theorem, also when the other ternaries have
            # already received literal states and happen to be protected.
            for j,(z,p,q,w) in enumerate(variables):
                M=set(base)
                for i,(t,_,a,c) in enumerate(variables):
                    if i!=j:M|=rng.choice(({t,a},{t,c},{a,c}))
                if not g.exposed(M,z):continue
                counts['one_exposed']+=1
                good=[g.drs(M|s) for s in ({z,q},{z,w},{q,w})]
                assert any(good),(g.par,g.sinks,parents,b,M,z,good)
                if not good[0] and not good[1]:
                    counts['one_exposed_both_ordinary_fail']+=1
                    save('one_exposed_needs_drop',g,parents,b,z)
            # Exact finite state frontier with fixed binary marks. In small
            # cases enumerate every state; larger cases sample, never infer
            # nonexistence from samples.
            if len(variables)<=5:states=list(g.literal_states(base,variables))
            else:
                states=[]
                for _ in range(25):
                    st=tuple(rng.randrange(3) for _ in variables);M=set(base)
                    for a,(z,_,q,w) in zip(st,variables):M|=({z,q},{z,w},{q,w})[a]
                    states.append((st,M))
            feasible=False;ordinary=False
            for st,M in states:
                good=g.drs(M);feasible|=good;ordinary|=good and 2 not in st
                M=g.max_marks(M,F,base)
                if not g.clause_ok(M):continue
                counts['critical']+=1
                omitted=[(z,p,q,w) for z,p,q,w in variables if z not in M]
                crit=[(x,y) for z,p,q,w in omitted for x,y in g.crit(z,p,q,w)]
                cert=all(g.separated(M,x,y) for x,y in crit)
                assert cert==g.drs(M),(g.par,g.sinks,parents,b,st,M,crit)
                if not crit:counts['critical_empty']+=1
                if omitted and all(g.lca_depth(p,q)>g.lca_depth(q,w) or
                                   g.lca_depth(p,w)>g.lca_depth(q,w)
                                   for z,p,q,w in omitted):
                    counts['critical_ancestry']+=1;assert cert
                    save('ancestry_only_drop',g,parents,b,st)
                if not cert:
                    counts['critical_bad']+=1
                    save('fulfilled_clauses_need_critical_check',g,parents,b,st)
            if len(variables)<=5:
                if not ordinary:
                    counts['ordinary_fail']+=1
                    save('all_ordinary_fail',g,parents,b)
                if not feasible:
                    counts['fixed_binary_fail']+=1
                    save('fixed_binary_all_states_fail',g,parents,b)
    print('COUNTS',counts,flush=True)
    assert counts['one_exposed']>0 and counts['critical']>0
    print('PASS exact new theorem checks; frontier witnesses are scoped to literal fixed-binary states')

if __name__=='__main__':main()
