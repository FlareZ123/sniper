import itertools as I
from collections import Counter
import networkx as nx


def poly(G, r):
    n=len(G)
    ds=dict(nx.all_pairs_shortest_path_length(G))
    coeff=[0,0,0]
    for u,v in G.edges():
        x=sum(ds[u][w]<ds[v][w] for w in G)
        y=sum(ds[v][w]<ds[u][w] for w in G)
        if ds[u][r]==ds[v][r]:
            c=(1,-2,2-x*x-y*y)
        else:
            if ds[u][r]>ds[v][r]: x,y=y,x
            c=(0,2*(n-x-1),2-(n-x)**2-y*y)
        coeff=[a+b for a,b in zip(coeff,c)]
    return tuple(coeff)


def coeff_at(A,B,C,n): return A,2*A*n+B,A*n*n+B*n+C


def is_complete_bipartite(G,a,b):
    return len(G)==a+b and nx.is_isomorphic(G,nx.complete_bipartite_graph(a,b))


def labeled_cores(t,r):
    for E in I.combinations(I.combinations(range(t),2),t+r-1):
        G=nx.Graph(); G.add_nodes_from(range(t)); G.add_edges_from(E)
        if min(dict(G.degree()).values())>=2 and nx.is_connected(G): yield G


def check_bicyclic():
    count=Counter(); coeffs=Counter()
    for t in (4,5,6):
        for G in labeled_cores(t,2):
            count[t]+=1
            for r in G:
                A,B,C=poly(G,r)
                coeffs[(t,A,B,C)]+=1
                c=coeff_at(A,B-16,C+56,max(5,t))
                assert min(c)>=0,(t,G.edges(),r,c)
                if c[2]==0:
                    assert t==5 and is_complete_bipartite(G,2,3)
                    assert c[0]==c[1]==0 if G.degree(r)==2 else c[1]>0
                else: assert c[2]>0
    print('Bicyclic labeled cores',dict(count),'roots',sum(coeffs.values()),'coefficient triples',len(coeffs))


def spi(G):
    ds=dict(nx.all_pairs_shortest_path_length(G))
    return sum(sum(ds[u][w]<ds[v][w] for w in G)**2+sum(ds[v][w]<ds[u][w] for w in G)**2 for u,v in G.edges())


def cactus_max(n,t):
    s=min(t,n-2*t-1)
    return (n-1+t)*((n-1)**2+1)-(t-s)*(n*n+2*n-6)-s*(8*n-24)


def bouquet(n,t):
    G=nx.Graph();G.add_node(0)
    s=min(t,n-2*t-1)
    for l in [3]*(t-s)+[4]*s:
        v=list(range(len(G),len(G)+l-1));nx.add_cycle(G,[0]+v)
    for v in range(len(G),n):G.add_edge(0,v)
    return G


def check_atlas():
    counts=Counter(); maxes=Counter(); mins=Counter()
    for G in nx.graph_atlas_g():
        if not len(G) or not nx.is_connected(G):continue
        n=len(G);t=G.number_of_edges()-n+1
        v=spi(G);a=n//2;b=n-a
        assert n*(n-1)<=v<=a*b*(a*a+b*b)
        assert (v==n*(n-1))==(G.number_of_edges()==n*(n-1)//2)
        assert (v==a*b*(a*a+b*b))==is_complete_bipartite(G,a,b)
        counts['order']+=1
        if all(len(E)==1 or len(E)==len(set(sum(([u,v] for u,v in E),[]))) for E in nx.biconnected_component_edges(G)):
            counts['cactus']+=1
            s=cactus_max(n,t)
            assert v<=s,(n,t,v,s,G.edges())
            assert (v==s)==nx.is_isomorphic(G,bouquet(n,t)),(n,t,v,s,G.edges())
            if t:
                p=2*((n-1)//2)-2*(t-1)
                smin=(2*n**3-3*n*n+n)//3-2*(t-1)*(n-1)-p*(p*p-3*p+6*n-4)//6
            else:smin=(2*n**3-3*n*n+n)//3
            assert v>=smin
        if t==3:
            maxes[n]=max(maxes[n],v)
            mins[n]=min(mins.get(n,v),v)
    print('atlas checks',dict(counts),'tricyclic min',dict(mins),'max',dict(maxes))


def kernels(r):
    for b in range(1,2*r-1):
        edges=list(I.combinations_with_replacement(range(b),2))
        for E in I.combinations_with_replacement(edges,b+r-1):
            K=nx.MultiGraph();K.add_nodes_from(range(b));K.add_edges_from(E)
            if min(dict(K.degree()).values())>=3 and nx.is_connected(K):yield b,E


def length_profiles(E,limit):
    def go(i,L,remaining):
        if i==len(E):yield tuple(L);return
        lo=3 if E[i][0]==E[i][1] else 1
        if i and E[i]==E[i-1]:lo=max(lo,L[-1],2)
        for l in range(lo,remaining-(len(E)-i-1)+1):
            yield from go(i+1,L+[l],remaining-l)
    yield from go(0,[],limit)


def subdiv(b,E,L):
    G=nx.Graph();G.add_nodes_from(range(b))
    for (u,v),l in zip(E,L):
        P=[u]+list(range(len(G),len(G)+l-1))+[v]
        nx.add_path(G,P)
    assert G.number_of_edges()==sum(L)
    assert len(G)==b+sum(L)-len(L)
    return G


def check_tricyclic():
    R=3; minord=6; maxcore=3*R+1
    for t,target in [(4,12),(5,62)]:
        cores=list(labeled_cores(t,R))
        for G in cores:
            z=spi(G);assert z<=target
            if t==4:assert z==target
            else:assert (z==target)==(sorted(dict(G.degree()).values())==[2,2,2,4,4])
        print('Small tricyclic labeled cores',t,len(cores),target)

    count=Counter(); exceptions=[]; eq=[]; shapes=Counter(); numroots=0
    for b,E in kernels(R):
        count['kernels']+=1
        for L in length_profiles(E,maxcore+R-1):
            G=subdiv(b,E,L);t=len(G)
            if t>maxcore:continue
            count['profiles']+=1;shapes[t]+=1
            n0=max(minord,t)
            for v in G:
                numroots+=1
                A,B,C=poly(G,v)
                A,B,C=coeff_at(A,B-8*R,C+4*R*(R+5),n0)
                if min(A,B,C)<0:
                    exceptions.append((b,E,L,v,(A,B,C),n0))
                if C==0:eq.append((b,E,L,v,(A,B,C),n0))
    assert not exceptions
    assert len(eq)==6
    for b,E,L,v,c,n0 in eq:
        assert b==2 and E==((0,1),)*4 and L==(2,)*4 and n0==6
        assert c==(0,8,0) if v<2 else c==(0,0,0)
    print('Tricyclic',dict(count),'orders',dict(shapes),'roots',numroots,'negative coefficient cases',len(exceptions),'equality cases',len(eq))
    for e in exceptions[:20]:print('exception',e)
    for e in eq[:20]:print('equality',e)
    return exceptions,eq

if __name__=='__main__':
    check_bicyclic();check_atlas();check_tricyclic()
