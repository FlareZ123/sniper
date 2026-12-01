#!/usr/bin/env python3
"""Polynomial minimum-cost witness counts for cograph strong-domination stability."""
from collections import defaultdict
from functools import lru_cache
from importlib import import_module
from itertools import combinations
import argparse, json, random

base=import_module('cograph-two-threshold-agent29')
# A value is (minimum cost, multiplicity at that cost, witness deletion mask).

def product(A,B):
    if A is None or B is None:return None
    return A[0]+B[0],A[1]*B[1],A[2]|B[2]


def signed_union(positive,negative=()):
    """All terms are subsets of the union; signed indicator identity holds."""
    P=[x for x in positive if x is not None]
    if not P:return None
    m=min(x[0] for x in P)
    count=sum(x[1] for x in P if x[0]==m)
    mask=min(x[2] for x in P if x[0]==m)
    for x in negative:
        if x is not None:
            assert x[0]>=m
            if x[0]==m:count-=x[1]
    assert count>0
    return m,count,mask


class Solver:
    def __init__(self,adj,weights):
        self.adj=adj;self.weights=weights;self.nodes,self.root=base.cotree(adj);self.struct=[];self.pairs=[]
        for kind,a,b in self.nodes:
            opts=defaultdict(list)
            if kind=='leaf':states={(0,-1):(weights[a],1,1<<a),(1,0):(0,1,0)}
            else:
                terms=defaultdict(list)
                for A,wa in self.struct[a].items():
                    for B,wb in self.struct[b].items():
                        p=base.parent_state(kind,A,B);terms[p].append(product(wa,wb));opts[p].append((A,B))
                states={p:signed_union(xs) for p,xs in terms.items()}
            self.struct.append(states);self.pairs.append(opts)

    def lower(self,v,R,t,u,q):
        r,_=R;t=min(r,max(0,t));u=min(r,max(0,u));assert t<=u
        return self._lower(v,R,t,u,q)

    def lo(self,v,R,t,q):return self.lower(v,R,t,t,q)

    @lru_cache(None)
    def _lower(self,v,R,t,u,q):
        r,d=R;W=self.struct[v].get(R)
        if W is None or q>r:return None
        if q<=0:return W
        if u<=d or (q>=2 and t<=d):return None
        kind,a,b=self.nodes[v]
        if kind=='leaf':return W if q==1 and u>=1 and r==1 else None
        terms=[]
        for A,B in self.pairs[v][R]:
            ar,alpha=A;br,beta=B;wa=self.struct[a][A];wb=self.struct[b][B]
            if not ar:z=product(wa,self.lower(b,B,t,u,q))
            elif not br:z=product(self.lower(a,A,t,u,q),wb)
            elif kind=='union':
                ta,ua=t-br,u-br;tb,ub=t-ar,u-ar;pos=[];neg=[]
                for x in range(q):
                    y=q-1-x;pa=self.lower(a,A,ta,ua,x+1);pb=self.lower(b,B,tb,ub,y+1)
                    pos.extend((product(pa,self.lo(b,B,tb,y)),product(self.lo(a,A,ta,x),pb)))
                    neg.append(product(pa,pb))
                    if x+1<q:neg.append(product(self.lo(a,A,ta,x+1),self.lo(b,B,tb,y)))
                z=signed_union(pos,neg)
            elif alpha<beta:z=product(self.lower(a,A,min(t,beta) if u>beta else t,u,q),wb)
            elif beta<alpha:z=product(wa,self.lower(b,B,min(t,alpha) if u>alpha else t,u,q))
            elif q<=2:z=product(self.lower(a,A,t,u,q),self.lower(b,B,t,u,q))
            else:z=None
            terms.append(z)
        return signed_union(terms)

    def upper(self,v,R,t,u,q):
        r,_=R;t=min(r,max(0,t));u=min(r,max(0,u));assert t<=u
        return self._upper(v,R,t,u,q)

    def hi(self,v,R,t,q):
        r,d=R;t=min(r,max(0,t));W=self.struct[v].get(R)
        if W is None or q<0:return None
        if q==0:return W if t==0 or t<=d else None
        return self.upper(v,R,0,t,q)

    def strict_upper(self,v,R,t,u,q,beta):
        if u<=beta:return self.upper(v,R,t,u,q)
        if t<=beta:
            return signed_union([self.upper(v,R,t,u,q),self.hi(v,R,beta,q-1)],
                                [self.upper(v,R,beta,u,q)])
        return signed_union([self.hi(v,R,t,q-1),self.hi(v,R,beta,q-2)],
                            [self.upper(v,R,beta,t,q-1)])

    @lru_cache(None)
    def _upper(self,v,R,t,u,q):
        r,d=R;W=self.struct[v].get(R)
        if W is None or q<=0:return None
        if q>r or r==0 or u<=d:return W
        kind,a,b=self.nodes[v]
        if kind=='leaf':return W if int(t>0)<=q-1 and int(u>0)<=q else None
        terms=[]
        for A,B in self.pairs[v][R]:
            ar,alpha=A;br,beta=B;wa=self.struct[a][A];wb=self.struct[b][B]
            if not ar:z=product(wa,self.upper(b,B,t,u,q))
            elif not br:z=product(self.upper(a,A,t,u,q),wb)
            elif kind=='union':
                ta,ua=t-br,u-br;tb,ub=t-ar,u-ar;pos=[];neg=[]
                for x in range(q+1):
                    y=q-x;pa=self.upper(a,A,ta,ua,x);pb=self.upper(b,B,tb,ub,y)
                    pos.extend((product(pa,self.hi(b,B,ub,y)),product(self.hi(a,A,ua,x),pb)))
                    neg.append(product(pa,pb))
                    if x<q:neg.append(product(self.hi(a,A,ua,x),self.hi(b,B,ub,y-1)))
                z=signed_union(pos,neg)
            elif alpha<beta:z=product(self.strict_upper(a,A,t,u,q,beta),wb)
            elif beta<alpha:z=product(wa,self.strict_upper(b,B,t,u,q,alpha))
            elif q>=3:z=product(wa,wb)
            elif q==1 and t>alpha:z=None
            else:
                s=u if q==1 else t
                aa=self.hi(a,A,s,1);bb=self.hi(b,B,s,1)
                z=signed_union([product(aa,wb),product(wa,bb)],[product(aa,bb)])
            terms.append(z)
        return signed_union(terms)

    def solve(self):
        n=len(self.adj);root=self.root;R0=next(R for R in self.struct[root] if R[0]==n)
        g=max(q for q in range(n+1) if self.lo(root,R0,n,q) is not None)
        up=signed_union([self.lo(root,R,R[0],g+1) for R in self.struct[root]])
        down=signed_union([self.hi(root,R,R[0],g-1) for R in self.struct[root]])
        return g,up,down,signed_union([up,down])


