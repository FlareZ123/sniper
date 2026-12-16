#!/usr/bin/env python3
"""Exact local diagnostics for the one-mark cubic universal transfer.
The manuscript's analytic and graph arguments do not rely on these tests.
"""
from fractions import Fraction as F
from itertools import product, combinations
from math import comb
from random import Random
import networkx as nx


def ident(n):
    return [[F(i == j) for j in range(n)] for i in range(n)]


def add(a,b):
    return [[x+y for x,y in zip(r,s)] for r,s in zip(a,b)]


def scale(a,c):
    return [[c*x for x in r] for r in a]


def mul(a,b):
    return [[sum(x*y for x,y in zip(r,s)) for s in zip(*b)] for r in a]


def norm(a):
    return max(sum(abs(x) for x in r) for r in a)


def projection_series():
    # Conjugate a near-1 scalar and near-0 nontrivial Jordan block by
    # a nonorthogonal shear.  All computations are rational.
    I=ident(3)
    S=[[F(1),F(2),F(-1)],[F(0),F(1),F(3)],[F(0),F(0),F(1)]]
    Si=[[F(1),F(-2),F(7)],[F(0),F(1),F(-3)],[F(0),F(0),F(1)]]
    assert mul(S,Si)==I
    P=mul(mul(S,[[F(1),F(0),F(0)],[F(0),F(0),F(0)],[F(0),F(0),F(0)]]),Si)
    tests=0
    for den in (100,200,500,1000,10000):
        e=F(1,den)
        for s in (-1,1):
            A=mul(mul(S,[[1+s*e,0,0],[0,e,e],[0,0,-e]]),Si)
            X=mul(A,add(I,scale(A,-1)))
            rho=4*norm(X)
            assert rho<1
            C=scale(add(scale(A,2),scale(I,-1)),F(1,2))
            cur=A
            power=I
            for j in range(1,18):
                power=mul(power,X)
                cur=add(cur,scale(mul(C,power),comb(2*j,j)))
                assert norm(add(cur,scale(P,-1))) <= norm(C)*rho**(j+1)/(1-rho)
                tests+=1
    # Scalar polynomials P_j have no constant term and degree <=2j+1.
    for j in range(1,101):
        c=[F(0)]*(2*j+2)
        for k in range(j+1):
            u=F(comb(2*j,j)*comb(j,k)*(-1)**k,2)
            c[j+k]-=u
            c[j+k+1]+=2*u
        assert c[0]==0 and c[-1]!=0
        assert sum(abs(x) for x in c)<=F(3,2)*8**j
        tests+=1
    return tests


def graded_inverse():
    # S(t)=S0+tS1+t^2S2.  Use f(S)=I-S and R=1.
    I=ident(2)
    S0=[[F(9,10),F(1,30)],[F(0),F(11,10)]]
    S1=[[F(1,100),F(0)],[F(1,200),F(-1,150)]]
    S2=[[F(-1,1000),F(1,1000)],[F(0),F(1,1000)]]
    T=add(add(S0,S1),S2)
    f=[add(I,scale(S0,-1)),scale(S1,-1),scale(S2,-1)]
    q=F(2)
    fn=sum(q**i*norm(x) for i,x in enumerate(f))
    assert q*fn<1
    B=norm(T)/(1-q*fn)
    zero=scale(I,0)
    power=[I]
    terms={}
    for k in range(19):
        for j,m in enumerate(power):
            if k+j<=18:
                terms.setdefault(k+j,[]).append(mul(T,m))
        nxt=[zero for _ in range(len(power)+2)]
        for i,a in enumerate(power):
            for j,b in enumerate(f):
                nxt[i+j]=add(nxt[i+j],mul(a,b))
        power=nxt
    cum=zero
    for m in range(19):
        for x in terms.get(m,[]):
            cum=add(cum,x)
        assert norm(add(cum,scale(I,-1)))<=B/q**(m+1)
    return 19


