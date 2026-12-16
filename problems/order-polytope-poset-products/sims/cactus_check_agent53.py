from ideal_inverse_agent53 import *
import networkx as nx

def cactus_value(n, rel, x):
    cov=covers(n,rel);g=nx.Graph();g.add_nodes_from(range(n));g.add_edges_from(cov)
    blocks=list(nx.biconnected_components(g))
    if any(len(B)>2 and len(g.subgraph(B).edges())!=len(B) for B in blocks):return None
    cyc=[]
    for B in blocks:
        if len(B)<=2:continue
        order=nx.cycle_basis(g.subgraph(B))[0];l=len(B)
        p=sum((a,b) in rel for a,b in zip(order,order[1:]+order[:1]));q=l-p
        assert p>=2 and q>=2
        cyc.append((B,l,x+((1+x)**p-1)*((1+x)**q-1)))
    out=Fraction(0)
    from itertools import product
    for s in product(range(3),repeat=n):
        if any(s[a]>s[b] for a,b in cov):continue
        D={a for a in range(n) if s[a]==1}
        v=Fraction(x)**len(D)
        for a,b in cov:
            if a in D and b in D:v*=Fraction(1+x,x)
        for B,l,C in cyc:
            if B<=D:v*=Fraction(C,(1+x)**l)
        out+=v
    return out

def cactus_dp(n,rel,x):
    cov=covers(n,rel);g=nx.Graph();g.add_nodes_from(range(n));g.add_edges_from(cov)
    blocks=list(nx.biconnected_components(g));inc=defaultdict(list)
    for i,B in enumerate(blocks):
        for a in B:inc[a].append(i)
    def ew(a,b,i,j):
        if (a,b) not in rel:i,j=j,i
        return 0 if i>j else Fraction(1+x,x) if i==j==1 else 1
    def vertex(a,parent):
        v=[Fraction(1),Fraction(x),Fraction(1)]
        for j in inc[a]:
            if j==parent:continue
            w=block(j,a);v=[a*b for a,b in zip(v,w)]
        return v
    def block(j,a):
        B=blocks[j]
        if len(B)==2:
            b=next(iter(B-{a}));v=vertex(b,j)
            return [sum(ew(a,b,i,k)*v[k] for k in range(3)) for i in range(3)]
        assert len(B)==len(g.subgraph(B).edges())
        order=nx.cycle_basis(g.subgraph(B))[0];k=order.index(a);order=order[k:]+order[:k]
        vs=[vertex(b,j) for b in order[1:]]
        p=sum((b,c) in rel for b,c in zip(order,order[1:]+order[:1]));q=len(B)-p
        C=x+((1+x)**p-1)*((1+x)**q-1)
        correction=Fraction(C,(1+x)**len(B))-1
        result=[]
        for i in range(3):
            u=[0,0,0];u[i]=1;prev=a
            for b,v in zip(order[1:],vs):
                u=[sum(u[k]*ew(prev,b,k,l) for k in range(3))*v[l] for l in range(3)];prev=b
            v=sum(u[k]*ew(prev,a,k,i) for k in range(3))
            if i==1:
                allmid=Fraction(1+x,x)**len(B)
                for w in vs:allmid*=w[1]
                v+=correction*allmid
            result.append(v)
        return result
    v=Fraction(1)
    for C in nx.connected_components(g):v*=sum(vertex(next(iter(C)),-1))
    return v

if __name__=='__main__':
    cases=0;cyclic=0
    for n in range(6):
        for rel in posets(n):
            cov=covers(n,rel);g=nx.Graph();g.add_nodes_from(range(n));g.add_edges_from(cov)
            if any(len(B)>2 and len(g.subgraph(B).edges())!=len(B) for B in nx.biconnected_components(g)):continue
            f,h=inverse(n,rel,False)
            for x in [1,2,3]:
                a=sum(v*x**i for i,v in enumerate(f));b=cactus_dp(n,rel,x);c=cactus_value(n,rel,x)
                assert a==b==c,(n,rel,x,a,b,c)
            cases+=1;cyclic+=bool(nx.cycle_basis(g))
    for n,edges in [(7,[(0,1),(0,2),(1,3),(2,3),(3,4),(3,5),(4,6),(5,6)]),(8,[(0,1),(0,2),(1,3),(2,3),(3,4),(4,5),(4,6),(5,7),(6,7)]),(6,[(0,1),(0,3),(1,2),(3,4),(2,5),(4,5)])]:
        dg=nx.DiGraph(edges);rel=set(nx.transitive_closure_dag(dg).edges());f,_=inverse(n,rel,False)
        for x in [1,2,3]:assert sum(v*x**i for i,v in enumerate(f))==cactus_dp(n,rel,x)==cactus_value(n,rel,x)
        cases+=1;cyclic+=1
    print('PASS cactus',cases,'of which cyclic',cyclic,'three exact evaluations each')
