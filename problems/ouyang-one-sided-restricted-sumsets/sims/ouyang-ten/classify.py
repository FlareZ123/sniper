import sys,math,collections
from fractions import Fraction as F
from itertools import combinations
from sympy import Matrix,ilcm
from sympy.matrices.normalforms import hermite_normal_form

def rows(b,p):
    seen={};mat=[]
    for i in range(len(b)):
        for j in range(i):
            v=b[i]-b[j];a=i;c=j
            if v>p//2:v=p-v;a,c=c,a
            if v not in seen:seen[v]=(a,c);continue
            u,w=seen[v];row=[0]*len(b);row[a]+=1;row[c]-=1;row[u]-=1;row[w]+=1;mat.append(row[1:])
    return mat

def lift(b,p):
    M=Matrix(rows(b,p));ns=M.nullspace();assert len(ns)==2
    q=1
    for v in ns:
        for x in v:q=int(ilcm(q,x.q))
    P=Matrix([[0]+[int(x*q) for x in v] for v in ns]);H=hermite_normal_form(P);assert H.shape==(2,2)
    C=H.inv()*P;assert all(x.q==1 for x in C)
    pts=[tuple(map(int,C[:,i])) for i in range(C.cols)]
    return pts

def canon(pts):
    D={(a-c,b-d) for a,b in pts for c,d in pts};best=None
    for x,y in D:
        for u,v in D:
            det=x*v-y*u
            if abs(det)!=1:continue
            z=[((a*v-b*u)//det,(x*b-y*a)//det) for a,b in pts]
            # normalize translation separately in x and y
            a0=min(a for a,b in z);b0=min(b for a,b in z)
            z=tuple(sorted((a-a0,b-b0) for a,b in z))
            if best is None or z<best:best=z
    assert best is not None,pts
    return best

H=collections.Counter();spans=collections.defaultdict(int);rankcounts=collections.Counter()
for ln in open(sys.argv[1]):
    v=list(map(int,ln.split()));assert len(v)==24
    p,D,r,d=v[:4];b=v[4:14];rep=v[14:];rankcounts[D,r]+=1
    if r==8:spans[D]=max(spans[D],d);continue
    assert r==7
    P=lift(b,p);L={(a-c,b-d) for a,b in P for c,d in P};assert len(L)==D
    C=canon(P);H[D,C]+=1
print('rank counts',rankcounts,'rank8 spans',dict(spans))
for (D,C),cnt in sorted(H.items()):print(D,cnt,C)
