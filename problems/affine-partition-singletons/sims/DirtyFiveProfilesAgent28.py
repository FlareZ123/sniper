# Run DirtyFiveAgent28.cpp first in current directory.
from collections import defaultdict
from math import prod
from itertools import product
def dec(a,n):return tuple(a//17**i%17 for i in range(n-1,-1,-1))
def sc(a,s):return tuple(x*s%17 for x in a)
def lin(a,b,t):return tuple((x+t*(y-x))%17 for x,y in zip(a,b))
def lag(ts,t):return [prod((t-w)*pow((v-w)%17,-1,17)%17 for w in ts if w!=v)%17 for v in ts]
def profiles(l):
 F=defaultdict(set)
 for x in open(f'five-records-{l}.txt'):
  e,a,b,c,d,h=map(int,x.split())
  if e==6:F[dec(b,3)].add(dec(c,4))
 F[(0,0,0)].add((0,0,0,0))
 ntest=nhit=0;hits=[]
 for x in open(f'five-gprofiles-{l}.txt'):
  Z,h,a,b,_=map(int,x.split());a,b=dec(a,3),dec(b,3)
  assert all((a[i]*b[j]-a[j]*b[i])%17==0 for i in range(3) for j in range(3))
  times=[t for t in range(17) if not(Z>>t&1) and t!=h]
  R={t:prod(t-i for i in range(17) if Z>>i&1)%17 for t in times}
  A={t:{sc(c,pow(R[t],-1,17)) for c in F[sc(lin(a,b,t),R[t])]} for t in times}
  u=sorted(times,key=lambda t:len(A[t]))[:3];P={t:lag(u,t) for t in times}
  for c in product(*(A[t] for t in u)):
   ntest+=1
   if all(tuple(sum(c[i][j]*P[t][i] for i in range(3))%17 for j in range(4)) in A[t] for t in times):
    nhit+=1;hits.append((Z,h,a,b,u,c))
 print(l,'tested',ntest,'hits',nhit,flush=True)
 assert nhit==(384 if l==2 else 0)
 return hits
def eighth(hits):
 l=2;D=[a for a in range(17) if a not in (0,16,-pow(l,-1,17)%17)][:5];roots=[0,16,-pow(l,-1,17)%17]
 def evalC(v):
  c=[v[i]*pow(prod(D[i]-w for w in roots)%17,-1,17)%17 for i in range(3)]
  return [sum(x*y for x,y in zip(c,lag(D[:3],a)))*prod(a-w for w in roots)%17 for a in D]
 F=defaultdict(set)
 for x in open(f'five-records-{l}.txt'):
  e,a,b,c,d,h=map(int,x.split())
  if (e==6 and c==0) or e==8:F[dec(b,3)].add(dec(d,5))
 ntest=nhit=0
 for Z,h,a,b,_,cs in hits:
  assert all(not any(c) for c in cs)
  C=evalC(a if any(a) else b)
  nz=[i for i in range(5) if C[i]][:3];assert len(nz)==3
  def proj(v):
   vals=[v[i]*pow(C[i],-1,17)%17 for i in nz]
   return tuple((v[j]-C[j]*sum(x*y for x,y in zip(vals,lag([D[i] for i in nz],D[j]))))%17 for j in range(5) if j not in nz)
  times=[t for t in range(17) if not(Z>>t&1) and t!=h]
  R={t:prod(t-i for i in range(17) if Z>>i&1)%17 for t in times}
  A={t:{sc(proj(c),pow(R[t],-1,17)) for c in F[sc(lin(a,b,t),R[t])]} for t in times}
  if not all(A.values()):continue
  u=sorted(times,key=lambda t:len(A[t]))[:4];P={t:lag(u,t) for t in times}
  for c in product(*(A[t] for t in u)):
   ntest+=1
   if all(tuple(sum(c[i][j]*P[t][i] for i in range(4))%17 for j in range(2)) in A[t] for t in times):nhit+=1
 print('F8 quotient tested',ntest,'hits',nhit)
 assert ntest==384 and nhit==0
h=profiles(2)
profiles(3);profiles(4);eighth(h)
