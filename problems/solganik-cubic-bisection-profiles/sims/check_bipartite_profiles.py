#!/usr/bin/env python3
"""Independent small-child census and literal all-order bipartite construction replay."""
from itertools import combinations, product
from random import Random

def graph(n, edges):
    adj = [set() for _ in range(n)]
    for u,v in edges:
        assert u != v and v not in adj[u]
        adj[u].add(v); adj[v].add(u)
    return adj

def profile(adj, red, p):
    assert p in red
    s = h = 0
    unseen = set(range(len(adj)))
    while unseen:
        u = min(unseen); color = u in red
        comp = {u}; stack = [u]
        while stack:
            v = stack.pop()
            neighbors = {w for w in adj[v] if (w in red)==color}
            if len(neighbors)>2:
                return None
            for w in neighbors-comp:
                comp.add(w); stack.append(w)
        if len(comp)>3 or sum(len(adj[v]&comp) for v in comp)!=2*(len(comp)-1):
            return None
        unseen -= comp
        if p in comp:
            s = len(comp)
        elif len(comp)==3:
            h += 1 if color else -1
    return (s,2*len(red)-len(adj),h)

def subdivide(n, edges, uv):
    a,b = uv
    return graph(n+1,[e for e in edges if set(e)!=set(uv)]+[(a,n),(b,n)]),n

K1 = {(1,-1,-1),(1,1,0),(3,1,0)}
K2 = {(1,-1,-1),(1,1,1),(2,1,0)}
K3 = {(1,-1,0),(1,1,1),(2,1,0),(3,1,0)}
children = [
    (*subdivide(4,list(combinations(range(4),2)),(0,1)),K1),
    (*subdivide(6,list(product(range(3),range(3,6))),(0,3)),K2),
    (*subdivide(6,list(combinations(range(3),2))+list(combinations(range(3,6),2))+[(i,i+3) for i in range(3)],(0,3)),K3),
    (graph(7,[(0,1),(0,2),(1,2),(1,3),(2,4)]+[e for e in combinations(range(3,7),2) if e!=(3,4)]),0,K3)
]
witnesses=[]
for adj,p,K in children:
    assert len(adj[p])==2 and all(len(a)==3 for i,a in enumerate(adj) if i!=p)
    actual={}
    for mask in range(1<<len(adj)):
        if mask>>p&1:
            red={i for i in range(len(adj)) if mask>>i&1}
            x=profile(adj,red,p)
            if x is not None: actual[x]=red
    assert set(actual)==K,(actual,K)
    witnesses.append(actual)
print("four exact source child profiles reproduced")

def counts(r,b,z,d,h):
    assert r+1-b==3*z and r>=0 and b>=0
    k=z+(d-1)//2
    x=max(k,0); y=max(-k,0)
    a=max(k-h,0); c=max(h-k,0)
    assert 0<=x<=r and 0<=y<=b and 0<=a<=r-x and 0<=c<=b-y
    assert d==1-2*z+2*(x-y) and h==x-y-a+c
    return x,y,a,c

arith=0
for r in range(301):
    for b in range(301):
        if (r+1-b)%3: continue
        z=(r+1-b)//3
        for d,h in [(1,0),(1,1),(-1,-1)]:
            counts(r,b,z,d,h); arith+=1
print("integer boundary/interval checks:",arith)

def assemble(n,edges,A,p,types,d,h):
    X=graph(n,edges); assert p in A and len(X[p])==2
    assert all(len(v) in (2,3) for v in X)
    assert all((u in A)!=(v in A) for u,v in edges)
    rp=[i for i in range(n) if i in A and i!=p and len(X[i])==2]
    bp=[i for i in range(n) if i not in A and len(X[i])==2]
    z=2*len(A)-n; x,y,a,c=counts(len(rp),len(bp),z,d,h)
    mode={}
    for ports,active,adjust in [(rp,x,a),(bp,y,c)]:
        for i,q in enumerate(ports): mode[q]=2 if i<active else 1 if i<active+adjust else 0
    assert len(types)==len(mode)
    E=list(edges); red=set(A); N=n
    for q,j in zip(sorted(mode),types):
        adj,root,K=children[j]
        m=mode[q]
        if m==0: ent=(1,1,0) if j==0 else (2,1,0); mono=False
        elif m==1: ent=(3,1,0) if j==0 else (1,1,1); mono=False
        elif j<2: ent=(1,-1,-1); mono=False
        else: ent=(2,1,0); mono=True
        cr=witnesses[j][ent]
        # bi means complement relative to q; mono means same root colour as q.
        if (q in A)!=mono: cr=set(range(len(adj)))-cr
        red.update(N+i for i in cr)
        E.extend((N+u,N+v) for u,a0 in enumerate(adj) for v in a0 if u<v)
        E.append((q,N+root)); N+=len(adj)
    Q=graph(N,E)
    assert all(len(a0)==(2 if i==p else 3) for i,a0 in enumerate(Q))
    assert profile(Q,red,p)==(1,d,h),(n,d,h,types,profile(Q,red,p))

rng=Random(31020261215)
total=0
# Even cycles and cubic bipartite prisms with arbitrary selected rung/edge deletions.
# Starting with a cycle guarantees connectedness; add random disjoint odd-offset chords.
for n in range(4,82,2):
    A=set(range(0,n,2))
    E=[(i,(i+1)%n) for i in range(n)]
    for _ in range(25):
        X=graph(n,E); free=set(range(n)); extra=[]
        pairs=[(u,v) for u in A for v in range(1,n,2) if v not in X[u]]
        rng.shuffle(pairs)
        cap=rng.randrange(n//2+1)
        for u,v in pairs:
            if len(extra)>=cap: break
            if u in free and v in free:
                extra.append((u,v)); free.remove(u); free.remove(v)
        if not free: continue
        p=rng.choice(sorted(free))
        As=A if p in A else set(range(n))-A
        types=[rng.randrange(4) for _ in range(len(free)-1)]
        for d,h in [(1,0),(1,1),(-1,-1)]:
            assemble(n,E+extra,As,p,types,d,h); total+=1
# Unequal bipartition classes: chains of K_{2,3} theta blocks joined by 2-edge switches.
# The single K_{2,3} case exercises b=0 or r=0 and z=±1 when applicable.
for p in range(2,5):
    for types in product(range(4),repeat=2):
        for d,h in [(1,0),(1,1),(-1,-1)]:
            assemble(5,list(product(range(2),range(2,5))),p and set(range(2,5)),p,types,d,h)
            total+=1
print("literal assembled graph/profile checks:",total)
