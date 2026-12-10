#!/usr/bin/env python3
"""Exhaustive exact combinatorial and modular-quaternion exclusion at p=23.

Run pentagon_census.cpp 23, save its stdout, then pass that filename here.
Requires SymPy for small finite-field polynomial gcd.
"""
import itertools,re,sys
from collections import Counter
from functools import lru_cache
from fractions import Fraction as F
import sympy as sp
p=23

def partitions(n):
 def rec(a):
  if len(a)==n:yield a;return
  for x in range(max(a,default=-1)+2):yield from rec(a+(x,))
 yield from rec(())

def multiset(p,rows):
 rows=tuple(sorted(rows,key=lambda t:(-sum(t[0]),t[1])))
 masks=[set() for _ in range(len(rows)+1)]
 for j in range(len(rows)-1,-1,-1):masks[j]=masks[j+1]|{k for k,x in enumerate(rows[j][0]) if x}
 def rec(i,rem,v):
  if i==len(rows):
   if not any(rem):yield v
   return
  if any(x and j not in masks[i] for j,x in enumerate(rem)):return
  r,q=rows[i];nz=[j for j,x in enumerate(r) if x];K=min(rem[j]//r[j] for j in nz)
  must=[j for j in nz if j not in masks[i+1]]
  if must:
   if any(rem[j]%r[j] for j in must):return
   ks={rem[j]//r[j] for j in must}
   if len(ks)!=1 or max(ks)>K:return
  else:ks=range(K+1)
  for k in ks:yield from rec(i+1,tuple(x-k*y for x,y in zip(rem,r)),v+(k,))
 for v in rec(0,(p,)*5,()):
  T=sum(k for (r,q),k in zip(rows,v) if q==1)
  if 1<=T<=p-12 and T%2==1:yield T,tuple(zip(rows,v))

def cornergraph(row,order,part):
 e=[]
 for k,i in enumerate(order):e.extend([(part[k-1],part[k])]*row[i])
 return e

def mismatch_lb(edges):
 c=Counter(x for e in edges for x in e)
 co=[]
 for u,v in edges:
  hit=[s for s in co if u in s or v in s];co=[s for s in co if s not in hit];co.append(set.union({u,v},*hit))
 if len(co)==1 and all(n%2==0 for n in c.values()):return 0
 return sum(max(1,sum(c[x]%2 for x in C)//2) for C in co)

@lru_cache(None)
def exposed(edges):
 # Exact minimal internal mismatches for every possible exposed unordered pair.
 ans={}
 for perm in set(itertools.permutations(edges)):
  for flips in itertools.product((0,1),repeat=len(edges)):
   es=[e[::(-1 if f else 1)] for e,f in zip(perm,flips)]
   k=sum(e[1]!=f[0] for e,f in zip(es,es[1:]))
   pair=tuple(sorted((es[0][0],es[-1][1])))
   ans[pair]=min(k,ans.get(pair,k))
 return tuple(ans.items())

@lru_cache(None)
def seams(m,pairs):
 # All chain pairs using exactly the specified pass-through endpoint pairs.
 ans=set()
 for a,b in itertools.product(range(m),repeat=2):
  if a==b:continue
  count=[0]*m;count[a]+=1;count[b]-=1
  def rec(x,y,h,rem):
   if not rem:
    if x==y:return
    if not any(h) or min(h)<0<max(h):ans.add(tuple(h))
    return
   for i,(u,v) in enumerate(rem):
    rr=rem[:i]+rem[i+1:]
    for c,d in {(u,v),(v,u)}:
     if x==c:
      z=list(h);z[d]+=1;rec(d,y,z,rr)
     if y==c:
      z=list(h);z[d]-=1;rec(x,d,z,rr)
  rec(a,b,count,pairs)
 return tuple(sorted(ans))

def seam_choices(m,pairs):
 if not pairs:yield ();return
 for k in range(1,len(pairs)+1):
  for idx0 in itertools.combinations(range(1,len(pairs)),k-1):
   idx=(0,)+idx0;sub=tuple(pairs[j] for j in idx);rest=tuple(x for j,x in enumerate(pairs) if j not in idx)
   for h in seams(m,sub):
    for hs in seam_choices(m,rest):yield (h,)+hs

def rref(hs,m):
 A=[list(map(F,h)) for h in hs];k=0
 for j in range(m):
  r=next((i for i in range(k,len(A)) if A[i][j]),None)
  if r is None:continue
  A[k],A[r]=A[r],A[k];q=A[k][j];A[k]=[x/q for x in A[k]]
  for i in range(len(A)):
   if i!=k and A[i][j]:q=A[i][j];A[i]=[x-q*y for x,y in zip(A[i],A[k])]
  k+=1
 return tuple(tuple(r) for r in A[:k])

def feasible_linear(hs,m):
 rr=rref(hs,m)
 if len(rr)>=m:return False,rr
 if len(rr)==m-1:
  piv=[next(i for i,x in enumerate(r) if x) for r in rr];free=next(i for i in range(m) if i not in piv)
  z=[F(1)]*m
  for i,row in zip(piv,rr):z[i]=-row[free]
  if min(z)<=0 or len(set(z))!=m:return False,rr
 return True,rr

def reduce_case(a,rows):
 ms=list(multiset(p,rows));print('A',a,'multisets',len(ms))
 checked=0;surv=set();base=set();exposedcount=0
 for o0 in itertools.permutations(range(1,5)):
  if o0[0]>o0[-1]:continue
  order=(0,)+o0
  for part in partitions(5):
   m=max(part)+1;odd=tuple(part.count(j)%2 for j in range(m))
   for T,v in ms:
    if sum(odd)>3*T:continue
    demand=sum(k*mismatch_lb(cornergraph(r,order,part)) for (r,q),k in v if q==2 and k)
    if demand>2*T:continue
    checked+=1
    options=[exposed(tuple(cornergraph(r,order,part))) for (r,q),k in v if q==1 for _ in range(k)]
    assert len(options)==T and T<=3 # cyclic seam would require >=6 pass-throughs
    for opt in itertools.product(*options):
     pairs=tuple(sorted(pair for pair,cost in opt));cost=sum(cost for pair,cost in opt)
     if demand+cost>2*T:continue
     exposedcount+=1
     for hs in seam_choices(m,pairs):
      if demand+cost>2*len(hs):continue
      if tuple(sum(h[j] for h in hs)%2 for j in range(m))!=odd:continue
      ok,rr=feasible_linear(hs,m)
      if not ok:continue
      base.add((order,part,T));surv.add((order,part,T,rr))
 print('CHECKED',checked,'EXPOSED',exposedcount,'SURV',len(surv),'BASE',len(base))
 return {(o,part,rr) for o,part,T,rr in surv}

# Coefficients in Z[zeta], zeta=exp(i*pi/(2p)), reduce via zeta->125 mod 277.
Q=277;z=125;ii=pow(z,p,Q)
assert all(Q%d for d in range(2,17)) and pow(z,4*p,Q)==1 and pow(z,2*p,Q)==Q-1 and pow(z,4,Q)!=1
assert ii*ii%Q==Q-1
x=sp.symbols('x')
P=lambda a:sp.Poly(a,x,modulus=Q)
zero=P(0);one=P(1)
def qm(a,b):
 w,x,y,z=a;W,X,Y,Z=b
 return (w*W-x*X-y*Y-z*Z,w*X+x*W+y*Z-z*Y,w*Y-x*Z+y*W+z*X,w*Z+x*Y-y*X+z*W)

def edge(n=1):
 q=(one,zero,P(x),zero);r=(one,zero,zero,zero)
 for _ in range(n):r=qm(r,q)
 return r

def turn(d):
 c=(pow(z,d,Q)+pow(z,-d,Q))%Q;s=(pow(z,d,Q)-pow(z,-d,Q))*pow(ii,-1,Q)%Q
 return (P(c),zero,zero,P(s))

def rot(defs,order,sides):
 r=(one,zero,zero,zero)
 for j,side in enumerate(sides):r=qm(qm(r,side),turn(defs[order[(j+1)%5]]))
 return r

def certify_rotation(defs,o,part,rr):
 m=max(part)+1
 if m==2:
  assert len(rr)==1
  a,b=rr[0];r=-b/a
  mult=[r.numerator,r.denominator]
  assert sorted(mult)==[1,2] and sorted(mult[j] for j in part)==[1,1,1,1,2]
  R=rot(defs,o,[edge(mult[j]) for j in part])
  # Four length-A and one length-2A edges; x-component odd, z even:
  # characteristic-zero degree bounds are 5,6. Both are attained modulo Q.
  assert R[1].degree()==5 and R[3].degree()==6
  assert sp.gcd(R[1],R[3]).degree()==0
  print('UNI PASS',defs,o,part,mult)
  return 1
 assert m==3 and len(rr)==1
 row=rr[0];assert all(abs(v)==1 for v in row)
 sg=[j for j in range(3) if row[j]==1];ng=[j for j in range(3) if row[j]==-1]
 long=sg[0] if len(sg)==1 else ng[0];rep=max(range(3),key=part.count);short=next(j for j in range(3) if j not in (long,rep))
 # Reverse cyclic order if necessary; a reflection preserves convexity and turns.
 so=list(o);ss=list(part)
 if ss[(ss.index(short)+1)%5]!=long:
  so=[o[0]]+list(o[:0:-1]);ss=list(part[::-1]);assert ss[(ss.index(short)+1)%5]==long
 k=ss.index(short);so=so[k:]+so[:k];ss=ss[k:]+ss[:k]
 assert ss==[short,long,rep,rep,rep]
 # If lengths are B,A+B,A,A,A, isolate Y(B)Z(delta)Y(B).
 # Remaining normalized quaternion K(A) has four A factors and four turns.
 R=(one,zero,zero,zero)
 for j in (1,2,3,4):R=qm(qm(R,edge()),turn(defs[so[(j+1)%5]]))
 d=defs[so[1]];s=(pow(z,d,Q)-pow(z,-d,Q))*pow(ii,-1,Q)%Q
 f=R[1];g=R[3]**2-P(64*s*s)*(P(1+x*x)**4)
 # Upper degrees 3,8 in characteristic zero (parity); exact mod Q.
 assert f.degree()==3 and g.degree()==8
 assert sp.gcd(f,g).degree()==0
 print('SANDWICH PASS',defs,so,ss)
 return 2

def run(path):
 lines=open(path).readlines()
 assert lines[0].startswith('p=23 ') and all('survivors=0' in lines[1].split(f'rank{k} spaces=')[1].split('rank')[0] for k in (2,3,4))
 cases=[]
 for i,line in enumerate(lines):
  if not line.startswith('DEFICITS'):continue
  a=tuple(map(int,re.findall(r'\d+',line.split('/')[0])))
  assert int(line.split('/')[1].split()[0])==p
  rows=[]
  for s in re.findall(r'\(([\d,]+)\)',lines[i+1]):
   t=tuple(map(int,s.split(',')));r,q=t[:-1],t[-1]
   assert sum(x*y for x,y in zip(r,a))==p*(sum(r)-q);rows.append((r,q))
  cases.append(a)
  reduced=reduce_case(a,rows);counts=Counter(certify_rotation(a,o,part,rr) for o,part,rr in sorted(reduced))
  print('ROTATIONS',a,counts)
  assert counts==({1:12} if a==(1,4,4,15,18) else {1:18,2:2})
 assert cases==[(1,4,4,15,18),(1,4,8,14,15)]
 print('PASS: all p=23 pentagons excluded')

if __name__=='__main__':run(sys.argv[1])
