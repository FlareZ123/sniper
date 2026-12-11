#!/usr/bin/env python3
"""Exact rational certificate of 16-vertex base and 30-vertex pinched prism.
Python standard library only. All faces via intersections of facet vertex masks.
"""
from fractions import Fraction as Q
from itertools import combinations
from collections import Counter, defaultdict

A4 = [(-3,0,0,0), (0,-3,0,0), (0,0,-3,0), (0,0,0,-1),
      (-1,-1,2,-1), (1,-2,4,3), (4,7,-8,0), (1,1,1,3),
      (32,56,-88,0)]
b4 = [1,1,1,0,0,0,0,0,5]
PINCH = (0,6,8)

def dot(a,b): return sum(x*y for x,y in zip(a,b))
def rref(rows, n):
    a=[list(map(Q,r)) for r in rows]; p=[]; i=0
    for j in range(n):
        k=next((k for k in range(i,len(a)) if a[k][j]),None)
        if k is None: continue
        a[i],a[k]=a[k],a[i]; v=a[i][j]; a[i]=[x/v for x in a[i]]
        for k in range(len(a)):
            if k!=i and a[k][j]:
                v=a[k][j]; a[k]=[x-v*y for x,y in zip(a[k],a[i])]
        p.append(j); i+=1
        if i==len(a): break
    return a,p

def rank(rows,n): return len(rref(rows,n)[1])
def null(rows,n):
    a,p=rref(rows,n); out=[]
    for j in range(n):
        if j in p: continue
        x=[Q(0)]*n; x[j]=1
        for i,k in enumerate(p): x[k]=-a[i][j]
        out.append(x)
    return out

def vertices(A,b):
    d=len(A[0]); out=set()
    for I in combinations(range(len(A)),d):
        R,p=rref([list(A[i])+[b[i]] for i in I],d)
        if len(p)!=d: continue
        x=tuple(r[-1] for r in R)
        if all(dot(a,x)<=z for a,z in zip(A,b)): out.add(x)
    return sorted(out)

class Poly:
    def __init__(self,A,b):
        self.A=A;self.b=b;self.d=d=len(A[0]);self.V=V=vertices(A,b)
        assert V and rank([[x-y for x,y in zip(v,V[0])] for v in V[1:]],d)==d
        self.m=m=len(A);self.full=full=(1<<len(V))-1
        self.I=I=[sum(1<<j for j in range(m) if dot(A[j],v)==b[j]) for v in V]
        self.F=F=[sum(1<<i for i,z in enumerate(I) if z>>j&1) for j in range(m)]
        faces={full}
        for f in F: faces|={f&g for g in faces if f&g}
        self.C={}; self.by=by=defaultdict(list);self.dim={}
        for f in faces:
            c=(1<<m)-1
            for i,z in enumerate(I):
                if f>>i&1:c&=z
            self.C[f]=c;k=d-rank([A[j] for j in range(m) if c>>j&1],d)
            self.dim[f]=k;by[k].append(f)
        assert len(set(F))==m and set(F)==set(by[d-1])
    def edim(self,f):
        k=self.dim[f];d=self.d;A=self.A;c=self.C[f]
        B=null([A[j] for j in range(self.m) if c>>j&1],d); assert len(B)==k
        facets=[g for g in self.by[k-1] if g&f==g];m=len(facets)
        rows=[]
        for g in facets:
            j=next(j for j in range(self.m) if (self.C[g]^c)>>j&1)
            rows.append([dot(A[j],v) for v in B])
        constraints=[]
        for i in range(len(self.V)):
            if not f>>i&1:continue
            J=[j for j,g in enumerate(facets) if g>>i&1];assert rank([rows[j] for j in J],k)==k
            for u in null([[rows[j][q] for j in J] for q in range(k)],len(J)):
                z=[Q(0)]*m
                for j,v in zip(J,u):z[j]=v
                constraints.append(z)
        return m-rank(constraints,m)

if __name__=='__main__':
    P=Poly(A4,b4)
    assert len(P.V)==16 and P.edim(P.full)==5
    assert all(P.edim(f)>=5 for f in P.by[3])
    pin=P.full
    for j in PINCH:pin&=P.F[j]
    assert pin.bit_count()==2 and P.dim[pin]==1
    assert all(not f&pin for f in P.by[2] if f.bit_count()==3)
    print('P f-vector', [len(P.by[i]) for i in range(5)],'edim',P.edim(P.full))
    print('P facet (vertices,ridges,edim)',[(f.bit_count(),sum(g&f==g for g in P.by[2]),P.edim(f)) for f in P.F])
    print('P pinch vertex indices', [i for i in range(len(P.V)) if pin>>i&1])
    print('P triangles',sum(f.bit_count()==3 for f in P.by[2]))
    ah=tuple(sum(A4[j][k] for j in PINCH) for k in range(4));bh=sum(b4[j] for j in PINCH)
    A5=[tuple(a)+(0,) for a in A4]+[(0,0,0,0,-1),ah+(1,)]; b5=b4+[0,bh]
    H=Poly(A5,b5)
    assert len(H.V)==30 and H.edim(H.full)==6
    table=Counter((k,H.edim(f)) for k in (2,3,4) for f in H.by[k])
    assert not table[3,4] and table[2,3] and table[4,5]
    print('H f-vector',[len(H.by[i]) for i in range(6)],'edim',H.edim(H.full))
    print('H (face dimension,edge-map dimension): multiplicity',sorted(table.items()))
    print('PASS 16-vertex base, 30-vertex spectrum {3}; exact rational all-basis/all-face verification')
