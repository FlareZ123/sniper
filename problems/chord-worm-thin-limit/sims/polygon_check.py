#!/usr/bin/env python3
"""Exact simplex Bernstein certificates for a rational tangent-polygon cover.
No external libraries. All signs and subdivision identities use integer arithmetic.
"""
from fractions import Fraction as F
from math import comb,lcm,gcd
from collections import defaultdict
from itertools import combinations
import sys

DIMS=5; DEG=6
zero=(0,)*DIMS

def add(*ps):
    z=defaultdict(int)
    for p in ps:
        for k,v in p.items():z[k]+=v
    return {k:v for k,v in z.items() if v}
def scale(p,c):return {k:v*c for k,v in p.items() if v*c}
def mul(*ps):
    z={zero:1}
    for p in ps:
        t=defaultdict(int)
        for a,v in z.items():
            for b,w in p.items():t[tuple(x+y for x,y in zip(a,b))]+=v*w
        z={k:v for k,v in t.items() if v}
    return z

def split(p,i,j):
    """Child replacing vertex j by midpoint of vertices i,j. Multiply by 2^DEG."""
    out=defaultdict(int)
    for a,c in p.items():
        for k in range(a[i]+1):
            b=list(a);b[i]-=k;b[j]+=k
            out[tuple(b)]+=c*comb(a[i],k)*2**(DEG-a[j]-k)
    out={k:v for k,v in out.items() if v}
    g=gcd(*out.values());return {k:v//g for k,v in out.items()} if g>1 else out

def cert(poly,maxnodes=500000):
    # Vertex coordinates in standard simplex, scaled by common dyadic power.
    V=tuple(tuple(int(i==j) for j in range(DIMS)) for i in range(DIMS))
    stack=[(poly,V,0)];nodes=0;leaves=0;maxd=0
    while stack:
        p,V,depth=stack.pop();nodes+=1
        neg=[a for a,c in p.items() if c<0]
        if not neg:
            leaves+=1;maxd=max(maxd,depth);continue
        assert nodes<maxnodes and depth<70,(nodes,depth,min(p.values()),V)
        # Longest edge in exact integer coordinates. The choice is just a heuristic;
        # either midpoint split yields two simplexes whose union is the original.
        i,j=max(combinations(range(DIMS),2),key=lambda ij:sum((a-b)**2 for a,b in zip(V[ij[0]],V[ij[1]])))
        V2=tuple(tuple(2*a for a in v) for v in V)
        mid=tuple(a+b for a,b in zip(V[i],V[j]))
        A=list(V2);B=list(V2);A[j]=mid;B[i]=mid
        stack.append((split(p,j,i),tuple(B),depth+1));stack.append((split(p,i,j),tuple(A),depth+1))
    assert nodes==2*leaves-1
    return leaves,maxd

def build(h,lines):
    z=[{tuple(int(i==j) for j in range(DIMS)):1} for i in range(DIMS)]
    v,u,pv,ru,q=z;S=add(*z);p=add(v,pv);r=add(u,ru);A=add(S,scale(u,-1));B=add(S,scale(v,-1))
    M=add(mul(q,add(S,scale(q,-1)),A,B),mul(p,add(p,scale(q,2)),u,B),mul(r,add(r,scale(q,2)),v,A),scale(mul(p,r,u,v),-2))
    MAB=mul(M,A,B)
    for i,(hi,mi) in enumerate(lines):
        for j,(hj,mj) in enumerate(lines[i:],i):
            D=lcm((2*h).denominator,(hi-h).denominator,mi.denominator,(hj-h).denominator,mj.denominator)
            N=add(scale(mul(A,B,S),int(2*h*D)),mul(p,add(scale(S,int((hi-h)*D)),scale(u,int(mi*D))),B),mul(r,add(scale(S,int((hj-h)*D)),scale(v,int(mj*D))),A))
            P=add(mul(N,N),scale(MAB,-D*D))
            assert all(sum(a)==DEG for a in P)
            yield i,j,P

def run(h,n):
    hs=[h+(F(1,2)-h)*i/n for i in range(n+1)]
    right=[(x,1/(4*x)-x) for x in hs]
    lines=right+[(a+b,-b) for a,b in right[:-1]]
    xs=[F(0)]+[(b[0]-a[0])/(a[1]-b[1]) for a,b in zip(right,right[1:])]+[F(1,2)]
    A=2*sum(a*(d-c)+m*(d*d-c*c)/2 for (a,m),c,d in zip(right,xs,xs[1:]))
    assert all(a<b for a,b in zip(xs,xs[1:]))
    if h==F(5671,20000) and n==16: assert A<F(418324,1000000)
    print('h',h,'n',n,'area',A,float(A),flush=True)
    total=0;depth=0
    for i,j,P in build(h,lines):
        l,d=cert(P);total+=l;depth=max(depth,d);print(i,j,'leaves',l,'depth',d,flush=True)
    print('PASS',len(lines)*(len(lines)+1)//2,'polynomials',total,'simplexes','max depth',depth,flush=True)
if __name__=='__main__':
    run(F(sys.argv[1]) if len(sys.argv)>1 else F(5671,20000),int(sys.argv[2]) if len(sys.argv)>2 else 16)
