#!/usr/bin/env python3
"""Exact exceptional E + disjoint line lift obstruction, F17."""
import os
os.environ['OPENBLAS_NUM_THREADS']='1'
os.environ['OMP_NUM_THREADS']='1'
import numpy as np
from itertools import product
from collections import Counter
P=17;H=[1,2,4,8,9,13,15,16];N=[x for x in range(1,P) if x not in H]
E=[(0,0,0)]+[(x,y,0) for x in N for y in N]+[(x,0,z) for z in H for x in H]+[(0,y,z) for z in H for y in H]+[(0,0,z) for z in H]
assert len(E)==201 and len(set(E))==201

def moments(points,d):
 a=np.array(points,dtype=np.int64);pw=np.ones((d+1,len(points),3),dtype=np.int64)
 for i in range(1,d+1):pw[i]=pw[i-1]*a%P
 ix=[(i,j,k) for i in range(d+1) for j in range(d+1-i) for k in range(d+1-i-j)]
 return np.array([pw[i,:,0]*pw[j,:,1]*pw[k,:,2]%P for i,j,k in ix])

def rref(A):
 A=A.copy()%P;m,n=A.shape;piv=[];r=0
 for c in range(n):
  ix=np.flatnonzero(A[r:,c])
  if len(ix)==0:continue
  q=r+ix[0];A[[r,q]]=A[[q,r]];A[r]=A[r]*pow(int(A[r,c]),-1,P)%P
  a=A[:,c].copy();a[r]=0;A=(A-a[:,None]*A[r])%P;piv.append(c);r+=1
  if r==m:break
 return A,piv

def ker(A):
 R,piv=rref(A);n=A.shape[1];free=[x for x in range(n) if x not in piv];B=np.zeros((n,len(free)),dtype=np.int64)
 for i,x in enumerate(free):B[x,i]=1;B[piv,i]=-R[:len(piv),x]%P
 assert np.all(A@B%P==0);return B

def canon(a,d):
 i=next(i for i,x in enumerate(d) if x);v=pow(int(d[i]),-1,P);d=tuple(int(x*v%P) for x in d);a=tuple(int((x-a[i]*y)%P) for x,y in zip(a,d));return a,d

def line(a,d):return [tuple((a[i]+s*d[i])%P for i in range(3)) for s in range(P)]

def orbits():
 Es=set(E);seen=set();out=[];total=0;all_count=0;disjoint=0
 for j in range(3):
  for v in product(range(P),repeat=2-j):
   d=(0,)*j+(1,)+v
   for w in product(range(P),repeat=2):
    a=w[:j]+(0,)+w[j:];key=(a,d);all_count+=1
    if any(p in Es for p in line(a,d)):continue
    disjoint+=1
    if key in seen:continue
    orbit=set()
    for scales in product(H,repeat=3):
     aa=tuple(x*y%P for x,y in zip(a,scales));dd=tuple(x*y%P for x,y in zip(d,scales));orbit.add(canon(aa,dd));orbit.add(canon((aa[1],aa[0],aa[2]),(dd[1],dd[0],dd[2])))
    assert not (orbit&seen)
    assert all(not Es.intersection(line(aa,dd)) for aa,dd in orbit)
    seen.update(orbit);out.append((a,d));total+=len(orbit)
 assert all_count==88723 and total==disjoint==40688 and len(out)==55
 print('orbits',len(out),'total',total,flush=True)
 return out

def qcoef(M,V):
 d=V.shape[1];pairs=[(i,j) for i in range(d) for j in range(i,d)]
 products=np.column_stack([V[:,i]*V[:,j]*(1+(i!=j))%P for i,j in pairs])
 Q=M@products%P
 R,piv=rref(Q);return R[:len(piv)],pairs

def projective_vecs(d):
 for i in range(d):
  for t in product(range(P),repeat=d-i-1):yield (0,)*i+(1,)+t

fixE=[E.index(p) for p in [(3,3,0),(3,5,0),(5,3,0),(0,0,1)]]

def test(a,d):
 L=line(a,d);pts=E+L;M=moments(pts,14);B=ker(M)
 K=ker(B[fixE+[201,202]]);V=B@K%P;r=V.shape[1]
 assert np.all(M@V%P==0) and np.all(V[fixE+[201,202]]==0)
 M2=moments(pts,13);perm=[0]+list(range(201,218))+list(range(1,201))
 R,piv=rref(M2[:,perm]);n=sum(i<18 for i in piv);A=R[n:len(piv),18:]
 assert np.all(R[n:len(piv),:18]==0)
 Q,pairs=qcoef(A,V[1:201]);bad=0
 for v in projective_vecs(r):
  if not np.any(V[201:]@v%P):continue
  terms=np.array([v[i]*v[j] for i,j in pairs],dtype=np.int64)
  if np.all(Q@terms%P==0):bad+=1
 assert bad==0,(a,d,bad)
 return B.shape[1],r,bad

if __name__=='__main__':
 assert __debug__
 stats=Counter(test(a,d) for a,d in orbits())
 assert stats=={(9,3,0):2,(8,2,0):1,(7,1,0):52}
 print('PASS',dict(stats))
