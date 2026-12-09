#!/usr/bin/env python3
"""Exact certificate for a homogeneous metric on SU(4) with centralizer C6.
P=Sp(2), Q=SU(3), H=diag Sp(1). The basis, Gram and formulas in this
file specify the metric. Exact integral matrix identities and finite-field
linear rank; no floating point. Default p=101; optional npz output.
"""
import itertools as it
import sys
import numpy as np
import sympy as sp
P=int(sys.argv[1]) if len(sys.argv)>1 else 101
assert 3<=P<=1009 and sp.isprime(P)
I=np.int64
D=15

def zero(n):return np.zeros((n,n),dtype=I)
def e(n,i,j):
    z=zero(n);z[i,j]=1;return z

def real(A,B):return np.block([[A,-B],[B,A]])
def sk(n,i,j):return e(n,i,j)-e(n,j,i)
def sy(n,i,j):return e(n,i,j)+e(n,j,i)
def sp1_at(i):
    j=i+1
    return [real(sk(4,i,j),zero(4)),real(zero(4),sy(4,i,j)),real(zero(4),e(4,i,i)-e(4,j,j))]
# Pairwise quaternionic structure J conj; J is block diag([[0,1],[-1,0]],...).
J=sk(4,0,1)+sk(4,2,3);Janti=np.block([[J,zero(4)],[zero(4),-J]])
Z=zero(8)
h0=sp1_at(0);h1=sp1_at(2)
h=[(a,a) for a in h0];m=[(a,Z) for a in h0+h1]
# v=(v0,v1) is the first column of M, second is (-bar v1,bar v0).
# X=(0 M; -M^* 0) in sp2. The two standard copies use identical v.
for im,i in it.product(range(2),range(2)):
    a,b=zero(2),zero(2)
    if im:b[i,0]=1;b[1-i,1]=1 if i==1 else -1
    else:a[i,0]=1;a[1-i,1]=-1 if i==1 else 1
    # For im=1, second col -J conjugate(v): (bar? derive directly)
    # v=i e0 -> second = -i e1; v=i e1 -> second=+i e0.
    A=zero(4);B=zero(4);A[:2,2:]=a;A[2:,:2]=-a.T;B[:2,2:]=b;B[2:,:2]=b.T
    m.append((real(A,B),Z))
for im,i in it.product(range(2),range(2)):
    m.append((Z,real(zero(4),sy(4,i,2)) if im else real(sk(4,i,2),zero(4))))
m.append((Z,real(zero(4),np.diag(np.array([1,1,-2,0],dtype=I)))))
assert len(h)==3 and len(m)==D
basis=h+m
for a,b in basis:
    assert np.array_equal(a.T,-a) and np.array_equal(b.T,-b)
    assert np.array_equal(a@Janti,Janti@a)
    assert not b[3,:].any() and not b[7,:].any() and not b[:,3].any() and not b[:,7].any()
    assert np.trace(a[4:,:4])==0 and np.trace(b[4:,:4])==0
# indices 0:3 adjoint sp1; 3:6 second sp1 trivial; 6:10 and 10:14
# standard quaternionic copies; 14 remaining trivial line.
G=zero(D)
G[:3,:3]=2*np.eye(3,dtype=I)
for i in range(4):
    G[6+i,6+i]=5;G[10+i,10+i]=7;G[6+i,10+i]=G[10+i,6+i]=1
for i,a in zip([3,4,5,14],[11,13,17,19]):G[i,i]=a
for i,a in zip([3,4,5],[1,2,3]):G[i,14]=G[14,i]=a
# Symmetric strictly diagonally dominant positive matrix.
assert all(G[i,i]>sum(abs(G[i,j]) for j in range(D) if j!=i) for i in range(D))
a0=np.array([a for a,b in basis]);b0=np.array([b for a,b in basis]);N=len(basis)
full=np.concatenate([a0.reshape(N,-1),b0.reshape(N,-1)],axis=1).T
# Select independent coordinate rows, invert exactly over Q.
_,idx=sp.Matrix(full.T).rref();assert len(idx)==N
C=full[list(idx),:];Ci=sp.Matrix(C).inv();den=int(sp.ilcm(*[v.q for v in Ci]));Cnum=np.array(Ci*den,dtype=I)
assert np.array_equal(Cnum@C,den*np.eye(N,dtype=I))
Bnum=np.zeros((N,N,N),dtype=I)
for i,j in it.combinations(range(N),2):
    a=a0[i]@a0[j]-a0[j]@a0[i];b=b0[i]@b0[j]-b0[j]@b0[i]
    v=Cnum@np.concatenate([a.ravel(),b.ravel()])[list(idx)]
    assert np.array_equal(full@v,den*np.concatenate([a.ravel(),b.ravel()]))
    Bnum[i,j]=v;Bnum[j,i]=-v
