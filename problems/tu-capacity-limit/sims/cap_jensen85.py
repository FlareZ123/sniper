#!/usr/bin/env python3
"""Exact certificate for arbitrary 3x3 nonnegative transportation margins
with one variable upper cap. Python 3, NumPy, SymPy, C++17 compiler.
First: g++ -O3 -std=c++17 cap_rays85.cpp -o cap_rays85
Then: OPENBLAS_NUM_THREADS=1 python cap_jensen85.py
No floating-point geometry or eigenvalue tests. See one-cap-jensen-agent85.md.
"""
import itertools as I, math, numpy as np, subprocess, sys
from collections import Counter
from pathlib import Path
# 0,1,2 rows; 3,4,5 cols; 6 sink replacing edge (0,3)
E=[(i,j+3) for i in range(3) for j in range(3) if (i,j)!=(0,0)]+[(0,6),(3,6)]
V=7;N=6
allcuts=[set(i for i in range(N) if k>>i&1) for k in range(1,1<<N)]
def connected(S):
 if len(S)<=1:return True
 u={next(iter(S))}
 while True:
  old=len(u)
  for i,j in E:
   if i in S and j in S:
    if i in u:u.add(j)
    if j in u:u.add(i)
  if len(u)==old:return u==S

def cutform(S):return tuple(int(i in S) for i in range(N))
forms0=[cutform(S) for S in allcuts if connected(S) and connected(set(range(V))-S)]
def base_for(E):
 forms=[]
 for S in allcuts:
  signs=[1 if i in S else -1 for i,j in E if (i in S)!=(j in S)]
  if all(k==1 for k in signs):forms.append(cutform(S))
  elif all(k==-1 for k in signs):forms.append(tuple(-v for v in cutform(S)))
 # fixed orientation only: identical row 1/2, identical cols 4/5
 for i,j in [(1,2),(4,5)]:
  w=[0]*N;w[i]=-1;w[j]=1;forms.append(tuple(w))
 return list(dict.fromkeys(forms))
def bitmask(ids):return sum(1<<int(i) for i in ids)
def idxs(mask):
 while mask:
  low=mask&-mask;yield low.bit_length()-1;mask-=low

def fan():
 base=base_for(E);forms=list(dict.fromkeys(base+forms0));print('base',len(base),'forms',len(forms),'combs',math.comb(len(forms),N-1),flush=True)
 text=f'{N} {len(forms)} {len(base)}\n'+'\n'.join(' '.join(map(str,w)) for w in forms)+'\n'
 out=subprocess.check_output([str(Path(__file__).with_name('cap_rays85'))],input=text.encode());R=np.array([list(map(int,l.split())) for l in out.decode().splitlines()],dtype=np.int64)
 assert len(R)==144 and np.max(np.abs(R))<=120;print('rays',len(R),flush=True);D=R@np.array(forms,dtype=np.int64).T;assert np.all(D[:,:len(base)]>=0)
 pos=[bitmask(np.where(D[:,i]>0)[0]) for i in range(len(forms))];neg=[bitmask(np.where(D[:,i]<0)[0]) for i in range(len(forms))];allmask=(1<<len(R))-1
 cells=[(allmask,tuple(pos[:len(base)]))]
 for i in range(len(base),len(forms)):
  nex=[]
  for m,req in cells:
   for disallowed,wanted in [(neg[i],pos[i]),(pos[i],neg[i])]:
    mm=m&~disallowed
    if mm&wanted and all(mm&p for p in req):nex.append((mm,req+(wanted,)))
  cells=nex
 print('cells',len(cells),'sizes',dict(Counter(m.bit_count() for m,_ in cells)),flush=True)
 return base,forms,R,[tuple(idxs(m)) for m,_ in cells]

import sympy as S
from fractions import Fraction as Q
from collections import defaultdict
from functools import reduce, lru_cache
from transport_jensen85 import deriv, sub
def exps(n,d):
 if n==1:yield (d,);return
 for i in range(d+1):
  for z in exps(n-1,d-i):yield (i,)+z