def dipole_check():
    # y^2+R^2*y-R*Q^2=0, w(0)=y/Q, w(b!=0)=1.
    # Verify the quadratic radial eigenvector and all literal weighted B blocks.
    cases=0
    groups=[(4,),(2,2),(5,),(6,),(8,),(4,2),(2,2,2),(9,),(3,3),(10,),
            (12,),(6,2),(16,),(8,2),(4,4),(4,2,2),(2,2,2,2)]
    for mod in groups:
        H=list(product(*(range(x) for x in mod)))
        h=len(H); z=H[0]; S=H[1:]; Q=h-1; R=h-2
        def plus(a,b): return tuple((x+y)%m for x,y,m in zip(a,b,mod))
        def neg(a): return tuple((-x)%m for x,m in zip(a,mod))
        def qa(a,b): return (a[0]+b[0],a[1]+b[1])
        def qm(a,b):
            c,d=a; e,f=b
            return (c*e+d*f*R*Q*Q,c*f+d*e-d*f*R*R)
        one=(F(1),F(0)); y=(F(0),F(1)); w0=(F(0),F(1,Q)); zero=(F(0),F(0))
        x=(F(0),F(1,R)); lam=(F(R*R),F(1))
        assert qm(lam,x)==(F(Q*Q),F(0))
        assert qm(w0,qa((F(R),F(0)),x))==(F(Q),F(0))
        assert 3*h<=2*R*Q
        for t,a,c in product(H,S,S):
            b=plus(a,c); e=plus(t,neg(b))
            literal=zero if e==z else (w0 if b==z else one)
            base=one if b!=t else zero
            formula=qa(base,qa(w0,(F(-1),F(0)))) if t!=z and b==z else base
            assert literal==formula
            cases+=1
    return cases


def components(rows,coords,tau):
    T=len(rows); G=nx.Graph(); G.add_nodes_from(range(T))
    for a,b in combinations(range(T),2):
        if all(abs(rows[a][c]-rows[b][c])<tau for c in coords): G.add_edge(a,b)
    return list(nx.connected_components(G))


def robust_projection():
    rng=Random(99); tables=0; pairs=0
    for T in range(2,10):
        for _ in range(20):
            # Every row has at least one robust distinguishing coordinate;
            # add tiny perturbations and row-dependent cable exponents.
            k=T+3
            base=[[F(rng.randrange(-3,4))+F(rng.randrange(-5,6),10000)
                   for c in range(k)] for a in range(T)]
            for a in range(T): base[a][a]+=10
            delta=min(max(abs(x-y) for x,y in zip(base[a],base[b]))
                      for a,b in combinations(range(T),2))
            assert delta>0
            shift=[F(rng.randrange(-50,51),7) for _ in range(T)]
            rows=[[v+s*shift[a] for v in base[a] for s in (1,2)] for a in range(T)]
            tau=delta/(3*T); coords=[]
            while True:
                comp=components(rows,coords,tau)
                if len(comp)==T: break
                a,b=sorted(next(c for c in comp if len(c)>1))[:2]
                c=max(range(2*k),key=lambda c:abs(rows[a][c]-rows[b][c]))
                assert abs(rows[a][c]-rows[b][c])>=delta/3
                coords.append(c)
                assert len(components(rows,coords,tau))>len(comp)
            assert len(coords)<=T-1
            for a,b in combinations(range(T),2):
                assert max(abs(rows[a][c]-rows[b][c]) for c in coords)>=tau
            M=comb(T,2)+1
            for _ in range(2000):
                es=[rng.randrange(1,M+1) for c in coords]
                val=[sum(e*rows[a][c] for e,c in zip(es,coords)) for a in range(T)]
                if min(abs(val[a]-val[b]) for a,b in combinations(range(T),2))>=delta/(10*T): break
            else: raise AssertionError('no sampled exponents')
            assert sum(es)<=T**3
            tables+=1; pairs+=comb(T,2)
    return tables,pairs


