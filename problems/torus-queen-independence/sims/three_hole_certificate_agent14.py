from itertools import permutations,product
from math import gcd
from functools import lru_cache
P=list(permutations(range(3))); Z=(0,)*6
X=[Z,(1,0,0,0,0,0),(0,1,0,0,0,0)]
Y=[Z,(0,0,1,0,0,0),(0,0,0,1,0,0)]
T=[Z,(0,0,0,0,1,0),(0,0,0,0,0,1)]
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def mul(k,a):return tuple(k*x for x in a)
def sub(a,b):return add(a,mul(-1,b))
def diff(a,b,s=1,t=1):return tuple(sub(mul(s,x),mul(t,y)) for x,y in zip(a,b))
def pivot(a):return next(i for i,x in enumerate(a) if x)
def egcd(a,b):
 if b==0:return (abs(a),1 if a>=0 else -1,0)
 g,x,y=egcd(b,a%b);return g,y,x-(a//b)*y

def hnf(rows):
 A=[r for r in rows if any(r)];i=0
 for j in range(6):
  k=next((k for k in range(i,len(A)) if A[k][j]),None)
  if k is None:continue
  A[i],A[k]=A[k],A[i]
  for k in range(i+1,len(A)):
   if not A[k][j]:continue
   a,b=A[i][j],A[k][j];g,u,v=egcd(a,b);r,s=A[i],A[k]
   A[i]=add(mul(u,r),mul(v,s));A[k]=add(mul(-b//g,r),mul(a//g,s))
  if A[i][j]<0:A[i]=mul(-1,A[i])
  for k in range(i):A[k]=sub(A[k],mul(A[k][j]//A[i][j],A[i]))
  i+=1
 return tuple(A[:i])

def dep(B,p):
 basis=[];n=len(B)
 for i,r in enumerate(B):
  a=tuple(x%p for x in r);c=tuple(int(i==j) for j in range(n))
  for b,d,j in basis:
   f=a[j];a=tuple((x-f*y)%p for x,y in zip(a,b));c=tuple((x-f*y)%p for x,y in zip(c,d))
  if not any(a):return c
  j=pivot(a);f=pow(a[j],-1,p);a=tuple(f*x%p for x in a);c=tuple(f*x%p for x in c);basis.append((a,c,j))
 return None

def saturate(B):
 for p in (2,3):
  while (c:=dep(B,p)) is not None:
   a=tuple(sum(k*r[j] for k,r in zip(c,B)) for j in range(6));assert all(x%p==0 for x in a)
   B=hnf(B+(tuple(x//p for x in a),))
 return B
@lru_cache(None)
def implies(B,row):
 for b in B:
  j=pivot(b)
  if row[j]%b[j]:return False
  row=sub(row,mul(row[j]//b[j],b))
 return not any(row)
@lru_cache(None)
def extend(B,rows):
 if all(implies(B,r) for r in rows):return B
 return saturate(hnf(B+rows))

def invalid_axes(B,q):
 for a,b in [(X,T),(Y,T),(X,[Y[i] for i in q])]:
  for i,j in [(0,1),(0,2),(1,2)]:
   if implies(B,sub(a[i],a[j])) and implies(B,sub(b[i],b[j])):return True
 return False

def liftable(B,q):
 for u in P:
  if not all(implies(B,sub(T[i],T[u[i]])) for i in range(3)):continue
  for v in P:
   if all(implies(B,sub(X[i],X[v[i]])) and implies(B,sub(Y[u[i]],Y[q[v[i]]])) for i in range(3)):return True
 return False

def body_options(q,s,t):
 U=diff(X,T,s,1); V=diff(Y,T,t,1); W=diff(X,[Y[i] for i in q],s,t)
 opts=[]
 for p,r in product(P,repeat=2):
  rows=tuple(sub(sub(U[i],V[p[i]]),W[r[i]]) for i in range(3));B=extend((),rows)
  if B not in opts:opts.append(B)
 return opts

def cross(a,b):return (a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
def dot(l,a):
 return tuple(sum(l[k]*a[k][j] for k in range(3)) for j in range(6))
def project(Q,l):return tuple(dot(l,a) for a in Q)
def matching_rows(A,B):return [tuple(sub(A[i],B[p[i]]) for i in range(3)) for p in P]
def equal_pair(B,a,b):return all(implies(B,sub(x,y)) for x,y in zip(a,b))
def distinct_q(B,Q):return not any(equal_pair(B,Q[i],Q[j]) for i,j in [(0,1),(0,2),(1,2)])
def equal_q(B,Q,R):return any(all(equal_pair(B,Q[i],R[p[i]]) for i in range(3)) for p in P)
def face(q,k,s):
 if k==0:d=(1,s,0);U=diff(X,[Y[i] for i in q],1,s);V=T
 elif k==1:d=(1,0,s);U=diff(X,T,1,s);V=Y
 else:d=(0,1,s);U=diff(Y,T,1,s);V=X
 opts=[]
 for p in P:
  if k==0:Q=tuple((U[i],Z,V[p[i]]) for i in range(3))
  elif k==1:Q=tuple((U[i],V[p[i]],Z) for i in range(3))
  else:Q=tuple((V[p[i]],U[i],Z) for i in range(3))
  opts.append((Q,((),)))
 return d,opts

def body(q,s,t):
 U=diff(X,T,s,1); V=diff(Y,T,t,1); W=diff(X,[Y[i] for i in q],s,t)
 opts=[]
 for p in P:
  Q=tuple((mul(s,U[i]),mul(t,V[p[i]]),Z) for i in range(3))
  R=tuple(sub(U[i],V[p[i]]) for i in range(3))
  opts.append((Q,tuple(matching_rows(R,W))))
 return (s,t,1),opts

def axes_stage(q):
 cur={()}
 for s,t in product((1,-1),repeat=2):
  nxt=set()
  for B in cur:
   for R in body_options(q,s,t):
    C=extend(B,R)
    if not invalid_axes(C,q) and not liftable(C,q):nxt.add(C)
  cur=nxt
 return cur

def extend_matching(B,A,C):
 return {extend(B,R) for R in matching_rows(A,C)}

def search(B,dirs,chosen,q,prune,counts,depth=0):
 counts[depth]+=1
 if not dirs:return B,chosen
 d,opts=dirs[0]
 for Q,eqs in opts:
  newchosen=chosen+[(d,Q)]
  def ok(C):return not prune(C) and all(distinct_q(C,R) for _,R in newchosen)
  states={extend(B,rows) for rows in eqs};states={C for C in states if ok(C)}
  for f,R in chosen:
   L=cross(d,f);A=project(Q,L);V=project(R,L)
   states={C for B0 in states for C in extend_matching(B0,A,V) if ok(C)}
   if not states:break
  for C in states:
   result=search(C,dirs[1:],newchosen,q,prune,counts,depth+1)
   if result:return result
 return None

def prove_axes():
 for q in [(1,0,2),(1,2,0)]:
  Bs=axes_stage(q); print('initial spaces',q,len(Bs),flush=True)
  dirs=[face(q,k,s) for k,s in [(0,1),(1,1),(2,-1),(0,-1),(1,-1),(2,1)]]+[body(q,s,t) for s,t in product((1,-1),repeat=2)]
  counts=[0]*(len(dirs)+1)
  for B in Bs:
   result=search(B,dirs,[],q,lambda C:invalid_axes(C,q) or liftable(C,q),counts)
   if result:print('SURVIVING',q,result,counts,flush=True);return False
  print('AXIS PROOF',q,counts,flush=True)
 return True

def expected(d):
 if d[2]==0 and d[0] and d[1]:return tuple((sub(X[i],mul(d[1],Y[i])),Z,T[i]) for i in range(3))
 if d[1]==0:return tuple((sub(X[i],mul(d[2],T[i])),Y[i],Z) for i in range(3))
 if d[0]==0:return tuple((X[i],sub(Y[i],mul(d[2],T[i])),Z) for i in range(3))
 return tuple((sub(X[i],mul(d[0],T[i])),sub(Y[i],mul(d[1],T[i])),Z) for i in range(3))

def prove_faces():
 q=(0,1,2)
 faces=[face(q,k,s) for k,s in [(0,1),(1,1),(2,-1),(0,-1),(1,-1),(2,1)]]
 bodies=[body(q,s,t) for s,t in product((1,-1),repeat=2)]
 for bad in [faces[0]]:
  d,opts=bad; Q0=expected(d);dirs=bodies+[faces[1],faces[2]]
  counts=[0]*(len(dirs)+1); branches=0
  for Q,eqs in opts:
   prune=lambda C:invalid_axes(C,q) or equal_q(C,Q,Q0)
   for B in {extend((),rows) for rows in eqs}:
    if prune(B) or not distinct_q(B,Q):continue
    branches+=1
    result=search(B,dirs,[(d,Q)],q,prune,counts)
    if result:print('BAD LIFT SURVIVES',d,result,counts,flush=True);return False
  print('LIFT PROOF',d,'initial branches',branches,'counts',counts,flush=True)
 return True

if __name__=="__main__":
 assert prove_axes()
 assert prove_faces()
 print("PASS: axis compatibility and all face projections for gcd(n,6)=1")
