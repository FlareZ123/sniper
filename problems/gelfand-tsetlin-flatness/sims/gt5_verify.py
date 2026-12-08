"""Exact local certificates for the five-mark argument (NumPy, no floating point).
Run: OPENBLAS_NUM_THREADS=1 python gt5_verify.py
Only S_5 is enumerated. Integer row combinations are verified entry by entry.
"""
import itertools as it
from collections import defaultdict
from fractions import Fraction
from math import gcd,lcm
from functools import reduce
import numpy as np

K=26
powers=[(0,0,0,0),(1,0,0,0),(0,1,0,0),(0,0,1,0),(0,0,0,1),(1,1,0,0),(1,0,1,0),(1,0,0,1),(0,1,1,0),(0,1,0,1),(0,0,2,0),(0,0,1,1),(0,0,0,2),(1,1,1,0),(1,1,0,1),(1,0,2,0),(1,0,1,1),(1,0,0,2),(0,1,1,1),(0,1,0,2),(0,0,2,1),(0,0,0,3),(1,1,1,1),(1,1,0,2),(1,0,2,1),(1,0,0,3)]
piv=[0,24,6,2,1,30,26,25,8,7,38,3,11,32,31,14,27,21,9,17,39,35,33,16,15,23]
ps=list(it.permutations(range(5)));ix={p:i for i,p in enumerate(ps)}
def mul(p,q):return tuple(p[i] for i in q)
def inv(p):return tuple(p.index(i) for i in range(5))
def trans(i,j):p=list(range(5));p[i],p[j]=p[j],p[i];return tuple(p)
def cycles(p):
 seen=set();out=[]
 for i in range(5):
  if i not in seen:
   c=[];j=i
   while j not in seen:seen.add(j);c.append(j);j=p[j]
   out.append(tuple(sorted(c)))
 return tuple(sorted(out))
A=[];E=[];V=[]
for m,p in enumerate(powers):
 a=np.zeros(120,dtype=object);a[0]=1
 for j,e in enumerate(p,1):
  for _ in range(e):a=sum(a[[ix[mul(x,trans(i,j))] for x in ps]] for i in range(j))
 A.append(a);w=a.copy();v=np.zeros(K,dtype=object);v[m]=1
 for j,y,z in zip(piv,E,V):c=w[j];w-=c*y;v-=c*z
 j=piv[m];assert abs(w[j])==1;V.append(v*w[j]);E.append(w*w[j])
A=np.array(A,dtype=np.int64)
H=[]
for parity in range(2):
 w=np.array([int((5-len(cycles(p)))%2==parity) for p in ps],dtype=object);v=np.zeros(K,dtype=object)
 for j,y,z in zip(piv,E,V):c=w[j];w-=c*y;v+=c*z
 assert not w.any();H.append(v)
H=np.array(H,dtype=np.int64)
groups=defaultdict(list)
for p in ps:
 c=cycles(p)
 if 1<len(c)<5:groups[c].append(p)
gps=sorted(groups,key=lambda g:(-len(g),tuple(sorted(map(len,g),reverse=True)),g));gi={g:i for i,g in enumerate(gps)}
assert [sum(len(g)==i for g in gps) for i in (4,3,2)]==[10,25,15]
T=np.array([sum(A[:,[ix[mul(p,inv(h))] for p in ps]].T for h in groups[g]) for g in gps]);assert np.max(np.abs(T))<10000
rel=np.array([[gi[tuple(sorted(tuple(sorted(tau[i] for i in c)) for c in g))] for g in gps] for tau in ps]);R=np.concatenate([(T[m]-T).transpose(1,0,2).reshape(120,50*K) for m in rel[:30]])
M=R.reshape(-1,50,K)

def echelon(A,p):
 # unsigned intermediates <= (p-1)^2+(p-1) <= 42 for p<=7
 A=np.array(A%p,dtype=np.uint8);r=0;cols=[];rows=np.arange(len(A))
 for j in range(A.shape[1]):
  ids=np.flatnonzero(A[r:,j])
  if not len(ids):continue
  i=ids[0]+r;A[[i,r]]=A[[r,i]];rows[[i,r]]=rows[[r,i]];A[r,j:]=A[r,j:]*pow(int(A[r,j]),-1,p)%p
  cs=A[r+1:,j].copy()
  for c in range(1,p):
   idx=np.flatnonzero(cs==c)+r+1
   if len(idx):A[idx,j:]=(A[idx,j:]+(p-c)*A[r,j:])%p
  cols.append(j);r+=1
 return A[:r],cols,rows[:r]
