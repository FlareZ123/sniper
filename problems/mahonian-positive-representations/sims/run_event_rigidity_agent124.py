#!/usr/bin/env python3
"""Exact rational moment certificates for run-extremum-refined MAK rigidity.

No numerical solver, coefficient bounds, or Groebner solver. Enumerate only
permutations S4..S7, form exact conditional mean/second moment equations,
certify the stated elementary algebraic consequences by row span reduction.
"""
from collections import defaultdict, Counter
from fractions import Fraction as Q
from itertools import permutations
from math import gcd

TYPES=list(permutations((1,2,3)))
TYPE={p:i for i,p in enumerate(TYPES)}
PIV=(0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30)

def typ(a,b,c):
 return TYPE[(1+(b<a)+(c<a),1+(a<b)+(c<b),1+(a<c)+(b<c))]

def raw(w):
 n=len(w);a,b,c,d=w[0],w[1],w[-2],w[-1];v=[0]*50
 def add(o,i,j,k):v[o+typ(w[i],w[j],w[k])]+=1
 add(0,0,1,2);add(6,n-3,n-2,n-1)
 for i in range(1,n-3):add(12,i,i+1,i+2)
 for i in range(1,n-1):add(18,0,i,n-1)
 for i in range(2,n):add(24,0,1,i);add(30,0,i-1,i)
 for i in range(n-2):add(36,i,n-2,n-1);add(42,i,i+1,n-1)
 v[48+(a>d)]=1
 return v

def mak(w):
 return sum(1+sum(y<x for y in w[i+2:])+sum(y<z for y in w[:i]) for i,(x,z) in enumerate(zip(w,w[1:])) if x>z)

def event(w):
 K=['?']*len(w)
 for i,x in enumerate(w):
  first=i==0 or w[i-1]>x;last=i+1==len(w) or x>w[i+1]
  K[x-1]=('S' if last else 'O') if first else ('C' if last else 'A')
 return ''.join(K)

def corrections(w):
 n=len(w);a,b,c,d=w[0],w[1],w[-2],w[-1];r=1+sum(x>y for x,y in zip(w,w[1:]))
 L=sum(x<a<y for x,y in zip(w,w[1:]))-sum(x>y>a for x,y in zip(w,w[1:]))
 R=sum(d>x>y for x,y in zip(w,w[1:]))-sum(x<d<y for x,y in zip(w,w[1:]))
 return (0,L,R,L+(a<b)-(a<d),R+n+1-r-d)

def dot(x,y):return sum(a*b for a,b in zip(x,y))

def rref(rows,n=None):
 """Return exact reduced echelon rows and their leading columns."""
 B={}
 for row in rows:
  v=list(map(Q,row));n=len(v) if n is None else n
  assert len(v)==n
  for j,u in sorted(B.items()):
   t=v[j]
   if t:v=[a-t*b for a,b in zip(v,u)]
  j=next((k for k,x in enumerate(v) if x),None)
  if j is None:continue
  t=v[j];v=[a/t for a in v]
  for i,u in list(B.items()):
   t=u[j]
   if t:B[i]=[a-t*b for a,b in zip(u,v)]
  B[j]=v
 p=sorted(B);return [B[j] for j in p],p

def null(rows,d):
 R,p=rref(rows,d);free=[j for j in range(d) if j not in p];N=[]
 for j in free:
  v=[Q(0)]*d;v[j]=Q(1)
  for i,u in zip(p,R):v[i]=-u[j]
  N.append(v)
 return N

def assert_span(basis,row):
 R,p=basis;v=list(map(Q,row))
 for i,u in zip(p,R):
  t=v[i]
  if t:v=[a-t*b for a,b in zip(v,u)]
 assert not any(v),('not in span',row,v)

def mons(d):return [(i,j) for i in range(d) for j in range(i,d)]+[(i,) for i in range(d)]

def poly(d,terms):
 keys=mons(d);v=[Q(0)]*len(keys)
 for k,c in terms.items():v[keys.index(tuple(sorted(k)))]+=Q(c)
 return v

def restricted(rows,d,keep):
 keys=mons(d);cols=[i for i,k in enumerate(keys) if all(j in keep for j in k)]
 return [[u[i] for i in cols] for u in rows],cols

def groups(data,key,nmax):
 G=defaultdict(list)
 for n,K,w,a,m in data:
  if n<=nmax:G[n,key(K)].append((w,a,m))
 return list(G.values())

def moments(G,N):
 d=len(N);keys=mons(d);R=[]
 for grp in G:
  v=[Q(0)]*len(keys)
  for w,a,m in grp:
   h=[dot(a,b) for b in N]
   for j,k in enumerate(keys):
    if len(k)==1:v[j]+=2*m*h[k[0]]
    else:
     i,l=k;v[j]+=(1 if i==l else 2)*h[i]*h[l]
  R.append(v)
 return R

def basis_from_means(G):
 return null([[sum(a[j] for w,a,m in g) for j in range(34)] for g in G],34)

def combine(N,z):return [sum(c*v[j] for c,v in zip(z,N)) for j in range(34)]

