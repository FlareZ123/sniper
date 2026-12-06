#!/usr/bin/env python3
"""Exact finite-abelian subgroup capacity and degree-coded private paths.
Standard library only.  Subgroup enumeration is independent of the formula;
every constructed graph is checked on its literal labeled edges.
"""
from collections import Counter
from itertools import product
from math import prod, lcm
import random


def factor(n):
    p=2
    while p*p<=n:
        a=0
        while n%p==0: n//=p; a+=1
        if a: yield p,a
        p+=1
    if n>1: yield n,1


def partitions(n,cap=None):
    if n==0: yield ();return
    for a in range(min(n,n if cap is None else cap),0,-1):
        for b in partitions(n-a,a):yield (a,)+b


def types(s):
    fs=list(factor(s))
    for pp in product(*(list(partitions(a)) for p,a in fs)):
        yield tuple((p,b) for (p,a),bs in zip(fs,pp) for b in bs)


def divisors(n):
    return sorted(d for d in range(1,n+1) if n%d==0)


class Group:
    def __init__(self,tp):
        self.tp=tp;self.mod=tuple(p**b for p,b in tp)
        self.s=prod(self.mod);self.exp=lcm(*self.mod);self.zero=0
        self.el=list(product(*(range(m) for m in self.mod)))
        self.index={a:i for i,a in enumerate(self.el)}
        self.addtab=[[self.index[tuple((x+y)%m for x,y,m in zip(a,b,self.mod))]
                     for b in self.el] for a in self.el]
        self.basis=[self.index[tuple(int(i==j) for i in range(len(tp)))] for j in range(len(tp))]
        self.neg=[self.scale(self.exp-1,a) for a in range(self.s)]
        self.primes=sorted(set(p for p,b in tp))
        self.dv=divisors(self.exp)
        self.order=[next(d for d in self.dv if self.scale(d,a)==0) for a in range(self.s)]
    def add(self,a,b):return self.addtab[a][b]
    def scale(self,k,a):
        return self.index[tuple(k*x%m for x,m in zip(self.el[a],self.mod))]
    def sub(self,a,b):return self.add(a,self.neg[b])
    def extend(self,H,a):
        Q=set(H);b=a
        while b not in H:
            Q.update(self.add(x,b) for x in H);b=self.add(a,b)
        return frozenset(Q)
    def subgroup(self,gen):
        H=frozenset({0})
        for a in gen:H=self.extend(H,a)
        return H
    def subgroups(self):
        S={frozenset({0})};todo=list(S)
        while todo:
            H=todo.pop()
            for a in range(self.s):
                if a in H:continue
                K=self.extend(H,a)
                if K not in S:S.add(K);todo.append(K)
        return S
    def rank(self,H):
        # Dimension of p-torsion in each primary part, using direct counting.
        rs=[]
        for p in self.primes:
            m=sum(self.scale(p,x)==0 for x in H);r=0
            while m>1:assert m%p==0;m//=p;r+=1
            rs.append(r)
        return max(rs)
    def quotient_order(self,a,H):
        return next(d for d in self.dv if self.scale(d,a) in H)
    def quotient_exp(self,H):
        return next(d for d in self.dv if all(self.scale(d,a) in H for a in self.basis))
    def capacity(self,r,t):
        assert self.exp%t==0
        ff=dict(factor(t));out=1
        for p in self.primes:
            bs=[b for q,b in self.tp if q==p]+[0]*(r+1)
            S=sum(bs[:r]);B=bs[r];j=ff.get(p,0)
            out*=p**(S-max(0,j-B))
        return out
    def capacity_witness(self,r,t):
        assert r>=1 and self.exp%t==0
        ff=dict(factor(t));gens=[0]*r
        for p in self.primes:
            idx=[i for i,(q,b) in enumerate(self.tp) if q==p];bs=[self.tp[i][1] for i in idx]+[0]*(r+1)
            B=bs[r];j=ff.get(p,0)
            for i in range(min(r,len(idx))):
                a=self.basis[idx[i]]
                if i==0 and j>B:
                    a=self.scale(p**(j-B),a)
                    if B:a=self.sub(a,self.basis[idx[r]])
                gens[i]=self.add(gens[i],a)
        gens=[a for a in gens if a]
        H=self.subgroup(gens)
        assert len(H)==self.capacity(r,t) and self.quotient_exp(H)%t==0
        return H,gens


def chromatic(n,edges,subset):
    """Independent exact small-core chromatic solver by backtracking."""
    U=set(subset)
    if not U:return 0,{}
    adj={u:set() for u in U}
    for u,v in edges:
        if u in U and v in U:adj[u].add(v);adj[v].add(u)
    vs=sorted(U,key=lambda u:(-len(adj[u]),u))
    for k in range(1,len(U)+1):
        c={}
        def go(i):
            if i==len(vs):return True
            u=vs[i];bad={c[v] for v in adj[u] if v in c}
            for a in range(k):
                if a not in bad:
                    c[u]=a
                    if go(i+1):return True
                    del c[u]
            return False
        if go(0):return k,c
    raise AssertionError


