#!/usr/bin/env python3
"""Exact two-stage curvature rank certificate for the C12 SU(4) metric.
Only the E-to-T block (0,0,3) differs from the pinned A71 basis and curvature replay.
All arithmetic uses integers, rational SymPy coordinate extraction and F_p.
No author code imported. Basis uses complex Gaussian integer pairs (A,B).
"""
import itertools as it
import sys
import numpy as np
import sympy as sp
p=int(sys.argv[1]) if len(sys.argv)>1 else 103
assert sp.isprime(p) and 3<=p<=1009
D=15
Z=np.zeros((4,4),dtype=np.int64)
def E(i,j):
    z=Z.copy();z[i,j]=1;return z

def mul(x,y):
    a,b=x;c,d=y
    return (a@c-b@d,a@d+b@c)
def sub(x,y):return tuple(a-b for a,b in zip(x,y))
def comm(x,y):return sub(mul(x,y),mul(y,x))
def block(i,j):
    return [(E(i,j)-E(j,i),Z.copy()),(Z.copy(),E(i,j)+E(j,i)),(Z.copy(),E(i,i)-E(j,j))]
def pack(x):return np.concatenate([a.ravel() for y in x for a in y])
zero=(Z.copy(),Z.copy())
# independent Gaussian-integer construction of quaternionic off-diagonals:
# X=(0 M;-M* 0), M=[[a,b],[-bar b,bar a]].
# In v-order e0,e1,ie0,ie1, b=-bar v1.
first=block(0,1);second=block(2,3)
H=[(x,x) for x in first]
M=[(x,zero) for x in first+second]
for i,j in [(0,0),(1,0),(0,1),(1,1)]:
    a,b=Z.copy(),Z.copy()
    if j==0:
        a[i,2]=1;a[1-i,3]=1 if i==0 else -1;a=a-a.T
    else:
        b[i,2]=1;b[1-i,3]=-1 if i==0 else 1;b=b+b.T
    M.append(((a,b),zero))
for i,j in [(0,0),(1,0),(0,1),(1,1)]:
    x=(E(i,2)-E(2,i),Z.copy()) if j==0 else (Z.copy(),E(i,2)+E(2,i))
    M.append((zero,x))
M.append((zero,(Z.copy(),E(0,0)+E(1,1)-2*E(2,2))))
B=H+M
J=E(0,1)-E(1,0)+E(2,3)-E(3,2)
for (a,b),(c,d) in B:
    assert np.array_equal(a.T,-a) and np.array_equal(b.T,b) and not np.trace(b)
    assert np.array_equal(c.T,-c) and np.array_equal(d.T,d) and not np.trace(d)
    assert np.array_equal(a@J,J@a) and np.array_equal(b@J,-J@b)
    assert not c[3,:].any() and not c[:,3].any() and not d[3,:].any() and not d[:,3].any()
# Independent extraction using the Euclidean Gram on all entries, rather than a
# chosen row minor: dual matrix D=(C^t C)^-1 C^t. Exact full bracket replay.
C=np.array([pack(x) for x in B],dtype=np.int64).T
CS=sp.Matrix(C.tolist());dual=(CS.T*CS).inv()*CS.T
assert dual*CS==sp.eye(18)
den=int(sp.ilcm(*[v.q for v in dual]));W=np.array((den*dual).tolist(),dtype=np.int64)
assert np.array_equal(W@C,den*np.eye(18,dtype=np.int64))
raw=np.zeros((18,18,18),dtype=np.int64)
for i,j in it.combinations(range(18),2):
    v=pack(tuple(comm(x,y) for x,y in zip(B[i],B[j])))
    z=W@v;assert np.array_equal(C@z,den*v)
    raw[i,j]=z;raw[j,i]=-z
assert not raw[:3,:3,3:].any() and not raw[:3,3:,:3].any()
G=np.zeros((D,D),dtype=np.int64)
for i,x in enumerate([2,2,2,11,13,17,5,5,5,5,7,7,7,7,19]):G[i,i]=x
for i in range(4):G[6+i,10+i]=G[10+i,6+i]=1
G[5,14]=G[14,5]=3
assert all(G[i,i]>sum(abs(G[i,j]) for j in range(D) if j!=i) for i in range(D))
for a in range(3):
    T=raw[a,3:,3:].T
    assert not (T.T@G+G@T).any()
def modrat(x):return int(x.p)*pow(int(x.q),-1,p)%p
Gi=np.array(sp.Matrix(G.tolist()).inv().applyfunc(modrat).tolist(),dtype=np.int64)
assert np.array_equal(G@Gi%p,np.eye(D,dtype=np.int64))
S=raw*pow(den,-1,p)%p
c=S[3:,3:,3:];f=S[3:,3:,:3];h=S[:3,3:,3:].transpose(0,2,1)
# explicit Koszul loops, not the author's tensor-transpose construction
L=np.zeros((D,D,D),dtype=np.int64)
for i in range(D):
    K=np.zeros((D,D),dtype=np.int64)
    for j,k in it.product(range(D),repeat=2):
        K[k,j]=(c[i,j]@G[:,k]-c[j,k]@G[:,i]+c[k,i]@G[:,j])*pow(2,-1,p)%p
    L[i]=Gi@K%p
    assert not ((L[i].T@G+G@L[i])%p).any()