assert not Bnum[:3,:3,3:].any() and not Bnum[:3,3:,:3].any()
for i in range(3):
    A=Bnum[i,3:,3:].T;assert not (A.T@G+G@A).any()
print('basis, positive Gram, exact commutators and H invariance PASS; denominator',den,flush=True)

def modrat(x):return int(x.p)*pow(int(x.q),-1,P)%P
Gi=np.array(sp.Matrix(G).inv().applyfunc(modrat),dtype=I);assert np.array_equal(G@Gi%P,np.eye(D,dtype=I))
B=Bnum*pow(den,-1,P)%P;c=B[3:,3:,3:];flat=c@G%P
K=(flat-flat.transpose(2,0,1)+flat.transpose(1,2,0))*pow(2,-1,P)%P
L=(K@Gi).transpose(0,2,1)%P
assert not ((L.transpose(0,2,1)@G+G@L)%P).any()
assert not ((L-L.transpose(2,1,0)-c.transpose(0,2,1))%P).any()
R=np.zeros((D,D,D,D),dtype=I)
for i,j in it.combinations(range(D),2):
    a=L[i]@L[j]-L[j]@L[i]
    for k in range(D):a-=c[i,j,k]*L[k]
    for k in range(3):a-=B[i+3,j+3,k]*B[k,3:,3:].T
    R[i,j]=a%P;R[j,i]=(-a)%P
Ric=np.einsum('ijik->jk',R)%P
F=R.transpose(0,1,3,2)@G%P
assert np.array_equal(Ric,Ric.T)
assert not ((F+F.transpose(0,1,3,2))%P).any()
assert np.array_equal(F,F.transpose(2,3,0,1))
assert not ((F+F.transpose(1,2,0,3)+F.transpose(2,0,1,3))%P).any()
print('Nomizu connection, full curvature symmetries and Ricci PASS',flush=True)

pairs=list(it.combinations(range(D),2));n=len(pairs)
AA=np.array([Gi@sk(D,i,j)%P for i,j in pairs])
assert n==105 and not ((AA.transpose(0,2,1)@G+G@AA)%P).any()
M=(AA.transpose(0,2,1)@Ric+Ric@AA)%P
class Space:
    def __init__(self,n):self.n=n;self.d={};self.labels=[];self.original=[]
    def add(self,v,label):
        w=v.copy()%P
        for i,x in sorted(self.d.items()):
            if w[i]:w=(w-w[i]*x)%P
        nz=np.flatnonzero(w)
        if not len(nz):return False
        i=int(nz[0]);w=w*pow(int(w[i]),-1,P)%P
        self.d[i]=w;self.labels.append(label);self.original.append(v.copy()%P);return True
    def __len__(self):return len(self.d)
S=Space(n)
for i,j in it.combinations_with_replacement(range(D),2):S.add(M[:,i,j],(0,i,j,0,0))
r0=len(S);print('Ricci constraint rank',r0,flush=True)
# Deterministic lexicographic scan, only a finite subset of valid curvature equations.
examined=0
for u,(i,j) in enumerate(pairs):
    for k,l in pairs[u:]:
        v=(AA[:,:,i]@F[:,j,k,l]+AA[:,:,j]@F[i,:,k,l]+AA[:,:,k]@F[i,j,:,l]+AA[:,:,l]@F[i,j,k,:])%P
        S.add(v,(1,i,j,k,l));examined+=1
        if len(S)==102:break
    if len(S)==102:break
assert len(S)==102
piv=sorted(S.d);minor=np.array(S.original)[:,piv]
print('FINAL rank 102 of 105; Ricci',r0,'curvature increment',102-r0,'examined',examined,'max connected isotropy dimension 3',flush=True)
# Validate the actual selected square minor separately by modular elimination.
def detmod(a):
    a=a.copy();d=1
    for i in range(len(a)):
        k=next((k for k in range(i,len(a)) if a[k,i]),None)
        if k is None:return 0
        if k!=i:a[[i,k]]=a[[k,i]];d=-d
        q=int(a[i,i]);d=d*q%P
        for j in range(i+1,len(a)):
            if a[j,i]:a[j]=(a[j]-int(a[j,i])*pow(q,-1,P)*a[i])%P
    return d%P
val=detmod(minor);assert val
print('selected square minor determinant mod',P,':',val,flush=True)
if len(sys.argv)>2:
    np.savez(sys.argv[2],G=G,C=C,Cnum=Cnum,den=den,Bnum=Bnum,Ric=Ric,F=F,minor=minor,pivots=piv,labels=np.array(S.labels),P=P,det=val)
