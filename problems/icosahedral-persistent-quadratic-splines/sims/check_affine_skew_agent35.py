#!/usr/bin/env python3
"""Exact Q(phi) diagnostics; no floating point or external packages."""
from fractions import Fraction as F
from itertools import combinations, product

class Q:
    def __init__(self,a=0,b=0):
        if isinstance(a,Q): self.a,self.b=a.a,a.b
        else: self.a,self.b=F(a),F(b)
    def __add__(self,o):
        o=Q(o); return Q(self.a+o.a,self.b+o.b)
    __radd__=__add__
    def __neg__(self): return Q(-self.a,-self.b)
    def __sub__(self,o): return self+-Q(o)
    def __rsub__(self,o): return Q(o)+-self
    def __mul__(self,o):
        o=Q(o); a,b,c,d=self.a,self.b,o.a,o.b
        return Q(a*c+b*d,a*d+b*c+b*d)
    __rmul__=__mul__
    def conj(self): return Q(self.a+self.b,-self.b)
    def __truediv__(self,o):
        o=Q(o); norm=o*o.conj(); assert norm.b==0 and norm.a
        return self*o.conj()*Q(1/norm.a)
    def __eq__(self,o):
        o=Q(o); return (self.a,self.b)==(o.a,o.b)
    def __bool__(self): return self!=0
    def sign(self):
        # 2*(a+b*phi)=(2a+b)+b*sqrt(5).
        x,y=2*self.a+self.b,self.b
        if not x: return (y>0)-(y<0)
        if not y or (x>0)==(y>0): return (x>0)-(x<0)
        return ((x>0)-(x<0)) * ((x*x>5*y*y)-(x*x<5*y*y))

t=Q(0,1); u=1-t
P=[]
for k in range(3):
    for a,b in product((-1,1),repeat=2):
        v=(Q(0),Q(a),b*t); P.append(v[k:]+v[:k])
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def scale(a,b): return tuple(x*b for x in a)
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def cross(a,b): return (a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
def vsum(vs): return tuple(sum(v[j] for v in vs) for j in range(3))
def rank(A):
    A=[[Q(x) for x in row] for row in A]
    if not A: return 0
    i=0
    for j in range(len(A[0])):
        k=next((k for k in range(i,len(A)) if A[k][j]),None)
        if k is None: continue
        A[i],A[k]=A[k],A[i]
        p=A[i][j]; A[i]=[x/p for x in A[i]]
        for k in range(i+1,len(A)):
            if A[k][j]:
                q=A[k][j]; A[k]=[x-q*y for x,y in zip(A[k],A[i])]
        i+=1
        if i==len(A): break
    return i
E={ij for ij in combinations(range(12),2) if dot(P[ij[0]],P[ij[1]])==t}
faces=[f for f in combinations(range(12),3) if all(ij in E for ij in combinations(f,2))]
assert len(E)==30 and len(faces)==20
N=[{j for j in range(12) if tuple(sorted((i,j))) in E} for i in range(12)]
R=[tuple(x.conj() for x in p) for p in P]
for i in range(12):
    assert len(N[i])==5 and rank([list(P[j])+[Q(1)] for j in N[i]])==3
    assert vsum([R[j] for j in N[i]])==scale(R[i],2*u-1)
    for a,b in product(range(3),repeat=2):
        assert sum(P[j][a]*R[j][b] for j in N[i])==-P[i][a]*R[i][b]
for f in faces:
    assert rank([P[j] for j in f])==rank([R[j] for j in f])==3
planes=set()
for f in combinations(range(12),3):
    a,b,c=(P[i] for i in f); n=cross(sub(b,a),sub(c,a)); h=dot(n,a)
    S=frozenset(i for i,p in enumerate(P) if dot(n,p)==h)
    if len(S)>=4 and h: planes.add(S)
assert planes=={frozenset(s) for s in N}
print("PASS: 12 local identities, 20 conjugate face bases, 220 triples -> exactly 12 noncentral large planes")
def constraints(P,E,c):
    V=[sub(p,c) for p in P]; A=[]
    for i,j in sorted(E):
        row=[Q(0)]*(3*len(P))
        row[3*i:3*i+3]=V[j]; row[3*j:3*j+3]=scale(V[i],-1)
        A.append(row)
    return A
def trace_rank(A,f,n):
    B=[]
    for i in f:
        for j in range(3):
            row=[Q(0)]*(3*n); row[3*i+j]=Q(1); B.append(row)
    return rank(A+B)-rank(A)
zero=(Q(0),)*3
centres=[zero,scale(P[0],Q(2)),scale(P[0],t/(t+2))]
centres.append(scale(add(P[0],P[next(iter(N[0]))]),t/(2*t+2)))
for f in faces:
    c=scale(vsum([P[j] for j in f]),Q(F(1,3)))
    A=constraints(P,E,c)
    assert rank(A)==27 and trace_rank(A,f,12)==6
for c in centres: assert rank(constraints(P,E,c))==27
print("PASS: all 20 face centroids have rank 27 and full trace rank 6; four other viewpoints")
# Explicit two-cap realization. The outward face normal n has positive height h.
face=faces[0]; n=vsum([P[j] for j in face]); h=dot(n,P[face[0]])
f=scale(n,Q(F(1,3))); eps=delta=Q(F(1,100))
def cap(p):
    z=(h-dot(n,p))/h; pt=add(p,scale(f,z))
    return add(f,scale(add(scale(sub(pt,f),eps),scale(f,delta*z)),Q(1)/(eps+z)))
P2=P.copy(); ids={}
for i,p in enumerate(P):
    if i in face:
        assert cap(p)==p; ids[i]=i
    else:
        ids[i]=len(P2); P2.append(cap(p))
E2=E|{tuple(sorted((ids[i],ids[j]))) for i,j in E}
faces2=[g for g in faces if g!=face]+[tuple(ids[i] for i in g) for g in faces if g!=face]
assert len(P2)==21 and len(E2)==57 and len(faces2)==38
# Exact strict facet test, no other vertex on a retained face.
for g in faces2:
    a,b,c=(P2[i] for i in g); nn=cross(sub(b,a),sub(c,a))
    signs={dot(nn,sub(p,a)).sign() for i,p in enumerate(P2) if i not in g}
    assert signs in ({1},{-1}), (g,signs)
for c in (zero,f,cap(zero)):
    assert rank(constraints(P2,E2,c))==51
print("PASS: two-cap convexity (38 strict facets) and rank 51 at old centre, interface centroid, new centre")
