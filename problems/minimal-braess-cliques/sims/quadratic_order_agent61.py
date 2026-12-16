"""Exact rational diagnostics for the quadratic-order theorem."""
from fractions import Fraction as Q
from math import isqrt
import networkx as nx
import sympy as sp

def quantities(g):
    k=len(g); e=g.number_of_edges()
    L=sp.zeros(k)
    for i,j in g.edges():
        L[i,i]+=1; L[j,j]+=1; L[i,j]-=1; L[j,i]-=1
    B=(sp.eye(k)+L).inv()
    p=sp.Matrix([g.degree(i) for i in range(k)])
    mu=k+sum((3+p[i])*B[i,i] for i in range(k))
    return e,Q((4*k-mu)/e),Q((p.T*B*p)[0]/(2*e))

def threshold(k,m,e,r,u):
    s0=2*k; s=s0+e
    return (1+Q(s0,m))*((1+Q(s,m))*r+Q(6+u,m))-Q(5*k,m*m)

def floor_tri(z):
    return (isqrt(1+4*(z.numerator//z.denominator))-1)//2

def main():
    atlas=nx.graph_atlas_g()
    for k in range(3,8):
        q=k*(k-1)//2; m=100*(k+1)**2
        rC=Q(2,k+1); g0=Q(k,q*(k+1)**2)
        TC=threshold(k,m,q,rC,k-1)
        T=TC+g0/4; Z=Q(m*m,2)*(T-Q(1,2*m))
        b1=floor_tri(Z); b2=floor_tri(Z-b1*(b1+1))
        assert b1+b2<=m-2
        alpha=Q(1,2*m)+Q(2*(b1*(b1+1)+b2*(b2+1)),m*m)
        assert TC<alpha<=T
        count=0
        for g in atlas:
            if len(g)!=k or not g.number_of_edges(): continue
            e,r,u=quantities(g); count+=1
            if e==q:
                assert r==rC and u==k-1
            else:
                assert r-rC >= (q-e)*g0
                assert threshold(k,m,e,r,u)-TC >= (q-e)*g0/2
                assert threshold(k,m,e,r,u)>alpha
        z=k*k-k-1; j=k-1; e=j*(j-1)//2
        assert threshold(k,z,e,Q(2,k),k-2)==threshold(k,z,q,rC,k-1)
        print(k,count,m,b1,b2,"PASS")
if __name__=="__main__":
    main()
