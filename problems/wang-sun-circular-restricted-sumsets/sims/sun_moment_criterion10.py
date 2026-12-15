"""Exact degree-profile exclusion, with no bound on actual list elements."""
from itertools import combinations_with_replacement, combinations, product
from fractions import Fraction as F
from functools import lru_cache

I=(1,0,0,1)
def mul(A,B):
 a,b,c,d=A;e,f,g,h=B
 return a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h
def trace(ds):
 Q=I
 for d in ds:Q=mul(Q,(d,-1,d*(d-1),-d))
 return Q[0]+Q[3]
def shifted(ds, js):
 e=list(ds)
 for j,delta in js:e[j]+=delta
 return tuple(e)

def rref(A,p=None):
 A=[list(map((lambda x:F(x)) if p is None else (lambda x: x.numerator*pow(x.denominator,-1,p)%p if isinstance(x,F) else x%p),row)) for row in A]
 m=len(A);n=len(A[0]) if m else 0;row=0;piv=[]
 for col in range(n):
  k=next((k for k in range(row,m) if A[k][col]),None)
  if k is None:continue
  A[row],A[k]=A[k],A[row]
  inv=1/A[row][col] if p is None else pow(A[row][col],-1,p)
  A[row]=[x*inv if p is None else x*inv%p for x in A[row]]
  for k in range(m):
   if k==row or not A[k][col]:continue
   v=A[k][col];A[k]=[x-v*y if p is None else (x-v*y)%p for x,y in zip(A[k],A[row])]
  piv.append(col);row+=1
  if row==m:break
 return A,piv

def nullspace(A,p=None):
 R,piv=rref(A,p);n=len(A[0]);free=[j for j in range(n) if j not in piv];out=[]
 for j in free:
  v=[0]*n;v[j]=1
  for i,k in enumerate(piv):v[k]=-R[i][j] if p is None else -R[i][j]%p
  out.append(v)
 return out

def first(ds):
 n=len(ds);A=[]
 for i in range(n):
  e=shifted(ds,[(i,-1)]);t=trace(e);assert t
  row=[trace(shifted(e,[(j,1)])) for j in range(n)]
  assert sum(row)==n*t
  A.append(row)
 return A

def second(ds,basis):
 n=len(ds);s=sum(ds)-n;assert s>=2
 V=[];Q=[];m=[d+1 for d in ds];k=len(basis)
 for i,j in combinations_with_replacement(range(n),2):
  e=shifted(ds,[(i,-1),(j,-1)])
  if min(e)<0:continue
  a=[F(s*(s-1)*trace(shifted(e,[(v,2)])),(e[v]+1)*(e[v]+2)) for v in range(n)]
  V.append(a+[-trace(e)])
  if not basis:Q.append([]);continue
  cross={(v,w):F(2*s*(s-1)*m[v]*m[w]*trace(shifted(e,[(v,1),(w,1)])),(e[v]+1)*(e[w]+1)) for v,w in combinations(range(n),2)}
  row=[]
  for r,t in combinations_with_replacement(range(k),2):
   u,v=basis[r],basis[t]
   b=sum(a[j]*m[j]*(m[j]+1)*u[j]*v[j]*(1 if r==t else 2) for j in range(n))
   b+=sum(c*(u[j]*v[l]+(u[l]*v[j] if r!=t else 0)) for (j,l),c in cross.items())
   row.append(b)
  Q.append(row)
 return V,Q

def rank_one_excludes(N,n,k):
 # Fix image variance 1 by common positive scaling. Remaining mean Gram
 # entries are affine in nullspace parameters. All 2x2 minors must vanish.
 if k<2:return False
 j=next((i for i,z in enumerate(N) if z[n]),None)
 if j is None:return True
 base=[x/N[j][n] for x in N[j]]
 dirs=[[x-z[n]*b for x,b in zip(z,base)] for i,z in enumerate(N) if i!=j]
 G=[[None]*k for _ in range(k)]
 for l,(a,b) in enumerate(combinations_with_replacement(range(k),2),n+1):
  G[a][b]=G[b][a]=[base[l]]+[z[l] for z in dirs]
 q=len(dirs)+1
 mons=list(combinations_with_replacement(range(q),2))
 def prodpoly(a,b):
  return [a[i]*b[j]+(a[j]*b[i] if i!=j else 0) for i,j in mons]
 rows=[]
 for a,b in combinations(range(k),2):
  for c,d in combinations(range(k),2):
   row=[x-y for x,y in zip(prodpoly(G[a][c],G[b][d]),prodpoly(G[a][d],G[b][c]))]
   if any(row):rows.append(row)
 if not rows:return False
 # A constant in the rational row span of these minors is a literal
 # polynomial contradiction, with no numerical feasibility assumption.
 _,piv=rref(rows)
 if len(piv)==len(mons):return True
 return len(rref(rows+[[1]+[0]*(len(mons)-1)])[1])==len(piv)

