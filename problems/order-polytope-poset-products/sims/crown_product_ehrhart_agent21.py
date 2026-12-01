#!/usr/bin/env python3
"""Exact trace formula and independent ideal DP for polygon POPs."""
from itertools import product
from math import comb
from poset_invariant_collision_agent21 import ideals,hstar

def trace_power(A,n):
    m=len(A)
    def mul(X,Y):
        Yt=list(zip(*Y));return [[sum(x*y for x,y in zip(row,col)) for col in Yt] for row in X]
    B=[[int(i==j) for j in range(m)] for i in range(m)]
    while n:
        if n&1:B=mul(B,A)
        n//=2
        if n:A=mul(A,A)
    return sum(B[i][i] for i in range(m))

def interval_matrix(L,U,kind):
    if kind=='pyramid':
        states=[(a,b) for a,b in product(*(range(l,u+1) for l,u in zip(L,U))) if a<=b]
        def upper(c):
            return sum(min(U[0],j)-c[0]+1 for j in range(c[1],U[1]+1))
    else:
        states=[(a,b,c) for a,b,c in product(*(range(l,u+1) for l,u in zip(L,U))) if max(a,b)<=c]
        def upper(c):
            return sum((min(U[0],j)-c[0]+1)*(min(U[1],j)-c[1]+1) for j in range(c[2],U[2]+1))
    return [[upper(tuple(max(a,b) for a,b in zip(u,v))) for v in states] for u in states]

def ehrhart(n,t,kind):
    total=0
    for s in range(t+1):
        for a,b in product(range(s+1),repeat=2):
            L,U=((0,a),(b,s)) if kind=='pyramid' else ((0,0,0),(a,b,s))
            total+=(t-s+1)*trace_power(interval_matrix(L,U,kind),n)
    return total

def poset(n,kind):
    """Natural labels and cover edges of actual face lattices."""
    if kind=='pyramid':
        m=2*n+2;E=[(0,i+1) for i in range(n)]+[(n+1+i,m-1) for i in range(n)]
        E += [(j+1,n+1+i) for i in range(n) for j in (i,(i+1)%n)]
        return 2*m,E+[(a+m,b+m) for a,b in E]+[(i,i+m) for i in range(m)]
    assert kind=='prism'
    m=2*n+1;E=[(n+i,2*n) for i in range(n)]+[(j,n+i) for i in range(n) for j in (i,(i+1)%n)]
    out=[(0,1+i+k*m) for k in (0,1) for i in range(n)]
    out += [(1+a+k*m,1+b+k*m) for k in range(3) for a,b in E]
    out += [(1+i+k*m,1+i+2*m) for k in (0,1) for i in range(m)]
    return 3*m+1,out

def evaluate_hstar(h,D,t):return sum(c*comb(t+D-i,D) for i,c in enumerate(h) if i<=t)

if __name__=='__main__':
    import argparse,time,json,sympy as sp
    p=argparse.ArgumentParser();p.add_argument('kind',choices=['pyramid','prism']);p.add_argument('n',type=int);a=p.parse_args()
    t0=time.monotonic();D,E=poset(a.n,a.kind);I=ideals(D,E);h=hstar(D,I)
    for t in range(3):assert ehrhart(a.n,t,a.kind)==evaluate_hstar(h,D,t)
    assert h[0]==h[-1]==1 and tuple(h)==tuple(reversed(h))
    x=sp.symbols('x');p=sp.Poly.from_list(list(reversed(h)),x,domain=sp.ZZ)
    assert p.gcd(p.diff()).degree()==0 and p.count_roots(-sp.oo,0)==p.degree()
    print(json.dumps({'n':a.n,'kind':a.kind,'dimension':D,'facets':len(E)+2,'vertices':len(I),'hstar':h,'negative_distinct_roots':p.degree(),'seconds':time.monotonic()-t0}))
