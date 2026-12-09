#!/usr/bin/env python3
"""Diagnostics for proxy rank-3 realization and uniform catalyst lemma.
The theorem's guaranteed seed pool is larger than these small diagnostic pools.
"""
from collections import defaultdict,deque
from itertools import combinations
from random import Random
import time

def eval_circuit(n,gates,S):
    z=[i in S for i in range(n)]
    for op,a,b in gates:z.append((z[a] and z[b]) if op=='and' else (z[a] or z[b]))
    return z[-1]

def proxies(n,gates):
    # labels [0,n) shared inputs, other labels owned by one copy
    owner=list(range(n));unary=[];tri=[]
    def new(i):owner.append(i);return len(owner)-1
    for i in range(n):
        lab=list(range(n))
        for op,a,b in gates:
            h=new(i);u,v=lab[a],lab[b]
            if op=='or':unary.extend([(u,h),(v,h)])
            else:
                p,q=new(i),new(i);unary.extend([(u,p),(v,q)]);tri.append((p,q,h))
            lab.append(h)
        unary.append((lab[-1],i))
    return owner,unary,tri

def quotient_closure(owner,unary,tri,S):
    X=set(S)
    while True:
        Y=X|{b for a,b in unary if a in X}
        for t in tri:
            if len(X.intersection(t))>=2:Y.update(t)
        if Y==X:return X
        X=Y

def cycle_ports(owner,unary,tri,L=3):
    specs=[(a,a,b) for a,b in unary]+list(tri)
    num=[0]*len(owner)
    for t in specs:
        for a in t:num[a]+=1
    comps=[];ports=[];E=[];nv=0
    for c in num:
        sz=max(3,L*max(1,c));v=list(range(nv,nv+sz));nv+=sz
        comps.append(v);ports.append(iter(v[::L][:c]));E.extend((v[j],v[(j+1)%sz]) for j in range(sz))
    E.extend(tuple(next(ports[a]) for a in t) for t in specs)
    return nv,E,comps

def closure(n,E,S):
    A=set(S);adj=[[] for _ in range(n)];rem=[0]*len(E)
    for j,e in enumerate(E):
        for v in e:adj[v].append(j)
        rem[j]=sum(v not in A for v in e)
    todo=deque(j for j,r in enumerate(rem) if r==1)
    while todo:
        j=todo.popleft()
        if rem[j]!=1:continue
        v=next(v for v in E[j] if v not in A);A.add(v)
        for i in adj[v]:
            rem[i]-=1
            if rem[i]==1:todo.append(i)
    return A

def incidence(n,E):
    a=[[] for _ in range(n+len(E))]
    for j,e in enumerate(E):
        for v in e:a[v].append(n+j);a[n+j].append(v)
    return a

def short_cycle(a,g):
    # A cycle of length < g has an edge whose endpoints are linked by a
    # path of length <= g-2 after deleting that edge. BFS truncated.
    for u,nb in enumerate(a):
        for v in nb:
            if v<u:continue
            seen={u};Q=deque([(u,0)])
            while Q:
                x,d=Q.popleft()
                if d>=g-2:continue
                for y in a[x]:
                    if x==u and y==v:continue
                    if y==v:return True
                    if y not in seen:seen.add(y);Q.append((y,d+1))
    return False

