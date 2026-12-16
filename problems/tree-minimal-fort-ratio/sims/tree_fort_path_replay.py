#!/usr/bin/env python3
"""Exact companion certificate for eventual path extremality, with finite cut checks."""
from fractions import Fraction as Q
from tree_fort_ratio_replay import states
import networkx as nx

LO, HI = Q(132471795724474,10**14), Q(132471795724475,10**14)
b = Q(999,1000)
EPS=Q(1,10000)
J=((0,1,1),(0,0,1),(1,0,0))

def matmul(X,Y):
    return tuple(tuple(sum(X[i][k]*Y[k][j] for k in range(3)) for j in range(3)) for i in range(3))

def rational_certificate():
    f=lambda p:p**3-p-1
    assert f(LO)<0<f(HI)
    x=1/(LO*b)
    C=1/LO+1/LO**2*((1+4*x+x*x)/(1-x)**4-1)
    assert C<735
    assert 735*b**7499<HI**-3
    dlo,dhi=2*LO+HI**-2,2*HI+LO**-2
    c_lo,c_hi=LO**2/dhi,HI**2/dlo
    assert Q(545,1000)<c_lo<c_hi<Q(546,1000)
    vlo,vhi=(LO,1/HI,Q(1)),(HI,1/LO,Q(1))
    ulo,uhi=(Q(1),1/HI,LO),(Q(1),1/LO,HI)
    M=tuple(tuple(int(i==j) for j in range(3)) for i in range(3))
    for _ in range(60):M=matmul(M,J)
    for i in range(3):
        for j in range(3):
            lower=(1-EPS)*HI**60*vhi[i]*uhi[j]/dlo
            upper=(1+EPS)*LO**60*vlo[i]*ulo[j]/dhi
            assert lower<M[i][j]<upper
    assert 1470/LO**60<Q(7,100000)
    assert ((1-EPS)-(1+EPS)*b)*c_lo>Q(7,100000)
    assert 1000000-(2*7500-2)>60*(2*7500-3)
    return M

def count_cut(T,u,v):
    U=T.copy();U.remove_edge(u,v)
    L=U.subgraph(nx.node_connected_component(U,u))
    R=U.subgraph(nx.node_connected_component(U,v))
    A,B,C,D,*_=states(L,u)
    a,b,c,d,*_=states(R,v)
    expected=B*b+A*c+C*a+D+d
    A0,B0,C0,D0,*_=states(T,u)
    assert expected==A0+D0

def main():
    print('J^60 =',rational_certificate())
    nt=ne=0
    for n in range(2,13):
        for T in nx.nonisomorphic_trees(n):
            for u,v in T.edges:
                count_cut(T,u,v);ne+=1
            nt+=1
    print('PASS exact eventual-path threshold 1000000,',nt,'trees,',ne,'cut identities')

if __name__=='__main__':main()
