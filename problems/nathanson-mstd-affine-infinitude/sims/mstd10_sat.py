#!/usr/bin/env python3
"""Finite relaxation: exact ordered sum/difference equivalence classes and modular witnesses."""
from itertools import combinations, combinations_with_replacement
import argparse, math, sys, json
from collections import defaultdict
P=argparse.ArgumentParser(); P.add_argument('--k',type=int,default=10);P.add_argument('--primes',default='2,3,5,7,11');P.add_argument('--out',default='/tmp/mstd10.cnf');P.add_argument('--no-pair',action='store_true');P.add_argument('--no-trans',action='store_true');P.add_argument('--force-mask',type=int);P.add_argument('--min-sym',type=int,default=0);P.add_argument('--minimal',action='store_true');P.add_argument('--no-reflect',action='store_true');P.add_argument('--support',action='store_true');P.add_argument('--support-pairs',action='store_true');args=P.parse_args();k=args.k
clauses=[];vars=0;names={};
def var(name=''):
 global vars
 vars+=1
 if name:names[vars]=name
 return vars
T=var('true');clauses.append([T]);F=-T
def add(*ls):
 if T in ls:return
 ls=set(ls)-{F}
 if any(-x in ls for x in ls):return
 clauses.append(sorted(ls,key=abs))
def equiv_or(o,ls):
 add(-o,*ls)
 for l in ls:add(-l,o)
def AND(a,b):
 if a==F or b==F:return F
 if a==T:return b
 if b==T:return a
 if a==b:return a
 if a==-b:return F
 c=var();add(-c,a);add(-c,b);add(c,-a,-b);return c
