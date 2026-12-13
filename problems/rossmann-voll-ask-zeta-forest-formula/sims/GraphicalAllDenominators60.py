from fractions import Fraction as F
import networkx as nx

def cyclic(r):
    assert r>=4 and r%2==0
    t=r+2
    a=[1,2,1]+[2]*(r-1)
    assert len(a)==t
    D=2**r-1
    c=[]; prev=F(1,3)-F(1,D)
    for ai in a:
        prev=(1-prev)/ai;c.append(prev)
    assert c[-1]==F(1,3)-F(1,D)
    A=F(1);B=F(0)
    for ai in reversed(a): A,B=-A/ai,(1-B)/ai
    p0=B/(1-A)
    p=[p0]
    for ai in a[:-1]:p.append(1-ai*p[-1])
    assert 1-a[-1]*p[-1]==p[0]
    assert all(0<ci<1 for ci in c) and all(0<pi<1 for pi in p)
    assert all(D%ci.denominator==0 for ci in c+p)
    G=nx.Graph();b={}; y={}; high=[]; low=[]
    def edge(u,v,weight,kind):
        e=tuple(sorted((u,v)));assert e not in y
        G.add_edge(*e);y[e]=weight
        (high if kind=='hi' else low).append(e)
    for i,ai in enumerate(a):
        j=(i-1)%t
        A,B,C,X,Y=(f'{x}{i}' for x in 'ABCXY');Cprev=f'C{j}'
        b.update({A:1-c[i],B:1-c[i] if ai==2 else 1-c[j],C:c[i],X:F(1),Y:F(1)})
        edge(A,X,F(1),'hi');edge(B,Y,F(1),'hi')
        edge(A,B,1-p[i],'hi' if ai==2 else 'lo')
        edge(A,C,p[i],'lo');edge(B,C if ai==2 else Cprev,p[i],'lo')
        if ai==2:
            edge(Cprev,X,(1+p[i])/2,'hi');edge(Cprev,Y,(1+p[i])/2,'hi')
        else:
            Z=f'Z{j}';b[Z]=F(1);edge(Cprev,Z,F(1),'hi')
    assert nx.is_connected(G)
    assert all(0<=v<=1 for v in b.values()) and all(0<=v<=1 for v in y.values())
    assert all(sum(y[tuple(sorted(e))] for e in G.edges(v))<=2 for v in G)
    assert all(b[u]+b[v]>1 for u,v in high) and all(b[u]+b[v]==1 for u,v in low)
    GH=nx.Graph();GH.add_nodes_from(G);GH.add_edges_from(high);comp=list(nx.connected_components(GH));ix={v:i for i,S in enumerate(comp) for v in S}
    for S in comp:
        assert len(S) in (2,5)
        assert sum(y[tuple(sorted(e))] for e in GH.subgraph(S).edges())==len(S)-1
    quot=nx.Graph();quot.add_nodes_from(range(len(comp)));Qw={}
    for u,v in low:
        e=tuple(sorted((ix[u],ix[v])));assert e[0]!=e[1]
        quot.add_edge(*e);Qw[e]=Qw.get(e,F(0))+y[tuple(sorted((u,v)))]
    assert nx.is_connected(quot) and all(d==2 for v,d in quot.degree())
    assert all(v<=1 for v in Qw.values()) and sum(Qw.values())<=len(quot)-1
    H=G.copy();H.add_node('*');H.add_edges_from(('*',v) for v in G);bw=dict(b,**{'*':F(0)})
    for u,v in H.edges(): H[u][v]['w']=bw[u]+bw[v]
    T=nx.maximum_spanning_tree(H,weight='w');M=sum(H[u][v]['w'] for u,v in T.edges())
    L=2*sum(b.values())-M;U=len(G)-sum(y.values());
    assert L==U==2+sum(c)==F(t,3)+F(5,2)+F(1,2*D)
    assert len(G)==5*t+2 and G.number_of_edges()==7*t-2
    if r%6==0: assert L.denominator==D
    return G,b,y,L
if __name__=='__main__':
    for r in range(4,102,2):
        G,b,y,L=cyclic(r)
        if r<=16 or r%6==0: print('r',r,'n',len(G),'L',L,'pole',G.number_of_edges()+L)
    print('PASS 49 cyclic constructions, exact rational forest certificates and maximum-tree witnesses')
