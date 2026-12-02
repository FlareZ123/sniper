#!/usr/bin/env python3
"""Literal checks of residue-augmented port-spine family (no dependencies)."""
from itertools import product

def make(q,L,r):
    adj=[];S=set();D=set();forts=[];P=set();oldports=[];oldends=[];names=[]
    def node(name):
        adj.append(set());names.append(name);return len(adj)-1
    def edge(a,b):adj[a].add(b);adj[b].add(a)
    def arm(p,tag):
        d=node(('d',tag));a=node(('l0',tag));b=node(('l1',tag))
        edge(p,d);edge(d,a);edge(d,b);D.add(d);forts.append({a,b})
    xs=[node(('x',b))for b in range(q+1)]
    for i in range(q):edge(xs[i],xs[i+1])
    S.add(xs[-1]);blockforts=[]
    for b in range(q):
        ss=[node(('s',b,i))for i in range(4)]
        pp=[node(('p',b,i))for i in range(4)];P.update(pp)
        w=[node(('w',b,i))for i in range(2)];y=node(('y',b));oldports.append(y)
        edge(xs[b],y);edge(y,w[0]);last=y;internal=[]
        for j in range(L-1):
            v=node(('z',b,j));edge(last,v);last=v;internal.append(v)
        edge(last,w[1]);edge(ss[0],ss[2]);edge(ss[1],ss[3])
        for i in range(4):
            edge(ss[i],pp[i]);edge(pp[i],w[i//2]);arm(pp[i],(b,i))
            oldends.append((b,ss[i]))
        S.update([pp[0],pp[2],w[0]])
        if b>0:S.add(y)
        blockforts.append(set(ss+w+internal))
    for j,(b,u) in enumerate(oldends[:r]):
        p=node(('new_p',j));s=node(('new_s',j));edge(u,p);edge(p,s);arm(p,('extra',j));S.add(s);P.add(p);blockforts[b].add(s)
    return adj,S,D,P,forts+blockforts,set(oldports),names

def close(adj,blue):
    blue=set(blue)
    while True:
        new=set()
        for v in blue:
            w=adj[v]-blue
            if len(w)==1:new.update(w)
        if not new:return blue
        blue.update(new)
def nh(adj,ss):return set(ss)|set().union(*(adj[v] for v in ss))
def fort(adj,F):return all(len(adj[v]&F)!=1 for v in range(len(adj))if v not in F)
def check(q,L,r):
    a,S,D,P,forts,ports,names=make(q,L,r);n=len(a);V=set(range(n));k=4*q+r
    assert n==(23+L)*q+1+5*r and max(map(len,a))==3
    assert len(S)==len(D)==len(P)==k
    C=close(a,S)
    assert all(v not in close(a,S-{v})for v in S)
    assert {v for v in C if a[v]-C}==P
    assert all(len(a[v]-C)==2 for v in P)
    assert all(x in C or any(s in close(a,(S-{s})|{x})for s in S)for x in V-S)
    assert all(fort(a,F)for F in forts)
    N=[nh(a,F)for F in forts]
    assert len(N)==k+q and sum(map(len,N))==len(set().union(*N))
    assert close(a,nh(a,D|ports))==V and len(D|ports)==k+q
    # Connected and bipartite iff L is even.
    todo=[0];color={0:0};bip=True
    while todo:
        v=todo.pop()
        for u in a[v]:
            if u not in color:color[u]=1-color[v];todo.append(u)
            elif color[u]==color[v]:bip=False
    assert len(color)==n and bip==(L%2==0)
    return n,len(V-S)
if __name__=='__main__':
    total=extensions=maxorder=0
    for q,L,r in product(range(1,11),(1,2,4,6),range(4)):
        n,e=check(q,L,r);total+=1;extensions+=e;maxorder=max(maxorder,n)
    print(f'PASS residue_instances={total} maximality_extensions={extensions} max_order={maxorder}')
