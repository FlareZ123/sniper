#!/usr/bin/env python3
"""All-root two-limited packing in arbitrary mixed-residue cores.
Python 3 + NetworkX 3.x. Exact local words and independent incidence enumerations.
"""
import itertools as it
import random
from fractions import Fraction as F
import networkx as nx


def local(length,p,q):
    m=length-1
    return max((sum((p,)+w+(q,)) for w in it.product((0,1),repeat=m-2)
                if '111' not in ''.join(map(str,(1,p)+w+(q,1)))),default=None)


def all_root(n,E,T,brute=False):
    H0=nx.MultiGraph();H0.add_nodes_from(range(n));inc=[[] for _ in range(n)]
    d0=[0]*n;d1=[0]*n;d2=[0]*n
    for i,((u,v),t) in enumerate(zip(E,T)):
        inc[u].append((i,0));inc[v].append((i,1))
        ds=(d0,d1,d2)[t];ds[u]+=1;ds[v]+=1
        if t==0:H0.add_edge(u,v,key=i)
    comps=list(nx.connected_components(H0));where={v:i for i,c in enumerate(comps) for v in c}
    tree={i for i,c in enumerate(comps) if H0.subgraph(c).number_of_edges()==len(c)-1}
    Q=nx.Graph();Q.add_nodes_from(tree)
    for (u,v),t in zip(E,T):
        a,b=where[u],where[v]
        if t==1 and a!=b and a in tree and b in tree:Q.add_edge(a,b)
    tau=len(tree);nu=len(nx.max_weight_matching(Q,maxcardinality=True));bonus=n-tau+nu
    if brute:
        best=0
        for ports in it.product(*[a+[None] for a in inc]):
            value=0
            for i,((u,v),t) in enumerate(zip(E,T)):
                a=ports[u]==(i,0);b=ports[v]==(i,1)
                value+=int(a or b) if t==0 else int(a and b) if t==1 else 0
            best=max(best,value)
        assert best==bonus,(E,T,best,bonus)
    m1=T.count(1);m2=T.count(2);s=sum(u==v for u,v in E)
    L=2*s+2*n+m1+2*m2-tau+nu
    D=s+n+m1+m2
    mindeg=min(map(len,inc))
    if mindeg>=2:
        i=sum(d==0 for d in d0)
        assert n-2*tau>=-i and i<=m1+m2
        assert 2*L-3*D>=s-2*m1+2*nu
        if not m1:assert 2*L>=3*D
    if mindeg>=3 and max(d1)<=1:
        S={v for v in range(n) if d0[v]==0 and d1[v]==1}
        E1={tuple(sorted(e)) for e,t in zip(E,T) if t==1}
        e2prob=F(0);local_charge=[-F(d1[v],2)+F(3,2)*int(v in S) for v in range(n)]
        for (u,v),t in zip(E,T):
            if t!=2:continue
            p=F(1,2) if u==v and u in S else F(1,4) if u in S and v in S and tuple(sorted((u,v))) not in E1 else F(0)
            e2prob+=p
            local_charge[u]+=(1-3*p)/2;local_charge[v]+=(1-3*p)/2
        loop2=sum(u==v and t==2 for (u,v),t in zip(E,T))
        for j,c in enumerate(comps):
            credit=F(sum(u==v and t==2 and u in c for (u,v),t in zip(E,T)),2)
            assert len(c)-2*int(j in tree)+sum(local_charge[v] for v in c)+credit>=0
        qavg=F(len(S),2)-e2prob
        assert 2*L-3*(D-qavg)>=s-F(loop2,2)+2*nu
        return True
    return False


def main():
    words=0
    for l in range(3,17):
        t=l%3;k=(l-(3,4,5)[t])//3
        for p,q in it.product((0,1),repeat=2):
            got=local(l,p,q)
            if l==3 and p==q==1:assert got is None
            else:
                want=2*k+(int(p or q) if t==0 else 1+int(p and q) if t==1 else 2)
                assert got==want,(l,p,q,got,want)
            words+=1
    rng=random.Random(801123);cases=brutes=matching=0
    # Every residue assignment on loopless simple graphs of order four.
    edges=list(it.combinations(range(4),2))
    for types in it.product((-1,0,1,2),repeat=len(edges)):
        E=[e for e,t in zip(edges,types) if t!=-1];T=[t for t in types if t!=-1]
        matching+=all_root(4,E,T,True);cases+=1;brutes+=1
    for n in (2,4,6,8,12,24,64,100):
        for j in range(150):
            stubs=[v for v in range(n) for _ in range(rng.randrange(2,7))]
            if len(stubs)%2:stubs.append(rng.randrange(n))
            rng.shuffle(stubs);E=list(zip(stubs[::2],stubs[1::2]));T=rng.choices(range(3),k=len(E))
            if j%3==0:T=rng.choices([0,2],k=len(E))
            if j%3==1:
                T=rng.choices([0,2],k=len(E));free=set(range(n));order=list(range(len(E)));rng.shuffle(order)
                for i in order:
                    u,v=E[i]
                    if u!=v and u in free and v in free and rng.random()<.7:T[i]=1;free.remove(u);free.remove(v)
            b=n<=4 or (n==6 and j<10)
            matching+=all_root(n,E,T,b);cases+=1;brutes+=b
    print('PASS',words,'local words;',cases,'core mixtures;',brutes,'exhaustive port selections;',matching,'degree>=3 matching-type1 cases')

if __name__=='__main__':main()
