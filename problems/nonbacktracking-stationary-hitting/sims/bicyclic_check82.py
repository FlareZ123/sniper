"""Exact rational check of the theta, figure-eight, and barbell formulas."""
from fractions import Fraction as F
import networkx as nx
from nbwalk_check import hit
from itertools import combinations_with_replacement
import sys

def Ktheta(a,b,c):
    m=a+b+c;e2=a*b+a*c+b*c;e3=a*b*c
    return F(10*m**3-24*m*m+2*m+3*(m-1)*e2+3*e3,18*m*m)

def Kfig(a,b):
    m=a+b
    return F((m-2)*(10*m*m+6*a*b-m),18*m*m)

def Kbar(a,b,c):
    m=a+b+c
    A=15*c**3-33*c*c*m+9*c*c+21*c*m*m+6*c*m+6*c+13*m**3-27*m*m+2*m
    return F(A+(21*m-45*c-18)*a*b,24*m*m)

def build(branch,paths):
    g=nx.Graph();g.add_nodes_from(range(branch));last=branch
    for u,v,l in paths:
        cur=u
        for i in range(l-1):g.add_edge(cur,last);cur=last;last+=1
        g.add_edge(cur,v)
    return g

def exact(g):
    N=2*g.number_of_edges()
    return sum(F(g.degree(v),N)*hit(g,set(g)-{v},F(1)) for v in g)

def main():
    lim=int(sys.argv[1]) if len(sys.argv)>1 else 9;cnt=0
    for n in range(4,lim+1):
        m=n+1;rows=[]
        for a,b,c in combinations_with_replacement(range(1,m),3):
            if a+b+c!=m or b<2:continue
            rows.append(('theta',(a,b,c),Ktheta(a,b,c),build(2,[(0,1,a),(0,1,b),(0,1,c)])))
        for a in range(3,m//2+1):
            b=m-a;rows.append(('fig8',(a,b),Kfig(a,b),build(1,[(0,0,a),(0,0,b)])))
        for c in range(1,m-5):
            for a in range(3,(m-c)//2+1):
                b=m-c-a;rows.append(('barbell',(a,b,c),Kbar(a,b,c),build(2,[(0,0,a),(1,1,b),(0,1,c)])))
        for fam,lengths,K,g in rows:
            assert len(g)==n and g.number_of_edges()==m and min(dict(g.degree()).values())==2
            x=exact(g);assert K==x,(fam,lengths,K,x);cnt+=1
        mx=max(row[2] for row in rows);args=[(fam,l) for fam,l,K,g in rows if K==mx]
        print(n,mx,args,flush=True)
    print(f'PASS {cnt} exact bicyclic family formulas through n={lim}',flush=True)
if __name__=='__main__':main()
