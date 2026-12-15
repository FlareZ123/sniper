#!/usr/bin/env python3
"""Exact rank-three exceptional census for five nonzero distinct Laurent modes,
shortest return length three. All frequency magnitudes are allowed.
The proof is in ../results/laurent-five-short3-reduction-agent46.md.
All certificates over QQ(t) are checked by explicit multiplication.
Requires SymPy (for rational function arithmetic and exact factorization).
"""
from itertools import combinations, permutations
from math import gcd,lcm,comb,factorial,prod
from fractions import Fraction as Q
from collections import Counter,defaultdict
from sympy.polys.fields import field
from sympy.polys.domains import QQ
from laurent_five_short2_agent46 import rows,dot
from laurent_short_returns13 import add,mul,shift,diff,divides
import argparse,json
K,t=field('t',QQ)
ZERO=(0,0,0);ONE={ZERO:K.one}
cols=list(combinations(range(5),3))
R={i:list(rows(i)) for i in range(3,8)}

def det3(a,b,c):
 return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])
def wedge(u,v,w):
 return tuple(det3(*(tuple(r[i] for i in c) for r in (u,v,w))) for c in cols)
def primitive(x):
 g=gcd(*x)
 if not g:return None
 if next(v for v in x if v)<0:g=-g
 return tuple(v//g for v in x)
def kernel(u,v,w):
 M=[list(map(Q,r)) for r in (u,v,w)];piv=[];i=0
 for j in range(5):
  p=next((k for k in range(i,3) if M[k][j]),None)
  if p is None:continue
  M[i],M[p]=M[p],M[i];q=M[i][j];M[i]=[x/q for x in M[i]]
  for k in range(3):
   if k==i:continue
   q=M[k][j];M[k]=[x-q*y for x,y in zip(M[k],M[i])]
  piv.append(j);i+=1
  if i==3:break
 if i<3:return None
 free=[j for j in range(5) if j not in piv];B=[]
 for f in free:
  x=[Q(0)]*5;x[f]=Q(1)
  for i,j in enumerate(piv):x[j]=-M[i][f]
  D=lcm(*(q.denominator for q in x));B.append(tuple(int(q*D) for q in x))
 return tuple(B)
def valid(B):
 v=list(zip(*B))
 return (0,0) not in v and len(set(v))==5 and not any((-x,-y) in v for x,y in v)
def canon_wedge(W):
 d=dict(zip(cols,W));out=[]
 for p in permutations(range(5)):
  w=[]
  for c in cols:
   x=tuple(p[i] for i in c)
   sgn=(-1)**sum(x[i]>x[j] for i in range(3) for j in range(i+1,3))
   w.append(sgn*d[tuple(sorted(x))])
  out.append(primitive(w))
 return min(out)
def spans():
 r3=[m for m in R[3] if max(m)<3]
 rs=[m for n in range(3,8) for m in R[n] if max(m)<n]
 pairs=[(u,v) for u in r3 if tuple(sorted(u))==u for v in r3 if u!=v and all(u[i]!=u[i+1] or v[i]<=v[i+1] for i in range(4))]
 out={};seen=set()
 for u,v in pairs:
  for w in rs:
   W=primitive(wedge(u,v,w))
   if W is None or W in seen:continue
   seen.add(W);B=kernel(u,v,w)
   if not valid(B):continue
   c=canon_wedge(W)
   if c not in out:out[c]=B
 assert len(out)==769,len(out)
 return out
def basis3(u,v,w):
 g=gcd(*wedge(u,v,w));assert g>0
 for a in range(g):
  for b in range(g):
   x=tuple(z-a*x-b*y for x,y,z in zip(u,v,w))
   if all(z%g==0 for z in x):
    h=tuple(z//g for z in x)
    assert gcd(*wedge(u,v,h))==1
    return (u,v,h)
 raise ValueError((u,v,w,g))
def coords(B,m):
 for cs in combinations(range(5),3):
  A=[[r[i] for r in B] for i in cs];d=det3(*A)
  if d:break
 else:raise ValueError(B)
 z=[]
 for j in range(3):
  M=[[m[i] if k==j else B[k][i] for k in range(3)] for i in cs]
  a=det3(*M);assert a%d==0;z.append(a//d)
 assert tuple(sum(x*r[i] for x,r in zip(z,B)) for i in range(5))==tuple(m)
 return tuple(z)
def U(h,p):
 if h==0:return K.one
 if h==1:return p[2]/6
 if h==2:return (7*p[2]**2-2*p[4])/360
 if h==3:return (24*p[6]-90*p[2]*p[4]+8*p[3]**2+93*p[2]**3)/45360
 raise ValueError(h)
def cat(n):return comb(2*n,n)//(n+1)
def multin(m):return factorial(sum(m))//prod(factorial(i) for i in m)
def inputs(B,L=6):
 A,Bb=B;freq=[a*t+b for a,b in zip(A,Bb)]
 ret={i:[m for m in R[i] if dot(m,A)==dot(m,Bb)==0] for i in range(3,L+1)}
 u,v=ret[3];w=ret[4][0];basis=basis3(u,v,w)
 ratio=-QQ(multin(u),multin(v));terms=[]
 for d,rs in ret.items():
  for m in rs:
   a,b,c=coords(basis,m)
   p={j:K(sum(q*f**j for q,f in zip(m,freq))) for j in range(2,2*(L-d)+1)}
   terms.append((d,(a+b,c,0),cat(d-1)*multin(m)*ratio**b,p))
 F=[{(1,1,1):K.one,ZERO:-K.one}];indices=[]
 for ell in range(4,L+1):
  H=defaultdict(lambda:K.zero)
  for d,m,c,p in terms:
   if d<=ell:
    h=ell-d;H[m]+=c*prod(2*d-1+2*j for j in range(h))*U(h,p)
  H={m:c for m,c in H.items() if c}
  if not H:continue
  off=tuple(min(m[i] for m in H) for i in range(3))
  F.append({tuple(x-y for x,y in zip(m,off)):c for m,c in H.items()})
  indices.append(2*ell-1)
 return F,indices
def find_certificate(F,limit=50000):
 n=len(F);G=[];rep=[];L=[];pairs=[];steps=0
 def key(t):return (sum(t),tuple(-x for x in t[::-1]))
 def lead(p):return max(p,key=key)
 def enter(p,r):
  nonlocal steps
  q={}
  while p:
   steps+=1
   if steps>limit:raise RuntimeError('step limit')
   t=lead(p);i=next((i for i,s in enumerate(L) if divides(s,t)),None)
   if i is None:q[t]=p.pop(t)
   else:
    v=p[t];d=diff(t,L[i]);p=add(p,shift(G[i],d),-v)
    r=[add(x,shift(y,d),-v) for x,y in zip(r,rep[i])]
  p=q
  if not p:return None
  c=1/p[lead(p)];p=shift(p,ZERO,c);r=[shift(x,ZERO,c) for x in r]
  if p==ONE:return r
  j=len(G);t=lead(p)
  for i,s in enumerate(L):
   l=tuple(max(x,y) for x,y in zip(s,t))
   if sum(l)<sum(s)+sum(t):pairs.append((sum(l),i,j,l))
  G.append(p);rep.append(r);L.append(t)
  return None
 for i,f in enumerate(F):
  r=enter(f.copy(),[ONE.copy() if j==i else {} for j in range(n)])
  if r is not None:return r
 while pairs:
  pair=min(pairs);pairs.remove(pair);_,i,j,l=pair
  a=diff(l,L[i]);b=diff(l,L[j]);p=add(shift(G[i],a),shift(G[j],b),-1)
  r=[add(shift(x,a),shift(y,b),-1) for x,y in zip(rep[i],rep[j])]
  z=enter(p,r)
  if z is not None:return z
 return None
def rat_roots_poly(p):
 return {Q(x.numerator,x.denominator) for f,e in p.factor_list()[1] if f.degree()==1 for x in [-f.get((0,),QQ.zero)/f[(1,)]]}
def verify(F,C):
 a={}
 for f,c in zip(F,C):a=add(a,mul(f,c))
 assert a==ONE
 den={c.denom.monic() for p in F+C for c in p.values() if c.denom.degree()>0}
 return set().union(*(rat_roots_poly(d) for d in den))
def canon(S):
 if any(x==0 for x in S) or len(set(S))!=5 or any(-x in S for x in S):return None
 g=gcd(*S);S=tuple(sorted(x//g for x in S))
 return min(S,tuple(-x for x in S[::-1]))
def freq(B,x):
 A,Bb=B
 if x is None:return A
 return tuple(a*x.numerator+b*x.denominator for a,b in zip(A,Bb))
def extra_roots(B,L):
 A,Bb=B;out=set()
 for d in range(3,L+1):
  for m in R[d]:
   a,b=dot(A,m),dot(Bb,m)
   if a:out.add(Q(-b,a))
   elif b:out.add(None)
 return out
def census():
 S=set();count=Counter();fam=Counter();raw=Counter()
 for B in spans().values():
  a,b=B
  ret3=[m for m in R[3] if dot(a,m)==dot(b,m)==0]
  ret4=[m for m in R[4] if dot(a,m)==dot(b,m)==0]
  if len(ret3)>=3:
   assert len(ret3)==3 and not ret4 and not any(dot(a,m)==dot(b,m)==0 for m in R[5])
   roots=extra_roots(B,5);typ='rank3triple'
  elif ret4:
   F,indices=inputs(B,6)
   for j in range(3,len(F)+1):
    C=find_certificate(F[:j])
    if C is not None:
     roots=verify(F[:j],C);L=(indices[j-2]+1)//2
     roots|=extra_roots(B,L);roots.add(None);fam[L]+=1;typ='rank3length4'
     break
   else:raise ValueError(('no cert',B))
  else:
   assert len(ret3)==2
   u,v=ret3;h=tuple(x-y for x,y in zip(u,v))
   p=sum(h_i*(a_i*t+b_i)**2 for h_i,a_i,b_i in zip(h,a,b))
   assert p,('identically zero',B,u,v)
   roots=rat_roots_poly(K(p).numer);typ='equalP2'
   if sum(h_i*a_i*a_i for h_i,a_i in zip(h,a))==0:roots.add(None)
  count[typ]+=1;raw[typ]+=len(roots)
  for x in roots:
   q=canon(freq(B,x))
   if q is None:continue
   rr=[m for m in R[3] if dot(q,m)==0]
   if len(rr)<2:continue
   if not any(dot(q,m)==0 for m in R[4]) and len(rr)==2 and len({sum(m_i*s_i*s_i for m_i,s_i in zip(m,q)) for m in rr})>1:continue
   S.add(q)
 print('families',count,'certificate half-indices',fam,'raw roots',raw,'finite supports',len(S),flush=True)
 assert count=={'rank3triple':10,'rank3length4':97,'equalP2':662}
 assert fam=={5:74,6:23}
 assert len(S)==3187
 assert max(max(map(abs,q)) for q in S)==48
 return sorted(S)
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--output',default='five_short3_census.json');a=p.parse_args()
 with open(a.output,'w') as f:json.dump(census(),f)
