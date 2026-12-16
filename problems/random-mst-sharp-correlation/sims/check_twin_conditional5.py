#!/usr/bin/env python3
"""Exact independent check of the deterministic paired-weight schedule theorem.
Each case fixes all external edges, all low/high focal times, and the optional
root edge. Direct Kruskal on every independent sign assignment is compared
with the uncolored schedule. This is a regression, not the general proof.
"""
from fractions import Fraction as F
from itertools import permutations, product, combinations
from random import Random
from collections import Counter

class DSU:
    def __init__(self,n): self.p=list(range(n))
    def root(self,a):
        while self.p[a]!=a: a=self.p[a]
        return a
    def join(self,a,b):
        a,b=self.root(a),self.root(b)
        if a==b: return False
        self.p[b]=a
        return True

# Events: (0,a,0) low, (1,a,0) high, (2,a,b) external, (3,0,0) direct.
def actual(n, N, schedule, coins):
    d=DSU(n+2); u,v=n,n+1
    S=[0]*n; U=V=0; a_count=[0]*n
    for k,a,b in schedule:
        if k<2:
            sign=coins[a] ^ bool(k)
            if d.join(u if sign else v,a):
                S[a]+=1 if sign else -1
                U+=sign; V+=not sign; a_count[a]+=1
        elif k==2: d.join(a,b)
        else:
            if d.join(u,v): U+=1;V+=1
    assert U>=1 and V>=1 and all(d.root(i)==d.root(u) for i in range(n+2))
    return S,U,V,a_count

# Each tuple lists (terminal label or -1 direct, group of birth labels hit,
# all birth groups, previous number of low tests, previous marked mergers,
# low-test stop vs forced final stop).  The candidate low stops and final
# stop form all non-external stopping possibilities.
def uncolored(n,schedule):
    d=DSU(n); g={i:set() for i in range(n)}; t=m=0; out=[]
    def current(): return tuple(frozenset(g[i]) for i in g if g[i])
    for k,a,b in schedule:
        if k==2:
            x,y=d.root(a),d.root(b)
            if x!=y:
                m+=bool(g[x]) and bool(g[y]);g[x]|=g.pop(y);d.join(x,y)
        elif k==0:
            x=d.root(a)
            if not g[x]: g[x].add(a)
            else:
                out.append((a,frozenset(g[x]),current(),t,m,True));t+=1
        elif k==1:
            x=d.root(a); assert g[x]
            out.append((a,frozenset(g[x]),current(),t,m,False));break
        else:
            out.append((-1,frozenset(),current(),t,m,False));break
    assert out and not out[-1][-1]
    return out

def H(p,r,w): return sum(p**(w-1-j)*r**j for j in range(w))

def check(n,N,schedule,full=True):
    m=len(N); C=1<<m
    rows=[]
    for bits in product((False,True),repeat=m):
        rows.append(actual(n,N,schedule,dict(zip(N,bits))))
    events=uncolored(n,schedule)
    W=F(0); K=Counter(); c=Counter()
    for b,G,groups,t,q,low in events:
        f=F(1,2**(t+q+low))
        assert q==sum(len(h)-1 for h in groups)
        W+=f*(len(G) if b>=0 else 1)
        if b<0: continue
        for a in G: K[a,b]+=f
        if full:
            births=set().union(*groups)
            for k in range(2,m+1,2):
                for A0 in combinations(N,k):
                    A=set(A0)
                    if b in A and A-{b}<=births and all(len((A-{b})&h)%2==(h==G) for h in groups): c[A0]+=f
    assert 0<W<=1
    assert F(sum((u-v)**2-(u+v-2) for _,u,v,_ in rows),C)==2*(1-W)
    for a in N:
        for b in N:
            assert F(sum(S[a]*S[b] for S,_,_,_ in rows),C)==(F(sum(A[a] for _,_,_,A in rows),C) if a==b else 0)-K[a,b]-K[b,a]
    if full:
        for k in range(1,m+1):
            for A in combinations(N,k):
                s=0
                for S,_,_,_ in rows:
                    v=1
                    for a in A: v*=S[a]
                    s+=v
                assert F(s,C)==-c[A]
        for p in (F(1,4),F(2,5)):
            r=1-p; payoff=F(0)
            for b,G,groups,t,q,low in events:
                h=F(1)
                for g in groups:
                    if b<0 or g!=G: h*=p**len(g)+r**len(g)
                if b>=0: h*=H(p,r,len(G))
                payoff+=h*F(1,2**(t+low))
            assert 0<payoff<=1 and (payoff==1)==(W==1)
            lhs=sum((2*p)**(u-1)*(2*r)**(v-1) for _,u,v,_ in rows)/C
            rhs=1+(p-r)**2/(4*p*r)*(1-payoff)
            assert lhs==rhs

def schedules(N,ext,direct):
    # Iterate all unconstrained edge-orderings, with two identical positions
    # per pair interpreted as low then high. Avoid duplicates via multiplicity.
    raw=[(0,a,0) for a in N]*2+[(2,a,b) for a,b in ext]+([(3,0,0)] if direct else [])
    mult=Counter(raw); keys=list(mult); l=len(raw); out=[]; seen=set()
    def gen():
        if len(out)==l: yield tuple(out);return
        for k in keys:
            if not mult[k]:continue
            v=k
            if k[0]==0 and mult[k]==1:v=(1,k[1],0)
            mult[k]-=1;out.append(v)
            yield from gen()
            out.pop();mult[k]+=1
    yield from gen()

def connected(n,N,ext,direct):
    d=DSU(n+2)
    for a,b in ext:d.join(a,b)
    for a in N:d.join(n,a);d.join(n+1,a)
    if direct:d.join(n,n+1)
    return len({d.root(i) for i in range(n+2)})==1

def random_schedule(N,ext,direct,rng):
    raw=[(0,a,0) for a in N]*2+[(2,a,b) for a,b in ext]+([(3,0,0)] if direct else [])
    rng.shuffle(raw); seen=set();out=[]
    for k,a,b in raw:
        if k==0 and a in seen:out.append((1,a,0))
        else:out.append((k,a,b))
        if k==0:seen.add(a)
    return out

def main():
    exact=0; rnd=0; rng=Random(520261207)
    # Every external graph and neighbor subset with at most two labels on
    # up to three external vertices; and all three-label orders with <=1
    # external edge (both direct-edge options).
    for n in range(4):
        pairs=list(combinations(range(n),2))
        for mask in range(1<<len(pairs)):
            ext=[e for i,e in enumerate(pairs) if mask>>i&1]
            for nmask in range(1<<n):
                N=[a for a in range(n) if nmask>>a&1]
                if len(N)>2 and len(ext)>1:continue
                for direct in (False,True):
                    if not connected(n,N,ext,direct):continue
                    for schedule in schedules(N,ext,direct):
                        check(n,N,schedule);exact+=1
    # Independent random schedules, with non-neighbor external vertices and
    # all higher moments plus two exact biased PGFs checked.
    while rnd<3500:
        n=rng.randrange(1,8);N=[i for i in range(n) if rng.random()<.75]
        ext=[e for e in combinations(range(n),2) if rng.random()<.38]
        direct=rng.randrange(2)
        if not connected(n,N,ext,direct):continue
        check(n,N,random_schedule(N,ext,direct,rng));rnd+=1
    print('PASS exact schedules',exact,'random schedules',rnd)
if __name__=='__main__':main()
