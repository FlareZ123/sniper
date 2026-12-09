#!/usr/bin/env python3
"""Exact core formulas and independent integer frontier DP for mixed subdivisions.
Requires Python 3 and NetworkX 3.x. No floating point optimization.
"""
import itertools as it
import random
from collections import defaultdict
from functools import lru_cache
import networkx as nx


@lru_cache(None)
def local(t,a,b,p,q,mode):
    m=2+t
    vals=[]
    for middle in it.product((0,1),repeat=m-2):
        w=(a,p)+middle+(q,b)
        if mode=='roman':
            vals.append(2*sum(w[1:-1])+sum(w[i:i+3]==(0,0,0) for i in range(len(w)-2)))
        else:
            forbidden=(0,0,0) if mode=='dom' else (1,1,1)
            if all(w[i:i+3]!=forbidden for i in range(len(w)-2)):
                vals.append(sum(w[1:-1]))
    return (max(vals) if mode=='pack' else min(vals)) if vals else None


def order_edges(n,E):
    remaining=set(range(n));unprocessed=set(range(len(E)));order=[]
    adj=[set() for _ in range(n)]
    for i,(u,v) in enumerate(E):adj[u].add(i);adj[v].add(i)
    front=set();done=set()
    while remaining:
        def score(v):
            news={w for i in adj[v]&unprocessed for w in E[i]}-done-front
            return (len(news),len(adj[v]&unprocessed),v)
        v=min(remaining,key=score);remaining.remove(v);done.add(v)
        for i in sorted(adj[v]&unprocessed):
            order.append(i);unprocessed.remove(i)
            for w in E[i]:
                if adj[w]&unprocessed:front.add(w)
                else:front.discard(w)
    assert len(order)==len(E)
    return order


def dp(n,E,T,mode):
    order=order_edges(n,E);left=[0]*n
    for u,v in E:left[u]+=1;left[v]+=1
    isolated=sum(x==0 for x in left)
    front=();table={():isolated};peak=1
    minimize=mode!='pack'
    for i in order:
        u,v=E[i];t=T[i];ends={u,v}
        add=tuple(sorted(ends-set(front)))
        cur=front+add;where={w:j for j,w in enumerate(cur)}
        left[u]-=1;left[v]-=1
        nxt=tuple(w for w in cur if left[w]);idx=tuple(where[w] for w in nxt)
        forgotten=[where[w] for w in cur if not left[w]]
        new={}
        for state,val in table.items():
            for bits in it.product((0,1),repeat=len(add)):
                ext=state+tuple((a,0) for a in bits)
                a=ext[where[u]][0];b=ext[where[v]][0]
                for p,q in it.product((0,1),repeat=2):
                    cost=local(t,a,b,p,q,mode)
                    if cost is None:continue
                    z=list(ext);valid=True
                    for w,x in ((u,p),(v,q)):
                        j=where[w];a0,c=z[j];c=(c|x) if minimize else c+x
                        if not minimize and a0+c>2:valid=False;break
                        z[j]=(a0,c)
                    if not valid:continue
                    if mode=='dom' and any(not(a0 or c) for a0,c in (z[j] for j in forgotten)):continue
                    key=tuple(z[j] for j in idx)
                    value=val+cost+(2 if mode=='roman' else 1)*sum(bits)
                    if mode=='roman':value+=sum(not(a0 or c) for a0,c in (z[j] for j in forgotten))
                    if key not in new or (value<new[key] if minimize else value>new[key]):new[key]=value
        table=new;front=nxt;peak=max(peak,len(table))
    assert front==() and len(table)==1
    return table[()],peak


def gamma_formula(n,E,T):
    m0=T.count(0);m1=T.count(1);m2=T.count(2);best=n+m1+m2
    for mask in range(1<<n):
        A={v for v in range(n) if mask>>v&1};C=set(range(n))-A
        H=nx.MultiGraph();H.add_nodes_from(C);F=set();e0A=e2C=0
        for (u,v),t in zip(E,T):
            if t==0:
                if u in A and v in A:e0A+=1
                elif u in C and v in C:H.add_edge(u,v)
            if t in (0,1) and ((u in A)!=(v in A)):
                F.add(u if u in C else v)
            if t==2 and u in C and v in C:
                e2C+=1;F.update((u,v))
        comps=[set(c) for c in nx.connected_components(H)]
        deficient=[c for c in comps if not c&F and H.subgraph(c).number_of_edges()==len(c)-1]
        where={v:i for i,c in enumerate(deficient) for v in c}
        Q=nx.Graph();Q.add_nodes_from(range(len(deficient)))
        for (u,v),t in zip(E,T):
            if t==1 and u in where and v in where and where[u]!=where[v]:Q.add_edge(where[u],where[v])
        nu=len(nx.max_weight_matching(Q,maxcardinality=True))
        val=len(A)+m1+m2+m0-e0A+e2C+len(deficient)-nu
        # Any isolated core vertex excluded from A makes that fixed state infeasible.
        if any(not any(v in e for e in E) for v in C):continue
        best=min(best,val)
    return best


