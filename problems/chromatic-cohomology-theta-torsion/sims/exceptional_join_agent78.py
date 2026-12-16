from itertools import combinations as C
from math import comb
import random
import networkx as nx

def rank(xs):
    p={}
    for x in xs:
        while x:
            h=x.bit_length()-1
            if h in p:x^=p[h]
            else:p[h]=x;break
    return len(p)

def stats(G):
    n=len(G); V=list(G); E={frozenset(e) for e in G.edges()}; T={frozenset(t) for t in C(V,3) if all(frozenset(e) in E for e in C(t,2))}; Q={frozenset(q) for q in C(V,4) if any(frozenset(t) in T for t in C(q,3))}; T0={frozenset(t):i for i,t in enumerate(t for t in C(V,3) if frozenset(t) not in T)}
    Tidx={t:i for i,t in enumerate(T)};Eidx={e:i for i,e in enumerate(E)}
    K4={q for q in Q if all(frozenset(t) in T for t in C(q,3))}
    A3=sum(any(frozenset(e) in E for e in C(t,2)) for t in C(V,3))
    r2=rank(sum(1<<Eidx[frozenset(e)] for e in C(t,2)) for t in T)
    r3=rank(sum(1<<Tidx[frozenset(t)] for t in C(q,3)) for q in K4)
    b4=len(Q)-rank(sum(1<<T0[frozenset(t)] for t in C(q,3) if frozenset(t) in T0) for q in Q)
    c=nx.number_connected_components(G)
    return dict(n=n,e=len(E),t=len(T),q=len(Q),a3=A3,c=c,b4=b4,z2=len(T)-r2,z3=len(K4)-r3,beta1=len(E)-n+c-r2,beta2=len(T)-r2-r3,k4=len(K4))

def F(a,b):
    return 2*a*b+comb(a,2)*b+a*comb(b,2)

def join_formula(A,H):
    a=stats(A);h=stats(H);p=a['n'];q=h['n']
    return (a['q']+a['t']+h['q']+h['t']+(q-1)*a['a3']+(p-1)*h['a3']+(comb(q,2)+q-1)*a['e']+(comb(p,2)+p-1)*h['e']-a['e']*h['e']-F(p-1,q-1)+F(a['c']-1,h['c']-1))

def join(A,H):
    G=nx.disjoint_union(A,H);G.add_edges_from((i,j) for i in range(len(A)) for j in range(len(A),len(G)));return G

def chordal_formula(G):
    G=G.copy(); b=0
    while len(G):
        x=next(x for x in G if all(G.has_edge(i,j) for i,j in C(list(G[x]),2)))
        S=set(G[x]);d=len(S);G.remove_node(x);N=len(G);s=stats(G)
        b+=s['z2']
        if d:
            b+=comb(d-1,2)*(N-d+1)-sum(comb(max(0,len(S&set(G[y]))-1),2) for y in G if y not in S)
    return b

def wedge_identity(G):
    # Basis of degree 3 in original vertex coordinates; triangle boundary wedge vertex.
    V=list(G);idx={frozenset(t):i for i,t in enumerate(C(V,3))}; T=[t for t in C(V,3) if all(G.has_edge(*e) for e in C(t,2))]
    cols=[]
    for t in T:
        for v in V:
            cols.append(sum(1<<idx[frozenset((*e,v))] for e in C(t,2) if v not in e))
    s=stats(G)
    return s['q']+s['t']-rank(cols)

rng=random.Random(78);atlas=nx.graph_atlas_g();n1=n2=n3=0
for G in atlas:
    s=stats(G)
    assert wedge_identity(G)==s['b4']
    n1+=1
    if len(G) and nx.is_chordal(G):
        assert chordal_formula(G)==s['b4'], (sorted(G.edges()),chordal_formula(G),s)
        n2+=1
    if len(G)>1:
        # Every join decomposition is a partition of complement components.
        cc=list(nx.connected_components(nx.complement(G)))
        for k in range(1,1<<(len(cc)-1)):
            A=set().union(*(cc[i] for i in range(len(cc)) if k>>i&1)); H=set(G)-A
            assert join_formula(G.subgraph(A),G.subgraph(H))==s['b4']
            n3+=1
for _ in range(400):
    p=rng.randint(1,7);q=rng.randint(1,7)
    A=nx.gnp_random_graph(p,rng.random(),seed=rng.randrange(1<<32));H=nx.gnp_random_graph(q,rng.random(),seed=rng.randrange(1<<32));G=join(A,H);s=stats(G);a=stats(A);h=stats(H)
    assert join_formula(A,H)==s['b4'], (a,h,s,join_formula(A,H))
    assert s['beta1']==(a['c']-1)*(h['c']-1)
    assert s['beta2']==(a['c']-1)*h['beta1']+(h['c']-1)*a['beta1']
    n3+=1
print('PASS',n1,'atlas wedge identities,',n2,'chordal recurrences,',n3,'join formulas and 400 join Betti checks')
for n in range(2,12):
    for _ in range(20):
        H=nx.random_labeled_tree(n,seed=rng.randrange(1<<32))
        for r in [1,2,3,4]:
            e=list(H.edges());m2=sum(not set(a)&set(b) for a,b in C(e,2))
            assert stats(join(nx.empty_graph(r),H))['b4']==(r-1)*m2
print('PASS forest suspension formula 800 cases')
