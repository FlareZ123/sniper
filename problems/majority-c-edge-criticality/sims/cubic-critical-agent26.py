#!/usr/bin/env python3
"""Exact witnesses and compressed enumerations for the cubic criticality constructions."""
from itertools import combinations
import networkx as nx

def valid(G,col):
    assert set(G)==set(col)
    assert all(2*sum(col[u]==col[v] for u in G[v])>=G.degree(v) for v in G)
    return len(set(col.values()))

def upper(n,E):
    last=[[] for _ in range(n)]
    for e in E:last[max(e)].append(e)
    a=[-1]*n;best=-1
    def f(i,c):
        nonlocal best
        if c+n-i<=best:return
        if i==n:best=c;return
        for x in range(c,-1,-1):
            a[i]=x
            if not any(len({a[v] for v in e})==3 for e in last[i]):f(i+1,c+(x==c))
    f(0,0);return best

def cyclic_colors(n,removed=None):
    if removed is None:
        a={i:i//2 for i in range(n-3)}
        a.update({i:(n-3)//2 for i in range(n-3,n)})
    else:
        a={removed:0}
        a.update({(removed+i)%n:(i+1)//2 for i in range(1,n)})
    return a

def hyper_graph(n,mode):
    G=nx.Graph();E=[[(i-1)%n,i,(i+1)%n] for i in range(n)]
    for i in range(n):
        ports=[('p',i,j)for j in ((i-1)%n,i,(i+1)%n)]
        if mode=='tri':G.add_edges_from(combinations(ports,2))
        else:G.add_edges_from((('c',i,b),p)for b in range(2)for p in ports)
        G.add_edges_from((p,('h',p[2]))for p in ports)
    return G,E

def cycle_witness(G,E,n,mode,deleted=None):
    if deleted is None:A=None;port=None;C=None
    else:
        u,v=deleted
        if u[0]=='h' or v[0]=='h':
            hub=u if u[0]=='h' else v;A=hub[1];port=None;C=None
        elif mode=='bi':
            port=u if u[0]=='p' else v;A=port[2];C=None
        else:
            i=u[1];remaining=next(j for j in ((i-1)%n,i,(i+1)%n)if j not in (u[2],v[2]));C=remaining
            A=(i-1)%n if C!=(i-1)%n else (i+1)%n
            port=('p',i,A);assert port in deleted
    a=cyclic_colors(n,A);col={v:a[v[1]] for v in G if v[0]!='h'}
    if port is not None:
        i=port[1];other=next(x for x in E[A]if x!=i);col[port]=a[other]
    for j,e in enumerate(E):
        h=('h',j)
        if j==A:
            if port is None:col[h]=col[next(iter(G[h]))]
            else:col[h]=col[port]
        else:
            colors=[col[p] for p in G[h]]
            col[h]=next(x for x in colors if colors.count(x)>=2)
    if C is not None:assert col['h',C]==a[port[1]]
    return col

def cyclic_tests():
    count=0
    for n in range(5,102,2):
        if n<=11:
            E=[tuple(sorted(((i-1)%n,i,(i+1)%n)))for i in range(n)]
            assert upper(n,E)==n//2
            assert all(upper(n,E[:i]+E[i+1:])==n//2+1 for i in range(n))
        for mode in ('tri','bi'):
            G,E=hyper_graph(n,mode)
            assert set(dict(G.degree()).values())=={3} and nx.is_connected(G)
            if mode=='bi':assert not any(nx.triangles(G).values())
            assert valid(G,cycle_witness(G,E,n,mode))==n//2
            for e in list(G.edges()):
                G.remove_edge(*e);col=cycle_witness(G,E,n,mode,e);assert valid(G,col)==n//2+1;G.add_edge(*e);count+=1
    print('CYCLIC',49,'orders',count,'edge witnesses',flush=True)

def dodeca():
    F=nx.Graph();F.add_edges_from(((0,i),(0,(i+1)%10))for i in range(10));F.add_edges_from(((1,i),(1,(i+2)%10))for i in range(10));F.add_edges_from(((0,i),(1,i))for i in range(10))
    Cs=[frozenset([(0,i),(0,(i+1)%10),(0,(i+2)%10),(1,i),(1,(i+2)%10)])for i in range(10)]+[frozenset((1,i)for i in range(j,10,2))for j in (0,1)]
    exact=[frozenset(S)for S in combinations(F,5)if all(d==2 for _,d in F.subgraph(S).degree()) and nx.is_connected(F.subgraph(S))]
    assert set(Cs)==set(exact) and not any(len(C)<5 for C in nx.cycle_basis(F))
    P=[C for C in combinations(Cs,3)if len(set.union(*map(set,C)))==15]
    assert len(P)==20 and not any(len(set.union(*map(set,C)))==20 for C in combinations(Cs,4))
    assert all(any(not set(e)&set.union(*map(set,C)) for C in P)for e in F.edges())
    assert nx.check_planarity(F)[0]
    return F,P

def diamond_expand(F):
    G=nx.Graph();es=list(F.edges());idx={frozenset(e):i for i,e in enumerate(es)}
    for i,(u,v) in enumerate(es):
        a,b,c,d=[('d',i,j)for j in range(4)]
        G.add_edges_from([(a,b),(a,c),(a,d),(b,c),(b,d),(c,('h',u)),(d,('h',v))])
    return G,es,idx

def cycles_edges(F,P):
    used={}
    for S in P:
        H=F.subgraph(S)
        assert all(d==2 for _,d in H.degree()) and nx.is_connected(H)
        for v in S:assert v not in used;used[v]=list(H[v])
    return used

def diamond_witness(F,G,es,idx,P,deleted=None):
    used=cycles_edges(F,P);skip=None;split=None;side=None
    if deleted:
        x,y=deleted
        if x[0]=='h' or y[0]=='h':
            hub=x if x[0]=='h' else y;skip=hub[1]
        elif x[2] in (0,1) and y[2] in (0,1):split=x[1]
        else:
            side=x if x[2] in (2,3) else y;skip=es[side[1]][side[2]-2]
    def var(i,v):return (i,v) if split==i else (i,)
    J=nx.Graph()
    for i,(u,v) in enumerate(es):J.add_nodes_from([var(i,u),var(i,v)])
    pairs={}
    for v in F:
        if v==skip:continue
        vs=[var(idx[frozenset((v,u))],v)for u in F[v]]
        if v in used:
            pair=[var(idx[frozenset((v,u))],v)for u in used[v]]
        elif split is not None and v in es[split]:
            a=var(split,v);pair=[a,next(w for w in vs if w!=a)]
        else:pair=vs[:2]
        J.add_edge(*pair);pairs[v]=pair[0]
    color={x:i for i,S in enumerate(nx.connected_components(J))for x in S};col={}
    for i,(u,v) in enumerate(es):
        cu,cv=color[var(i,u)],color[var(i,v)]
        col['d',i,0]=col['d',i,2]=cu;col['d',i,1]=col['d',i,3]=cv
    for v,x in pairs.items():col['h',v]=color[x]
    if skip is not None:
        if side is None:col['h',skip]=col[next(iter(G['h',skip]))]
        else:
            other=next(p for p in G['h',skip]if p!=side);col['h',skip]=col[other];col[side]=col[other]
    return col

def dodeca_chain(q):
    F0,P0=dodeca();F=nx.Graph();blocks=[];ports=[]
    for j in range(q):
        H=nx.relabel_nodes(F0,{v:(j,v)for v in F0});P=[tuple(frozenset((j,v)for v in S)for S in C)for C in P0]
        pv=[]
        for side,needed,e in [(0,j>0,((0,0),(0,1))),(1,j<q-1,((0,4),(0,5)))]:
            if not needed:pv.append(None);continue
            u,v=(j,e[0]),(j,e[1]);x=(j,('port',side));H.remove_edge(u,v);H.add_edges_from([(u,x),(x,v)])
            P=[tuple(S|{x} if {u,v}<=S else S for S in C)for C in P];pv.append(x)
        F.add_edges_from(H.edges());blocks.append(P);ports.append(pv)
    for j in range(q-1):F.add_edge(ports[j][1],ports[j+1][0])
    def packing(avoid=()):
        A=set(avoid);return tuple(S for P in blocks for S in next(C for C in P if not A&set.union(*map(set,C))))
    assert nx.check_planarity(F)[0] and set(dict(F.degree()).values())=={3}
    return F,packing

def diamond_tests():
    count=0
    for q in range(1,6):
        F,packing=dodeca_chain(q);G,es,idx=diamond_expand(F);M=len(es)-len(F)+3*q
        assert nx.check_planarity(G)[0] and set(dict(G.degree()).values())=={3}
        assert valid(G,diamond_witness(F,G,es,idx,packing()))==M
        for e in list(G.edges()):
            x,y=e
            if x[0]=='h' or y[0]=='h':avoid=[(x if x[0]=='h' else y)[1]]
            elif x[2] in (0,1) and y[2] in (0,1):avoid=es[x[1]]
            else:
                p=x if x[2] in (2,3)else y;avoid=[es[p[1]][p[2]-2]]
            P=packing(avoid);G.remove_edge(*e);assert valid(G,diamond_witness(F,G,es,idx,P,e))==M+1;G.add_edge(*e);count+=1
        print('DIAMOND',q,len(F),len(G),M,flush=True)
    print('DIAMOND PASS',count,flush=True)
if __name__=='__main__':cyclic_tests();diamond_tests()
