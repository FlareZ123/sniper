import itertools as it,numpy as np,time
from pathlib import Path
P=Path(__file__).with_name("cubic-norm-core-agent9.py")
if not P.exists(): P=Path(__file__).with_name("cubic_norm_core_agent9.py")
exec(P.read_text().split("for t in range(1,q):")[0])
B=[1,3,9]
def dig(x):return [(x//3**i)%3 for i in range(3)]
def enc(v):return sum(int(x)%3*3**i for i,x in enumerate(v))
Gi=np.array([[1,0,2],[0,2,0],[2,0,0]],dtype=np.int16)
S=[]
for i,j in [(0,1),(0,2),(1,2)]:
 E=np.zeros((3,3),dtype=np.int16);E[i,j]=1;E[j,i]=2;S.append(Gi@E%3)
S=np.array(S)
coeffs=np.array(list(it.product(range(3),repeat=9)),dtype=np.int16).reshape((-1,3,3))
mon={n:[(i,j,n-i-j) for i in range(n+1) for j in range(n-i+1)] for n in range(10)}
ix={n:{e:i for i,e in enumerate(v)} for n,v in mon.items()}
def lin(v):return {tuple(int(j==i) for j in range(3)):int(c) for i,c in enumerate(v) if c}
def pa(f,g):
 r=dict(f)
 for e,c in g.items():r[e]=(r.get(e,0)+c)%3
 return {e:c for e,c in r.items() if c}
def pm(f,g):
 r={}
 for e,a in f.items():
  for d,b in g.items():
   v=tuple(i+j for i,j in zip(e,d));r[v]=(r.get(v,0)+a*b)%3
 return {e:c for e,c in r.items() if c}
def pp(f,n):
 r={(0,0,0):1}
 for i in range(n):r=pm(r,f)
 return r
normals=[v for v in it.product(range(3),repeat=3) if any(v) and next(c for c in v if c)==1]
# Transformation to variables with first coordinate equal to given linear form.
def change(l):
 j=next(i for i,c in enumerate(l) if c)
 others=[i for i in range(3) if i!=j];L=[]
 for i in range(3):
  if i==j:L.append(lin([1,-l[others[0]]%3,-l[others[1]]%3]))
  else:L.append(lin([0,int(i==others[0]),int(i==others[1])]))
 return L
transform={}
for l in normals:
 L=change(l)
 for d in [3,8]:
  T=np.zeros((len(mon[d]),len(mon[d])),dtype=np.int16)
  for j,e in enumerate(mon[d]):
   f=pm(pm(pp(L[0],e[0]),pp(L[1],e[1])),pp(L[2],e[2]))
   for e,c in f.items():T[ix[d][e],j]=c
  transform[l,d]=T
W=np.array([np.column_stack([dig(M[b][w]) for w in B]) for b in B],dtype=np.int16)
Lm=W[:,:,:2];J=W[:,1:,:]
def polydata(mat):
 n=len(mat);adj=np.zeros((n,len(mon[2]),3,3),dtype=np.int16)
 for i in range(3):
  for j in range(3):
   rr=[k for k in range(3) if k!=j];cc=[k for k in range(3) if k!=i]
   for p in range(3):
    for q in range(3):
     e=tuple(int(k==p)+int(k==q) for k in range(3));adj[:,ix[2][e],i,j]+=(-1)**(i+j)*(mat[:,p,rr[0],cc[0]]*mat[:,q,rr[1],cc[1]]-mat[:,p,rr[0],cc[1]]*mat[:,q,rr[1],cc[0]])
 adj%=3
 g=np.zeros((n,len(mon[3])),dtype=np.int16)
 for i in range(3):
  for j,e in enumerate(mon[2]):
   ee=tuple(c+int(k==i) for k,c in enumerate(e));g[:,ix[3][ee]]+=np.sum(mat[:,i,0,:]*adj[:,j,:,0],axis=1)
 g%=3
 E=np.zeros((n,len(mon[8]),2,2),dtype=np.int16)
 for i in range(3):
  for j in range(3):
   for k,e in enumerate(mon[2]):
    ee=tuple(3*c+int(t==i)+int(t==j) for t,c in enumerate(e));E[:,ix[8][ee]]+=J[i]@adj[:,k]@Lm[j]
 E%=3
 return g,E.reshape(n,len(mon[8]),4)
def rankbatch(A):
 # Returns rank and RREF, using vectorized row swaps and elimination by column.
 A=A.copy()%3; n,m,k=A.shape; r=np.zeros(n,dtype=int); idx=np.arange(n)
 for j in range(k):
  ok=(A[:,:,j]!=0)&(np.arange(m)[None,:]>=r[:,None]); has=ok.any(axis=1); ids=idx[has]; pivot=ok.argmax(axis=1)[has]; row=r[has]
  if not len(ids):continue
  hold=A[ids,row].copy();A[ids,row]=A[ids,pivot];A[ids,pivot]=hold
  v=A[ids,row,j].copy();A[ids,row]=(A[ids,row]*v[:,None])%3
  fac=A[ids,:,j].copy();fac[np.arange(len(ids)),row]=0
  A[ids]=(A[ids]-fac[:,:,None]*A[ids,row][:,None,:])%3
  r[has]+=1
 return r,A
# All normalized nonzero norm forms of conjugate linear factors, including dependent coordinates.
def fm(f,g):
 r={}
 for e,a in f.items():
  for d,b in g.items():
   v=tuple(i+j for i,j in zip(e,d));r[v]=A[r.get(v,0)][M[a][b]]
 return {e:c for e,c in r.items() if c}
normforms={}
for v in it.product(range(27),repeat=3):
 if not any(v) or next(c for c in v if c)!=1:continue
 if all(c<3 for c in v):continue
 f=fm(fm(lin(v),lin([pow(c,3) for c in v])),lin([pow(c,9) for c in v]));assert all(c<3 for c in f.values())
 u=tuple(f.get(e,0) for e in mon[3]);scale=next(c for c in u if c);u=tuple(scale*c%3 for c in u);normforms[u]=v
assert len(normforms)==248, len(normforms)
from collections import Counter
results={}
for co in ([1,6,14,10],[1,9,17,6],[10,20,15,9]):
 def F0(a,w):
  a3=pow(a,3);ws=pow(w,3);ws2=pow(w,9)
  return A[A[M[M[co[0]][a3]][w]][M[M[pow(co[1],9)][pow(pow(a,9),3)]][ws]]][A[M[M[co[2]][a3]][ws2]][M[M[co[3]][a3]][ws]]]
 base=np.array([np.column_stack([dig(F0(pow(b,9),w)) for w in B]) for b in B],dtype=np.int16)
 mat=(base+np.einsum('ank,kij->anij',coeffs,S))%3
 g,E=polydata(mat);n=len(g);assert n==19683
 live=np.ones(n,dtype=bool);kind=np.zeros(n,dtype=int);constraints=[[] for i in range(n)];haslin=np.zeros(n,dtype=bool);counts=Counter();ranks=np.zeros(n,dtype=int)
 iszero=~g.any(axis=1);kind[iszero]=1
 assert not iszero.any()
 for l in normals:
  u=g@transform[l,3].T%3
  has=~u[:,[i for i,e in enumerate(mon[3]) if e[0]==0]].any(axis=1)&~iszero
  haslin|=has
  for mult in [1,2,3]:
   ids=np.flatnonzero(has&(~u[:,[i for i,e in enumerate(mon[3]) if e[0]<mult]].any(axis=1))&(u[:,[i for i,e in enumerate(mon[3]) if e[0]==mult]].any(axis=1)))
   if not len(ids):continue
   low=(3*mult+1)//2
   T=transform[l,8][[i for i,e in enumerate(mon[8]) if e[0]<low]]
   rows=np.einsum('ij,ajk->aik',T,E[ids])%3
   rr,R=rankbatch(rows)
   counts[(mult,'rank4')]+=int((rr==4).sum())
   for ii,id in enumerate(ids):
    if live[id]:
     constraints[id].extend(R[ii,:rr[ii]].tolist())
     if rr[ii]==4:live[id]=False
 kind[haslin]=2
 # No rational factors: normalized g either abs irreducible or three conjugate linear factors.
 ids=np.flatnonzero(~haslin&~iszero)
 for id in ids:
  v=g[id];s=next(c for c in v if c);v=tuple(map(int,v*s%3));kind[id]=3 if v in normforms else 4
  if kind[id]==4:
   # E divisible by g^2. Quotient arbitrary homogeneous quadratic.
   f={e:c for e,c in zip(mon[3],v) if c};f=pm(f,f)
   Q=np.zeros((len(mon[8]),6),dtype=np.int16)
   for i,e in enumerate(mon[2]):
    for d,c in f.items():Q[ix[8][tuple(a+b for a,b in zip(e,d))],i]=c
   rr,R=rankbatch(np.concatenate((Q,E[id]),axis=1)[None,:,:]);r=int(rr[0])-6
   if r==4:live[id]=False
   else:constraints[id].extend(R[0,6:6+r,6:].tolist())
 # Combine all constraints; check kernel has invertible matrix over any extension (det degree2).
 for id in np.flatnonzero(live):
  if constraints[id]:
   rr,R=rankbatch(np.array(constraints[id],dtype=np.int16)[None,:,:]);ranks[id]=rr[0]
   if rr[0]==4:live[id]=False;continue
   # If no invertible F3 member, determinant vanishes identically on the kernel.
   if not any(np.all(np.array(constraints[id])@np.array(v)%3==0) for v in it.product(range(3),repeat=4) if (v[0]*v[3]-v[1]*v[2])%3):live[id]=False
 print('co',co,'kinds',Counter(kind),'remaining',Counter(kind[live]),'ranks',Counter(ranks[live]),flush=True)
 expected={6:{3:56,4:1},9:{3:138,4:1},20:{2:151,3:184}}
 assert Counter(kind[live])==expected[co[1]]
 results[co[1]]=dict(coeffs=coeffs[live],mat=mat[live],g=g[live],E=E[live],kind=kind[live],ranks=ranks[live])
# Build norm quadratic dictionary over F9.
F9=field([1,0]);_,A9,M9,p9=F9
norm2={}
for v in it.product(range(9),repeat=3):
 if not any(v) or next(c for c in v if c)!=1 or all(c<3 for c in v):continue
 f={}
 for i,j in it.product(range(3),repeat=2):
  e=tuple(int(k==i)+int(k==j) for k in range(3));f[e]=A9[f.get(e,0)][M9[v[i]][p9(v[j],3)]]
 assert all(c<3 for c in f.values());u=tuple(f.get(e,0) for e in mon[2]);s=next(c for c in u if c);norm2[tuple(s*c%3 for c in u)]=v
assert len(norm2)==39
# Quotient polynomial exact via linear system.
def quotient(g,l):
 d=sum(next(iter(g)));M=np.zeros((len(mon[d]),len(mon[d-1])),dtype=np.int16)
 for i,e in enumerate(mon[d-1]):
  for f,c in lin(l).items():M[ix[d][tuple(a+b for a,b in zip(e,f))],i]=c
 v=np.array([g.get(e,0) for e in mon[d]],dtype=np.int16);rr,R=rankbatch(np.column_stack((M,v))[None,:,:]);r=int(rr[0])
 if r!=len(mon[d-1]):return None
 return {e:int(c) for e,c in zip(mon[d-1],R[0,:r,-1]) if c}
for first in [20]:
 data=results[first];counts=Counter();keep=[]
 for id in np.flatnonzero(data['kind']==2):
  f={e:int(c) for e,c in zip(mon[3],data['g'][id]) if c};fac=[];res=f.copy()
  for l in normals:
   m=0
   while sum(next(iter(res)))>0:
    q=quotient(res,l)
    if q is None:break
    res=q;m+=1
   if m:fac.append((l,m))
  assert fac
  d=sum(next(iter(res)));typ='split' if d==0 else 'absquad'
  if d==2:
   u=tuple(res.get(e,0) for e in mon[2]);s=next(c for c in u if c);u=tuple(s*c%3 for c in u);typ='normquad' if u in norm2 else 'absquad'
  # Factor condition E divisible by all rational absolute factors to ceil(3*m/2).
  divisor={(0,0,0):1}
  for l,m in fac:divisor=pm(divisor,pp(lin(l),(3*m+1)//2))
  if typ=='absquad':divisor=pm(divisor,pp(res,2))
  de=sum(next(iter(divisor)));U=np.zeros((len(mon[8]),len(mon[8-de])),dtype=np.int16)
  for i,e in enumerate(mon[8-de]):
   for f,c in divisor.items():U[ix[8][tuple(a+b for a,b in zip(e,f))],i]=c
  n=U.shape[1];rr,R=rankbatch(np.column_stack((U,data['E'][id]))[None,:,:]);r=int(rr[0])-n;rows=R[0,n:n+r,n:]
  survives=any(not (rows@b%3).any() for b in it.product(range(3),repeat=4) if (b[0]*b[3]-b[1]*b[2])%3)
  counts[(typ,tuple(sorted(m for l,m in fac)),r,survives)]+=1
  if survives:keep.append(id)
 print('counts',counts,'survivors',len(keep),flush=True)
 assert counts=={('absquad',(1,),4,False):146,('normquad',(1,),2,True):4,('absquad',(1,),3,True):1}
 assert len(keep)==5
 rational_results={key:data[key][keep] for key in data}
