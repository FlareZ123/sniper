#!/usr/bin/env python3
"""Independent exact Spin(10) curvature-isotropy rank check, A81.

Uses a distinct coordinate order, an exact rational change-of-basis inverse,
a different field (127), deterministic curvature row enumeration and streaming
row-space elimination. Reproduces the metric in A34's frozen manuscript.
Only numpy and sympy are required. No floating-point arithmetic.
"""
import itertools as it
import sys
import numpy as np
import sympy as sp

P = int(sys.argv[1]) if len(sys.argv)>1 else 127
assert 3 <= P <= 1009 and sp.isprime(P)
D = 45
I = np.int64

def E(n,i,j):
    z=np.zeros((n,n),dtype=I);z[i,j]=1;return z

def S(n,i,j): return E(n,i,j)-E(n,j,i)
def T(n,i,j): return E(n,i,j)+E(n,j,i)
def real(A,B): return np.concatenate([np.concatenate([A,-B],axis=1),np.concatenate([B,A],axis=1)],axis=0)
def Z(n): return np.zeros((n,n),dtype=I)
def embed(A,n,inds):
    B=Z(n);B[np.ix_(inds,inds)]=A;return B

def su_basis(n):
    return [real(S(n,i,j),Z(n)) for i,j in it.combinations(range(n),2)] + [real(Z(n),T(n,i,j)) for i,j in it.combinations(range(n),2)] + [real(Z(n),E(n,i,i)-E(n,n-1,n-1)) for i in range(n-1)]

# Distinct ordering of the first su(4) block, which has an invariant Gram form.
s4=su_basis(4)
h=[(embed(X,9,list(range(8))),embed(X,10,[0,1,2,3,5,6,7,8])) for X in s4]
m=[(a,Z(10)) for a,b in h]
m.append((embed(real(Z(4),np.eye(4,dtype=I)),9,list(range(8))),Z(10)))
# Coefficient matrices of complex antilinear maps, written with real blocks.
def anti(A,B): return np.block([[A,B],[B,-A]])
triples=[(0,1,2,3,1),(0,2,1,3,-1),(0,3,1,2,1)]
for eps in (1,-1):
    for i,j,k,l,s in triples:
        X=S(4,i,j);Y=s*S(4,k,l)
        for A,B in [(X+eps*Y,Z(4)),(Z(4),X-eps*Y)]:
            m.append((embed(anti(A,B),9,list(range(8))),Z(10)))
m.extend((S(9,i,8),Z(10)) for i in range(8))
m.extend((Z(9),real(S(5,i,4),Z(5))) for i in range(4))
m.extend((Z(9),real(Z(5),T(5,i,4))) for i in range(4))
m.append((Z(9),real(Z(5),np.diag(np.array([1,1,1,1,-4],dtype=I)))))
assert len(h)==15 and len(m)==D
basis=h+m
G=np.zeros((D,D),dtype=I)
for i,j in it.product(range(15),repeat=2): G[i,j]=-np.trace(m[i][0]@m[j][0])
for i in range(16,22): G[i,i]=2
for i in range(22,28): G[i,i]=3
for j in range(8):
    i,k=28+j,36+j;G[i,i]=5;G[k,k]=7;G[i,k]=G[k,i]=1
G[15,15],G[44,44],G[15,44],G[44,15]=11,13,2,2
assert all(G[i,i]>0 for i in range(D)) and 5*7-1>0 and 11*13-4>0

def vector(a,b):
    # Coordinates consist of the entire independent upper triangle of so(9),
    # all real off-diagonals then all imaginary off-diagonals then diagonals.
    ij=list(it.combinations(range(5),2))
    return np.array([a[i,j] for i,j in it.combinations(range(9),2)] + [b[i,j] for i,j in ij] + [b[i+5,j] for i,j in ij] + [b[i+5,i] for i in range(4)],dtype=I)

C=np.column_stack([vector(a,b) for a,b in basis]);Ci=sp.Matrix(C).inv()
q=sp.ilcm(*[v.q for v in Ci]);q=int(q);assert q==4
N=np.array(Ci*q,dtype=I);assert np.array_equal(N@C,q*np.eye(60,dtype=I))
# All 60x60 commutators reconstructed as matrices, not merely coordinates.
B4=np.zeros((60,60,60),dtype=I)
a0=np.array([a for a,b in basis],dtype=I);b0=np.array([b for a,b in basis],dtype=I)
for i,j in it.combinations(range(60),2):
    a,b=basis[i];c,d=basis[j];u=a@c-c@a;v=b@d-d@b
    w=N@vector(u,v);assert np.array_equal(np.tensordot(w,a0,axes=1),q*u);assert np.array_equal(np.tensordot(w,b0,axes=1),q*v)
    B4[i,j]=w;B4[j,i]=-w
assert not B4[:15,:15,15:].any() and not B4[:15,15:,:15].any()
for i in range(15):
    A=B4[i,15:,15:].T;assert not (A.T@G+G@A).any()
print('exact rational basis, positive Gram, reconstructed commutators and H invariance PASS',flush=True)

def modrat(x): return int(x.p)*pow(int(x.q),-1,P)%P
Gi=np.array(sp.Matrix(G).inv().applyfunc(modrat),dtype=I);assert np.array_equal(G@Gi%P,np.eye(D,dtype=I))
B=B4*pow(q,-1,P)%P;c=B[15:,15:,15:];Bflat=c@G%P
# K[i,j,k]=<nabla_{e_i}e_j,e_k>. Direct scalar formula; different axis convention.
K=np.empty((D,D,D),dtype=I);inv2=pow(2,-1,P)
for i,j,k in it.product(range(D),repeat=3): K[i,j,k]=(int(Bflat[i,j,k])-int(Bflat[j,k,i])+int(Bflat[k,i,j]))*inv2%P
L=(K@Gi).transpose(0,2,1).copy()%P
for i in range(D):
    assert not ((L[i].T@G+G@L[i])%P).any()
    for j in range(D): assert np.array_equal((L[i,:,j]-L[j,:,i])%P,c[i,j])