def check_three(data,key,nmax,dim):
 G=groups(data,key,nmax);N=basis_from_means(G);assert len(N)==dim
 rows=moments(G,N);B=rref(rows)
 if dim==8:
  assert len(B[0])==36
  for t in ({(0,):1},{(1,):1},{(2,):1},{(3,):1,(5,):1},{(4,):1,(5,):1},{(6,):1,(7,):-2}):assert_span(B,poly(8,t))
  N=[combine(N,[0,0,0,-1,-1,1,0,0]),combine(N,[0,0,0,0,0,0,2,1])]
  rows=moments(G,N);B=rref(rows)
 assert len(N)==2
 for t in ({(0,0):1,(0,):-1},{(0,1):1},{(1,1):1,(1,):1}):assert_span(B,poly(2,t))
 sols=[combine(N,z) for z in [(0,0),(1,0),(0,-1)]]
 certify_formulae(data,G,sols,3)
 print('three-law',nmax,'orders',len(G),'groups, mean nullity',dim,'PASS',flush=True)

def check_five(data):
 G=groups(data,lambda K:tuple(i for i,t in enumerate(K) if t in 'SO'),7)
 N=basis_from_means(G);assert len(N)==11
 rows=moments(G,N);B=rref(rows);assert len(B[0])==62
 for i in (4,6):assert_span(B,poly(11,{(i,):1}))
 keep=[i for i in range(11) if i not in (4,6)]
 R,C=restricted(rows,11,keep);B=rref(R)
 assert_span(B,[poly(11,{(5,5):1})[i] for i in C])
 keep.remove(5);R,C=restricted(rows,11,keep);B=rref(R)
 relations=[
 {(2,2):1,(2,):2}, {(9,9):1,(9,):2}, {(2,9):1},
 {(1,1):1,(2,):Q(1,2),(8,8):1}, {(3,3):1,(2,):Q(1,2)},
 {(7,7):1,(7,9):Q(1,2),(8,8):-1}, {(10,10):1,(9,10):-1,(9,):-Q(1,2)},
 {(0,2):1,(8,8):2}, {(1,2):1,(2,):-1,(8,8):-2}, {(2,3):1,(2,):1},
 {(2,7):1,(8,8):-2}, {(2,8):1,(8,8):2}, {(2,10):1}]
 for t in relations:
  v=poly(11,t);assert_span(B,[v[i] for i in C])
 # Remaining real solutions with x2=0: x8=x1=x3=0, x9=0 or -2,
 # x10=x9/2, x7=0 (x9=0) or 0/1 (x9=-2). Specialize original
 # equations and certify the single remaining univariate constraint.
 keys=mons(11)
 for d,e in [(0,0),(-2,0),(-2,1)]:
  z=[0]*11;z[7]=e;z[9]=d;z[10]=d//2
  R=[]
  for u in rows:
   v=[Q(0)]*3
   for c,k in zip(u,keys):
    coef=c
    for j in k:
     if j:coef*=z[j]
    v[k.count(0)]+=coef
   R.append(v)
  target=[0,0,1] if d==0 else [e-1,1,0]
  assert_span(rref(R),target)
 # Branch x2=-2: x9=x10=0, x8^2=x8, x3=-1,
 # x0=x8, x7=-x8, x1=1-x8. Branch x2=0 above.
 zz=[(0,0,0,0,0,0,0,0,0,0,0),
     (1,0,0,0,0,0,0,0,0,-2,-1),
     (0,0,0,0,0,0,0,1,0,-2,-1),
     (0,1,-2,-1,0,0,0,0,0,0,0),
     (1,0,-2,-1,0,0,0,-1,1,0,0)]
 sols=[combine(N,z) for z in zz]
 certify_formulae(data,G,sols,5)
 print('five-law first-set',len(G),'groups, 23 mean and 62 second moment rank PASS',flush=True)

def certify_formulae(data,G,sols,count):
 # Identification by 34-dim universal A104 basis. Finite checks are
 # only diagnostics for the all-order analytic sufficiency argument.
 assert all(all(x.denominator==1 for x in z) for z in sols)
 for z in sols:
  matches=[i for i in range(count) if all(dot(a,z)==corrections(w)[i] for n,K,w,a,m in data)]
  assert len(matches)==1,('formula match',z,matches)
  assert all(Counter(m+dot(a,z) for w,a,m in g)==Counter(m for w,a,m in g) for g in G)
 assert len(set(map(tuple,sols)))==count

def main():
 data=[];full=[]
 for n in range(4,8):
  for w in permutations(range(1,n+1)):
   v=raw(w);K=event(w);data.append((n,K,w,[v[i] for i in PIV],mak(w)))
   if n<=5:full.append(v)
 R,p=rref([a for n,K,w,a,m in data if n<=5],34);assert len(p)==34
 # Dimension 28 for P/S/T grouped by adjacent descent bits.
 gp=[]
 for v in full:
  row=[]
  for i in range(50):
   if i//6<3 and i%6 in (3,4):continue
   row.append(v[i]+(v[i+2] if i//6<3 and i%6 in (1,2) else 0))
  gp.append(row)
 assert len(rref(gp)[1])==28
 check_three(data,lambda K:K,6,2)
 check_three(data,lambda K:tuple(i for i,t in enumerate(K) if t=='S'),6,2)
 check_three(data,lambda K:K.translate(str.maketrans('SOAC','0+0-')),7,8)
 check_three(data,lambda K:tuple(i for i,t in enumerate(K) if t=='O'),7,8)
 check_three(data,lambda K:tuple(i for i,t in enumerate(K) if t=='C'),7,8)
 check_five(data)
 print('PASS',len(data),'literal permutations, exact rational row-span certificates',flush=True)

if __name__=='__main__':main()
