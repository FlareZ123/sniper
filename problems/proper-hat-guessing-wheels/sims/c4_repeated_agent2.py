#!/usr/bin/env python3
"""Exact repeated-pair extension of singleton selected-union game.
Q=8, selected t=0 on even shore, demand all worlds a=t or c=t or a=c or b=d.
No symmetry assumed. Uses exact existential elimination of other local lists.
"""
from itertools import product,combinations
from argparse import ArgumentParser
from pathlib import Path
import json

class CNF:
 def __init__(self): self.n=0; self.cl=[];self.true=self.new();self.add(self.true)
 def new(self):self.n+=1;return self.n
 def add(self,*a):
  a=set(a)
  if self.true in a and a!={self.true}:return
  if self.true in a and len(self.cl)>0:return
  if -self.true in a:a.remove(-self.true)
  if any(-x in a for x in a):return
  self.cl.append(tuple(sorted(a)))
 def AND(self,a,b):
  if a==b:return a
  if a==-b:return -self.true
  if a==self.true or b==-self.true:return b
  if b==self.true or a==-self.true:return a
  v=self.new();self.add(-v,a);self.add(-v,b);self.add(v,-a,-b);return v
 def OR(self,a,b):return -self.AND(-a,-b)
 def count(self,l,cap=None):
  # Merge-sort totalizer exact unary counts. Repeated inputs are allowed.
  n=len(l);cap=min(n,n if cap is None else cap)
  if cap==0:return []
  if n==1:return list(l)
  a=self.count(l[:n//2],cap);b=self.count(l[n//2:],cap);c=[self.new() for _ in range(cap)]
  # >=i + >=j implies >=i+j; <i+1 + <j+1 implies <i+j+1.
  for i in range(len(a)+1):
   for j in range(len(b)+1):
    z=i+j
    if 1<=z<=cap:self.add(-a[i-1] if i else -self.true,-b[j-1] if j else -self.true,c[z-1])
    if z<cap:self.add(a[i] if i<len(a) else -self.true,b[j] if j<len(b) else -self.true,-c[z])
  for i in range(1,cap):self.add(-c[i],c[i-1])
  return c
 def eq_count(self,a,k):
  self.add(a[k-1] if k else self.true)
  if k<len(a):self.add(-a[k])
 def lex(self,a,b):
  # x <= y lexicographically, x and y lists of Boolean variables or literals.
  p=self.true
  for x,y in zip(a,b):
   if x==y:continue
   self.add(-p,-x,y)
   z=self.new();self.add(-z,p);self.add(-z,-x,y);self.add(-z,x,-y)
   self.add(-p,-x,-y,z);self.add(-p,x,y,z);p=z
 def write(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {self.n} {len(self.cl)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in self.cl)

def make(budget=32,lower=True,sym=True,extra=True):
 c=CNF();Q=range(8);t=0;V={};aux={}
 def new(*key):
  if key not in V:V[key]=c.new()
  return V[key]
 def bit(i,l,r,a):
  if a in (l,r):return -c.true
  return new(i,l,r,a)
 def OR(l):
  l=list(l)
  if not l:return -c.true
  z=l[0]
  for x in l[1:]:z=c.OR(z,x)
  return z
 def AND(l):
  l=list(l)
  if not l:return c.true
  z=l[0]
  for x in l[1:]:z=c.AND(z,x)
  return z
 def le(l,k):
  l=list(l)
  if len(l)>k:c.add(-c.count(l,k+1)[k])
 def exact2(l):
  for x in combinations(l,3):c.add(*[-v for v in x])
  for x in combinations(l,len(l)-1):c.add(*x)
 # Preserve complete repeated-neighbor views on all four players.
 # Preserve odd distinct views with a=0 or c=0. Other odd distinct views are union-only.
 for i,l,r in product(range(4),Q,Q):
  if l==r or (i%2==1 and t in (l,r)):
   exact2([bit(i,l,r,a) for a in Q if a not in (l,r)])
 # Alternate worlds all require a hit.
 for a,b in product(Q,Q):
  if a!=b:c.add(bit(0,b,b,a),bit(1,a,a,b),bit(2,b,b,a),bit(3,a,a,b))
 # A repeated b=d world with a or c=t: odd views are preserved.
 for a,b,d in product(Q,Q,Q):
  # d here denotes c, with b fixed repeated.
  cc=d
  if a!=b and cc!=b and (a==t or cc==t):
   c.add(bit(0,b,b,a),bit(1,a,cc,b),bit(2,b,b,cc),bit(3,cc,a,b))
 # b=d worlds with a,c distinct nonselected: odd union of at most 4 legal colours.
 for a,cc in product(Q,Q):
  if a==cc or t in (a,cc):continue
  F=[c.AND(-bit(0,b,b,a),-bit(2,b,b,cc)) for b in Q if b not in (a,cc)]
  le(F,4)
 # Even distinct views with b=0 or d=0: only diagonal a=c worlds,
 # hence same union capacity 4, with fixed opposite repeated tables.
 for b,d in product(Q,Q):
  if b==d or t not in (b,d):continue
  F=[c.AND(-bit(1,a,a,b),-bit(3,a,a,d)) for a in Q if a not in (b,d)]
  le(F,4)
 # Even distinct ordinary views: only a=t or c=t or a=c.
 # Exact local elimination with forced selected, unselected, and remaining diagonal demands.
 for b,d in product(Q,Q):
  if b==d or t in (b,d):continue
  U=bit(0,d,b,t);W=bit(2,b,d,t)
  # Repeated selected colour must be covered by at least one of the four.
  c.add(U,W,bit(1,t,t,b),bit(3,t,t,d))
  P=[];R=[];Z=[]
  for a in Q:
   if a in (t,b,d):continue
   # When a is unselected, c=t and neither odd nor C hits, A must guess a.
   p=AND([-W,-bit(1,a,t,b),-bit(3,t,a,d)])
   r=AND([-U,-bit(1,t,a,b),-bit(3,a,t,d)])
   z=AND([-p,-r,-bit(1,a,a,b),-bit(3,a,a,d)])
   P.append(p);R.append(r);Z.append(z)
  le([U]+P,2);le([W]+R,2);le([U,W]+P+R+Z,4)
 # Prior exact singleton bound and budget.
 A=[bit(0,d,b,t) for b,d in product(Q,Q) if t not in (b,d)]
 C=[bit(2,b,d,t) for b,d in product(Q,Q) if t not in (b,d)]
 if lower:
  c.add(c.count(A,14)[13]);c.add(c.count(C,14)[13]);c.add(c.count(A+C,30)[29])
  if budget is not None:le(A,budget-14);le(C,budget-14)
 if budget is not None:le(A+C,budget)
 # Exact adjacent true-color marginal constraints involving t on the even shore.
 # Need only selected membership at even views and full odd views containing t.
 if extra:
  for i in range(4):
   j=(i+1)%4
   for a,b in product(Q,Q):
    if a==b or (a if i%2==0 else b)!=t:continue
    A0={d:bit(i,d,b,a) for d in Q if d!=a}
    B0={d:bit(j,a,d,b) for d in Q if d!=b}
    X=c.count(list(A0.values()));Y=c.count(list(B0.values()));I=c.count([c.AND(-A0[d],-B0[d]) for d in Q if d not in (a,b)])
    for x,y in product(range(8),repeat=2):
     need=21-5*(x+y)+x*y
     if need<=0:continue
     z=[]
     if x:z.append(-X[x-1])
     if x<7:z.append(X[x])
     if y:z.append(-Y[y-1])
     if y<7:z.append(Y[y])
     c.add(*z,I[need-1] if need<=6 else -c.true)
 # Exact symmetry breaking by lex-minimum of primary bit table.
 if sym:
  keys=sorted(V);a=[V[x] for x in keys]
  for k in range(1,7):
   p=list(Q);p[k],p[k+1]=p[k+1],p[k]
   b=[V[i,p[l],p[r],p[x]] for i,l,r,x in keys];c.lex(a,b)
  # Rotation by two, reflection preserving even shore.
  c.lex(a,[V[(i+2)%4,l,r,x] for i,l,r,x in keys])
  c.lex(a,[V[-i%4,r,l,x] for i,l,r,x in keys])
 print('primary',len(V),'vars',c.n,'clauses',len(c.cl))
 return c,V

def decode(v,model):
 Q=range(8);t=0
 G=[[[0]*8 for _ in Q] for i in range(4)]
 for (i,l,r,a),x in v.items():
  if x in model:G[i][l][r]|=1<<a
 def hit(i,l,r,a):return G[i][l][r]>>a&1
 def fill_union(i,j,l,r,F):
  assert len(F)<=4
  for k,a in enumerate(F):
   if k<2:G[i][l][r]|=1<<a
   else:G[j][r][l]|=1<<a
 # Complete odd distinct nonselected views and even distinct views containing t.
 for a,c in product(Q,Q):
  if a!=c and t not in (a,c):
   F=[b for b in Q if b not in (a,c) and not hit(0,b,b,a) and not hit(2,b,b,c)]
   fill_union(1,3,a,c,F)
 for b,d in product(Q,Q):
  if b==d:continue
  if t in (b,d):
   F=[a for a in Q if a not in (b,d) and not hit(1,a,a,b) and not hit(3,a,a,d)]
   fill_union(2,0,b,d,F)
  else:
   U=hit(0,d,b,t);W=hit(2,b,d,t)
   L=[a for a in Q if a not in (t,b,d)]
   P=[a for a in L if not W and not hit(1,a,t,b) and not hit(3,t,a,d)]
   R=[a for a in L if not U and not hit(1,t,a,b) and not hit(3,a,t,d)]
   Z=[a for a in L if a not in P and a not in R and not hit(1,a,a,b) and not hit(3,a,a,d)]
   G[0][d][b]|=sum(1<<a for a in P);G[2][b][d]|=sum(1<<a for a in R)
   for a in Z:
    if G[0][d][b].bit_count()<2:G[0][d][b]|=1<<a
    else:G[2][b][d]|=1<<a
 # Pad all lists to 2, avoiding t on even shore, without changing selected cost.
 for i,l,r in product(range(4),Q,Q):
  assert G[i][l][r].bit_count()<=2 and not (G[i][l][r]&((1<<l)|(1<<r)))
  for a in Q:
   if G[i][l][r].bit_count()==2:break
   if a not in (l,r) and (i%2 or a!=t):G[i][l][r]|=1<<a
  assert G[i][l][r].bit_count()==2
 cost=sum(hit(i,l,r,t) for i in (0,2) for l,r in product(Q,Q))
 W=[(a,b,c,d) for a,b,c,d in product(Q,repeat=4) if a!=b and b!=c and c!=d and d!=a and (a==t or c==t or a==c or b==d)]
 assert all(any(hit(i,w[(i-1)%4],w[(i+1)%4],w[i]) for i in range(4)) for w in W)
 print('literal completion',len(W),'worlds, selected cost',cost)
 return [[G[i][l][r] for l,r in product(Q,Q)] for i in range(4)]

def main():
 p=ArgumentParser();p.add_argument('out');p.add_argument('--budget',type=int,default=32);p.add_argument('--no-lower',action='store_true');p.add_argument('--no-sym',action='store_true');p.add_argument('--no-extra',action='store_true');p.add_argument('--decode');a=p.parse_args()
 if a.decode:
  v={tuple(map(int,k.split(','))):x for k,x in json.loads(Path(a.out+'.json').read_text()).items()};m={int(x) for l in Path(a.decode).read_text().splitlines() if l.startswith('v ') for x in l[2:].split() if int(x)>0};g=decode(v,m);Path(a.out+'.witness').write_text('\n'.join(' '.join(map(str,row)) for row in g));return
 c,V=make(a.budget,not a.no_lower,not a.no_sym,not a.no_extra);c.write(a.out);Path(a.out+'.json').write_text(json.dumps({','.join(map(str,k)):v for k,v in V.items()}))
if __name__=='__main__':main()
