#!/usr/bin/env python3
"""Exact certificate for the orientation-sensitive one-end Sobolev cover.
No external libraries; integer polynomial subdivision, adapted from A98/A36/A109.
"""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations
from math import comb, gcd, lcm
import argparse

DIMS = 5
DEG = 6
ZERO = (0,) * DIMS
H = F(5671, 20000)
N = 16
LOW = F(269,1000)
CUT = F(21,100)

def add(*ps):
    z = defaultdict(int)
    for p in ps:
        for k, v in p.items(): z[k] += v
    return {k:v for k,v in z.items() if v}

def scale(p,c): return {k:v*c for k,v in p.items() if v*c}

def mul(*ps):
    z={ZERO:1}
    for p in ps:
        t=defaultdict(int)
        for a,v in z.items():
            for b,w in p.items(): t[tuple(x+y for x,y in zip(a,b))] += v*w
        z={k:v for k,v in t.items() if v}
    return z

def split(p,i,j):
    # Child replacing vertex j by midpoint of i,j, scale by 2**6.
    out=defaultdict(int)
    for a,c in p.items():
        for k in range(a[i]+1):
            b=list(a); b[i]-=k; b[j]+=k
            out[tuple(b)] += c*comb(a[i],k)*2**(DEG-a[j]-k)
    out={k:v for k,v in out.items() if v}
    if not out:return out
    g=gcd(*out.values())
    return {k:v//g for k,v in out.items()} if g>1 else out

def active_intervals(lines):
    out=[]
    for a,b in lines:
        lo,hi=F(0),F(1)
        for c,d in lines:
            if b>d:hi=min(hi,(c-a)/(b-d))
            elif b<d:lo=max(lo,(c-a)/(b-d))
            elif a>c:lo,hi=F(1),F(0)
        out.append((lo,hi))
    return out

def meets(V,den,interval,coord):
    lo,hi=interval
    return lo<=hi and min(w[coord] for w in V)*hi.denominator<=den*hi.numerator and max(w[coord] for w in V)*lo.denominator>=den*lo.numerator

def intersects(V,den,ui,vi,half):
    if half and 2*max(w[1]+w[3] for w in V)<den:return False
    return meets(V,den,ui,1) and meets(V,den,vi,0)

EDGES=list(combinations(range(DIMS),2))
def cert(poly,ui,vi,half,maxnodes=1000000):
    V=tuple(tuple(int(i==j) for j in range(DIMS)) for i in range(DIMS))
    stack=[(poly,V,0)]
    nodes=leaves=skipped=maxd=0
    while stack:
        p,V,depth=stack.pop();nodes+=1
        if not intersects(V,2**depth,ui,vi,half):skipped+=1;continue
        if all(c>=0 for c in p.values()):leaves+=1;maxd=max(maxd,depth);continue
        assert nodes<maxnodes and depth<90,(nodes,depth,min(p.values()),V,ui,vi,half)
        i,j=max(EDGES,key=lambda ij:sum((a-b)**2 for a,b in zip(V[ij[0]],V[ij[1]])))
        V2=tuple(tuple(2*a for a in v) for v in V)
        mid=tuple(a+b for a,b in zip(V[i],V[j]));A,B=list(V2),list(V2);A[j]=B[i]=mid
        # Avoid constructing the polynomial of a child already outside the domain.
        for ii,jj,Vn in ((j,i,tuple(B)),(i,j,tuple(A))):
            if not intersects(Vn,2**(depth+1),ui,vi,half):
                nodes+=1;skipped+=1
            else:stack.append((split(p,ii,jj),Vn,depth+1))
    assert nodes==2*(leaves+skipped)-1
    return leaves,skipped,maxd

z=[{tuple(int(i==j) for j in range(DIMS)):1} for i in range(DIMS)]
v,u,pv,ru,q=z
S=add(*z);p,r=add(v,pv),add(u,ru)
A,B=add(S,scale(u,-1)),add(S,scale(v,-1))
M=add(mul(q,add(S,scale(q,-1)),A,B),mul(p,add(p,scale(q,2)),u,B),mul(r,add(r,scale(q,2)),v,A),scale(mul(p,r,u,v),-2))
MAB=mul(M,A,B)

def build(h,k,l1,l2):
    a,b=l1;c,d=l2
    D=lcm((h+k).denominator,(a-h).denominator,b.denominator,(c-k).denominator,d.denominator)
    NP=add(scale(mul(A,B,S),int((h+k)*D)),mul(p,add(scale(S,int((a-h)*D)),scale(u,int(b*D))),B),mul(r,add(scale(S,int((c-k)*D)),scale(v,int(d*D))),A))
    P=add(mul(NP,NP),scale(MAB,-D*D))
    assert all(sum(a)==DEG for a in P)
    return P

def reflect(lines):return [(a+b,-b) for a,b in lines]

def setup(low,cut):
    hs=[H+(F(1,2)-H)*i/N for i in range(N+1)]
    left=[(x,1/(4*x)-x) for x in hs]
    base=left+reflect(left[:-1]);xs=[F(0)]+[(b[0]-a[0])/(a[1]-b[1]) for a,b in zip(left,left[1:])]+[F(1,2)]
    assert all(a<b for a,b in zip(xs,xs[1:])) and F(0)<cut<xs[1]
    area=2*sum(a*(d-c)+m*(d*d-c*c)/2 for (a,m),c,d in zip(left,xs,xs[1:]))
    slope=left[0][1]+(H-low)/cut
    assert F(1,4)<low<H and slope>=1/(4*low)-low
    UL=base+[(low,slope)];UR=reflect(UL)
    I=active_intervals(UL);J=active_intervals(UR)
    assert I[-1]==(F(0),cut) and J[-1]==(1-cut,F(1))
    assert J==[(1-b,1-a) for a,b in I]
    saved=(H-low)*cut/2
    assert area-saved<F(417,1000) and saved>F(7783,20000000)
    print('h,alpha',low,cut,'base area',float(area),'saving',saved,'area',float(area-saved),flush=True)
    return UL,UR,I,J

def run(low=LOW,cut=CUT,which='all'):
    UL,UR,I,J=setup(low,cut)
    cases=[('good',H,H,UL,UL,I,I,False),('bad-half',low,low,UR,UR,J,J,True),('same-left',low,H,UR,UL,J,I,True)]
    for name,h,k,L,R,LI,RI,half in cases:
        if which not in ('all',name):continue
        polys=leaves=skipped=maxd=0
        for i,(l1,ui) in enumerate(zip(L,LI)):
            if name=='good' and i!=len(L)-1:continue # no cut => base inequality; good is symmetric in u,v
            if ui[0]>ui[1]:continue
            for j,(l2,vi) in enumerate(zip(R,RI)):
                if vi[0]>vi[1] or (half and vi[0]>F(1,2)) or ui[0]+vi[0]>1:continue
                P=build(h,k,l1,l2)
                l,s,d=cert(P,ui,vi,half)
                polys+=1;leaves+=l;skipped+=s;maxd=max(maxd,d)
                if l>1000 or d>35:print(name,i,j,l,s,d,flush=True)
        print('PASS',name,polys,'polynomials',leaves,'proved leaves',skipped,'out-of-domain leaves',maxd,'max depth',flush=True)
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--h',type=F,default=LOW);ap.add_argument('--cut',type=F,default=CUT);ap.add_argument('--case',choices=['all','good','bad-half','same-left'],default='all');args=ap.parse_args();run(args.h,args.cut,args.case)