def h_colors(n,edges,D,t):
    colors={};h=0
    for i in range(t):
        k,c=chromatic(n,edges,(v for v in range(n) if D[v]%t==i))
        colors.update(c);h=max(h,k)
    return h,colors


def witness(g,n,edges,degcode,k):
    """Use capacity formula and construct literal nonzero path labels."""
    coredeg=[0]*n
    for u,v in edges:coredeg[u]+=1;coredeg[v]+=1
    L=[g.s-1+(degcode[v]-coredeg[v]-(g.s-1))%g.s for v in range(n)]
    D=[a+b for a,b in zip(coredeg,L)]
    assert all(D[v]%g.s==degcode[v]%g.s for v in range(n))
    h={t:h_colors(n,edges,D,t) for t in g.dv}
    r=k-1
    t=next((t for t in g.dv if h[t][0]<=g.capacity(r,t)),None)
    if t is None:return False,0
    M,gen=g.capacity_witness(r,t)
    a=next(x for x in range(g.s) if g.quotient_order(x,M)==t)
    if len(M)==1:
        z=next(x for x in range(1,g.s));gen=[z];M=g.subgroup(gen)
        t=g.quotient_order(a,M)
        assert h[t][0]<=len(M)
    gen=list(dict.fromkeys(x for x in gen if x))
    if t==1:
        if len(M)==2:
            a=next(x for x in range(g.s) if x not in M);t=g.quotient_order(a,M)
            assert h[t][0]<=len(M)
        else:
            for z in gen.copy():
                rest=[x for x in gen if x!=z]
                if g.subgroup(rest)==M:gen=rest
            a=next(x for x in M if x and all(g.add(x,z) for z in gen))
    P=[a]+[g.add(a,z) for z in gen]
    assert len(set(P))==len(P) and 2<=len(P)<=k and 0 not in P
    # Shortest walks give explicit sums of generator differences.
    reps={0:[]};todo=[0]
    for m in todo:
        for z in gen:
            b=g.add(m,z)
            if b not in reps:reps[b]=reps[m]+[z];todo.append(b)
    assert set(reps)==set(M) and max(map(len,reps.values()))<=len(M)-1<=g.s-1
    cols=h[t][1];ms=sorted(M)
    target=[g.add(g.scale(D[v]%t,a),ms[cols[v]]) for v in range(n)]
    assert all(target[u]!=target[v] for u,v in edges)
    labels=[(u,v,a) for u,v in edges];nn=n
    for v in range(n):
        m=g.sub(target[v],g.scale(D[v],a));assert m in M
        first=[g.add(a,z) for z in reps[m]]+[a]*(L[v]-len(reps[m]))
        for x in first:
            y=next(y for y in P if g.add(x,y)!=target[v]);labels.extend([(v,nn,x),(nn,nn+1,y)]);nn+=2
    W=[0]*nn
    for u,v,x in labels:
        assert x in P;W[u]=g.add(W[u],x);W[v]=g.add(W[v],x)
    assert W[:n]==target and all(W[u]!=W[v] for u,v,x in labels)
    return True,len(labels)


def main():
    rng=random.Random(471203);stats=Counter()
    for s in range(3,65):
        for tp in types(s):
            g=Group(tp);rs=max(sum(q==p for q,b in tp) for p in g.primes)+1
            S=g.subgroups();stats['types']+=1;stats['subgroups']+=len(S)
            C={(r,t):0 for r in range(1,rs+1) for t in g.dv}
            for M in S:
                R=g.rank(M);T=g.quotient_exp(M)
                for r in range(max(1,R),rs+1):
                    for t in divisors(T):C[r,t]=max(C[r,t],len(M))
            for (r,t),cap in C.items():
                assert cap==g.capacity(r,t),(tp,r,t,cap,g.capacity(r,t))
                g.capacity_witness(r,t);stats['capacity']+=1
            for _ in range(8):
                n=rng.randrange(1,9);prob=rng.random();edges=[(u,v) for u in range(n) for v in range(u+1,n) if rng.random()<prob]
                D=[rng.randrange(s) for _ in range(n)];k=rng.randrange(2,rs+2)
                ans,ne=witness(g,n,edges,D,k)
                exact=any(h_colors(n,edges,D,t)[0]<=C[min(k-1,rs),t] for t in g.dv)
                assert ans==exact;stats['port_tests']+=1;stats['positive']+=ans;stats['edges']+=ne
    print(dict(stats));print('PASS independent subgroup maxima and literal private paths')

if __name__=='__main__':main()
