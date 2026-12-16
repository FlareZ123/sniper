#!/usr/bin/env python3
"""Field-uniform projective color obstruction for seven through twelve directions.
Uses only Python stdlib and exact integer/Fraction arithmetic.
G1-G4 are inherited from verify_small_directions44.py.
"""
from itertools import combinations, combinations_with_replacement
from collections import Counter
from functools import reduce
from math import gcd
from fractions import Fraction
from verify_small_directions44 import GOOD,SUMS,PERMS,check_symmetries

def canoncol(p):
 d={};return tuple(d.setdefault(c,len(d)) for c in p)

def colorpatterns(q,p=(),k=0):
 if len(p)==12:
  if k==q:yield p
  return
 if k+12-len(p)<q:return
 r=len(p)//4
 for c in range(min(q-1,k)+1):
  if p[4*r:].count(c)<2:yield from colorpatterns(q,p+(c,),max(k,c+1))

def repscol(q):
 seen=set();reps=[]
 for p in colorpatterns(q):
  if p in seen:continue
  orb={canoncol(tuple(p[i] for i in perm)) for perm in PERMS}
  seen.update(orb);reps.append(p)
 print('q',q,'patterns',len(seen),'reps',len(reps))
 return reps

def setupcol(pat,q):
 seen=set();vs=[];mv={}
 for r in range(3):
  for c in range(q):
   if c not in pat[4*r:4*r+4]:continue
   if c in seen:
    mv[(r,c)]=len(vs);vs.append((r,c))
   else:seen.add(c)
 n=len(vs);exps=[]
 for i,c in enumerate(pat):
  v=[0]*n
  if (i//4,c) in mv:v[mv[(i//4,c)]]=1
  exps.append(tuple(v))
 def term(t):
  return tuple(sorted(pat[i] for i in t)),tuple(sum(exps[i][j] for i in t) for j in range(n))
 fixed={};rels=[]
 for t in GOOD:
  c,e=term(t)
  if c in fixed:
   v=tuple(a-b for a,b in zip(e,fixed[c]))
   if any(v):rels.append(v)
  else:fixed[c]=e
 unknown=tuple(c for c in combinations_with_replacement(range(q),3) if c not in fixed)
 return n,term,fixed,rels,unknown

def toruscol(rels,n):
 A=[list(r) for r in rels]; M=[[int(i==j) for j in range(n)] for i in range(n)]
 free=list(range(n))
 while True:
  piv=next(((i,j) for i,r in enumerate(A) for j in free if abs(r[j])==1),None)
  if piv is None:break
  i,j=piv;r=A.pop(i);u=r[j]
  for a in A+M:
   v=a[j]*u
   for k in range(n):a[k]-=v*r[k]
  free.remove(j)
 residual=sorted(set(tuple(r[j] for j in free) for r in A if any(r)))
 return len(free),[tuple(r[j] for j in free) for r in M],residual

def transformcol(e,M,d):return tuple(sum(a*b[j] for a,b in zip(e,M)) for j in range(d))

def ladd(a,b):
 c=a.copy()
 for x,v in b.items():
  c[x]=c.get(x,0)+v
  if not c[x]:del c[x]
 return c

def lsub(a,b):return ladd(a,{x:-v for x,v in b.items()})

def lmul(a,b):
 c={}
 for x,v in a.items():
  for y,w in b.items():
   z=tuple(i+j for i,j in zip(x,y));c[z]=c.get(z,0)+v*w
 return {x:v for x,v in c.items() if v}

def unit_part(g):
 if not g:return 1
 q=1
 for p in (2,3):
  while g%p==0:g//=p;q*=p
 return q

def lprimitive(row,d):
 support=[e for a in row.values() for e in a]
 if not support:return row
 mins=tuple(min(e[j] for e in support) for j in range(d))
 q=unit_part(reduce(gcd,(abs(v) for a in row.values() for v in a.values()),0))
 return {k:{tuple(x-y for x,y in zip(e,mins)):v//q for e,v in a.items()} for k,a in row.items()}

def lshift(a,d):return {tuple(e[j]-min(x[j] for x in a) for j in range(d)):v for e,v in a.items()}

def lcomplex(a):return (len(a),sum(sum(abs(x) for x in e)+abs(v) for e,v in a.items()))

def elimcol(A,n,d):
 A=[r.copy() for r in A if r];ws=[]
 while A:
  B=[]
  for r in A:
   if len(r)==1 and n in r:ws.append(lshift(r[n],d))
   elif r:B.append(r)
  A=B
  if not A:break
  choices=[(lcomplex(a),len(r),i,k) for i,r in enumerate(A) for k,a in r.items() if k!=n]
  if not choices:break
  _,_,i,k=min(choices);r=A.pop(i);u=r[k]
  for i,s in enumerate(A):
   if k not in s:continue
   v=s[k];t={}
   for j in (r.keys()|s.keys())-{k}:
    a=lsub(lmul(u,s.get(j,{})),lmul(v,r.get(j,{})))
    if a:t[j]=a
   A[i]=lprimitive(t,d)
 return ws

def unitmono(w):
 return len(w)==1 and (v:=abs(next(iter(w.values()))))==unit_part(v)

def sm_transform(e,M,sign,d):
 s=1
 for a,b in zip(e,sign):
    if a%2: s*=b
 return s, transformcol(e,M,d)

def sm_rows(term,fixed,unk,M,sign,d):
 uidx={c:i for i,c in enumerate(unk)};nr=len(unk)
 A=[]
 for ts,b in SUMS:
  row={nr:{(0,)*d:b}}
  for t in ts:
   c,e=term(t)
   if c in fixed:j=nr;e=tuple(a-b for a,b in zip(e,fixed[c]));s,x=sm_transform(e,M,sign,d);v={x:-s}
   else:j=uidx[c];s,x=sm_transform(e,M,sign,d);v={x:s}
   a=ladd(row.get(j,{}),v)
   if a:row[j]=a
   elif j in row:del row[j]
  A.append(row)
 return A

def find_binom(W,d):
 for w in W:
  if len(w)!=2:continue
  (a,u),(b,v)=list(w.items())
  if abs(u)!=abs(v) or abs(u)!=unit_part(abs(u)):continue
  diff=tuple(x-y for x,y in zip(a,b))
  for j,x in enumerate(diff):
   if abs(x)==1:
    return j,tuple(-diff[k]*x for k in range(d) if k!=j),-v//u,w
 return None

def substitute_M(M,sign,d,j,ex,s):
 nm=[];ns=[]
 for m,a in zip(M,sign):
  q=m[j];base=tuple(m[k] for k in range(d) if k!=j)
  nm.append(tuple(x+q*y for x,y in zip(base,ex)));ns.append(a*(s if q%2 else 1))
 return nm,ns

def normpoly(w,d):
 if not w:return w
 w=lshift(w,d)
 g=unit_part(reduce(gcd,(abs(c) for c in w.values()),0))
 w={e:c//g for e,c in w.items()}
 if w[max(w)]<0:w={e:-c for e,c in w.items()}
 return w

def lead(w):
 return max(w,key=lambda e:(sum(e),e))

def shiftmul(w,e,c):
 return {tuple(a+b for a,b in zip(x,e)):v*c for x,v in w.items()}

def pseudoreduce(w,B,d,lim=1000):
 for _ in range(lim):
  if not w:return w
  chosen=None
  for x in sorted(w,key=lambda e:(sum(e),e),reverse=True):
   for b in B:
    y=lead(b)
    if all(a>=c for a,c in zip(x,y)):
      chosen=x,b,y;break
   if chosen:break
  if not chosen:return normpoly(w,d)
  x,b,y=chosen
  v=w[x];u=b[y]
  # gcd chooses integer multipliers; never divides a polynomial by a nonunit.
  g=gcd(abs(v),abs(u))
  w=lsub({e:c*(u//g) for e,c in w.items()},shiftmul(b,tuple(a-c for a,c in zip(x,y)),v//g))
  w=normpoly(w,d)
 return w

def grob_witness(W,d,max_polys=100,max_pairs=2000):
 B=[];pairs=[]
 for w in sorted(W,key=lambda w:(len(w),lcomplex(w))):
  a=pseudoreduce(normpoly(w,d),B,d)
  if not a:continue
  if unitmono(a):return 'unit',B+[a]
  if a in B:continue
  pairs.extend((i,len(B)) for i in range(len(B)));B.append(a)
 n=0
 while pairs and len(B)<max_polys and n<max_pairs:
  i,j=pairs.pop(0);a,b=B[i],B[j];x,y=lead(a),lead(b)
  z=tuple(max(a,b) for a,b in zip(x,y))
  u,v=a[x],b[y];g=gcd(abs(u),abs(v))
  w=lsub(shiftmul(a,tuple(a-b for a,b in zip(z,x)),v//g),shiftmul(b,tuple(a-b for a,b in zip(z,y)),u//g))
  w=pseudoreduce(w,B,d);n+=1
  if not w:continue
  if unitmono(w):return 'unit',B+[w]
  if w in B:continue
  pairs.extend((i,len(B)) for i in range(len(B)));B.append(w)
 return 'res',B

def extended_elim(pat,q):
 n,term,fixed,rels,unk=setupcol(pat,q);d,M,res=toruscol(rels,n);sign=[1]*n
 hist=[]
 while True:
  A=sm_rows(term,fixed,unk,M,sign,d);W=elimcol(A,len(unk),d)
  for v in rels:
   a,e=sm_transform(v,M,sign,d)
   w=ladd({e:a},{(0,)*d:-1})
   if w:W.append(lshift(w,d))
  if any(unitmono(w) for w in W):return 'mono',d,W,hist,M,sign
  if any(unitmono(lsub(a,b)) or unitmono(ladd(a,b)) for a,b in combinations(W,2)):return 'diff',d,W,hist,M,sign
  f=find_binom(W,d)
  if not f and W:
   ty,B=grob_witness(W,d)
   if ty=='unit':return 'grob',d,B,hist,M,sign
   f=find_binom(B,d)
   W=B
  if f:
   j,ex,s,w=f
   hist.append((d,w,j,ex,s))
   M,sign=substitute_M(M,sign,d,j,ex,s);d-=1
  else:return 'residual',d,W,hist,M,sign

def showpat(p):return '/'.join(''.join(map(str,p[i:i+4])) for i in [0,4,8])

def unit_integer(x):
 return x!=0 and unit_part(abs(x.numerator))==abs(x.numerator) and unit_part(x.denominator)==x.denominator

# All tensor coefficients used here correspond to color representative labels,
# so after signed substitution all scalar maps must be +1.
def fixed_units_const(pat,q):
 terms=list(combinations_with_replacement(range(q),3))
 idx={t:i for i,t in enumerate(terms)}; n=len(terms)
 rows=[]
 for ts,b in [((t,),1) for t in GOOD]+SUMS:
  row={n:Fraction(b)}
  for t in ts:
   j=idx[tuple(sorted(pat[i] for i in t))]
   row[j]=row.get(j,Fraction(0))+1
  rows.append(row)
 piv={}
 while True:
  opts=[(len(r),i,j) for i,r in enumerate(rows) if r
        for j,a in r.items() if j!=n and unit_integer(a)]
  if not opts:break
  _,i,j=min(opts);r=rows.pop(i);a=r[j]
  r={k:v/a for k,v in r.items()}
  for s in rows+list(piv.values()):
   if j not in s:continue
   b=s[j]
   for k,v in r.items():
    c=s.get(k,Fraction(0))-b*v
    if c:s[k]=c
    else:s.pop(k,None)
  piv[j]=r
 return {terms[j]:r.get(n,Fraction(0)) for j,r in piv.items()
         if set(r)<={j,n}}

RANK={
 "0012/3456/5634":((0,3,4,5,6),((0,1),(1,3),(1,4),(1,5),(1,6)),(0,1,2,3,4)),
 "0012/3456/5637":((0,3,4,5,6),((0,1),(1,3),(1,5),(1,6),(1,7)),(0,1,4,2,3)),
 "0123/0123/4567":((0,1,2,3,5),((0,4),(1,4),(2,4),(3,4),(4,6)),(0,1,2,3,4)),
 "0123/0124/5678":((0,1,2,3,6),((0,5),(1,5),(2,5),(4,5),(5,7)),(0,1,2,3,4)),
}
EXPECTED={
 7: "0011/2233/4456 0011/2233/4546 0011/2234/3566 0012/3456/5634",
 8: "0011/2233/4567 0011/2234/3567 0011/2234/5567 0011/2234/5657 0012/0034/5677 0012/0344/5567 0012/1344/5567 0012/1344/5677 0012/3456/5637 0123/0123/4567",
 9: "0011/2234/5678 0011/2324/5678 0011/2345/2678 0012/0034/5678 0012/0344/5678 0012/0345/6678 0012/0345/6788 0012/1344/5678 0012/1345/6678 0012/1345/6788 0012/3345/6678 0012/3345/6768 0012/3345/6788 0012/3456/5678 0012/3456/5738 0123/0124/5678",
 10: "0011/2345/6789 0012/0345/6789 0012/1345/6789 0012/3345/6789 0012/3435/6789 0012/3456/3789 0012/3456/5789 0123/0145/6789 0123/0456/7089",
 11: "0012/3456/78910 0123/0456/78910",
 12: "0123/4567/891011",
}
def replay_rank(pat,q,d,M,sg):
 name=showpat(pat)
 assert name in RANK and d==0 and all(m==() for m in M) and all(s==1 for s in sg)
 rows,cols,perm=RANK[name]
 K=fixed_units_const(pat,q)
 assert all(K.get(tuple(sorted((r,)+c)))==int(j==perm[i])
            for i,r in enumerate(rows) for j,c in enumerate(cols))
def main():
 check_symmetries()
 totals={7:1193,8:369,9:75,10:13,11:2,12:1}
 for q in range(7,13):
  reps=repscol(q);assert len(reps)==totals[q]
  C=Counter();res=[]
  for pat in reps:
   z,d,W,h,M,sg=extended_elim(pat,q)
   C[z]+=1
   if z=="residual":
    assert not W
    name=showpat(pat);res.append(name)
    if name in RANK:replay_rank(pat,q,d,M,sg)
    else:
     t=sum(len(set(pat[i:i+4]))<4 for i in (0,4,8))
     assert q+t>=10
     if q==7:assert any(len(set(pat[i:i+4]))==2 for i in (0,4,8))
     if q==8 and all(len(set(pat[i:i+4]))>=3 for i in (0,4,8)):
      assert t==3
  assert res==EXPECTED[q].split()
  print(q,dict(C),"rank-excluded",sum(x in RANK for x in res),flush=True)
 print("PASS")
if __name__=="__main__":main()
