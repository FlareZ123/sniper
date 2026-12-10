from itertools import product
from collections import Counter
from pathlib import Path
q=17
A=131167
D=[x for x in range(q) if A>>x&1]
E=[x for x in range(q) if not A>>x&1]
assert len(D)==6 and len(E)==11
W={x:1 for x in E}
for x in E:
 for a in D:W[x]=W[x]*(x-a)%q

def solve(M,b,n):
 A=[[(x%q) for x in r]+[z%q] for r,z in zip(M,b)];piv=[];k=0
 for j in range(n):
  t=next((i for i in range(k,len(A)) if A[i][j]),None)
  if t is None:continue
  A[k],A[t]=A[t],A[k];v=pow(A[k][j],-1,q);A[k]=[x*v%q for x in A[k]]
  for i in range(len(A)):
   if i==k:continue
   v=A[i][j]
   if v:A[i]=[(a-v*z)%q for a,z in zip(A[i],A[k])]
  piv.append(j);k+=1
 if any(r[-1] for r in A[k:]):return None,[]
 v=[0]*n
 for i,j in enumerate(piv):v[j]=A[i][-1]
 K=[]
 for j in range(n):
  if j in piv:continue
  w=[0]*n;w[j]=1
  for i,k in enumerate(piv):w[k]=-A[i][j]%q
  K.append(w)
 return v,K

def root(a,b):
 da=(a[0]-b[0])%q;db=(a[1]-b[1])%q
 return -db*pow(da,-1,q)%q if da else 17

def normalize(z):
 a=(z[1]-z[0])*pow(E[1]-E[0],-1,q)%q;b=(z[0]-a*E[0])%q
 v=tuple((u-a*x-b)%q for x,u in zip(E,z))
 if not any(v):return None
 c=pow(next(x for x in v if x),-1,q)
 return tuple(c*x%q for x in v)

def profiles(roots):
 wt=[W[x]*prodmod(x-r for r in roots if r!=17)%q for x in E]
 G=[tuple(x*x%q for x in E)]
 G += [tuple(pow(x-r,-1,q) for x in E) for r in D]
 for r in [None]+D+E:
  base=[1 if r is None else (x-r)%q for x in E]
  nz=[i for i,x in enumerate(base) if x]
  for s in product((1,-1),repeat=len(nz)-1):
   z=base[:]
   for i,sign in zip(nz[1:],s):z[i]=sign*z[i]%q
   G.append(tuple(z))
 G={normalize(z) for z in G}-{None}
 return sorted(z for z in G if all(sum(w*pow(x,k,q)*pow(v,j,q) for w,x,v in zip(wt,E,z))%q==0 for j in range(1,5) for k in range(5-j)))
def prodmod(xs):
 a=1
 for x in xs:a=a*x%q
 return a

arrs=[[(0,0),(0,1),(1,14),(1,15),(9,0),(9,15)],[(0,0),(0,1),(3,0),(8,2),(11,1),(11,2)]]
results=[]
for pts in arrs:
 Y=[[ (a*x+b)%q for x in E] for a,b in pts]
 P=[]
 for i,p in enumerate(pts):
  rs=sorted(root(p,r) for j,r in enumerate(pts) if i!=j);assert set(rs)<=set(D+[17]);P.append(profiles(rs))
 print('arr',pts,'profile counts',[len(p) for p in P])
 for G in product(*P):
  M=[[sum(W[x]*pow(x,u,q)*pow(Y[i][j],k,q)*G[i][j] for j,x in enumerate(E))%q for i in range(6)] for u in range(9) for k in range(9-u)]
  _,K=solve(M,[0]*len(M),6)
  if not K or any(not any(v[i] for v in K) for i in range(6)):continue
  assert len(K)==1
  c=K[0];c=[v*pow(c[0],-1,q)%q for v in c];Z=[[c[i]*v%q for v in G[i]] for i in range(6)]
  skip={0,1,2 if pts[1][0]!=pts[0][0] else 3};free=[j for j in range(12) if j not in skip]
  M=[];B=[]
  for u in range(8):
   for k in range(8-u):
    row=[];b=0
    for i in range(6):
     b-=sum(W[x]*pow(x,u,q)*pow(Y[i][ix],k,q)*pow(Z[i][ix],2,q) for ix,x in enumerate(E))
     for j in (0,1):
      if 2*i+j in skip:continue
      row.append(sum(2*W[x]*pow(x,u+(j==0),q)*pow(Y[i][ix],k,q)*Z[i][ix] for ix,x in enumerate(E))%q)
    M.append(row);B.append(b%q)
  v,K=solve(M,B,len(free))
  if v is None:continue
  assert not K
  L=[0]*12
  for j,a in zip(free,v):L[j]=a
  H=[[ (Z[i][ix]+L[2*i]*x+L[2*i+1])%q for ix,x in enumerate(E)] for i in range(6)]
  if any(sum(W[x]*pow(x,u,q)*pow(Y[i][ix],k,q)*pow(H[i][ix],j,q) for i in range(6) for ix,x in enumerate(E))%q for j in range(10) for k in range(10-j) for u in range(10-j-k)):continue
  exterior=[(x,Y[i][ix],H[i][ix]) for i in range(6) for ix,x in enumerate(E)]
  results.append((pts,exterior));print('survivor',len(results),'heights',H)
print('survivors',len(results));assert len(results)==4
import json
Path('exterior.json').write_text(json.dumps(results))
with open('row-moments.out','w') as f:
 for idx,(pts,exterior) in enumerate(results):
  for a in D:
   Wa=prodmod(a-b for b in D if b!=a)
   weighted=[(y,z,-W[x]*pow(x-a,-1,q)*pow(Wa,-1,q)%q) for x,y,z in exterior]
   for b,d in [(1,d) for d in range(q)]+[(0,1)]:
    M=[sum(w*pow((b*y+d*z)%q,k,q) for y,z,w in weighted)%q for k in range(11)]
    print(idx,a,b,d,*M,file=f)
