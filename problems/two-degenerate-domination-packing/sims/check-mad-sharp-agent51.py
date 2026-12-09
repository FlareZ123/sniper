#!/usr/bin/env python3
"""Finite regressions of the layered-orientation inequalities; not proof."""
from fractions import Fraction as F
from random import Random
from itertools import combinations

def analyse(adj, out, k):
    n=len(adj); V=set(range(n)); rem=V.copy(); layers=[]
    assert all(len(s)<=3 for s in out)
    for _ in range(k):
        A=set(); seen=set()
        for v in sorted(rem):
            if not (adj[v]&A or out[v]&seen):
                A.add(v); seen.update(out[v])
        layers.append(A); rem-=A
    B=V-rem; Q=min(layers,key=len); D=Q|set().union(*(out[v] for v in Q)); Z=B-D
    b,d=len(Z),len(D)
    assert (k-4)*d<=4*b
    assert all(out[v]&D for v in V-(B|D))
    i=[sum(v in out[u] for u in Z) for v in range(n)]
    o=[len(out[v]&Z) for v in range(n)]
    assert max(i,default=0)<=k
    incoming=sum(x*(x-1)//2+x*y for x,y in zip(i,o))
    assert 2*incoming<=3*(k+5)*b
    exception=sum(o[v]*(o[v]-1)//2 for v in B|D)
    assert exception<=3*(b+d)
    W={v for v in V-(B|D) if o[v]>=2}
    assert all(o[v]==2 for v in W)
    S=Z|D|W
    assert sum(len(adj[v]&S) for v in S)>=6*len(W)
    sq=[{v for v in Z if u!=v and (v in adj[u] or adj[u]&adj[v])} for u in Z]
    e=sum(map(len,sq))//2
    assert e<=3*b+incoming+exception+len(W)
    return b,d,e,len(W)

def random_graph(rng,n,p):
    adj=[set() for _ in range(n)];out=[set() for _ in range(n)]
    order=[(u,v) for u in range(n) for v in range(u+1,n)]
    rng.shuffle(order)
    for u,v in order:
        if rng.random()>=p:continue
        if rng.randrange(2):u,v=v,u
        if len(out[u])==3:u,v=v,u
        if len(out[u])==3:continue
        out[u].add(v);adj[u].add(v);adj[v].add(u)
    return adj,out

def exact_mad(adj):
    n=len(adj);ans=F(0)
    for mask in range(1,1<<n):
        S={v for v in range(n) if mask>>v&1}
        ans=max(ans,F(sum(len(adj[v]&S) for v in S),len(S)))
    return ans

def cascade(n,t):
    orig=t*n;hub=orig;adj=[set() for _ in range(orig+1)];out=[set() for _ in adj]
    for c in range(t):
        for x,y in combinations(range(c*n,(c+1)*n),2):
            w=len(adj);adj.append({x,y,hub});out.append({x,y,hub})
            for v in [x,y,hub]:adj[v].add(w)
    return adj,out

def main():
    rng=Random(51);cases=0
    for n in range(1,11):
        for _ in range(90):
            adj,out=random_graph(rng,n,rng.random())
            eps=6-exact_mad(adj)
            if eps<=0:continue
            for k in [5,6,9,20]:
                b,d,e,w=analyse(adj,out,k)
                assert eps*w<=(6-eps)*(b+d)
                assert 2*e+b<=(3*k+26+12/eps)*b+(4+12/eps)*d
                cases+=1
    for _ in range(600):
        n=rng.randrange(12,101);adj,out=random_graph(rng,n,rng.random())
        for k in [5,9,20]:analyse(adj,out,k);cases+=1
    for n in range(6,23):
        for t in range(1,5):
            adj,out=cascade(n,t)
            eps=F(6*(t*n+1),len(adj))
            for k in [5,9,20]:
                b,d,e,w=analyse(adj,out,k)
                assert eps*w<=(6-eps)*(b+d)
                assert 2*e+b<=(3*k+26+12/eps)*b+(4+12/eps)*d
                cases+=1
    print(f'{cases} layered-orientation cases passed')
if __name__=='__main__':main()
