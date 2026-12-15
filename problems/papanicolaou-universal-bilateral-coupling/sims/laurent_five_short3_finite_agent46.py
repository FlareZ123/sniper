#!/usr/bin/env python3
"""Exact finite proof for all 3187 exceptions from the five-mode length-three census.
The search is not trusted: every integer Laurent identity is multiplied back
exactly. Three exceptional systems use exact resultants and Bezout checks.
The recipe fixes successful choices of coordinates and term order, not answers.
"""
import argparse,json,hashlib,sys
from fractions import Fraction as Q
from math import gcd,lcm,factorial,prod
from itertools import combinations
from collections import defaultdict,Counter
from pathlib import Path
from laurent_five_short2_agent46 import means_sparse as means,dot
from laurent_short_returns13 import add,mul,shift,diff,divides
import sympy as sp

CENSUS_HASH='2b0fe2f52e3bb61a95bd60968113c042dc87962849475c6fd72b715ad083977c'
COMPRESSED={304,451,456,484,744,807,857,963,1005,1016,1040,1041,1046,1049,1055,1086,1091,1149,1338,1358,1359,1361,1364,1387,1388,1394,1399,1407,1525,1528,1549,1659,1700,1715,1728,1744,1745,1747,1753,1755,1761,1774,1783,1837,1887,1909,1933}
LAURENT={955,1585,2147,2233,2236,2245,2288,2301,2315,2588,2720,2849,2869,2941,2966,2993,2998,3001,3006,3021,3024,3034,3101,3135}|set(range(3137,3187))
RESULTANT={3114,3146,3166}
N15={244,245,529,595,1623}
N17={1585,3034,3101,3135}
MODE1={2993,3021,3024,3034}
NOLINEAR={2849,3001,3135,3142,3159,3169,3175}
LINEAR1={3101,3181}
ORDER={2236:3,2720:2,2849:3,2941:2,3135:1,3142:3,3153:2}