def criterion(ds,prime=1000003):
 n=len(ds);s=sum(ds)-n
 if trace(ds):return 'top'
 if s<2:return 'small'
 A=first(ds)
 # Full rank mod p proves full rank over Q; otherwise exact basis.
 if len(rref(A,prime)[1])==n:B=[]
 else:B=nullspace(A)
 V,Q=second(ds,B);R=[x+y for x,y in zip(V,Q)]
 # Use mod p fast path if all columns independent (including exact nullspace).
 try:
  if len(rref(R,prime)[1])==len(R[0]):return 'full'+str(len(B))
 except ValueError:
  pass # denominators divisible by p: use exact rational fallback
 # Exact test whether variance columns are independent modulo span of Q.
 rv=len(rref(R)[1]);rq=len(rref(Q)[1]) if Q[0] else 0
 if rv-rq==n+1:return 'quotient'+str(len(B))
 # In one mean direction, if one of variance or sum-image centered p2 is
 # nonpositive in the only possible relation, the hypothetical equality fails.
 N=nullspace(R)
 if all(z[n]==0 for z in N):return "image-variance-zero"+str(len(B))
 if any(all(z[j]==0 for z in N) for j in range(n)):return "list-variance-zero"+str(len(B))
 if len(N)==1:
  z=N[0];w=z[:n+1]
  if any(x==0 for x in w) or (min(w)<0<max(w)):
   return 'sign'+str(len(B))
 if rank_one_excludes(N,n,len(B)):return 'rank-one'+str(len(B))
 return ('open',len(B),len(N),N)

def mat(ds):
 Q=I
 for d in ds:Q=mul(Q,(d,-1,d*(d-1),-d))
 return Q

def last_roots(prefix,cap=None):
 from math import isqrt
 a,b,c,e=mat(prefix);L=a-e-b
 if not b:
  assert L, (prefix,a,b,c,e)
  if L and c%L==0 and c//L>=1:return [c//L] if cap is None or c//L<=cap else []
  return []
 D=L*L+4*b*c
 if D<0:return []
 k=isqrt(D)
 if k*k!=D:return []
 return sorted({v//(2*b) for v in (-L+k,-L-k) if v%(2*b)==0 and v//(2*b)>=1 and (cap is None or v//(2*b)<=cap)})

def profiles(n,B):
 def canon(d):
  rev=d[::-1]
  return d==min([d[i:]+d[:i] for i in range(n)]+[rev[i:]+rev[:i] for i in range(n)])
 for a in range(1,B+1):
  for p in product(range(a,B+1),repeat=n-2):
   pre=(a,)+p
   for d in last_roots(pre,B):
    ds=pre+(d,)
    if d<a or not canon(ds):continue
    assert trace(ds)==0
    yield ds

if __name__=='__main__':
 import sys,time
 from collections import Counter
 n=int(sys.argv[1]) if len(sys.argv)>1 else 4;B=int(sys.argv[2]) if len(sys.argv)>2 else 18
 t=time.time();counts=Counter();examples={};open_profiles=[]
 for ds in profiles(n,B):
  c=criterion(ds);key=c if isinstance(c,str) else 'open'+str(c[1:3]);counts[key]+=1;examples.setdefault(key,(ds,c))
  if not isinstance(c,str):open_profiles.append(ds)
 print('n',n,'B',B,'counts',counts,'elapsed',time.time()-t)
 for k,v in examples.items():print(k,v[0],str(v[1])[:500])
 print('open',open_profiles[:100],len(open_profiles))
 assert not open_profiles and not counts["small"], (open_profiles,counts)