def summarize(xs):
    if not xs:return None
    m=min(x[0] for x in xs);masks=[mask for w,mask in xs if w==m]
    return m,len(masks),min(masks)


def self_test():
    rng=random.Random(30122026);cases=residuals=queries=0
    def check(adj,weights,extra):
        nonlocal cases,residuals,queries
        solver=Solver(adj,weights);n=len(adj);full=(1<<n)-1;groups=defaultdict(list);up=[];down=[]
        g=base.brute_threshold(adj,full,n)
        for T in range(1<<n):
            live=full^T;r=live.bit_count();delta=min((r-1-sum(live>>v&1 for v in adj[u]) for u in range(n) if live>>u&1),default=-1)
            w=(sum(weights[u] for u in range(n) if T>>u&1),T);val=base.brute_threshold(adj,live,r)
            if val>g:up.append(w)
            if val<g:down.append(w)
            if extra:groups[(r,delta)].append(([base.brute_threshold(adj,live,t) for t in range(r+1)],w))
        pred=(g,summarize(up),summarize(down),summarize(up+down));actual=solver.solve();assert pred==actual,(adj,weights,pred,actual)
        if extra:
            for R,entries in groups.items():
                r,_=R
                for t in range(r+1):
                    for u in range(t,r+1):
                        for q in range(r+2):
                            for f,condition in [(solver.lower,lambda p:p[t]>=q-1 and p[u]>=q),(solver.upper,lambda p:p[t]<=q-1 and p[u]<=q)]:
                                pred=summarize([w for p,w in entries if condition(p)]);actual=f(solver.root,R,t,u,q)
                                assert pred==actual,(adj,weights,R,t,u,q,f.__name__,pred,actual)
                                queries+=1
        cases+=1;residuals+=1<<n;solver._lower.cache_clear();solver._upper.cache_clear()
    for n in range(1,6):
        E=list(combinations(range(n),2))
        for mask in range(1<<len(E)):
            adj=[set() for _ in range(n)]
            for i,(u,v) in enumerate(E):
                if mask>>i&1:adj[u].add(v);adj[v].add(u)
            try:base.cotree(adj)
            except ValueError:continue
            check(adj,[rng.randrange(4) for _ in range(n)],n<=4)
    print('exhaustive',cases,residuals,queries,flush=True)
    for _ in range(50):
        n=rng.randrange(6,10);check(base.random_cograph(n,rng),[rng.randrange(4) for _ in range(n)],True)
    print('total',cases,residuals,queries,flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--adjacency');p.add_argument('--weights');p.add_argument('--self-test',action='store_true');a=p.parse_args()
    if a.self_test:self_test()
    else:
        adj=[set(x) for x in json.loads(a.adjacency)];w=json.loads(a.weights) if a.weights else [1]*len(adj)
        print(json.dumps(Solver(adj,w).solve(),indent=2))