def multin(m):return factorial(sum(m))//prod(factorial(i) for i in m)
def egcd(a,b):
 if not b:return (abs(a),1 if a>=0 else -1,0)
 g,x,y=egcd(b,a%b);return g,y,x-(a//b)*y

def elim_pair(S,u,v):
 h=list(diff(v,u));assert gcd(*h)==1
 T=[[int(i==j) for j in range(5)] for i in range(5)];f=list(S)
 for i in range(1,5):
  a,b=h[0],h[i]
  if not b:continue
  g,x,y=egcd(a,b);assert x*a+y*b==g>0
  A,B=T[0],T[i]
  T[0]=[x*z+y*w for z,w in zip(A,B)]
  T[i]=[-b//g*z+a//g*w for z,w in zip(A,B)]
  h[0],h[i]=g,0
  A,B=f[0],f[i];f[0]=A*(a//g)+B*(b//g);f[i]=-A*y+B*x
 if h[0]==-1:T[0]=[-x for x in T[0]];f[0]=-f[0];h[0]=1
 assert h==[1,0,0,0,0] and f[0]==0
 assert [dot(r,diff(v,u)) for r in T]==h
 assert tuple(sum(f[i]*T[i][j] for i in range(5)) for j in range(5))==tuple(S)
 return T,f,-Q(multin(u),multin(v))

def normalize(P,n):
 P={m:c for m,c in P.items() if c}
 if not P:return None
 off=tuple(min(m[i] for m in P) for i in range(n))
 D=lcm(*(Q(c).denominator for c in P.values()))
 a={tuple(x-y for x,y in zip(m,off)):int(c*D) for m,c in P.items()}
 g=gcd(*a.values());return {m:c//g for m,c in a.items()}

def inputs(S,H,N):
 ret=sorted(H[5]);best=None
 if len(ret)==2:
  T,f,ratio=elim_pair(S,*ret);Ps=[]
  for Hn in H[7:N+1:2]:
   p=defaultdict(Q)
   for m,c in Hn.items():
    n=tuple(dot(r,m) for r in T);p[n[1:]]+=c*ratio**n[0]
   Ps.append({m:c for m,c in p.items() if c})
  for j in range(4):
   if not f[j+1]:continue
   F=[{(1,1,1,1):1,(0,0,0,0):-1}]
   for P in Ps:
    q={m[:j]+m[j+1:]+(0,):c for m,c in P.items()}
    assert len(q)==len(P);q=normalize(q,4)
    if q:F.append(q)
   score=(sum(max(map(sum,p)) for p in F),max(max(map(sum,p)) for p in F),j)
   if best is None or score<best[0]:best=(score,F)
 else:
  for j in range(5):
   F=[{(1,1,1,1,1):1,(0,0,0,0,0):-1}]
   for Hn in H[5:N+1:2]:
    q={m[:j]+m[j+1:]+(0,):c for m,c in Hn.items()}
    assert len(q)==len(Hn);q=normalize(q,5)
    if q:F.append(q)
   score=(sum(max(map(sum,p)) for p in F),max(max(map(sum,p)) for p in F),j)
   if best is None or score<best[0]:best=(score,F)
 return best[1]

def coords(basis,t):
 r=len(basis)
 if not r:return () if not any(t) else None
 m=[[Q(v[i]) for v in basis]+[Q(t[i])] for i in range(len(t))]
 for j in range(r):
  p=next((k for k in range(j,len(m)) if m[k][j]),None)
  if p is None:return None
  m[j],m[p]=m[p],m[j];d=m[j][j];m[j]=[x/d for x in m[j]]
  for i in range(len(m)):
   if i==j:continue
   d=m[i][j]
   if d:m[i]=[x-d*y for x,y in zip(m[i],m[j])]
 if any(any(row) for row in m[r:]):return None
 return tuple(row[-1] for row in m[:r])

def compress(P,mode=0):
 n=len(next(iter(P[0])))-1;Ds=[]
 for p in P[1:]:
  d={min(tuple(x-y for x,y in zip(a[:-1],b[:-1])),tuple(y-x for x,y in zip(a[:-1],b[:-1]))) for a,b in combinations(p,2)}
  Ds.append(d)
 k=lambda t:(sum(map(abs,t)),max(map(abs,t)),t)
 if mode==0:ds=sorted(set().union(*Ds),key=k)
 elif mode==1:ds=[t for d in Ds for t in sorted(d,key=k)]
 elif mode==2:ds=sorted(set().union(*Ds),key=lambda t:(max(map(abs,t)),sum(map(abs,t)),t))
 else:ds=[t for d in Ds[:1] for t in sorted(d,key=k)]+sorted(set().union(*Ds[1:]),key=k)
 basis=[]
 for t in ds:
  if coords(basis,t) is None:basis.append(t)
  if len(basis)==n:break
 rep=[];den=[1]*len(basis);anchors=[]
 for p in P[1:]:
  a=min(p);anchors.append(a);d={}
  for m in p:
   c=coords(basis,tuple(x-y for x,y in zip(m[:-1],a[:-1])))
   assert c is not None
   den=[lcm(x,y.denominator) for x,y in zip(den,c)];d[m]=c
  rep.append(d)
 r=len(basis);F=[{(1,)*(r+1):1,(0,)*(r+1):-1}]
 for p,d in zip(P[1:],rep):
  e={m:tuple(int(c*k) for c,k in zip(t,den)) for m,t in d.items()}
  off=tuple(min(t[j] for t in e.values()) for j in range(r))
  q={tuple(x-y for x,y in zip(t,off))+(0,):p[m] for m,t in e.items()}
  assert len(q)==len(p);F.append(q)
  # Check the rational exponent mapping exactly; no trust in basis finder.
  for m,t in e.items():
   assert all(sum(Q(t[i],den[i])*basis[i][j] for i in range(r))==m[j]-min(p)[j] for j in range(n))
 return F

def best(P):
 return min([compress(P,k) for k in range(4)],key=lambda F:(sum(max(map(sum,f)) for f in F),max(max(map(sum,f)) for f in F)))

def strip(p):
 if not p:return p
 return normalize(p,len(next(iter(p))))
def power(p,k,n):
 r={(0,)*n:1}
 for _ in range(k):r=mul(r,p)
 return r

def elim(P,order=0):
 P=[strip(p) for p in P if p];history=[]
 while P:
  n=len(next(iter(P[0])))
  if any(len(p)==1 for p in P):return [{(0,)*n:1}],history+[('monomial',)]
  choices=[]
  for i,p in enumerate(P):
   for j in range(n):
    if {m[j] for m in p}!={0,1}:continue
    A={m[:j]+m[j+1:]:c for m,c in p.items() if m[j]==1}
    B={m[:j]+m[j+1:]:-c for m,c in p.items() if m[j]==0}
    if min(len(A),len(B))>1:continue
    score=(max(len(A),len(B)),max(max(m[j] for m in q) for q in P),i,j) if order==0 else (max(max(m[j] for m in q) for q in P),max(len(A),len(B)),i,j)
    choices.append((score,i,j,A,B))
  if not choices:break
  _,i,j,A,B=min(choices);R=[]
  for k,p in enumerate(P):
   if k==i:continue
   d=max(m[j] for m in p);out={}
   for m,c in p.items():
    t=m[j];q=mul(power(B,t,n-1),power(A,d-t,n-1))
    out=add(out,shift(q,m[:j]+m[j+1:],c))
   if out:R.append(strip(out))
  P=R;history.append((i,j,A,B))
 return P,history

def find_certificate(F,laurent=False,order=0,limit=100000):
 n=len(F);zero=(0,)*len(next(iter(F[0])));one={zero:1}
 G=[];R=[];L=[];pairs=[];steps=0
 def key(t):
  if order==0:return (sum(t),tuple(-x for x in t[::-1]))
  if order==1:return (sum(t),t)
  if order==2:return t
  return t[::-1]
 def lead(p):return max(p,key=key)
 def monomial_strip(p,r):
  off=tuple(-min(m[j] for m in p) for j in range(len(zero)))
  return shift(p,off),[shift(x,off) for x in r]
 def enter(p,r):
  nonlocal steps
  if not p:return None
  if laurent:p,r=monomial_strip(p,r)
  q={}
  while p:
   steps+=1
   if steps>limit:raise RuntimeError('step limit')
   t=lead(p);i=next((i for i,s in enumerate(L) if divides(s,t)),None)
   if i is None:q[t]=p.pop(t)
   else:
    v=p[t];d=diff(t,L[i]);p=add(p,shift(G[i],d),-v)
    r=[add(x,shift(y,d),-v) for x,y in zip(r,R[i])]
  p=q
  if not p:return None
  if laurent:p,r=monomial_strip(p,r)
  t=lead(p);c=Q(1,p[t]);p=shift(p,zero,c);r=[shift(x,zero,c) for x in r]
  if p==one:return r
  j=len(G)
  for i,s in enumerate(L):
   l=tuple(max(x,y) for x,y in zip(s,t))
   if sum(l)<sum(s)+sum(t):pairs.append((sum(l),i,j,l))
  G.append(p);R.append(r);L.append(t)
  return None
 for i,f in enumerate(F):
  r=enter(f.copy(),[one.copy() if j==i else {} for j in range(n)])
  if r is not None:return r
 while pairs:
  pair=min(pairs);pairs.remove(pair);_,i,j,l=pair
  a=diff(l,L[i]);b=diff(l,L[j]);p=add(shift(G[i],a),shift(G[j],b),-1)
  r=[add(shift(x,a),shift(y,b),-1) for x,y in zip(R[i],R[j])]
  z=enter(p,r)
  if z is not None:return z
 return None

def check(F,C,D):
 assert D>0 and len(F)==len(C)
 a={};zero=(0,)*len(next(iter(F[0])))
 for f,c in zip(F,C):
  assert all(isinstance(v,int) and len(k)==len(zero) for k,v in c.items())
  a=add(a,mul(f,c))
 assert a=={zero:D}

def resultant_gcd(G,x,y,domain):
 g=None
 for p in G[1:]:
  r=sp.Poly(sp.resultant(G[0].as_expr(),p.as_expr(),y),x,domain=domain)
  if r.is_zero:continue
  if g is None:g=r.monic()
  else:
   a,b,d=sp.gcdex(g,r)
   assert a*g+b*r==d
   g=d.monic()
 assert g is not None and not g.is_zero
 return g

def resultant_check(i,F):
 mode=3 if i==3146 else 1
 B=compress(F,mode);P=[{m[:-1]:c for m,c in p.items()} for p in B[1:]]
 A,h=elim(P,0)
 if i in (3114,3166):
  # Two exact linear eliminations. The first denominator is nonzero
  # because its right-hand side is a nonzero torus monomial.
  assert len(h)==2 and len(next(iter(A[0])))==2
  if i==3114:
   assert h[0]==(0,0,{(1,0,0):-2,(0,0,0):-1},{(1,0,0):2})
  else:assert h[0]==(0,0,{(1,0,0):-1,(0,0,0):-2},{(0,0,0):1})
  assert h[1][1]==2 # first remaining coordinate survives
  x,y=sp.symbols('x y');G=[sp.Poly.from_dict(p,(x,y),domain=sp.QQ) for p in A]
  g=resultant_gcd(G,x,y,sp.QQ)
  allowed=sp.Poly(x*(2*x+1 if i==3114 else x+2),x,domain=sp.QQ)
  assert (allowed**g.degree()).rem(g).is_zero
 else:
  assert len(h)==1 and A[0]=={(2,0,0):-1,(0,2,0):-1,(0,0,0):-1}
  # x^2+y^2=-1, t=x+i*y or x-i*y with the corresponding sign.
  # t!=0 and (t^2-1)(t^2+1)!=0 on the original torus.
  t,z=sp.symbols('t z');G=[]
  for p in A[1:]:
   D=max(m[0]+m[1] for m in p)
   f=sum(c*(t*t-1)**a*(t*t+1)**b*sp.I**(-b)*(2*t)**(D-a-b)*z**d for (a,b,d),c in p.items())
   G.append(sp.Poly(f,t,z,extension=sp.I))
  domain=G[0].domain;g=resultant_gcd(G,t,z,domain)
  allowed=sp.Poly(t*(t*t-1)*(t*t+1),t,domain=domain)
  assert (allowed**g.degree()).rem(g).is_zero
 print('resultant',i,'excluded gcd degree',g.degree(),flush=True)

def problem(i,S):
 N=17 if i in N17 else 15 if i in N15 else 13
 H=means(S,N);assert len(H[5])>=2 and not H[3] and all(not h for j,h in enumerate(H) if j%2==0)
 F=inputs(S,H,N)
 if i in RESULTANT:return F,N,'resultant',0
 if i in LAURENT:
  B=compress(F,1) if i in MODE1 else best(F)
  P=[{m[:-1]:c for m,c in p.items()} for p in B[1:]]
  if i not in NOLINEAR:P,_=elim(P,1 if i in LINEAR1 else 0)
  return P,N,'laurent',ORDER.get(i,0)
 if i>=1938 or i in COMPRESSED:F=best(F)
 return F,N,'ordinary',0

def generate(i,S):
 F,N,kind,order=problem(i,S)
 if kind=='resultant':
  resultant_check(i,F);return {'S':S,'N':N,'kind':kind}
 C=find_certificate(F,kind=='laurent',order)
 assert C is not None,(i,S,N,kind,order)
 D=lcm(*(Q(v).denominator for p in C for v in p.values()))
 C=[{k:int(v*D) for k,v in p.items()} for p in C];check(F,C,D)
 return {'S':S,'N':N,'kind':kind,'den':D,'multipliers':[[[*k,v] for k,v in sorted(p.items())] for p in C]}
def verify(i,S,a):
 F,N,kind,_=problem(i,S)
 assert list(a['S'])==list(S) and a['N']==N and a['kind']==kind
 if kind=='resultant':resultant_check(i,F);return
 C=[{tuple(row[:-1]):row[-1] for row in p} for p in a['multipliers']]
 assert all(len(p)==len(c) for p,c in zip(a['multipliers'],C))
 check(F,C,a['den'])

def main():
 sys.set_int_max_str_digits(0)
 p=argparse.ArgumentParser();p.add_argument('census');p.add_argument('--shard',type=int,default=0);p.add_argument('--shards',type=int,default=1);p.add_argument('--output');p.add_argument('--verify');a=p.parse_args()
 S=json.load(open(a.census))
 assert hashlib.sha256(json.dumps(S,separators=(',',':')).encode()).hexdigest()==CENSUS_HASH
 assert len(S)==3187 and 0<=a.shard<a.shards
 out=Path(a.output) if a.output else None;src=Path(a.verify) if a.verify else None
 if out:out.mkdir(parents=True,exist_ok=True)
 counts=Counter()
 for i in range(a.shard,len(S),a.shards):
  fn=f'{i:04}.json'
  if src:z=json.load(open(src/fn));verify(i,S[i],z)
  else:z=generate(i,S[i])
  if out:
   with open(out/fn,'w') as f:json.dump(z,f,separators=(',',':'))
  counts[z['N']]+=1
  if sum(counts.values())%50==0:print('shard',a.shard,'checked',sum(counts.values()),dict(counts),flush=True)
 assert sum(counts.values())==len(range(a.shard,len(S),a.shards))
 if a.shards==1:assert counts=={13:3178,15:5,17:4}
 print('PASS',a.shard,dict(counts),flush=True)
if __name__=='__main__':main()