for i,j in it.product(range(D),repeat=2):assert np.array_equal((L[i,:,j]-L[j,:,i])%p,c[i,j])
R=np.zeros((D,D,D,D),dtype=np.int64)
for i,j in it.combinations(range(D),2):
    X=L[i]@L[j]-L[j]@L[i]
    for k in range(D):X-=c[i,j,k]*L[k]
    for a in range(3):X-=f[i,j,a]*h[a]
    R[i,j]=X%p;R[j,i]=-X%p
Ric=np.zeros((D,D),dtype=np.int64)
for j,k in it.product(range(D),repeat=2):Ric[j,k]=sum(int(R[i,j,i,k]) for i in range(D))%p
assert np.array_equal(Ric,Ric.T)
F=np.einsum('ijak,al->ijkl',R,G)%p
assert np.array_equal(F,F.transpose(2,3,0,1))
assert not ((F+F.transpose(0,1,3,2))%p).any()
assert not ((F+F.transpose(1,2,0,3)+F.transpose(2,0,1,3))%p).any()
pairs=list(it.combinations(range(D),2));N=len(pairs)
AA=[]
for i,j in pairs:
    a=np.zeros((D,D),dtype=np.int64);a[i,j]=1;a[j,i]=-1;AA.append(Gi@a%p)
AA=np.array(AA)
# Straight deterministic RREF with full row/column pivot reporting.
def rref(A):
    A=np.array(A,dtype=np.int64).copy()%p
    n,m=A.shape;r=0;piv=[];rows=list(range(n));det=1
    for col in range(m):
        z=np.flatnonzero(A[r:,col])
        if not len(z):continue
        k=r+int(z[0])
        if k!=r:A[[r,k]]=A[[k,r]];rows[r],rows[k]=rows[k],rows[r];det=-det
        q=int(A[r,col]);det=det*q%p;A[r]=A[r]*pow(q,-1,p)%p
        coef=A[:,col].copy();coef[r]=0
        A=(A-coef[:,None]*A[r])%p
        piv.append(col);r+=1
        if r==n:break
    return A,piv,rows[:r],det%p
ric=np.array([(A.T@Ric+Ric@A)%p for A in AA]).transpose(1,2,0).reshape(D*D,N)
rr,piv,idx,_=rref(ric);rank=len(piv);free=[j for j in range(N) if j not in piv]
Znull=np.zeros((N,len(free)),dtype=np.int64)
for j,col in enumerate(free):Znull[col,j]=1
Znull[piv,:]=-rr[:rank,free]%p
assert not (ric@Znull%p).any()
print('exact bracket extraction denominator',den,'Ricci rank',rank,'nullity',len(free),'mod',p)
# On Ricci kernel only, scan curvature rows by increasing number of distinct
# indices, to favor geometrically simple sectional rows; 15 variables only.
AZ=np.einsum('ka,kij->aij',Znull,AA)%p
candidates=[]
for i,j in pairs:
    for k,l in pairs:
        if (i,j)>(k,l):continue
        candidates.append((len({i,j,k,l}),i,j,k,l))
selected=[];rows=[];r0=0
for _,i,j,k,l in sorted(candidates):
    v=(AZ[:,:,i]@F[:,j,k,l]+AZ[:,:,j]@F[i,:,k,l]+AZ[:,:,k]@F[i,j,:,l]+AZ[:,:,l]@F[i,j,k,:])%p
    if not v.any():continue
    r1=len(rref(rows+[v])[1])
    if r1>r0:rows.append(v);selected.append((i,j,k,l));r0=r1
    if r0==len(free)-3:break
assert rank==90 and r0==12
rr2,piv2,_,_=rref(rows);small=np.array(rows)[:,piv2];d2=rref(small)[3]
assert d2
# Direct determinant on selected ORIGINAL Ricci and curvature equations too.
fullcurv=[]
for i,j,k,l in selected:
    fullcurv.append((AA[:,:,i]@F[:,j,k,l]+AA[:,:,j]@F[i,:,k,l]+AA[:,:,k]@F[i,j,:,l]+AA[:,:,l]@F[i,j,k,:])%p)
full=np.vstack([ric[idx],fullcurv]);_,piv3,_,_=rref(full)
assert len(piv3)==102
minor=full[:,piv3];d3=rref(minor)[3];assert d3
print('curvature on Ricci nullspace rank',r0,'minor determinant',d2)
print('selected curvature slots',selected)
print('full 102 minor determinant',d3,'isotropy <=',N-len(piv3))
print('PASS')
if len(sys.argv)>2:
    import json
    print(json.dumps({'p':p,'ricci_rank':rank,'curvature_slots':selected,'projected_minor':small.tolist(),'determinant':int(d2),'full_minor_det':int(d3)}))
