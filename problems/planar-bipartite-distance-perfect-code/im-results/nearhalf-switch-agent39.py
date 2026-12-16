#!/usr/bin/env python3
"""Exact signed-port enumeration for the 56-vertex switch; stdlib only."""
from collections import Counter, deque
from itertools import permutations

Q = [(0,0,0)] + sorted({p for r in (1,2) for p in permutations((r,-r,-r))})
def mate(x): return (2-x+2)%5-2

def graph(k=1):
    m=24*k; E=[]
    for i in range(m):
        for s in (0,1): E.append((2*i+s,2*((i+1)%m)+s))
        if i%4!=2:E.append((2*i,2*i+1))
    for s in (0,1):
        for g in range(k):
            b=2*m+4*(s*k+g);r=b+3
            for j in range(3):
                E += [(b+j,2*(24*g+8*j+2)+s),(b+j,2*(24*g+8*j+6)+s),(b+j,r)]
    return list(range(56*k)),E

def signature(V,E,P):
    nbr={v:[] for v in V}
    for u,v in E:nbr[u].append(v);nbr[v].append(u)
    for v in P:nbr[v].append(-1)
    assert len(set(P))==len(P) and all(len(nbr[v])==3 for v in V)
    slot={(v,w):i for v in V for i,w in enumerate(nbr[v])}
    def propagate(D,queue):
        while queue:
            v=queue.popleft()
            for i,w in enumerate(nbr[v]):
                if w<0:continue
                j=slot[w,v];L={mate(x[i]) for x in D[v]}
                new=tuple(x for x in D[w] if x[j] in L)
                if not new:return False
                if len(new)<len(D[w]):D[w]=new;queue.append(w)
        return True
    out=Counter();nodes=0
    def visit(D):
        nonlocal nodes
        nodes+=1
        free=[v for v in V if len(D[v])>1]
        if not free:
            out[tuple(D[v][0][slot[v,-1]] for v in P)]+=1;return
        v=min(free,key=lambda v:len(D[v]))
        for x in D[v]:
            new=D.copy();new[v]=(x,)
            if propagate(new,deque([v])):visit(new)
    D={v:tuple(Q) for v in V}
    if propagate(D,deque(V)):visit(D)
    return out,nodes

def deleted_pole(v,P):
    V,E=graph();return signature([u for u in V if u!=v],[e for e in E if v not in e],P)

def check_states(k):
    V,E=graph(k);m=24*k
    for reflected in (False,True):
        x={}
        for i in range(m):
            a=min(i%8,8-i%8)
            if reflected:a=4-a
            x[2*i]=a;x[2*i+1]=a+1
        for s in (0,1):
            for g in range(k):
                b=2*m+4*(s*k+g)
                for j in range(3):x[b+j]=1 if s==0 else 4
                x[b+3]=0 if s==0 else 5
        adj={v:[] for v in V}
        for u,v in E:adj[u].append(v);adj[v].append(u)
        f=[3,2,1,2,1,0]
        assert all(sum(x[w]==x[v]+1 for w in adj[v])==f[x[v]] and
                   sum(x[w]==x[v]-1 for w in adj[v])==3-f[x[v]] for v in V)

if __name__=='__main__':
    V,E=graph();P=[0,1,46,47]
    E=[e for e in E if e not in [(46,0),(47,1)]]
    cases=[('block',signature(V,E,P),{(-2,0,-1,2):1,(0,-2,2,-1):1}),
           ('S',deleted_pole(0,[46,2,1]),{(-1,-1,0):1,(2,2,2):1}),
           ('T',deleted_pole(2,[3,0,4]),{(-2,-2,1):1,(-1,0,-1):1}),
           ('R',deleted_pole(4,[48,2,6]),{(-2,-2,1):1,(-2,1,-2):1})]
    for name,(sig,nodes),want in cases:
        assert dict(sig)==want,(name,sig,want)
        print(name,sorted(sig.items()),'search nodes',nodes)
    for k in range(1,5):
        check_states(k);V,E=graph(k);sig,nodes=signature(V,E,[])
        assert sig=={():2};print('cyclic',k,len(V),sig[()],'search nodes',nodes)