def rref(A,p):
 E,C,_=echelon(A,p);E=E.astype(np.int64)
 for i in reversed(range(len(C))):E[:i]=(E[:i]-E[:i,C[i],None]*E[i])%p
 return E,C
def null(A,p):
 E,C=rref(A,p);F=[j for j in range(A.shape[1]) if j not in C];N=np.zeros((len(F),A.shape[1]),dtype=np.int64)
 for i,j in enumerate(F):N[i,j]=1;N[i,C]=-E[:,j]%p
 return N
def rank(A,p):return len(echelon(A,p)[1])
def contains(B,A,p):return rank(np.vstack([B,A]),p)==rank(B,p)
def strip(x,allowed):
 x=abs(int(x));assert x
 for p in allowed:
  while x%p==0:x//=p
 assert x==1,x

def cert(A,z):
 """Integer combinations with rational coefficients, nuisance columns first."""
 _,cols,rows=echelon(A,3);E=[]
 for row in rows:
  x={j:int(c) for j,c in enumerate(A[row]) if c};co={int(row):Fraction(1)}
  for j,y,cy in E:
   v=x.get(j,0)
   if not v:continue
   u=y[j];g=gcd(u,v);a=u//g;b=v//g
   if a!=1:x={k:a*c for k,c in x.items()};co={k:a*c for k,c in co.items()}
   for k,c in y.items():
    s=x.get(k,0)-b*c
    if s:x[k]=s
    else:x.pop(k,None)
   for k,c in cy.items():
    s=co.get(k,0)-b*c
    if s:co[k]=s
    else:co.pop(k,None)
   if not x:break
   d=reduce(gcd,x.values())
   if d>1:x={k:c//d for k,c in x.items()};co={k:c/d for k,c in co.items()}
  if not x:continue
  j=min(x);d=reduce(gcd,x.values())
  if d>1:x={k:c//d for k,c in x.items()};co={k:c/d for k,c in co.items()}
  if x[j]<0:x={k:-c for k,c in x.items()};co={k:-c for k,c in co.items()}
  E.append((j,x,co))
 assert [j for j,_,_ in E]==cols
 return [(j,x,co) for j,x,co in E if j>=z]
def check_comb(A,x,co,allowed):
 d=lcm(*(c.denominator for c in co.values()));strip(d,allowed);c=[(i,int(v*d)) for i,v in co.items() if v]
 assert all(sum(a*int(A[i,j]) for i,a in c)==d*x.get(j,0) for j in range(A.shape[1]))
def proj(nu,tar):return np.concatenate([M[:,g,:].sum(axis=1) for g in nu]+[M[:,tar,:].sum(axis=1)],axis=1)
def singleton(gs):return [[j] for j in gs]
G=singleton(list(range(10))+list(range(25,35)))
tests=[('G',G,[17,20],16,16),('M3',singleton(range(10)),[14,17,20,29],6,10),('M4',singleton(list(range(10))+[17,20]),[14,29,30],6,10),('M5',singleton(list(range(10))+[17,18,20,23,29]),[14,30],6,10)]
edge=M[:,:10,:].reshape(len(M),-1)
E=cert(edge,0);assert len(E)==216
for j,x,c in E:strip(x[j],(2,5,7));check_comb(edge,x,c,(2,5))
assert rank(edge,7)>=216
print('edge characteristic other than 2,5: 216 certified',flush=True)
for name,nu,tar,r,s in tests:
 X=proj(nu,tar);z=K*len(nu);E=cert(X,z);assert len(E)>=r
 for j,x,c in E:strip(x[j],(2,));check_comb(X,x,c,(2,))
 assert sum(j>=z for j in echelon(X,2)[1])>=s
 print(name,r,s,flush=True)
edges=[next(c for c in g if len(c)==2) for g in gps[:10]];ei={a:i for i,a in enumerate(edges)}
for p,d in [(2,6),(5,8)]:
 N=null(edge,p).reshape(-1,10,K);D,_=rref(N[:,ei[0,1],:]-N[:,ei[0,2],:],p);assert len(D)==d and contains(D,H,p)
 for i in range(10):assert contains(D,N[:,i,:]-N[:,0,:],p)
 W=sum(N[:,i,:] for i,a in enumerate(edges) if 0 in a) if p==2 else N[:,ei[0,1],:]+N[:,ei[2,3],:]-N[:,ei[0,2],:]-N[:,ei[1,3],:]
 assert contains(H,W,p);print('edge exceptional',p,d,flush=True)
nu=[[0],[1],[2],[3,7],[4,8],[5,9],[6],[14,21,24,30],[15,31],[17,20],[18,23],[29]];X=proj(nu,[13]);z=K*len(nu);assert sum(j>=z for j in echelon(X,2)[1])>=10
print('odd n characteristic 2 boundary: 10',flush=True)
# Symbolic grouping of three-part weights for arcs (1,1,2,t,c).
F=lambda x:(x,0,0);w=[F(1),F(1),F(2),(0,1,0),(0,0,1)];groups=defaultdict(list)
for i,g in enumerate(gps[10:35],10):groups[tuple(sorted(tuple(sum(w[j][k] for j in c) for k in range(3)) for c in g))].append(i)
gs=list(groups)
def symbolic(terms):
 v=np.zeros(len(gs),dtype=np.int64)
 for c,g in terms:v[gs.index(tuple(sorted(g)))]+=c
 return v
u1=[F(1),F(1),(2,1,1)];u2=[F(1),F(2),(1,1,1)];u3=[F(1),F(3),(0,1,1)];ut=[F(1),(0,1,0),(3,0,1)];ut1=[F(1),(1,1,0),(2,0,1)];ut2=[F(1),(2,1,0),(1,0,1)]
v2=[F(2),F(2),(0,1,1)];vt=[F(2),(0,1,0),(2,0,1)];vt1=[F(2),(1,1,0),(1,0,1)]
odd=symbolic([(1,vt),(-1,v2),(1,vt1),(-1,ut),(1,u3),(1,u1),(-1,ut2),(-1,u2)])
L=np.array([[1,0,0,0,0,0,0,-1,-1,-1,3,-2,4,0,0,0,0,0,0,0,0,0,4,0,-2,-4],[0,1,0,0,-1,0,0,0,0,0,0,0,0,-1,-1,3,-2,4,4,0,-2,-4,0,0,0,0],[0,0,1,0,-1,0,0,0,0,0,0,0,0,-1,-1,-1,2,0,0,4,-2,-4,0,0,0,0],[0,0,0,1,-1,0,0,0,0,0,0,0,0,-1,1,0,0,0,0,0,-4,-4,0,0,0,0],[0,0,0,0,0,1,0,-1,-1,-1,-1,2,0,0,0,0,0,0,0,0,0,0,0,4,-2,-4],[0,0,0,0,0,0,1,-1,-1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-4,-4]],dtype=np.int64)
assert np.array_equal(L[:,[0,1,2,3,5,6]],np.eye(6,dtype=int))
X=np.concatenate([edge]+[M[:,groups[g],:].sum(axis=1) for g in gs],axis=1);z=260;E=cert(X,z)
for ell in L:
 a0={j+z:Fraction(int(c)) for j,c in enumerate(np.outer(odd,ell).ravel()) if c};a=a0.copy();co={}
 for j,x,c in E:
  b=a.get(j,0)/Fraction(x[j])
  if not b:continue
  for i,v in x.items():
   q=a.get(i,0)-b*v
   if q:a[i]=q
   else:a.pop(i,None)
  for i,v in c.items():co[i]=co.get(i,0)+b*v
 assert not a;check_comb(X,a0,co,(2,5))
print('odd n other than 2,5: six forms',flush=True)
# Characteristic five: scalar quotient. Use full relabeling row space.
B=np.zeros((0,50*K),dtype=np.int64)
for start in range(0,120,10):
 Q=np.concatenate([(T[m]-T).transpose(1,0,2).reshape(120,50*K) for m in rel[start:start+10]])
 B,C,_=echelon(np.concatenate([B,Q]),5);B=B.astype(np.int64)
N=null(B[np.array(C)>=260,260:910],5).reshape(-1,25,K)
v=np.array([1]*15+[-1]*10);L,_=rref(null(np.einsum('j,ijk->ik',v,N),5),5);assert len(L)==6
P,_=rref(null(N@L[0],5),5);assert len(P)==14
for ell in L:assert not (np.einsum('ij,tjk,k->ti',P,N,ell)%5).any()
for name,nu,tar,_,_ in tests:
 n=[g[0]-10 for g in nu if g[0]>=10];Y=np.column_stack([P[:,n],P[:,[j-10 for j in tar]].sum(axis=1)]);assert Y.shape[1]-1 in rref(Y,5)[1]
assert (P[:,[4,7,10]].sum(axis=1)%5).any()
Y=np.stack([P[:,[j-10 for j in groups[g]]].sum(axis=1) for g in gs],axis=1);v=symbolic([(1,ut2),(3,ut1),(1,ut),(4,u3),(2,u2),(4,u1)]);assert contains(Y,v[None,:],5)
print('characteristic five: six forms, scalar recurrence certified; PASS',flush=True)
