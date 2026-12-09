#!/usr/bin/env python3
"""Diagnostics: arbitrary cubic multigraphs with loop thread increments >=1.
Python 3 + NetworkX 3.x. All arithmetic exact; theorem independent of tests.
"""
import itertools as it
import random
from fractions import Fraction as F
from collections import Counter
import networkx as nx


def check(n,E,T,brute=False):
    inc=[[] for _ in range(n)]; d0=[0]*n
    K1=nx.MultiGraph(); K1.add_nodes_from(range(n)); loops=set()
    loop2=set(); E2=[]
    for i,((u,v),t) in enumerate(zip(E,T)):
        inc[u].append((i,0)); inc[v].append((i,1))
        if u==v:
            loops.add(u)
            if t==2: loop2.add(u)
        if t==0: d0[u]+=1; d0[v]+=1
        elif t==1: K1.add_edge(u,v,key=i)
        else: E2.append((u,v))
    assert all(len(a)==3 for a in inc)
    comps=[sorted(c) for c in nx.connected_components(K1)]
    where={v:i for i,c in enumerate(comps) for v in c}
    color={}; tree=set()
    for i,c in enumerate(comps):
        H=K1.subgraph(c)
        if len(c)==1: color[c[0]]=0
        else: color.update(nx.bipartite.color(nx.Graph(nx.minimum_spanning_tree(H))))
        if H.number_of_edges()==len(c)-1: tree.add(i)
    Q=nx.Graph(); Q.add_nodes_from(tree)
    for u,v in E2:
        a,b=where[u],where[v]
        if a!=b and a in tree and b in tree: Q.add_edge(a,b)
    M=nx.max_weight_matching(Q,maxcardinality=True); matched={a for e in M for a in e}
    tau,nu=len(tree),len(M)
    if brute:
        best=n
        for om in it.product(*inc):
            loss=0
            for i,((u,v),t) in enumerate(zip(E,T)):
                a=om[u]==(i,0); b=om[v]==(i,1)
                loss+=int(a)+int(b) if t==0 else int(a and b) if t==1 else int(a or b)
            best=min(best,loss)
        assert best==tau-nu,(E,T,best,tau,nu)
    S={v for v in range(n) if d0[v]==0 and v not in loop2 and any(w!=v for w in K1.neighbors(v))}
    def prob4(u,v,A):
        if u not in A or v not in A:return 0
        if where[u]!=where[v]:return 1
        return 2*int(color[u]==color[v])
    h=[F(3,2)*(d0[v]-int(v not in S)) for v in range(n)]
    for u,v in E2:
        p=1-F(3,8)*prob4(u,v,S); h[u]+=p; h[v]+=p
    U={c[0] for i,c in enumerate(comps) if i in tree-matched and len(c)==1 and d0[c[0]]==0 and c[0] not in loops}
    for u,v in E2:
        if u in U:
            assert v not in U; h[u]+=F(1,6);h[v]-=F(1,6)
        if v in U:
            assert u not in U; h[v]+=F(1,6);h[u]-=F(1,6)
    for v in loops:h[v]+=1
    adj2=[[] for _ in range(n)]
    for u,v in E2:adj2[u].append(v);adj2[v].append(u)
    delete=set();bonus=[F(0) for _ in comps]; kinds=Counter()
    for i in tree:
        c=comps[i]
        if len(c)==1 or any(v in loops for v in c):continue
        leaves=[v for v in c if K1.degree(v)==1]
        pure=[v for v in leaves if not d0[v]]
        if len(leaves)==3 and len(pure)==3 and all(set(adj2[v])==set(leaves)-{v} for v in leaves) and len({color[v] for v in leaves})==1:
            delete.update(leaves[:2]);bonus[i]+=F(3,2);kinds['triangle']+=1
        if len(leaves)==2 and len(pure)==2:
            a,b=leaves
            if b not in adj2[a] or color[a]!=color[b]:continue
            if adj2[a].count(b)==2:
                delete.add(a);bonus[i]+=F(3,2);kinds['double-chord']+=1
                continue
            other=[next(v for v in adj2[a] if v!=b),next(v for v in adj2[b] if v!=a)]
            same=[j for j in range(2) if where[other[j]]==i and color[other[j]]==color[leaves[j]]]
            if same:
                delete.add(leaves[same[0]]);bonus[i]+=F(3,2);kinds['internal']+=1
            elif all(where[v]!=i and v in S for v in other):
                delete.add(a);bonus[i]+=F(3,8);kinds['external']+=1
    Sp=S-delete
    q4=2*len(Sp)-sum(prob4(u,v,Sp) for u,v in E2)
    Hactual=3*T.count(0)+2*T.count(2)-F(3,2)*(n-len(S))+3*(F(q4,4)-F(len(S),2))+len(loops)
    assert Hactual>=sum(h)+sum(bonus)
    for i,c in enumerate(comps):
        hh=sum(h[v] for v in c)+bonus[i]
        want=0 if i not in tree else F(7,6) if i in matched and len(c)==1 and d0[c[0]]==0 and c[0] not in loops else F(5,3) if i in matched else 2
        assert hh>=want,(E,T,c,hh,want)
    s=len(loops); L0=2*s+3*n+T.count(2)-tau+nu
    cover=s+n+T.count(1)+T.count(2)-F(q4,4)
    assert 2*L0-3*cover>=F(nu,3)
    return kinds,len(loops),2*L0-3*cover


def main():
    rng=random.Random(812031)
    kinds=Counter();trials=brute=loop_ct=0;minslack=None
    def run(n,E,T,b):
        nonlocal trials,brute,loop_ct,minslack
        k,l,s=check(n,E,T,b);kinds.update(k);loop_ct+=l
        trials+=1;brute+=b;minslack=s if minslack is None else min(s,minslack)
    def pairings(stubs):
        if not stubs:yield ();return
        x=stubs[0]
        for i in range(1,len(stubs)):
            y=stubs[i]
            for rest in pairings(stubs[1:i]+stubs[i+1:]):yield ((min(x,y),max(x,y)),)+rest
    # Every residue assignment on every multigraph of order two and four.
    for n in (2,4):
        cores={tuple(sorted(E)) for E in pairings(tuple(v for v in range(n) for _ in range(3)))}
        for E in sorted(cores):
            for T in it.product(range(3),repeat=len(E)):run(n,E,T,True)
    for n in (6,8,10,12,16,24,32,64,100):
        for j in range(150):
            ports=[v for v in range(n) for _ in range(3)];rng.shuffle(ports)
            E=[tuple(sorted(e)) for e in zip(ports[::2],ports[1::2])]
            T=rng.choices(range(3),weights=rng.choice([(1,1,1),(1,4,1),(1,1,4),(4,1,1),(0,1,2),(1,2,0),(2,0,1)]),k=len(E))
            run(n,E,T,n<=8 and j<50)
    print('PASS',trials,'mixtures;',brute,'exhaustive omission censuses;',loop_ct,'loops across cases;',dict(kinds),'repairs; minimum slack',minslack)

if __name__=='__main__':main()
