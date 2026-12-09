"""Exact scalar relaxation construction. Colors integers 0,1,2 (p=color/2).
Does not compute actual graph walk moments or reconstruction numbers.
"""
from collections import defaultdict
import networkx as nx

def construct(k):
    assert k >= 2
    m = 4*k+1
    r = 2*m
    t2 = m-1
    sat = []  # doubled level, counts color 0,2,1
    for z in range(m+1):
        if 2*z in (t2,t2+2):
            continue
        if k+1 <= z <= 3*k:
            if 2*z < m:
                n2=1; n1=4*z-2; n0=r-n2-n1
            else:
                n0=1; n1=4*(m-z)-2; n2=r-n0-n1
        else:
            n2=2*z; n0=r-n2; n1=0
        sat.append((2*z,n0,n2,n1))
    for j in range(k,3*k+1):
        z2=2*j+1
        if z2==m:
            continue
        if z2<m:
            n2=int(j!=k); n1=2*z2-2*n2; n0=r-n2-n1
        else:
            n0=int(j!=3*k); n1=2*(2*m-z2)-2*n0; n2=r-n0-n1
        sat.append((z2,n0,n2,n1))
    sat += [(m,m,m,0)]*2
    assert len(sat)==6*k+2
    assert all(min(n0,n2,n1)>=0 and n0+n2+n1==r and 2*n2+n1==2*z2 for z2,n0,n2,n1 in sat)
    S=sum(x[1] for x in sat); SH=sum(x[3] for x in sat)
    assert S==sum(x[2] for x in sat)==12*k*k+24*k-2
    assert SH==24*k*k-20*k+8
    N=S//2; L=4*m
    G=nx.Graph()
    A=[('a',i) for i in range(N)]; B=[('b',i) for i in range(N)]; C=[('c',i) for i in range(L)]
    X=[('x',i) for i in range(len(sat))]
    for group,z2 in ((A,t2),(B,t2+2),(C,m)):
        G.add_nodes_from((v,{'z2':z2}) for v in group)
    G.add_nodes_from((x,{'z2':s[0]}) for x,s in zip(X,sat))
    def add(u,v,color):
        assert u!=v and not G.has_edge(u,v)
        G.add_edge(u,v,color=color)
    for group,index,color in ((A,1,0),(B,2,2)):
        tokens=[x for x,s in zip(X,sat) for _ in range(s[index])]
        assert len(tokens)==2*N and max(s[index] for s in sat)<=N
        for i,v in enumerate(group):
            add(v,tokens[i],color); add(v,tokens[i+N],color)
    for i,a in enumerate(A):
        for shift in range(2*(m-1)):
            add(a,B[(i+shift)%N],0 if shift<m-1 else 2)
    ptr=0
    for x,s in zip(X,sat):
        assert s[3]<=L
        for j in range(s[3]): add(x,C[(ptr+j)%L],1)
        ptr+=s[3]
    assert ptr==SH and SH>=L
    rem=[r-G.degree(c) for c in C]
    assert min(rem)>=0 and max(rem)<L and max(rem)-min(rem)<=1 and sum(rem)%2==0
    H=nx.havel_hakimi_graph(rem)
    for u,v in H.edges: add(C[u],C[v],1)
    assert nx.is_connected(G)
    assert G.number_of_nodes()==12*k*k+46*k+4
    W=defaultdict(set)
    D=set()
    for v in G:
        z2=G.nodes[v]['z2']; D.add(z2)
        assert G.degree(v)==r
        assert sum(data['color'] for _,_,data in G.edges(v,data=True))==2*z2
    for u,v,data in G.edges(data=True):
        color=data['color']
        w1=G.nodes[u]['z2']-color; w2=G.nodes[v]['z2']-color
        assert t2 in (w1,w2)
        W[w1].add(color); W[w2].add(color)
    assert set(W)==set(range(0,2*m-1,2)) | set(range(2*k+1,6*k,2))
    assert all({0,2}<=cs for cs in W.values())
    assert min(D)==0 and max(D)==2*m
    assert all(b-a<=2 for a,b in zip(sorted(D),sorted(D)[1:]))
    assert all(b-a<=2 for a,b in zip(sorted(W),sorted(W)[1:]))
    assert set(W)|{w+2 for w in W}<=D
    return G

if __name__=='__main__':
    for k in range(2,13):
        G=construct(k)
        print(f'k={k} r={8*k+2} n={G.number_of_nodes()} edges={G.number_of_edges()}',flush=True)