class Catalyst:
    def __init__(self,r,g,s):
        s+=(-(s-1))%(r-2)
        self.r=r;self.g=g;self.s=s;self.E=[];self.n=s
        self.adj=defaultdict(set);self.cap={i:r-1 for i in range(s)};self.avail=set(range(s))
        groups=[{i} for i in range(s)]
        while len(groups)>1:
            batch=groups[:r-1];groups=groups[r-1:]
            pars=[min(x&self.avail) for x in batch]
            v=self.force(pars);groups.append(set.union(*batch,{v}))
    def force(self,pars):
        assert len(set(pars))==self.r-1
        v=self.n;self.n+=1;e=tuple(pars)+(v,);j=-1-len(self.E);self.E.append(e)
        for u in e:self.adj[u].add(j);self.adj[j].add(u)
        for u in pars:
            self.cap[u]-=1
            if self.cap[u]==0:self.avail.remove(u)
        self.cap[v]=self.r-1;self.avail.add(v)
        return v
    def ball(self,u,d):
        seen={u};front={u}
        for _ in range(d):
            front={v for x in front for v in self.adj[x]}-seen;seen|=front
            if not front:break
        return seen
    def extend(self,N):
        while self.n<N:
            cand=set(self.avail);pars=[]
            for i in range(self.r-1):
                assert cand,('diagnostic seed pool too small',self.r,self.g,self.s,self.n)
                u=min(cand);pars.append(u);cand-=self.ball(u,self.g-1)
            self.force(pars)
    def pack(self,M):
        cand=set(range(self.n));out=[]
        while cand and len(out)<M:
            u=min(cand);out.append(u);cand-=self.ball(u,self.g-1)
        return out

def test():
    rng=Random(141205);start=time.monotonic();checks=0;lit=0
    for _ in range(90):
        n=rng.choice([2,3]);gates=[]
        for j in range(rng.randint(1,4)):
            a,b=rng.sample(range(n+j),2);gates.append((rng.choice(['and','or']),a,b))
        owner,U,T=proxies(n,gates);N=len(owner)
        opt=min(len(S) for k in range(n+1) for S in combinations(range(n),k) if eval_circuit(n,gates,S))
        for k in range(opt+1):
            for S in combinations(range(N),k):
                X=quotient_closure(owner,U,T,S)
                if len(X)==N:assert eval_circuit(n,gates,{owner[i] for i in S})
                if k<opt:assert len(X)<N
                checks+=1
        V,E,comps=cycle_ports(owner,U,T,3);assert max(map(len,incidence(V,E)))<=3
        assert not short_cycle(incidence(V,E),6)
        for _ in range(10):
            S={rng.randrange(N) for _ in range(rng.randrange(5))};actual=closure(V,E,[comps[i][0] for i in S]);want=quotient_closure(owner,U,T,S)
            assert actual==set().union(*(set(comps[i]) for i in want))
            lit+=1
        for k in range(n+1):
            for S in combinations(range(n),k):
                if eval_circuit(n,gates,S):assert len(closure(V,E,[comps[i][0] for i in S]))==V
    print('proxy exhaustive seed checks',checks,'literal closures',lit,'seconds',round(time.monotonic()-start,2),flush=True)
    for r,g,s in [(3,6,40),(3,8,90),(4,6,90),(4,8,180),(5,6,150)]:
        n=2;gates=[('and',0,1)];owner,U,T=proxies(n,gates);V,E,comps=cycle_ports(owner,U,T,max(3,g//2))
        copies=2;M=copies*sum(r-len(e) for e in E);cat=Catalyst(r,g,s);cat.extend(max(cat.n,M*20))
        ports=cat.pack(M)
        while len(ports)<M:cat.extend(cat.n*2);ports=cat.pack(M)
        z=cat.n;P=iter(ports);F=list(cat.E)
        for j in range(copies):
            for e in E:F.append(tuple(v+z+j*V for v in e)+tuple(next(P) for _ in range(r-len(e))))
        N=z+copies*V;A=incidence(N,F)
        assert all(len(e)==r for e in F) and max(map(len,A))<=r+1 and not short_cycle(A,g)
        seed=set(range(cat.s))|{z+j*V+comps[i][0] for j in range(copies) for i in (0,1)}
        assert len(closure(N,F,seed))==N
        # Any literal seed pattern has original closure contained in relaxed
        # closure separately in each copy (including when catalyst seeds absent).
        for _ in range(10):
            S={rng.randrange(N) for _ in range(12)};X=closure(N,F,S)
            for j in range(copies):
                off=z+j*V;rel=closure(V,E,{x-off for x in S if off<=x<off+V})
                assert {x-off for x in X if off<=x<off+V}<=rel
        print('catalyst',r,g,'seeds',cat.s,'ports',M,'vertices',N,'PASS',flush=True)
    print('PASS seconds',round(time.monotonic()-start,2))
if __name__=='__main__':test()
