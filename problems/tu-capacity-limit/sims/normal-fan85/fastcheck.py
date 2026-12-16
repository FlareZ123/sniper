import itertools as I, math
from collections import defaultdict
from functools import lru_cache, reduce

def mul(p,q):
 r=defaultdict(int)
 for i,a in p.items():
  for j,b in q.items():r[i+j]+=a*b
 return {i:a for i,a in r.items() if a}
def der(p,k):
 t=7**k;return {i-t:a*((i//t)%7) for i,a in p.items() if (i//t)%7}
def sub(p,q):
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
  for e,v in sub(mul(g[i],g[j]),mul(P,der(g[i],j))).items():
   if e not in M:M[e]=[[0]*n for _ in range(n)]
   M[e][i][j]=M[e][j][i]=v
 for e,m in M.items():
  if not psd_cached(m):return False,(e,m)
 return True,len(M)
def check(P,n):return check_key(*canonical(P,n))