# R[i,j] acts on e_k as a column. Compute all 990 pair values separately.
R=np.zeros((D,D,D,D),dtype=I)
for i,j in it.combinations(range(D),2):
    A=L[i]@L[j]-L[j]@L[i]
    for u in np.flatnonzero(c[i,j]): A-=int(c[i,j,u])*L[u]
    for u in np.flatnonzero(B[i+15,j+15,:15]): A-=int(B[i+15,j+15,u])*B[u,15:,15:].T
    R[i,j]=A%P;R[j,i]=(-A)%P
Ric=np.zeros((D,D),dtype=I)
for i in range(D): Ric+=R[i,:,i,:]
Ric%=P
assert np.array_equal(Ric,Ric.T)
C4=(R.transpose(0,1,3,2)@G)%P
assert not ((C4+C4.transpose(0,1,3,2))%P).any()
assert np.array_equal(C4,C4.transpose(2,3,0,1))
# Bianchi with covariant tensor axes.
assert not ((C4+C4.transpose(1,2,0,3)+C4.transpose(2,0,1,3))%P).any()
print('Nomizu connection, all Riemann symmetries, Ricci PASS',flush=True)

# Streaming row echelon basis: retain only independent rows and their pivots.
class RowSpace:
    def __init__(self,width): self.width=width;self.rows={};self.selected=[]
    def extend(self,A,labels):
        for u,label in zip(A,labels):
            w=u.copy()%P
            for k,v in sorted(self.rows.items()):
                if w[k]: w=(w-w[k]*v)%P
            nz=np.flatnonzero(w)
            if not len(nz): continue
            k=int(nz[0]);w=w*pow(int(w[k]),-1,P)%P
            # maintain reduced column pivots, allowing direct nullspace formula
            for j in list(self.rows):
                if self.rows[j][k]: self.rows[j]=(self.rows[j]-self.rows[j][k]*w)%P
            self.rows[k]=w;self.selected.append(label)
    def null(self):
        piv=sorted(self.rows);free=sorted(set(range(self.width))-set(piv));V=np.zeros((self.width,len(free)),dtype=I);V[free]=np.eye(len(free),dtype=I)
        for k in piv:V[k]=(-self.rows[k][free])%P
        return V
    def __len__(self):return len(self.rows)

pairs=list(it.combinations(range(D),2));A=np.array([Gi@S(D,i,j)%P for i,j in pairs])
assert not ((A.transpose(0,2,1)@G+G@A)%P).any()
M=(A.transpose(0,2,1)@Ric+Ric@A)%P
ij=list(it.combinations_with_replacement(range(D),2))
space=RowSpace(len(pairs));space.extend(np.array([M[:,i,j] for i,j in ij]),ij)
N=space.null();assert not (np.array([M[:,i,j] for i,j in ij])@N%P).any()
print('Ricci constraint rank',len(space),'nullity',N.shape[1],flush=True)
# Make a deterministic subset of symmetry-independent curvature coordinates.
# Traverse the upper-triangular pairs in a full-cycle coprime-stride ordering.
B=(N.T@A.reshape(len(pairs),-1)%P).reshape(-1,D,D)
rows=RowSpace(B.shape[0]);coords=[(i,j,k,l) for t,(i,j) in enumerate(pairs) for k,l in pairs[t:]]
step=1009
from math import gcd
while gcd(step,len(coords))!=1: step+=2
# index offset and stride fixed; no sampling assumption is made.
for first in range(0,len(coords),256):
    ids=[coords[(step*t)%len(coords)] for t in range(first,min(first+256,len(coords)))]
    # Evaluate each of the four multilinear terms using the same array of
    # endomorphisms on the kernel of the Ricci constraints.
    W=[]
    for i,j,k,l in ids:
        W.append((B[:,:,i]@C4[:,j,k,l]+B[:,:,j]@C4[i,:,k,l]+B[:,:,k]@C4[i,j,:,l]+B[:,:,l]@C4[i,j,k,:])%P)
    rows.extend(np.array(W),ids)
    print('curvature rank',len(rows),'total',len(space)+len(rows),'examined',first+len(ids),flush=True)
    if len(space)+len(rows)>=975: break
assert len(space)==799 and len(rows)==176
# A 15-dimensional known isotropy Lie algebra in the kernel is enough for the upper bound.
for i in range(15):
    E=B4[i,15:,15:].T*pow(q,-1,P)%P
    assert not ((E.T@Ric+Ric@E)%P).any()
    for j,k,l,r in rows.selected:
        val=E[:,j]@C4[:,k,l,r]+E[:,k]@C4[j,:,l,r]+E[:,l]@C4[j,k,:,r]+E[:,r]@C4[j,k,l,:]
        assert val%P==0
print('FINAL rank lower bound',len(space)+len(rows),'over F_',P,'; real isotropy dimension <= 15',flush=True)
print('selected curvature rows',len(rows.selected),'first/last',rows.selected[0],rows.selected[-1])
if len(sys.argv)>2:
    np.savez(sys.argv[2],G=G,Ric=Ric,C4=C4,ricci_rows=np.array(space.selected),curvature_rows=np.array(rows.selected),ricci_pivots=np.array(sorted(space.rows)),curvature_pivots=np.array(sorted(rows.rows)))
