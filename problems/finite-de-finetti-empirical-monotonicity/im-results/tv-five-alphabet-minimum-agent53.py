"""Exact extension-aware TV dual certificate at k=n=5, alphabet <=5."""
from fractions import Fraction as Q
from itertools import combinations
from math import comb,factorial,lcm
from multicolor_tv_operator_agent53 import comps,support,col,types
from multicolor_tv_group_agent53 import local_f
import numpy as np
k=n=c=5
N=6
rho=Q(999,1000)

def group(s):
 L=[a for a in comps(k,c) if all(a[:s])]
 B=[a for a in L if not any(a[s:])]
 assert len(B)==comb(k-1,s-1)
 idx={a:i for i,a in enumerate(L)}
 dim=len(L);denT=factorial(k)*n**k
 T=np.zeros((dim,dim),dtype=np.int64)
 for i,a in enumerate(L):
  for b,p in col(k,n,a).items():
   if b in idx:
    x=p*denT
    assert x.denominator==1 and 0<=x<=denT
    T[i,idx[b]]=int(x)
 W=[[local_f(k,n,a).get(b,Q(0)) for b in B] for a in L]
 denW=lcm(*(x.denominator for row in W for x in row))
 W=np.array([[int(v*denW) for v in row] for row in W],dtype=object)
 masks=np.array([[int(m>>j&1) for m in range(1<<len(B))] for j in range(len(B))],dtype=object)
 W=W@masks
 H=1<<min(36,(2**60//denT).bit_length()-1)
 D=np.array([[max(0,(-x*H+denW-1)//denW) for x in row] for row in W],dtype=np.int64)
 gap=denT-max(sum(map(int,row)) for row in T)
 assert gap>0
 def apply(D):
  assert (int(D.max())+1)*denT<2**62
  return (T@D+denT-1)//denT
 for _ in range(128):
  E=np.maximum(D,apply(D))
  if np.array_equal(E,D):break
  D=E
 R=np.maximum(0,apply(D)-D).max(axis=0)
 offs=[(int(z)*denT+gap-1)//gap for z in R]
 assert (int(D.max())+max(offs)+1)*denT<2**62
 D+=np.array(offs,dtype=np.int64)[None,:]
 assert np.all(D>=apply(D))
 Y=W*H+D.astype(object)*denW
 assert min(map(int,Y.flat))>=0
 assert all(Y[:,0]==0)
 vals={a:tuple(Q(int(y),denW*H) for y in row) for a,row in zip(L,Y)}
 return B,vals

G={s:group(s) for s in (2,3,4)}
def order(H):return tuple(H)+tuple(i for i in range(c) if i not in H)
def yg(a,H):return G[len(H)][1][tuple(a[i] for i in order(H))]
def embed(a,H):
 perm=order(H)
 return tuple(a[perm.index(i)] for i in range(c))

for a0 in types(k):
 if len(a0)>4:continue
 a=a0+(0,)*(c-len(a0));H=support(a)
 m=sum(max(yg(a,J)) for s in range(2,len(H)+1) for J in combinations(H,s))
 assert m<rho
 print('lower',a0,m,float(m))
a=(0,1,1,1,2);H=support(a)
emptybound=sum(max(yg(a,J)) for s in (2,3) for J in combinations(H,s))
assert emptybound==Q(20688020782926593,337878617545506816)
assert emptybound+Q(1,10)<rho
print('empty support4 bound',emptybound,float(emptybound))

L=[a for a in comps(k,c) if max(a)<k]
top=(1,)*k
b=(2,1,1,1,1);p={}
for j,bj in enumerate(b):
 a=list(b);a[j]-=1
 p[tuple(a)]=Q(bj,N)
def resid(m):
 v={a:p.get(a,Q(0)) for a in L}
 for a,z in p.items():
  for t,w in col(k,m,a).items():v[t]-=z*w
 return v
d,e=resid(n),resid(n+1)
assert d[top]==Q(1202,3750) and e[top]==Q(49,162)
low=Q(0);four={}
for s in (2,3,4):
 for H in combinations(range(c),s):
  B,Y=G[s];masks=1<<len(B);v=[Q(0)]*masks
  for i,t in enumerate(B):
   a=embed(t,H)
   for j in range(masks):
    if j>>i&1:v[j]+=e[a]
  for a in L:
   if a!=top and set(H)<=set(support(a)):
    for j,y in enumerate(yg(a,H)):v[j]-=d[a]*y
  assert v[0]==0
  if s<4:low+=max(v)
  else:four[H]=(max(v[1:]),sum(d[a] for a in L if support(a)==H))
assert low==Q(6470598491443967,274069594098892800)
print('low',low,float(low),'gap',e[top]+low-rho*d[top])
for H,(w,z) in four.items():
 expected=(Q(-613661131499513,351371274485760000),Q(409,3750)) if 0 in H else (Q(-15341528273921,8784281862144000),Q(-16,625))
 assert (w,z)==expected
 print('four',H,w,z)
Hs=list(four);maxreq=Q(0)
for mask in range(1<<len(Hs)):
 m=mask.bit_count()
 shift=Q(1,10) if m>=2 else Q(1,100) if m==1 else Q(0)
 req=e[top]+low
 for i,H in enumerate(Hs):
  w,z=four[H]
  req+=-z*shift if mask>>i&1 else w
 assert req<rho*d[top],(mask,req/d[top])
 maxreq=max(maxreq,req/d[top])
assert maxreq==Q(54702331783800251873,54905275351144857600)
print('PASS: all 32 extension cases; maximum required top',maxreq,float(maxreq))
