#!/usr/bin/env python3
"""Exact projective p=2,3 rank-one integral group-ring certificates."""
import itertools as it
import numpy as np
import sys

def data(p):
 V=[v for v in it.product(range(p),repeat=3) if any(v) and next(x for x in v if x)==1];n=len(V);ix={v:i for i,v in enumerate(V)};Vn=np.array(V,dtype=np.int64)
 def norm(v):
  a=next(int(x) for x in v if x);return tuple(int(x)*pow(a,-1,p)%p for x in v)
 G=[];P=[];seen=set()
 for aa in it.product(range(p),repeat=9):
  a,b,c,d,e,f,g,h,i=aa
  if (a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g))%p==0:continue
  A=np.array(aa,dtype=np.int64).reshape(3,3)
  per=tuple(ix[norm(v)] for v in Vn@A.T%p)
  if per in seen:continue
  seen.add(per);G.append(aa);P.append(per)
 P=np.array(P,dtype=np.int64);C=(Vn@Vn.T%p==0).astype(np.int64)
 assert np.array_equal(C@C,p*np.eye(n,dtype=np.int64)+np.ones((n,n),dtype=np.int64))
 return V,P,C

def solve_mod(A,B,q,p):
 # Solve A X=B mod q=p^k by unit row elimination, then divide residual by p.
 A=A.copy()%q;B=B.copy()%q;m,n=A.shape;k=0;cols=np.arange(n)
 while k<m and k<n:
  r,c=np.nonzero(A[k:]%p) if False else np.nonzero(A[k:,k:]%p)
  if not len(r):break
  i,j=k+r[0],k+c[0]
  A[[k,i]]=A[[i,k]];B[[k,i]]=B[[i,k]];A[:,[k,j]]=A[:,[j,k]];cols[[k,j]]=cols[[j,k]]
  inv=pow(int(A[k,k]),-1,q);A[k]=A[k]*inv%q;B[k]=B[k]*inv%q
  fact=A[:,k].copy();fact[k]=0
  A=(A-fact[:,None]*A[k])%q;B=(B-fact[:,None]*B[k])%q;k+=1
 if np.any(B[k:]%p):return None
 if q==p:
  Z=np.zeros((n-k,B.shape[1]),dtype=np.int64)
 else:
  assert not np.any(A[k:,k:]%p)
  Z=solve_mod(A[k:,k:]//p,B[k:]//p,q//p,p)
  if Z is None:return None
 X=np.concatenate(((B[:k]-A[:k,k:]@Z)%q,Z),axis=0);R=np.zeros_like(X);R[cols]=X
 return R

def factors(m):
 r=[];p=2
 while p*p<=m:
  if m%p==0:
   q=1
   while m%p==0:m//=p;q*=p
   r.append((p,q))
  p+=1
 if m>1:r.append((m,m))
 return r

def certificate(p):
 V,P,C=data(p);n=len(V);g=len(P);M=g//(n-1);assert g==M*(n-1)
 print('p,n,group,averaging multiplier',p,n,g,M,flush=True)
 I=np.eye(n,dtype=np.int64)
 # Deterministic choose geometry-compatible vectors.
 # u,v are scale-0 image+dual; w,z are scale-1 image+dual.
 candidates=[]
 for a,b,c,d in it.permutations(range(n),4):
  u=I[:,a]-I[:,b];v=C[:,c]-C[:,d]
  if v@u==1:
   candidates.append((a,b,c,d,u,v));break
 a,b,c,d,u,v=candidates[0]
 for e,f,x,y in it.permutations(range(n),4):
  if len({c,d,e,f})!=4 or len({a,b,x,y})!=4:continue
  w=C[:,e]-C[:,f];z=I[:,x]-I[:,y]
  if z@w==1:break
 else:raise AssertionError('no orthogonal pair')
 assert v@w==0 and z@u==0
 E0=np.outer(u,v);E1=np.outer(w,z);N=np.outer(w,v)
 targets=np.stack([E0,E1,N],axis=2)
 # Coordinates of integral equal-row-and-column-sum matrices.
 B=np.empty(((n-1)**2+1,g),dtype=np.int64);B[0]=1
 for i,j in it.product(range(n-1),repeat=2):B[1+i*(n-1)+j]=(P[:,j]==i)
 T=np.concatenate((np.zeros((1,3),dtype=np.int64),targets[:n-1,:n-1].reshape(-1,3)),axis=0)
 X=np.zeros((g,3),dtype=np.int64)
 for ell,q in factors(M):
  Y=solve_mod(B,T,q,ell);assert Y is not None,('no solution',p,ell,q)
  assert not np.any((B@Y-T)%q)
  a0=M//q;X=(X+a0*pow(a0,-1,q)*Y)%M
 assert not np.any((B@X-T)%M)
 def evaluate(X):
  A=np.zeros((n,n,X.shape[1]),dtype=np.int64)
  for j in range(n):np.add.at(A[:,j],P[:,j],X)
  return A
 A=evaluate(X);assert not np.any((targets-A)%M)
 # Correct by M*F=sum_g <F,P_g> P_g for row/column sum-zero F.
 F=(targets-A)//M
 # X has total coefficient sum multiple M. Enforce row sum zero by subtracting it at identity.
 # This must precede averaging: F must have zero row and column sums.
 idg=next(i for i,per in enumerate(P) if np.array_equal(per,np.arange(n)))
 X[idg]-=X.sum(axis=0);A=evaluate(X);F=(targets-A)//M
 assert not np.any((targets-A)%M) and not np.any(F.sum(axis=0)) and not np.any(F.sum(axis=1))
 X+=sum(F[P[:,j],j] for j in range(n));assert np.array_equal(evaluate(X),targets)
 assert np.all(X.sum(axis=0)==0)
 # Dual action obtained via C, checked exactly using C^2=pI+J.
 dual=np.empty_like(targets)
 for j in range(3):
  assert not np.any((C@targets[:,:,j]@C)%p);dual[:,:,j]=C@targets[:,:,j]@C//p
 assert np.array_equal(dual[:,:,0],np.outer(C@u,C@v//p))
 assert np.array_equal(dual[:,:,1],np.outer(C@w//p,C@z))
 assert np.array_equal(dual[:,:,2],p*np.outer(C@w//p,C@v//p))
 print('vectors',u.tolist(),v.tolist(),w.tolist(),z.tolist(),flush=True)
 print('coefficients nonzero',np.count_nonzero(X,axis=0).tolist(),'max',np.abs(X).max(axis=0).tolist(),flush=True)
 return V,P,C,X,targets,dual
if __name__=='__main__':
 for p in (2,3):certificate(p)

def affine_certificate(p):
 import sympy as s
 from sympy.matrices.normalforms import smith_normal_decomp
 d=(p-1)//2; n=p-1
 def modvec(j,sgn=1):return s.Matrix([sgn*pow(x,j,p)%p for x in range(p)])
 u0,u1=modvec(d+1),modvec(d-1);v0,v1=modvec(d-1,-1),modvec(d+1,-1)
 A=s.Matrix.hstack(u0[:n,0],u1[:n,0]);
 for i in range(n):
  B=A.row_join(s.eye(n)[:,i]);R=B.copy()
  # rank over F_p via elimination
  k=0
  for j in range(R.cols):
   t=next((i for i in range(k,n) if int(R[i,j])%p),None)
   if t is None:continue
   R.row_swap(k,t);R[k,:]=R[k,:].applyfunc(lambda x:int(x)*pow(int(R[k,j])%p,-1,p)%p) if False else R[k,:]
   inv=pow(int(R[k,j])%p,-1,p);R[k,:]=(inv*R[k,:]).applyfunc(lambda x:int(x)%p)
   for h in range(k+1,n):R[h,:]=(R[h,:]-R[h,j]*R[k,:]).applyfunc(lambda x:int(x)%p)
   k+=1
   if k==n:break
  if k==B.cols:A=B
  if A.cols==n:break
 assert A.shape==(n,n)
 A[:,n-1]=(A[:,n-1]*pow(int(A.det())%p,-1,p)).applyfunc(lambda x:int(x)%p)
 # Reduce to diagonal by elementary row additions and signed swaps; then lift diagonal.
 R=A.copy();ops=[]
 for j in range(n):
  t=next(i for i in range(j,n) if int(R[i,j])%p)
  if t!=j:
   a,b=R[j,:],R[t,:];R[j,:]=b;R[t,:]=-a;ops.append(('swap',j,t,0))
  for i in range(n):
   if i==j:continue
   c=int(R[i,j])*pow(int(R[j,j])%p,-1,p)%p
   if c:R[i,:]=(R[i,:]-c*R[j,:]).applyfunc(lambda x:int(x)%p);ops.append(('add',i,j,c))
 D=s.eye(n)
 for i in range(n-1):
  a=int(R[i,i])%p;b=pow(a,-1,p)
  E=s.eye(n);E[i,n-1]=a
  F=s.eye(n);F[n-1,i]=-b
  W=s.eye(n);W[i,i]=W[n-1,n-1]=0;W[i,n-1]=-1;W[n-1,i]=1
  D=E*F*E*W*D
 for typ,i,j,c in reversed(ops):
  if typ=='add':D[i,:]=D[i,:]+c*D[j,:]
  else:a,b=D[i,:],D[j,:];D[i,:]=-b;D[j,:]=a
 assert D.det()==1 and not any(int(x)%p for x in D-A)
 aug=s.eye(p)[:,:n];aug[p-1,:]=s.Matrix(1,n,[-1]*n)
 U=aug*D[:,:2];F=U.T*aug
 Z,S,T=smith_normal_decomp(F,domain=s.ZZ);assert Z==S*F*T and abs(Z[0,0])==abs(Z[1,1])==1
 vv=[]
 for i,v in enumerate((v0,v1)):
  x=v[:n,0];rhs=s.eye(2)[:,i]-F*x;assert not any(int(a)%p for a in rhs)
  y=S*(rhs/p);w=s.zeros(n,1)
  for j in range(2):w[j]=y[j]/Z[j,j]
  vv.append(aug*(x+p*T*w))
 V=s.Matrix.hstack(*vv);assert V.T*U==s.eye(2)
 chi=lambda a:0 if a%p==0 else (1 if pow(a%p,d,p)==1 else -1)
 C=s.Matrix(p,p,lambda x,y:chi(x-y));assert C.T*C==p*s.eye(p)-s.ones(p)
 CU=C*U;CV=C*V
 assert all(int(x)%p==0 for x in CU[:,1]) and all(int(x)%p==0 for x in CV[:,0])
 U1=s.Matrix.hstack(CU[:,0],CU[:,1]/p);V1=s.Matrix.hstack(CV[:,0]/p,CV[:,1]);assert V1.T*U1==s.eye(2)
 for i,j in [(0,0),(1,1),(1,0)]:
  A=U[:,i]*V[:,j].T;L={(a,b):sum(A[(a*y+b)%p,y] for y in range(p)) for a in range(1,p) for b in range(p)}
  S={a:-int(L[a,0])%p for a in range(1,p)}
  for k in (-1,1):
   aa=[a for a in S if chi(a)==k];tot=sum(S[a] for a in aa);assert tot%p==0;S[aa[0]]-=tot
  B=s.zeros(p);Bt=s.zeros(p);au=si=0
  for a,b in L:
   x=L[a,b]+S[a];assert int(x)%p==0;c=x/p;au+=c;si+=chi(a)*c
   for y in range(p):B[(a*y+b)%p,y]+=c;Bt[(a*y+b)%p,y]+=chi(a)*c
  assert au==si==0 and B==A
  assert Bt==(p if i==1 and j==0 else 1)*U1[:,i]*V1[:,j].T
 print('affine exact rank-one identities',p,'PASS',flush=True)

def partition_checks():
 import sympy as s
 from sympy.matrices.normalforms import smith_normal_form
 for p in (2,3,5,7,11):
  for L in range(1,9):
   for mask in range(1<<(L-1)):
    A=p*s.eye(L);lengths=[];cur=1;unit=1 if p<=3 else 2
    for i in range(L-1):
     cut=(mask>>i)&1;A[i+1,i]=unit*(p**L if cut else 1)
     if cut:lengths.append(cur);cur=1
     else:cur+=1
    lengths.append(cur)
    S=smith_normal_form(A,domain=s.ZZ);actual=sorted(abs(int(S[i,i])) for i in range(L) if abs(S[i,i])!=1)
    assert actual==sorted(p**i for i in lengths)
 print('all 1275 small composition cases PASS',flush=True)
if __name__=='__main__':
 for p in (5,7,11,13,17):affine_certificate(p)
 partition_checks()
