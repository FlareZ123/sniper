#!/usr/bin/env python3
"""Finite diagnostics for forest amalgamation and overlapping directional slices.
No claim of an implementation of the MSO decision algorithm."""
from itertools import combinations, product
from collections import defaultdict, deque
import json

def shuffles(a,b):
    for slots in combinations(range(len(a)+len(b)),len(a)):
        slots=set(slots); ia=iter(a); ib=iter(b)
        yield tuple(next(ia) if k in slots else next(ib) for k in range(len(a)+len(b)))

def subseqs(a):
    for mask in range(1,1<<len(a)):
        yield tuple(x for i,x in enumerate(a) if mask>>i&1)

def restrict(a,b):
    b=set(b); return tuple(x for x in a if x in b)

def merge(a,b):
    """Independent gap-amalgamation of total orders agreeing on intersection."""
    common=set(a)&set(b)
    u=restrict(a,common); assert u==restrict(b,common)
    ai=bi=0; out=[]
    for x in u:
        while a[ai]!=x: out.append(a[ai]); ai+=1
        while b[bi]!=x: out.append(b[bi]); bi+=1
        out.append(x); ai+=1; bi+=1
    out.extend(a[ai:]);out.extend(b[bi:]);return tuple(out)

def topo(orders):
    vs=set().union(*map(set,orders)); adj={v:set() for v in vs}; deg={v:0 for v in vs}
    for seq in orders:
        for u,v in zip(seq,seq[1:]):
            if v not in adj[u]: adj[u].add(v);deg[v]+=1
    q=deque(v for v in vs if deg[v]==0);ans=[]
    while q:
        u=q.popleft();ans.append(u)
        for v in adj[u]:
            deg[v]-=1
            if deg[v]==0:q.append(v)
    return tuple(ans) if len(ans)==len(vs) else None

def amalgamation():
    cases=0
    for p,q,r in product(range(1,4),range(1,3),range(1,3)):
        A=tuple((0,i) for i in range(p)); B=tuple((1,i) for i in range(q)); C=tuple((2,i) for i in range(r))
        for a,b,aa,c in product(subseqs(A),subseqs(B),subseqs(A),subseqs(C)):
            for x,y in product(shuffles(a,b),shuffles(aa,c)):
                expected=(A,B,C,x,y)
                z=merge(merge(A,merge(B,x)),merge(C,y))
                assert len(z)==p+q+r and len(set(z))==len(z)
                assert all(restrict(z,t)==t for t in expected)
                zz=topo(expected)
                assert zz is not None and all(restrict(zz,t)==t for t in expected)
                cases+=1
    return cases

def make_graph(N):
    # exterior 0=l, 1=m, 2=r; central private c=3, heavy m--c
    edges=[]; k=4; paths=[]
    def path(u,v,mod):
        nonlocal k
        P=[u]+list(range(k,k+N))+[v];k+=N; paths.append(P)
        edges.extend((x,y,2,mod) for x,y in zip(P,P[1:]));return P
    A=path(0,3,0); B=path(3,2,0); C=path(0,1,1); D=path(1,2,2)
    edges.append((1,3,5,0))
    return k,edges,(A,B,C,D)

def bonds(N):
    n,edges,paths=make_graph(N);full=(1<<n)-1
    adj=[0]*n
    for u,v,w,i in edges:adj[u]|=1<<v;adj[v]|=1<<u
    def conn(S):
        R=S&-S; old=0
        while R!=old:
            old=R; todo=R
            while todo:
                bit=todo&-todo;todo-=bit;R|=adj[bit.bit_length()-1]&S
        return R==S
    observed=defaultdict(set)
    for S in range(1,full):
        if not(S&1) or S&4:continue
        cost=[0,0,0]
        for u,v,w,i in edges:
            if ((S>>u)^(S>>v))&1:cost[i]+=w
            if sum(cost)>=5:break
        if sum(cost)>=5 or not conn(S) or not conn(full^S):continue
        observed[(S&7,tuple(cost))].add(S)
    A,B,C,D=paths
    mask=lambda v:sum(1<<x for x in v)
    expected={
      (1,(2,2,0)):{mask(set(A[:i])|set(C[:j])) for i in range(1,len(A)) for j in range(1,len(C))},
      (3,(2,0,2)):{mask(set(A)|set(C)|set(B[:i])|set(D[:j])) for i in range(1,len(B)) for j in range(1,len(D))},
    }
    assert dict(observed)==expected
    # Every nonempty terminal-free vertex set in each module costs >=4.
    checked=0
    for mod in range(3):
        es=[(u,v,w) for u,v,w,i in edges if i==mod]; private=sorted({x for u,v,w in es for x in (u,v)}-{0,1,2})
        for m in range(1,1<<len(private)):
            S={v for i,v in enumerate(private) if m>>i&1}
            assert sum(w for u,v,w in es if (u in S)!=(v in S))>=4
            checked+=1
    # Each product has N+1 diagonal mutually incomparable shores.
    for key,pair in [((1,(2,2,0)),(A,C)),((3,(2,0,2)),(B,D))]:
        X,Y=pair; antichain=[]
        for i in range(1,N+2):
            z=set(X[:i])|set(Y[:N+2-i])
            if key[0]==3:z|=set(A)|set(C)
            antichain.append(mask(z))
        assert set(antichain)<=expected[key]
        assert all(a&b not in (a,b) for a,b in combinations(antichain,2))
    return sum(map(len,observed.values())),checked

def cycle_grid(s):
    n=s*s; P=[tuple((j,i) for i in range(n)) for j in range(4)]
    orders=[tuple(x for pair in zip(P[j],P[j+1]) for x in pair) for j in range(3)]
    orders.append(P[0][:s]+tuple(x for pair in zip(P[3][:n-s],P[0][s:]) for x in pair)+P[3][n-s:])
    for j in range(3):assert restrict(orders[j],P[j])==P[j] and restrict(orders[j],P[j+1])==P[j+1]
    assert restrict(orders[3],P[0])==P[0] and restrict(orders[3],P[3])==P[3]
    # Contract all same-index pairs. Check every grid edge remains.
    E={tuple(sorted((u[1],v[1]))) for Q in orders for u,v in zip(Q,Q[1:]) if u[1]!=v[1]}
    expected={(i,i+1) for i in range(n) if i%s!=s-1}|{(i,i+s) for i in range(n-s)}
    assert expected<=E
    return len(expected)

if __name__=='__main__':
    report={'forest_amalgamations':amalgamation()}
    b=[bonds(n) for n in range(1,5)]
    report.update(bond_counts=[x for x,y in b],terminal_free_tests=sum(y for x,y in b),grid_minor_edges=[cycle_grid(s) for s in range(2,15)])
    assert topo([((0,0),(1,0)),((1,0),(2,0)),((2,0),(3,0)),((3,0),(0,0))]) is None
    print(json.dumps(report,indent=2))
