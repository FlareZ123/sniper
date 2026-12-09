"""Exact parity-geometric gap-source rows."""
from fractions import Fraction as F
from itertools import product
from functools import lru_cache
from collections import Counter
from global_tail import data
@lru_cache(None)
def info(w,m=2):
 l,g,r=data(w)
 return (l%m,r%m,l//m+r//m+sum(d//m for d in g),tuple(Counter(d%m for d in g).get(i,0) for i in range(m)))
def K2(e,t):
 o=1-e
 return ((e,o),(o,e*t))
def minorants2(K):
 a,b=K[0];c,d=K[1]
 ans=[((F(1),F(0)),(a,b)),((F(0),F(1)),(c,d))]
 for u in (c/a if a else None,d/b if b else None):
  if u and u>0:ans.append(((F(1),u),(min(a,c/u),min(b,d/u))))
 ans.extend([((a,c),(F(1),F(0))),((b,d),(F(0),F(1)))])
 out=[];seen=set()
 for u,v in ans:
  L=tuple(tuple(i*j for j in v) for i in u)
  assert all(0<=L[i][j]<=K[i][j] for i,j in product(range(2),repeat=2))
  if L not in seen and any(v for r in L for v in r):seen.add(L);out.append((u,v))
 return out
def gamma(w,e,t):
 p,q,k,counts=info(w);o=1-e
 return t**k*((1-t)*e)**counts[0]*((1-t)*o)**counts[1]
def gap_matrix(words,e,t):
 K=K2(e,t);M=[[F(0),F(0)] for _ in range(2)]
 for w in words:
  p,q,_,_=info(w);a=gamma(w,e,t)
  for i in range(2):M[i][q]+=a*K[i][p]
 return M
def inv_resolvent(K,base,e,t):
 B=gap_matrix(base,e,t);a,b=B[0];c,d=B[1]
 delta=(1-a)*(1-d)-b*c
 if a>=1 or d>=1 or delta<=0:return None
 R=(((1-d)/delta,b/delta),(c/delta,(1-a)/delta))
 return tuple(tuple(sum(R[i][k]*K[k][j] for k in range(2)) for j in range(2)) for i in range(2))
def exact_rows(words,e,t,base=(),scale=10**9):
 K=K2(e,t)
 if base:
  K=inv_resolvent(K,base,e,t)
  if K is None:return []
 gam=[gamma(w,e,t) for w in words];pars=[info(w)[:2] for w in words]
 out=[]
 for u,v in minorants2(K):
  row=[int(scale*g*u[q]*v[p]) for g,(p,q) in zip(gam,pars)]
  if sum(row)>scale:out.append((row,scale))
 return out