def roman_formula(n,E,T):
    m1=T.count(1);m2=T.count(2);best=2*n+2*m1+2*m2
    for mask in range(1<<n):
        A={v for v in range(n) if mask>>v&1};C=set(range(n))-A
        H=nx.MultiGraph();H.add_nodes_from(C);F=set();d0C=e1A=e2C=0
        for (u,v),t in zip(E,T):
            if t==0:
                d0C+=int(u in C)+int(v in C)
                if u in C and v in C:H.add_edge(u,v)
            if t==1:
                if u in A and v in A:e1A+=1
                elif (u in A)!=(v in A):F.add(u if u in C else v)
            if t==2 and u in C and v in C:e2C+=1
        deficient=[c for c in nx.connected_components(H) if not c&F and H.subgraph(c).number_of_edges()==len(c)-1]
        where={v:i for i,c in enumerate(deficient) for v in c}
        Q=nx.Graph();Q.add_nodes_from(range(len(deficient)))
        for (u,v),t in zip(E,T):
            if t==2 and u in where and v in where and where[u]!=where[v]:Q.add_edge(where[u],where[v])
        nu=len(nx.max_weight_matching(Q,maxcardinality=True))
        best=min(best,2*len(A)+d0C+2*m1-e1A+2*m2+e2C+len(deficient)-nu)
    return best


def bmatching(cap,edges):
    """Unit-capacity multiedges, arbitrary nonnegative vertex capacities."""
    G=nx.Graph()
    for v,c in enumerate(cap):G.add_nodes_from((v,i) for i in range(c))
    for e,(u,v) in enumerate(edges):
        a=('edge',e,0);b=('edge',e,1);G.add_edge(a,b)
        G.add_edges_from((a,(u,i)) for i in range(cap[u]))
        G.add_edges_from((b,(v,i)) for i in range(cap[v]))
    return len(nx.max_weight_matching(G,maxcardinality=True))-len(edges)


def packing_formula(n,E,T):
    base=T.count(1)+2*T.count(2);best=0
    for mask in range(1<<n):
        A={v for v in range(n) if mask>>v&1};cap=[2-int(v in A) for v in range(n)];edges=[]
        def shared(vs):
            if not vs:return
            w=len(cap);cap.append(1);edges.extend((v,w) for v in vs)
        for (u,v),t in zip(E,T):
            a,b=u in A,v in A
            if t==0:
                if not a and not b:shared([u]);shared([v])
                else:shared([u,v] if u!=v else [u])
            elif t==1:
                if a and b:edges.append((u,v))
                else:shared([w for w in (u,v) if w not in A])
            elif not(a and b):edges.append((u,v))
        best=max(best,base+len(A)+bmatching(cap,edges))
    return best


COUNTER_E=[(0,1),(0,2),(0,4),(0,7),(1,2),(1,3),(1,4),(1,5),(1,6),(1,8),(1,9),(1,10),(2,3),(2,7),(3,5),(3,6),(3,7),(4,8),(4,9),(4,11),(5,6),(5,8),(8,10),(8,11),(9,11)]
COUNTER_T=[0,1,0,0,0,1,0,1,0,0,1,1,0,1,0,1,1,1,1,1,1,1,0,0,0]


def main():
    K=nx.Graph();K.add_edges_from(COUNTER_E)
    assert nx.check_planarity(K)[0] and min(dict(K.degree()).values())>=2
    g,pg=dp(12,COUNTER_E,COUNTER_T,'dom');L,pL=dp(12,COUNTER_E,COUNTER_T,'pack')
    assert (g,L)==(25,37) and gamma_formula(12,COUNTER_E,COUNTER_T)==g
    W,pW=dp(12,COUNTER_E,COUNTER_T,'roman');assert W==roman_formula(12,COUNTER_E,COUNTER_T)
    print('counterexample: gamma',g,'L',L,'W',W,'2L-3gamma',2*L-3*g,'peak states',pg,pL,pW,flush=True)
    rng=random.Random(8227);cnt=0
    for n in (2,3,4,5,6):
        for j in range(30):
            E=[(u,v) for u,v in it.combinations(range(n),2) if rng.random()<.6]
            if j%3==0:E+=rng.choices([(v,v) for v in range(n)],k=rng.randrange(3))
            if j%3==1 and E:E+=rng.choices(E,k=rng.randrange(3))
            T=rng.choices(range(3),k=len(E))
            assert dp(n,E,T,'dom')[0]==gamma_formula(n,E,T)
            assert dp(n,E,T,'pack')[0]==packing_formula(n,E,T)
            assert dp(n,E,T,'roman')[0]==roman_formula(n,E,T)
            cnt+=1
    print('PASS',cnt,'independent exact DP/formula comparisons')

if __name__=='__main__':main()