def OR(a,b):return -AND(-a,-b)
def at_least(lits,n):
 # balanced totalizer, output only necessary threshold
 def total(x):
  if len(x)==1:return x
  a=total(x[:len(x)//2]);b=total(x[len(x)//2:]);c=[var() for _ in range(min(n,len(a)+len(b)))]
  # a_i (index i-1) means at least i, true for i=0
  for i in range(len(a)+1):
   for j in range(len(b)+1):
    if i+j and i+j<=len(c):add(-(a[i-1] if i else T),-(b[j-1] if j else T),c[i+j-1])
    if i+j<len(c):add(a[i] if i<len(a) else F,b[j] if j<len(b) else F,-c[i+j])
  for i in range(len(c)-1):add(-c[i+1],c[i])
  return c
 if n<=0:return
 if n>len(lits):add();return
 add(total(lits)[n-1])

def exactly_one(l):
 add(*l)
 for a,b in combinations(l,2):add(-a,-b)

def norm(t):
 g=0
 for x in t:g=math.gcd(g,x)
 if not g:return tuple(t)
 if next(x for x in t if x)<0:g=-g
 return tuple(x//g for x in t)

def equation(a,b,c,d,sgn):
 t=[0]*k;t[a]+=1;t[b]+=sgn;t[c]-=1;t[d]-=sgn;return norm(t)
# all possible nested equality forms, one-to-one with AP and quadruples
E={};eqpairs={}
for inds in combinations(range(k),4):
 a,b,c,d=inds;t=equation(a,d,b,c,1);v=var('eq'+str(inds));E[t]=v;eqpairs[v]=((a,d),(b,c))
for inds in combinations(range(k),3):
 a,b,c=inds;t=equation(a,c,b,b,1);v=var('eq'+str(inds));E[t]=v;eqpairs[v]=((a,c),(b,b))

def eq(a,b,sgn):
 if a==b:return T
 return E.get(equation(*a,*b,sgn),F)

def losses(pairs,sgn,letter):
 l=[]
 for i,p in enumerate(pairs):
  es=sorted({eq(p,q,sgn) for q in pairs[:i]}-{F})
  if es:
   v=var(letter+str(p));equiv_or(v,es);l.append(v)
 if not args.no_trans:
  for a,b,c in combinations(pairs,3):
   x,y,z=eq(a,b,sgn),eq(b,c,sgn),eq(a,c,sgn)
   if x!=F and y!=F:add(-x,-y,z)
   if x!=F and z!=F:add(-x,-z,y)
   if y!=F and z!=F:add(-y,-z,x)
 return l
D=losses([(a,b) for a in range(k) for b in range(a)],-1,'d')
S=losses(list(combinations_with_replacement(range(k),2)),1,'s')
threshold=k*(k-1)+2-k*(k+1)//2
at_least(D+D+[-v for v in S],threshold+len(S))
print('base',vars,len(clauses),flush=True)
if args.minimal:
 S_pairs=list(combinations_with_replacement(range(k),2)); D_pairs=[(a,b) for a in range(k) for b in range(a)]
 us={}
 for a in S_pairs:
  es=sorted({eq(a,b,1) for b in S_pairs if b!=a}-{F})
  if not es:us[a]=T
  else:
   v=var('uniqueS'+str(a));equiv_or(-v,es);us[a]=v
 for i in range(k):
  du=[]
  for idx,a in enumerate(D_pairs):
   if i not in a:continue
   es=sorted({eq(a,b,-1) for idx2,b in enumerate(D_pairs) if i not in b or idx2<idx}-{F})
   if not es:du.append(T)
   else:
    v=var('lostD'+str(i)+str(a));equiv_or(-v,es);du.append(v)
  su=[v for a,v in us.items() if i in a]
  # sum lost >= 2*positive diff lost+1
  at_least(su+[-v for v in du]*2,2*len(du)+1)
 print('minimal',vars,len(clauses),flush=True)
# supporting line: order by generic perturbation of a linear functional normal to a bottom edge.
if args.support:
 G=[F]+[var('positiveGap'+str(i)) for i in range(1,k-1)]
 add(*G)
 def sign_support(t,cond):
  g=0;pos=[];neg=[]
  for i,x in enumerate(t[:-1]):
   g+=x
   if g>0:pos.append(G[i])
   if g<0:neg.append(G[i])
  for a in pos:add(*cond,-a,*neg)
  for a in neg:add(*cond,-a,*pos)
 for t,e in E.items():sign_support(t,[-e])
 print('support',vars,len(clauses),flush=True)
# pairwise linear consequences and infeasible positive-gap equations
if not args.no_pair:
 for (t,e),(u,f) in combinations(E.items(),2):
  for a,b in [(1,1),(1,-1),(2,1),(2,-1),(1,2),(1,-2)]:
   v=norm([a*x+b*y for x,y in zip(t,u)])
   if not any(v):continue
   g=0;gap=[]
   for x in v[:-1]:g+=x;gap.append(g)
   if min(gap)>=0 or max(gap)<=0:add(-e,-f)
   elif v in E:add(-e,-f,E[v])
   elif args.support and args.support_pairs:sign_support(v,[-e,-f])
 print('pair',vars,len(clauses),flush=True)
for p in map(int,filter(None,args.primes.split(','))):
 # endpoints same coordinate 0; nonzero internal null vector; normalize first nonzero to 1
 fixed={0,1} if args.support else {0,k-1}
 free=[i for i in range(k) if i not in fixed]
 y=[[T]+[F]*(p-1) if i in fixed else [var(f'y{p}_{i}_{j}') for j in range(p)] for i in range(k)]
 for i in free:exactly_one(y[i])
 add(*[-y[i][0] for i in free])
 for i in free:add(*[-y[j][0] for j in free if j<i],y[i][0],y[i][1])
 if args.support:
  for i in range(k-1):
   for v in range(p):add(G[i],-y[i][v],y[i+1][v]);add(G[i],-y[i+1][v],y[i][v])
 if p==2 and not args.no_reflect and args.force_mask is None and not args.support:
  # lexicographically <= its reflection
  prefix=T
  for i in range(1,(k-1)//2+1):
   a,b=y[i][1],y[k-1-i][1];add(-prefix,-a,b)
   same=OR(AND(a,b),AND(-a,-b));prefix=AND(prefix,same)
 if p==2 and args.force_mask is not None:
  for i in range(1,k-1):add(y[i][(args.force_mask>>(i-1))&1])
 Z={}
 for i,j in combinations_with_replacement(range(k),2):
  if i in fixed:Z[i,j]=y[j];continue
  if j in fixed:Z[i,j]=y[i];continue
  if i==j:Z[i,j]=[y[i][(v*pow(2,-1,p))%p] for v in range(p)] if p!=2 else [T,F];continue
  z=[var() for _ in range(p)];Z[i,j]=z;exactly_one(z)
  for a in range(p):
   for b in range(p):add(-y[i][a],-y[j][b],z[(a+b)%p])
 for e,(a,b) in eqpairs.items():
  for za,zb in zip(Z[a],Z[b]):add(-e,-za,zb);add(-e,-zb,za)
 print('prime',p,vars,len(clauses),flush=True)
# optional requirement for a symmetric subset with >=m disjoint pairs (use sum-loss count threshold per class)
if args.min_sym:
 # all representations pairwise disjoint automatically; for each sum representative need >=min_sym-1 other eqs
 raise NotImplementedError
# deduplicate clauses
clauses=sorted(set(map(tuple,clauses)),key=lambda c:(len(c),c))
with open(args.out,'w') as f:
 f.write(f'p cnf {vars} {len(clauses)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in clauses)
with open(args.out+'.json','w') as f:json.dump({'k':k,'eqs':[[e,list(t),eqpairs[e]] for t,e in E.items()],'D':D,'S':S,'names':names},f)
print('final',vars,len(clauses),args.out,flush=True)
