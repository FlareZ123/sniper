"""Generate exact 15D macro projection and cubic constraints for macro-first gate."""
import itertools as it
import sympy as sp
import numpy as np
from mak_macro_bound_agent7 import build,PIV
N,As,bs,G,b=build()
from mak_moments_agent14 import null
import math,sys
K,pv,free=null(G);assert len(pv)==15 and len(free)==17
"""Exact LLL reduction for an integer positive-definite Gram matrix."""
import sympy as sp

def lll(G,delta=sp.Rational(3,4)):
 n=G.rows;U=sp.eye(n)
 def gs():
  H=U.T*G*U;mu=sp.zeros(n);d=[]
  for i in range(n):
   for j in range(i):mu[i,j]=(H[i,j]-sum(mu[i,k]*mu[j,k]*d[k] for k in range(j)))/d[j]
   d.append(H[i,i]-sum(mu[i,k]**2*d[k] for k in range(i)));assert d[-1]>0
  return mu,d
 mu,d=gs();k=1;iters=0
 while k<n:
  iters+=1
  for j in range(k-1,-1,-1):
   r=int(sp.floor(mu[k,j]+sp.Rational(1,2)))
   if r:U[:,k]-=r*U[:,j];mu,d=gs()
  if d[k]>=(delta-mu[k,k-1]**2)*d[k-1]:k+=1
  else:U.col_swap(k,k-1);mu,d=gs();k=max(1,k-1)
 assert abs(U.det())==1
 assert all(abs(mu[i,j])<=sp.Rational(1,2) for i in range(n) for j in range(i))
 assert all(d[i]>=(delta-mu[i,i-1]**2)*d[i-1] for i in range(1,n))
 return U,d,iters
G0=G.extract(pv,pv);U,gs,iters=lll(G0,sp.Rational(99,100));assert abs(U.det())==1
W=sp.Matrix.hstack(sp.eye(32)[:,list(pv)]*U,K);assert abs(W.det())==1 and all(v.q==1 for v in W)
R0=U.inv()*G.rref()[0][:15,:];assert all(v.q==1 for v in R0) and R0*W==sp.eye(15).row_join(sp.zeros(15,17))
G15=U.T*G0*U;assert G==R0.T*G15*R0 and all(2040*G15.inv()[i,i]<54**2 for i in range(15))
assert max(abs(v) for v in R0)<10**6
# Explicit orthogonal decomposition: reorder and change the indicated signs.
perm=[0,6,1,5,2,3,4,7,8,9,10,11,12,13,14]
S=sp.diag(1,1,1,1,1,1,1,-1,1,1,1,1,-1,1,1)
B2=sp.Matrix([[8,-4],[-4,32]])
B3=sp.Matrix([[16,0,-8],[0,24,-12],[-8,-12,40]])
B4=12*(5*sp.eye(4)-sp.ones(4))
assert S*G15.extract(perm,perm)*S==sp.diag(B2,B2,B3,B4,B4)
print("reduced macro Gram",G15,file=sys.stderr)
L,T=G15.LDLdecomposition(hermitian=False);assert G15==L*T*L.T and all(T[i,i]>0 for i in range(15))
rows=[];weights=[]
for i in range(15):
 d=math.lcm(*(int(L[j,i].q) for j in range(i,15)));rows.append([0]*i+[int(d*L[j,i]) for j in range(i,15)]);weights.append(T[i,i]/d**2)
den=math.lcm(*(int(v.q) for v in weights));weights=[int(v*den) for v in weights];assert den*G15==sp.Matrix(rows).T*sp.diag(*weights)*sp.Matrix(rows)
raw=np.fromfile('cum3.bin',dtype=np.int64).reshape(8,51,51,51);D3=raw[7]-3*raw[6]+3*raw[5]-raw[4]
X=np.zeros((51,33),dtype=np.int64);X[PIV,:32]=np.array(N*W,dtype=np.int64);X[50,32]=1
# Bound intermediates conservatively before integer contraction.
assert int(np.max(np.abs(D3)))*int(np.max(np.sum(np.abs(X),axis=0)))**3<2**63
D3v=np.einsum('ijk,ia,jb,kc->abc',D3,X,X,X,optimize=True)
assert np.array_equal(D3v,D3v.transpose(1,0,2)) and np.array_equal(D3v,D3v.transpose(0,2,1))
assert not np.any(D3v[15:32,15:32,:]) and D3v[32,32,32]==0
I=list(range(15))+[32];terms=[];ct=[]
for i,j,k in it.combinations_with_replacement(range(16),3):
 mult=1 if i==k else 3 if i==j or j==k else 6;v=int(D3v[I[i],I[j],I[k]])*mult
 if v:terms.append((i,j,k,v))
for z,f in enumerate(free,15):
 t=[]
 for i,j in it.combinations_with_replacement(range(16),2):
  v=int(D3v[z,I[i],I[j]])*3*(1 if i==j else 2)
  if v:t.append((i,j,v))
 ct.append(t)
g=math.gcd(*(v[-1] for v in terms+sum(ct,[])));assert g>0
terms=[(*v[:-1],v[-1]//g) for v in terms];ct=[[(*v[:-1],v[-1]//g) for v in t] for t in ct]
assert sum(abs(v[-1])*54**3 for v in terms)<10**15 and max(sum(abs(v[-1])*54**2 for v in t) for t in ct)<10**9
print('macro pivots',pv,'free',free,'cubic terms',len(terms),'linear quadratic terms',sum(map(len,ct)),'gcd',g,file=sys.stderr)
with open('macrodata.txt','w') as f:
 def wr(v):print(*v,file=f)
 wr([*R0]);wr([den,*weights]);wr([v for row in rows for v in row]);wr([len(terms)]);[wr(v) for v in terms];wr(free)
 for t in ct:wr([len(t)]);[wr(v) for v in t]
