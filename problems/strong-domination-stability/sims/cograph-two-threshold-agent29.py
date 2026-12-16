#!/usr/bin/env python3
"""Polynomial cograph upward/mixed stability via consecutive two-threshold bounds.
Standard library; arbitrary exact nonnegative deletion weights.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations
import argparse, json, random


def cotree(adj):
    n=len(adj);nodes=[]
    def components(U,complement):
        unseen=set(U);out=[]
        while unseen:
            todo=[unseen.pop()];part=[]
            while todo:
                u=todo.pop();part.append(u)
                nb=(unseen-adj[u]) if complement else (unseen&adj[u])
                unseen-=nb;todo.extend(nb)
            out.append(part)
        return out
    def build(U):
        if len(U)==1:nodes.append(('leaf',U[0],None));return len(nodes)-1
        parts=components(U,False);kind='union'
        if len(parts)==1:parts=components(U,True);kind='join'
        if len(parts)==1:raise ValueError('not a cograph')
        children=[build(p) for p in parts];root=children[0]
        for v in children[1:]:nodes.append((kind,root,v));root=len(nodes)-1
        return root
    return nodes,build(list(range(n)))


def parent_state(kind,A,B):
    a,alpha=A;b,beta=B
    if not a:return B
    if not b:return A
    return (a+b,min(alpha+b,beta+a) if kind=='union' else min(alpha,beta))


def plus(A,B):
    return None if A is None or B is None else (A[0]+B[0],A[1]|B[1])


def best(A,B):
    if A is None:return B
    if B is None:return A
    return min(A,B)


class Solver:
    def __init__(self,adj,weights):
        self.adj=adj;self.weights=weights;self.nodes,self.root=cotree(adj);self.struct=[];self.pairs=[]
        for kind,a,b in self.nodes:
            states={};options=defaultdict(list)
            if kind=='leaf':states={(0,-1):((weights[a],1<<a),1),(1,0):((0,0),1)}
            else:
                for A,(wa,na) in self.struct[a].items():
                    for B,(wb,nb) in self.struct[b].items():
                        p=parent_state(kind,A,B);w=plus(wa,wb);old,c=states.get(p,(None,0))
                        states[p]=(best(old,w),c+na*nb);options[p].append((A,B))
            self.struct.append(states);self.pairs.append(options)

    def single(self,v,R,t,q):return self.lower(v,R,t,t,q)

    def lower(self,v,R,t,u,q):
        r,_=R;t=min(r,max(0,t));u=min(r,max(0,u));assert t<=u
        return self._lower(v,R,t,u,q)

    @lru_cache(None)
    def _lower(self,v,R,t,u,q):
        """(cheapest cost+mask, distinct count), tau(t)>=q-1, tau(u)>=q."""
        r,delta=R
        if R not in self.struct[v] or q>r:return None,0
        if q<=0:return self.struct[v][R]
        if u<=delta or (q>=2 and t<=delta):return None,0
        kind,a,b=self.nodes[v]
        if kind=='leaf':return self.struct[v][R] if r==1 and q==1 and u>=1 else (None,0)
        ans=None;count=0
        for A,B in self.pairs[v][R]:
            ar,alpha=A;br,beta=B;wa,na=self.struct[a][A];wb,nb=self.struct[b][B]
            if not ar:
                z,c=self.lower(b,B,t,u,q);w=plus(wa,z);c*=na
            elif not br:
                z,c=self.lower(a,A,t,u,q);w=plus(z,wb);c*=nb
            elif kind=='union':
                ta,ua=t-br,u-br;tb,ub=t-ar,u-ar;w=None
                for x in range(q):
                    y=q-1-x
                    w=best(w,plus(self.lower(a,A,ta,ua,x+1)[0],self.single(b,B,tb,y)[0]))
                    w=best(w,plus(self.single(a,A,ta,x)[0],self.lower(b,B,tb,ub,y+1)[0]))
                # Count the disjoint low-sum event, minus both-flat cases at q-1.
                c=0
                for x in range(ar+1):
                    exact=self.single(a,A,ta,x)[1]-self.single(a,A,ta,x+1)[1]
                    c+=exact*self.single(b,B,tb,max(0,q-1-x))[1]
                for x in range(max(0,q-1-br),min(ar,q-1)+1):
                    y=q-1-x
                    fa=self.single(a,A,ta,x)[1]-self.lower(a,A,ta,ua,x+1)[1]
                    fb=self.single(b,B,tb,y)[1]-self.lower(b,B,tb,ub,y+1)[1]
                    c-=fa*fb
            elif alpha<beta:
                z,c=self.lower(a,A,min(t,beta) if u>beta else t,u,q);w=plus(z,wb);c*=nb
            elif beta<alpha:
                z,c=self.lower(b,B,min(t,alpha) if u>alpha else t,u,q);w=plus(wa,z);c*=na
            elif q<=2:
                za,ca=self.lower(a,A,t,u,q);zb,cb=self.lower(b,B,t,u,q);w=plus(za,zb);c=ca*cb
            else:w,c=None,0
            assert c>=0 and ((w is None)==(c==0)),(v,R,t,u,q,A,B,w,c)
            ans=best(ans,w);count+=c
        return ans,count

    def upper(self,v,R,t,q):
        r,_=R;t=min(r,max(0,t));return self._upper(v,R,t,q)

    @lru_cache(None)
    def _upper(self,v,R,t,q):
        """Prior single-threshold upper-bound recurrence, for downward cost."""
        r,delta=R
        if R not in self.struct[v] or q<0:return None
        if q>=r or t<=delta or r==0 or t==0:return self.struct[v][R][0]
        kind,a,b=self.nodes[v]
        if kind=='leaf':return None
        ans=None
        for A,B in self.pairs[v][R]:
            ar,alpha=A;br,beta=B;wa,_=self.struct[a][A];wb,_=self.struct[b][B]
            if not ar:w=plus(wa,self.upper(b,B,t,q))
            elif not br:w=plus(self.upper(a,A,t,q),wb)
            elif kind=='union':
                w=None
                for x in range(q+1):w=best(w,plus(self.upper(a,A,t-br,x),self.upper(b,B,t-ar,q-x)))
            elif alpha<beta:
                w=self.upper(a,A,t,q)
                if t>beta:w=best(w,self.upper(a,A,beta,q-1))
                w=plus(w,wb)
            elif beta<alpha:
                w=self.upper(b,B,t,q)
                if t>alpha:w=best(w,self.upper(b,B,alpha,q-1))
                w=plus(wa,w)
            elif t<=alpha or q>=2:w=plus(wa,wb)
            else:w=best(plus(self.upper(a,A,t,q),wb),plus(wa,self.upper(b,B,t,q)))
            ans=best(ans,w)
        return ans

    def solve(self):
        n=len(self.adj);root=self.root;R0=next(R for R in self.struct[root] if R[0]==n)
        g=max(q for q in range(n+1) if self.single(root,R0,n,q)[1]);up=down=None;spectrum=defaultdict(Counter)
        for R in self.struct[root]:
            r,_=R;up=best(up,self.single(root,R,r,g+1)[0]);down=best(down,self.upper(root,R,r,g-1))
            counts=[self.single(root,R,r,q)[1] for q in range(r+2)]
            for q in range(r+1):spectrum[n-r][q]+=counts[q]-counts[q+1]
        return g,up,down,{k:{q:c for q,c in sorted(a.items()) if c} for k,a in sorted(spectrum.items())}


def brute_threshold(adj,live,t):
    r=live.bit_count();vs=[u for u in range(len(adj)) if live>>u&1]
    deg={u:sum(live>>v&1 for v in adj[u]) for u in vs}
    target=sum(1<<u for u in vs if r-1-deg[u]<t)
    cov={u:((1<<u)|sum(1<<v for v in adj[u] if live>>v&1 and deg[u]>=deg[v]))&target for u in vs}
    for k in range(r+1):
        for S in combinations(vs,k):
            c=0
            for u in S:c|=cov[u]
            if c==target:return k
    raise AssertionError('no cover')


def brute(adj,weights):
    n=len(adj);full=(1<<n)-1;g=brute_threshold(adj,full,n);up=down=None;spectrum=defaultdict(Counter)
    for T in range(1<<n):
        H=full^T;r=H.bit_count();v=brute_threshold(adj,H,r);w=(sum(weights[x] for x in range(n) if T>>x&1),T)
        spectrum[n-r][v]+=1
        if v>g:up=best(up,w)
        if v<g:down=best(down,w)
    return g,up,down,{k:dict(sorted(a.items())) for k,a in sorted(spectrum.items())}


def random_cograph(n,rng):
    adj=[set() for _ in range(n)]
    def gen(U):
        if len(U)<2:return
        rng.shuffle(U);k=rng.randrange(1,len(U));a,b=U[:k],U[k:];gen(a);gen(b)
        if rng.randrange(2):
            for u in a:
                for v in b:adj[u].add(v);adj[v].add(u)
    gen(list(range(n)));return adj


def self_test():
    rng=random.Random(29122026);cases=pair_cases=residuals=0
    def check(adj,weights,extra=False):
        nonlocal cases,pair_cases,residuals
        solver=Solver(adj,weights);r=solver.solve();truth=brute(adj,weights)
        assert r==truth,(adj,weights,r,truth)
        cases+=1;residuals+=1<<len(adj)
        if extra:
            n=len(adj);full=(1<<n)-1;groups=defaultdict(list)
            for T in range(1<<n):
                live=full^T;m=live.bit_count();delta=min((m-1-sum(live>>v&1 for v in adj[u]) for u in range(n) if live>>u&1),default=-1)
                prof=[brute_threshold(adj,live,t) for t in range(m+1)]
                groups[(m,delta)].append((prof,(sum(weights[u] for u in range(n) if T>>u&1),T)))
            for R,entries in groups.items():
                m,_=R
                for t in range(m+1):
                    for u in range(t,m+1):
                        for q in range(m+2):
                            good=[w for p,w in entries if p[t]>=q-1 and p[u]>=q]
                            pred=(min(good) if good else None,len(good))
                            actual=solver.lower(solver.root,R,t,u,q)
                            assert pred==actual,(R,t,u,q,pred,actual)
                            pair_cases+=1
        solver._lower.cache_clear();solver._upper.cache_clear()
    for n in range(1,6):
        E=list(combinations(range(n),2))
        for mask in range(1<<len(E)):
            adj=[set() for _ in range(n)]
            for i,(u,v) in enumerate(E):
                if mask>>i&1:adj[u].add(v);adj[v].add(u)
            try:cotree(adj)
            except ValueError:continue
            check(adj,[rng.randrange(10) for _ in range(n)],n<=4)
    print('exhaustive cographs',cases,'residuals',residuals,'pair queries',pair_cases,flush=True)
    for _ in range(100):
        n=rng.randrange(6,11);check(random_cograph(n,rng),[rng.randrange(10) for _ in range(n)],extra=True)
    print('all cographs',cases,'residuals',residuals,'pair queries',pair_cases,flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--adjacency');p.add_argument('--weights');p.add_argument('--self-test',action='store_true');a=p.parse_args()
    if a.self_test:self_test()
    else:
        adj=[set(x) for x in json.loads(a.adjacency)];w=json.loads(a.weights) if a.weights else [1]*len(adj)
        print(json.dumps(Solver(adj,w).solve(),indent=2))
