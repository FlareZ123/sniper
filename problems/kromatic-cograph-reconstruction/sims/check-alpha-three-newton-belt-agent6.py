#!/usr/bin/env python3
"""Exact profile/face regression for alpha=3 clique padding. Requires networkx."""
from collections import Counter
from fractions import Fraction as F
import networkx as nx


def profiles(G):
    n=len(G); ed=list(G.edges())
    return Counter((S.bit_count(),sum((S>>i&1) and (S>>j&1) for i,j in ed)) for S in range(1<<n))


def upper(P):
    best={}
    for k,m in P:best[k]=max(best.get(k,0),m)
    U=[]
    for k,m in sorted(best.items()):
        while len(U)>=2:
            x,y=U[-2];a,b=U[-1]
            if (b-y)*(k-a)>(m-b)*(a-x):break
            U.pop()
        U.append((k,m))
    return [(F(d-b,c-a),(a,b),(c,d)) for (a,b),(c,d) in zip(U,U[1:]) if d>b]


def top(s,p):
    k,m=p;return (k+s,m+s*k,s*m)


def actual_face(P,s,a,b,c):
    W=None;out=set()
    for k,m in P:
        for j in range(s+1):
            v=top(j,(k,m));q=a*v[0]+b*v[1]+c*v[2]
            if W is None or q>W:W=q;out={v}
            elif q==W:out.add(v)
    return W,out


def onseg(v,x,y):
    d=tuple(y[i]-x[i] for i in range(3));i=next(i for i in range(3) if d[i]);t=F(v[i]-x[i],d[i]);return 0<=t<=1 and all(v[j]==x[j]+t*d[j] for j in range(3))


def test_first(P,s,U):
    h,p,q=U[0];assert p==(0,0)
    A=max(k for k,m in P if m==0);T=top(s,q)
    assert P[q]==1
    _,face=actual_face(P,s,0,-h/s,(1+h/s)/s)
    expected={(k,0,0) for k in range(max(A,s)+1)}|{top(s,x) for x in P if x[1]==h*x[0]}
    assert face==expected
    assert {v for v in face if onseg(v,(0,0,0),T)}=={(0,0,0),T}
    return T


def bottom(P,a,b):
    W=max(a*k+b*m for k,m in P)
    return W,{(k,m,0) for k,m in P if a*k+b*m==W}


def solve_right(P,s,h,H):
    b=min(F(H-s*h+h*k,m-s*k+s*s) for k,m in P if m-s*k+s*s>0)
    assert b>=-h/s
    a=-h-s*b;c=(1-b)/s
    W,B=bottom(P,a,b);assert W==s*a+H
    return a,b,c,B


def solve_left(P,s,h,H):
    A=max(k for k,m in P if m==0)
    if A<=s:return None
    a=min(F(H+h*m/s,k-m/F(s)-s) for k,m in P if k-m/F(s)-s>0)
    assert a>0
    b=(-h-a)/s;c=(1-b)/s
    W,B=bottom(P,a,b);assert W==s*a+H
    return a,b,c,B


def test_belt(P,s):
    U=upper(P);assert U
    test_first(P,s,U)
    A=max(k for k,m in P if m==0);bad=0;count=0
    for h,p,q in U[1:]:
        H=p[1]-h*p[0];assert H>0
        R=solve_right(P,s,h,H);L=solve_left(P,s,h,H)
        sides=[R]+([L] if L else [])
        triangle=False
        for a,b,c,B in sides:
            W,face=actual_face(P,s,a,b,c)
            assert W==s*a+H
            tops={top(s,x) for x in P if x[1]-h*x[0]==H}
            expected=B|tops
            expected|={top(j,x) for j in range(1,s) for x in P if (x[0],x[1],0) in B and top(s,x) in tops}
            assert face==expected
            if len(B)==1:
                triangle=True
                assert top(s,p) in face and top(s,q) in face
        if s==1 and A>1:assert len(L[3])==1 and L[3]=={(A,0,0)}
        if s>=U[0][0]:assert len(R[3])==1
        count+=1
        if not triangle:bad+=1
    assert U[-1][2][1]==max(m for k,m in P)
    return count,bad


def odd_core(G):
    H=G.copy()
    while True:
        z=next((v for v,d in H.degree if d==0),None)
        if z is not None:H.remove_node(z);continue
        z=next((v for v,d in H.degree if d==1),None)
        if z is None:break
        H.remove_nodes_from([z,next(iter(H[z]))])
    return any(len(C)%2 and all(H.degree[v]==2 for v in C) for C in nx.connected_components(H))


def evaluate(P):
    D=Counter()
    for (k,m),v in P.items():D[m-k]+=(-1)**k*v
    return any(D.values())


def main():
    graphs=0;cases=0;faces=0;double=0;odd=0;exceptions=0
    for G in nx.graph_atlas_g():
        if not G.edges or any(nx.triangles(G).values()):continue
        G=nx.convert_node_labels_to_integers(G);P=profiles(G);graphs+=1
        assert evaluate(P)!=odd_core(G)
        odd+=odd_core(G);exceptions+=odd_core(G) and any(d==0 for _,d in G.degree)
        for s in range(1,8):
            f,b=test_belt(P,s);cases+=1;faces+=f;double+=b
    # An explicit simultaneous tie in both belts (not a reducibility claim).
    P={(0,0):1}
    from math import comb
    for a,b in [(9,3),(9,1),(1,1),(1,0)]:
        Q=Counter()
        for i in range(a+1):
            for j in range(b+1):Q[i+j,i*j]+=comb(a,i)*comb(b,j)
        R=Counter()
        for (k,m),x in P.items():
            for (l,n),y in Q.items():R[k+l,m+n]+=x*y
        P=R
    f,b=test_belt(P,2);assert b==1
    # Explicit noncograph obstruction: complement C consists of C5 plus one isolate.
    P=profiles(nx.disjoint_union(nx.cycle_graph(5),nx.empty_graph(1)))
    assert not evaluate(P)
    print(dict(triangle_free_graphs=graphs,graph_padding_cases=cases,subsequent_upper_edges=faces,double_ties=double,odd_core_graphs=odd,odd_core_with_isolate=exceptions,explicit_double_tie=b))


if __name__=='__main__':main()
