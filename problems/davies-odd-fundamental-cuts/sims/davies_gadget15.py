#!/usr/bin/env python3
"""Reproducible odd fundamental-cut gadget reduction. Standard library only."""
from collections import defaultdict, deque
from functools import reduce
from operator import xor
from itertools import product


def edge(u,v): return tuple(sorted((u,v)))


def tree_edges(n, E, first=()):
    p=list(range(n)); T=[]
    def root(x):
        while p[x]!=x:
            p[x]=p[p[x]]; x=p[x]
        return x
    for u,v in list(first)+list(sorted(E-set(first))):
        a,b=root(u),root(v)
        if a!=b: p[a]=b; T.append((u,v))
    assert len(T)==n-1
    return set(T)


def color3(n,E):
    E=sorted(E); used=[0]*n; lab={}
    def go(left):
        if not left: return True
        e=min(left,key=lambda e:(7 & ~(used[e[0]]|used[e[1]])).bit_count())
        u,v=e
        for c in (1,2,4):
            if c & (used[u]|used[v]): continue
            used[u]^=c;used[v]^=c;lab[e]=7^c
            if go(left-{e}): return True
            used[u]^=c;used[v]^=c; del lab[e]
        return False
    return lab if go(set(E)) else None


def expand(n,E,K=None):
    """H vertices 0..n-1, cubic. Each cluster has a 9-cycle and external center."""
    E=set(E)
    adj=defaultdict(list)
    for u,v in E: adj[u].append(v);adj[v].append(u)
    assert all(len(adj[u])==3 for u in range(n))
    K=tree_edges(n,E) if K is None else set(K)
    assert len(K)==n-1 and tree_edges(n,K)==K
    port={(u,v):10*u+3*i for u in range(n) for i,v in enumerate(sorted(adj[u]))}
    link={e:edge(port[e],port[e[::-1]]) for e in E}
    detached={port[u,v] for u,v in E-K}
    cycles={edge(10*u+i,10*u+(i+1)%9) for u in range(n) for i in range(9)}
    stars={edge(10*u+i,10*u+9) for u in range(n) for i in range(9) if 10*u+i not in detached}
    T=stars|set(link.values())
    assert not (T&cycles) and len(T)==10*n-1 and tree_edges(10*n,T)==T
    return T,cycles,port,link,detached


def lift(n,E,labels,palette,K=None):
    T,C,port,link,detached=expand(n,E,K)
    cycles={};flow={link[e]:labels[e] for e in E}
    inv={p:labels[edge(u,v)] for (u,v),p in port.items()}
    for u in range(n):
        base=10*u; incoming=[];outgoing=[]
        for p in (base,base+3,base+6):
            if p in detached:
                x,y=next((x,y) for x,y in product(palette,repeat=2) if x^y==inv[p])
            else: x=y=palette[0]
            incoming.append(x);outgoing.append(y)
        for j in range(3):
            p=base+3*j
            q=base+3*((j+1)%3)
            x,y=outgoing[j],incoming[(j+1)%3]
            z=next(c for c in palette if c!=x and c!=y)
            cycles[edge(p,base+(3*j+1)%9)]=x
            cycles[edge(base+(3*j+1)%9,base+(3*j+2)%9)]=z
            cycles[edge(base+(3*j+2)%9,q)]=y
        for i in range(9):
            p=base+i
            if p in detached: continue
            a,b=cycles[edge(base+(i-1)%9,p)],cycles[edge(p,base+(i+1)%9)]
            flow[edge(p,base+9)]=a^b^inv.get(p,0)
    assert set(flow)==T and set(cycles)==C and all(flow.values())
    allflow={**flow,**cycles}; bal=[0]*(10*n)
    for (u,v),x in allflow.items(): bal[u]^=x;bal[v]^=x
    assert not any(bal)
    # Independently check the fundamental cuts from the actual tree.
    adj=defaultdict(list)
    for u,v in T: adj[u].append(v);adj[v].append(u)
    for f in T:
        side={f[0]}; q=deque(side)
        while q:
            u=q.popleft()
            for v in adj[u]:
                if edge(u,v)!=f and v not in side: side.add(v);q.append(v)
        cut=[x for (u,v),x in cycles.items() if (u in side)!=(v in side)]
        assert reduce(xor,cut,0)==flow[f]!=0
    return T,C,cycles,flow


def eight_flow(n,E):
    # Small exact search over non-tree labels, using tree cuts to determine tree labels.
    T=tree_edges(n,E);cotree=sorted(E-T); adj=defaultdict(list)
    for u,v in T: adj[u].append(v);adj[v].append(u)
    masks={}
    for f in T:
        side={f[0]};q=deque(side)
        while q:
            u=q.popleft()
            for v in adj[u]:
                if edge(u,v)!=f and v not in side: side.add(v);q.append(v)
        masks[f]=[i for i,(u,v) in enumerate(cotree) if (u in side)!=(v in side)]
    # Map 3-bit vectors to the even subspace of four unit coordinates.
    def even(x): return x | ((x.bit_count()%2)<<3)
    for lab in product(range(1,8),repeat=len(cotree)):
        tree={f:reduce(xor,(lab[i] for i in inds),0) for f,inds in masks.items()}
        if all(tree.values()): return {e:even(x) for e,x in {**tree,**dict(zip(cotree,lab))}.items()}
    raise AssertionError('no 8-flow')


def main():
    graphs=[('K4',4,{(u,v) for u in range(4) for v in range(u+1,4)}),
            ('K3,3',6,{(u,v) for u in range(3) for v in range(3,6)}),
            ('Petersen',10,{edge(i,(i+1)%5) for i in range(5)}|{edge(i+5,(i+2)%5+5) for i in range(5)}|{(i,i+5) for i in range(5)})]
    for name,n,E in graphs:
        c=color3(n,E)
        if name!='Petersen':
            assert c is not None
            T,C,_,_=lift(n,E,c,(1,2,4))
            print(name,'3-colorable expansion',10*n,'vertices',len(T),'tree edges',len(C),'cotree edges')
        else:
            assert c is None
            x=eight_flow(n,E)
            high={e for e,v in x.items() if v==15}
            assert len({u for e in high for u in e})==2*len(high)
            K=tree_edges(n,E,high)
            T,C,colors,flow=lift(n,E,x,(1,2,4,8),K)
            print(name,'not 3-colorable; explicit 4-colorable expansion',10*n,'vertices',len(T),'tree edges',len(C),'cotree edges')
            print('K=',sorted(K),'high labels=',sorted(high))
            print('link labels=',sorted(x.items()))
            print('cotree color masks=',[colors[e] for e in sorted(C)])

if __name__=='__main__': main()