EXPS=[x for d in range(5) for x in exps(N,d)];MUL=[math.factorial(sum(x))//math.prod(math.factorial(k) for k in x) for x in EXPS]
A=np.array([[int(k==i)-int(k==j) for i,j in E] for k in range(N)],dtype=np.int64)
def tree_data():
 out=[];W=None
 for T in I.combinations(range(len(E)),N):
  B=S.Matrix(A[:,T].tolist());det=B.det()
  if not det:continue
  assert abs(det)==1
  inv=np.array(B.inv().tolist(),dtype=np.int64);assert np.max(np.abs(inv))<=1;NT=tuple(i for i in range(len(E)) if i not in T)
  if W is None:
   W=np.zeros(len(E),dtype=np.int64)
   for e,w in zip(NT,[1,3,9,27]):W[e]=w
  L=W[list(T)]@inv;D=W[list(NT)]-L@A[:,NT];assert np.all(D!=0)
  c=[Q(1),Q(0),Q(0),Q(0),Q(0)]
  for d in D:
   d=int(d);h=[Q(1),Q(-d,2),Q(d*d,12),Q(0),Q(-d**4,720)]
   c=[sum(c[i]*h[k-i] for i in range(k+1)) for k in range(5)]
  q=[Q(24)*c[4-k]/(math.prod(map(int,D))*math.factorial(k)) for k in range(5)]
  v=[q[sum(e)]*m*math.prod(int(x)**k for x,k in zip(L,e)) for m,e in zip(MUL,EXPS)]
  out.append((T,inv,v))
 den=math.lcm(*(x.denominator for T,inv,v in out for x in v));return [(T,inv,[int(x*den) for x in v]) for T,inv,v in out],den
TREES,DEN=tree_data();assert len(TREES)==117 and DEN==2226442982400
def mask_at(x):
 out=[]
 for k,(T,inv,v) in enumerate(TREES):
  y=inv@x;assert np.all(y!=0)
  if np.all(y>0):out.append(k)
 return tuple(out)
def p_at_mask(mask):
 P={}
 for j,e in enumerate(EXPS):
  val=sum(TREES[i][2][j] for i in mask);assert val%DEN==0
  if val:P[e]=val//DEN
 return P

def rank(rs):return S.Matrix(rs.tolist()).rank()
def triangulator(R,D):
 cache={}
 def triangulate(rs,dim):
  if len(rs)==dim:return [rs]
  key=(rs,dim)
  if key in cache:return cache[key]
  first=rs[0];faces=set()
  for j in range(D.shape[1]):
   if D[first,j]==0:continue
   face=tuple(k for k in rs if D[k,j]==0)
   if len(face)>=dim-1 and rank(R[list(face)])==dim-1:faces.add(face)
  out=[]
  for face in sorted(faces):out.extend((first,)+f for f in triangulate(face,dim-1))
  assert out
  cache[key]=out;return out
 return triangulate

def mul(p,q):
 r=defaultdict(int)
 for i,a in p.items():
  for j,b in q.items():r[i+j]+=a*b
 return {i:a for i,a in r.items() if a}
def der(p,k):
 t=7**k;return {i-t:a*((i//t)%7) for i,a in p.items() if (i//t)%7}
def fastsub(p,q):
 r=defaultdict(int,p)
 for i,a in q.items():r[i]-=a
 return {i:a for i,a in r.items() if a}
def subst(P,rs,N):
 n=len(rs);powers=[]
 for i in range(N):
  l={7**j:int(r[i]) for j,r in enumerate(rs) if r[i]};pp=[{0:1}]
  for _ in range(4):pp.append(mul(pp[-1],l))
  powers.append(pp)
 out=defaultdict(int)
 for e,c in P.items():
  q={0:c}
  for i,k in enumerate(e):
   if k:q=mul(q,powers[i][k])
  for t,v in q.items():out[t]+=v
 return {e:v for e,v in out.items() if v}

def canonical(P,n):
 terms=[(tuple((e//7**i)%7 for i in range(n)),c) for e,c in P.items()]
 ids=[i for i in range(n) if any(e[i] for e,c in terms)]
 # Only a deterministic permutation/omission of unused variables; equality of
 # keys is enough, even if some isomorphic polynomials get different keys.
 def sig(i):
  return tuple(sum(c for e,c in terms if sum(e)==d and e[i]==k) for d in range(1,5) for k in range(1,d+1))
 ids.sort(key=sig)
 return len(ids),tuple(sorted((sum(e[i]*7**j for j,i in enumerate(ids)),c) for e,c in terms))

def psd(M):
 while M:
  if any(M[i][i]<0 for i in range(len(M))):return False
  i=next((i for i in range(len(M)) if M[i][i]>0),None)
  if i is None:return not any(v for r in M for v in r)
  p=M[i][i];idx=[j for j in range(len(M)) if j!=i]
  M=[[p*M[j][k]-M[j][i]*M[i][k] for k in idx] for j in idx]
  g=reduce(math.gcd,(v for r in M for v in r),0)
  if g>1:M=[[v//g for v in r] for r in M]
 return True

@lru_cache(maxsize=300000)
def psd_key(key):
 n=len(key);return psd([list(r) for r in key])
def psd_cached(M):
 ids=[i for i,r in enumerate(M) if any(r)]
 if not ids:return True
 g=reduce(math.gcd,(v for r in M for v in r),0)
 ids.sort(key=lambda i:(M[i][i],sum(M[i])))
 return psd_key(tuple(tuple(M[i][j]//g for j in ids) for i in ids))

@lru_cache(maxsize=None)
def check_key(n,key):
 P=dict(key)
 if any(c<0 for c in P.values()):return False,'negative coefficient'
 if P[0]!=24:return False,'constant'
 g=[der(P,i) for i in range(n)];M={}
 for i,j in I.combinations_with_replacement(range(n),2):
  for e,v in fastsub(mul(g[i],g[j]),mul(P,der(g[i],j))).items():
   if e not in M:M[e]=[[0]*n for _ in range(n)]
   M[e][i][j]=M[e][j][i]=v
 for e,m in M.items():
  if not psd_cached(m):return False,(e,m)
 return True,len(M)
def check(P,n):return check_key(*canonical(P,n))

def interior_checks(base,forms,R,cells):
 D=R@np.array(forms,dtype=np.int64).T;tri=triangulator(R,D);Pcache={};cnt=0;ns=0
 for i,rs in enumerate(cells):
  mask=mask_at(R[list(rs)].sum(axis=0));assert mask
  if mask not in Pcache:Pcache[mask]=p_at_mask(mask)
  P=Pcache[mask]
  for simplex in tri(rs,N):
   assert len(simplex)==N
   rr=R[list(simplex)];Q= subst(P,rr,N);ok,z=check(Q,N);ns+=1
   assert ok,(i,simplex,z);cnt+=z
  if i%100==99:print('interior',i,'simplices',ns,'matrices',cnt,flush=True)
 assert (len(cells),len(Pcache),ns,cnt)==(1276,324,2280,1048448)
 print('INTERIOR PASS',len(cells),len(Pcache),ns,cnt,'cache',check_key.cache_info(),psd_key.cache_info(),flush=True)
def wall_checks(base,forms,R,cells):
 D=R@np.array(forms,dtype=np.int64).T;facets=defaultdict(list);mids=[];polys=[];Pcache={};Mcache={};mono=0
 sort={}
 for i,j in [(1,2),(4,5)]:
  w=[0]*N;w[i]=-1;w[j]=1
  S=np.eye(N,dtype=np.int64);S[:,[i,j]]=S[:,[j,i]];sort[tuple(w)]=S
 for i,rs in enumerate(cells):
  r=R[list(rs)];mid=r.sum(axis=0);mids.append(mid);mask=mask_at(mid);assert mask
  if mask not in Pcache:
   Pcache[mask]=p_at_mask(mask);g=[deriv(Pcache[mask],k) for k in range(N)]
   pp=[]
   for e in range(A.shape[1]):
    p=defaultdict(int)
    for k in range(N):
     for m,v in g[k].items():p[m]+=int(A[k,e])*v
    pp.append({m:v for m,v in p.items() if v})
   Mcache[mask]=pp
  polys.append(Pcache[mask]);seen=set()
  for p in Mcache[mask]:
   if any(v<0 for v in subst(p,r,N).values()):print('BAD monotonic',i,p,flush=True);raise AssertionError
   mono+=1
  for j,w in enumerate(forms):
   face=tuple(k for k in rs if D[k,j]==0)
   if face in seen or len(face)<N-1:continue
   seen.add(face)
   if rank(R[list(face)])==N-1:facets[face].append((i,j))
  if i%100==99:print('at',i,'monotonic',mono,'facets',len(facets),flush=True)
 internal=reflected=outer=0;bad=0;realjumps=0
 for face,adj in facets.items():
  r=R[list(face)]
  if len(adj)==2:
   (i,j),(k,l)=adj;w=np.array(forms[j],dtype=np.int64)
   assert (w@mids[i])*(w@mids[k])<0
   if w@mids[i]<0:w=-w
   P,Q=polys[i],polys[k];internal+=1;realjumps+=int(P!=Q)
  elif len(adj)==1:
   i,j=adj[0];sy=[w for w in sort if np.all(r@np.array(w,dtype=np.int64)==0)]
   if not sy:
    assert any(np.all(r@np.array(w,dtype=np.int64)==0) for w in base if w not in sort)
    outer+=1;continue
   assert len(sy)==1;w=sy[0];P=polys[i]
   # swap variables by a coordinate permutation (not a ray substitution)
   p=list(np.argmax(sort[w],axis=0));Q={tuple(e[j] for j in p):c for e,c in P.items()};reflected+=1
  else:raise Exception('not a fan',face,adj)
  if P==Q:continue
  q=sub(P,Q)
  if subst(q,r,N):print('BAD continuity',face,adj,flush=True);bad+=1
  k=next(i for i,v in enumerate(w) if v)
  g=subst(deriv(q,k),r,N)
  if any(c*int(w[k])>0 for c in g.values()):print('BAD derivative',face,adj,w,flush=True);bad+=1
  if (internal+reflected)%1000==0:print('glue',internal,reflected,outer,bad,flush=True)
 assert bad==0
 assert (internal,reflected,outer,mono)==(3656,568,410,12760)
 print('FACETS',len(cells),'internal',internal,'genuine',realjumps,'sorting',reflected,'outer',outer,'bad',bad,'monotonicity',mono,flush=True)

if __name__=="__main__":
 base,forms,R,cells=fan();interior_checks(base,forms,R,cells);wall_checks(base,forms,R,cells)