def rank_one_switch():
    rng=Random(9901); cases=0
    for r in range(1,7):
        for _ in range(20):
            n=3; u=[F(rng.randrange(1,9),5) for _ in range(n)]
            C=[[[F(rng.randrange(1,10)) for j in range(n)] for i in range(n)] for k in range(r)]
            lengths=[rng.choice([5,10]) for _ in range(r)]; lam=F(7,8)
            product_old=F(1)
            for A,s in zip(C,lengths):
                product_old*=lam**s*sum(A[i][j]*u[i]*u[j] for i,j in product(range(n),repeat=2))
            # Ring product using explicit trace of matrix products.
            P=ident(n)
            eps=F(1,10000)
            P_pert=ident(n)
            for k,(A,s) in enumerate(zip(C,lengths)):
                W=[[lam**s*u[i]*u[j] for j in range(n)] for i in range(n)]
                Wp=[[x*(1+eps*rng.choice([-1,1])) for x in row] for row in W]
                P=mul(P,mul(A,W)); P_pert=mul(P_pert,mul(A,Wp))
            assert sum(P[i][i] for i in range(n))==product_old
            z=sum(P_pert[i][i] for i in range(n))
            assert (1-eps)**r*product_old<=z<=(1+eps)**r*product_old
            cases+=1
    return cases


def cap_from_graph(G,edge):
    C=G.copy(); C.remove_edge(*edge)
    assert nx.is_connected(C)
    return C,edge


def attach_cap(G,a,b,C,ports,k):
    end=a
    for i in range(k):
        off=G.number_of_nodes(); new=nx.convert_node_labels_to_integers(C,first_label=off,label_attribute='old')
        old_to_new={d['old']:v for v,d in new.nodes(data=True)}
        G.add_nodes_from(new); G.add_edges_from(new.edges()); G.add_edge(end,old_to_new[ports[0]])
        end=old_to_new[ports[1]]
    G.add_edge(end,b)


def make_core(G,C,ports,k):
    # Each block starts from a cube or Heawood graph and gets a main path
    # with k modules.  The first is marked and all others have short caps.
    a,b=next(iter(G.edges())); G.remove_edge(a,b); end=a; mark=None
    for j in range(k):
        x,y=G.number_of_nodes(),G.number_of_nodes()+1
        G.add_edges_from([(end,x),(x,y)]); end=y
        if j==0: mark=(x,y)
        else: attach_cap(G,x,y,C,ports,1+(j%2))
    G.add_edge(end,b)
    return G,mark


def graph_rings():
    cases=0; vertices=0
    for g,base in [(4,nx.cubical_graph()),(6,nx.heawood_graph())]:
        C,ports=cap_from_graph(base,next(iter(base.edges())))
        for r in (1,2,3,5):
            for k in (1,2,4):
                G=nx.Graph(); marks=[]
                for i in range(r):
                    core,mark=make_core(base.copy(),C,ports,k+i%2)
                    off=G.number_of_nodes()
                    G.add_nodes_from(v+off for v in core)
                    G.add_edges_from((a+off,b+off) for a,b in core.edges())
                    marks.append(tuple(v+off for v in mark))
                for i in range(r):
                    attach_cap(G,marks[i][1],marks[(i+1)%r][0],C,ports,2+i%2)
                assert nx.is_connected(G) and nx.is_bipartite(G)
                assert all(d==3 for _,d in G.degree())
                assert nx.is_biconnected(G)
                assert nx.girth(G)>=g
                if g==4: assert nx.check_planarity(G)[0]
                cases+=1; vertices+=len(G)
    return cases,vertices


if __name__=='__main__':
    print('projection series checks:',projection_series())
    print('graded inverse cutoffs:',graded_inverse())
    print('dipole weighted entries:',dipole_check())
    print('robust projection tables/pairs:',robust_projection())
    print('rank-one switches:',rank_one_switch())
    print('literal cubic rings/vertices:',graph_rings())
    print('PASS')
