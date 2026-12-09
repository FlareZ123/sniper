#!/usr/bin/env python3
"""All-radix certificates for the S and T c=7 minimum-degree families.

Exponents are integer polynomials in the radix L; a coefficient identity is
proved uniformly by excluding every possible exceptional integer root.
The cone check is symbolic, not a finite-prefix nonnegativity test.
"""
from collections import defaultdict
from math import comb,isqrt

FIRST=8

def ep(*a):
 a=tuple(a)
 while a and not a[-1]: a=a[:-1]
 return a

def ea(a,b):
 return ep(*((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))))
def en(a): return ep(*(-v for v in a))
def ev(a,L):
 v=0
 for c in reversed(a):v=v*L+c
 return v

def clean(p):return {e:c for e,c in p.items() if c}
def add(*ps):
 q=defaultdict(int)
 for p in ps:
  for e,c in p.items():q[e]+=c
 return clean(q)
def scale(p,c):return clean({e:v*c for e,v in p.items()})
def shift(p,e):return {ea(k,e):v for k,v in p.items()}
def mul(p,q):
 r=defaultdict(int)
 for a,u in p.items():
  for b,v in q.items():r[ea(a,b)]+=u*v
 return clean(r)
def polynomial(*terms):
 q=defaultdict(int)
 for e,c in terms:q[ep(*e)]+=c
 return clean(q)
def dilate(p,k):return {ep(*((0,)*k+e)):v for e,v in p.items()}
def positive(a,strict=True):
 cs=[sum(a[i]*comb(i,j)*FIRST**(i-j) for i in range(j,len(a))) for j in range(len(a))]
 assert (not strict or (cs and cs[0]>0)) and all(c>=0 for c in cs),(a,cs)
def neverzero(a):
 assert a
 c=next(v for v in a if v)
 divisors=set()
 for d in range(1,isqrt(abs(c))+1):
  if c%d==0:divisors.update((d,abs(c)//d))
 for L in divisors:
  if L>=FIRST:assert ev(a,L)!=0,(a,L)
 return abs(c)

def quotient(family,r,s):
 # r,s themselves are exponent polynomials (1 or L-small offset).
 e=ep(0,0,1)
 a=ea(e,ea(ep(0,-1),r)); b=ea(e,s)
 fixed=[((),1),((0,1),1),((0,0,1),-1),((0,-1,2),1),((0,0,2),1),(a,1),(b,1)]
 if family=='S':fixed.extend([((0,2),1),(ea(b,ep(0,1)),1)])
 else:fixed.extend([(ea(a,ep(0,-1)),1),(ea(b,ep(0,1)),1)])
 return polynomial(*fixed)

def delayed_rejections():
 offsets=[ep(),ep(1),ep(2),ep(0,1),ep(-1,2),ep(0,2)]
 cases=[(2,3,ep(0,0,1,3),[1,0,0,2,0,0]),(1,3,ep(0,2,0,3),[0,0,0,1,0,0])]
 comparisons=0; max_divisor=0; rows=[]
 for R,S,m,expected in cases:
  U=quotient('S',ep(-R,1),ep(-S,1))
  product=mul(mul(U,dilate(U,1)),dilate(U,2))
  got=[]
  for off in offsets:
   target=ea(m,en(off))
   positive(target)
   positive(ea(ep(0,0,0,0,1),en(target)))
   total=0
   for exponent,c in product.items():
    difference=ea(exponent,en(target))
    if not difference:total+=c
    else:
     max_divisor=max(max_divisor,neverzero(difference));comparisons+=1
   got.append(total)
  assert got==expected,(R,S,got)
  assert sum(got[:3])-got[3]+sum(got[4:])==-1
  rows.append({'r_offset':R,'s_offset':S,'m':m,'values':got})
 return rows,comparisons,max_divisor

def sections(p):
 out=defaultdict(lambda:defaultdict(int))
 for exponent,c in p.items():
  off=exponent[0] if exponent else 0
  assert -FIRST<off<FIRST,exponent
  # d=off for off>=0; d=L+off otherwise. Quotient subtracts the carry.
  d=ep(off) if off>=0 else ep(off,1)
  q=ep(*(exponent[1:]))
  if off<0:q=ea(q,ep(-1))
  out[d][q]+=c
 return {d:clean(q) for d,q in out.items() if any(q.values())}

def cone_decomposition(p,generators):
 if all(c>=0 for c in p.values()):return {'positive':p}
 for name,G in generators.items():
  for e,v in p.items():
   if v>=0:continue
   for j,w in G.items():
    if w>=0 or v%w:continue
    sh=ea(e,en(j));n=v//w
    try:positive(sh,strict=False)
    except AssertionError:continue
    rem=add(p,scale(shift(G,sh),-n))
    if all(c>=0 for c in rem.values()):return {'generator':name,'shift':sh,'multiple':n,'positive':rem}
 raise AssertionError(('not in cone',p))

def fmt(e):
 if not e:return '0'
 return '+'.join(str(c)+('*L'+('^'+str(i) if i>1 else '') if i else '') for i,c in enumerate(e) if c).replace('+-','-')
def polyfmt(p):
 return ' + '.join((str(v)+'*x^('+fmt(e)+')') for e,v in sorted(p.items())) or '0'

def cone_checks(verbose=False):
 S0=polynomial(((),1),((1,),1),((2,),1),((0,1),-1),((-1,2),1),((0,2),1))
 SA=add(S0,polynomial(((2,),-1)))
 f=polynomial(((),1),((1,),-1),((2,),1))
 Q=add(mul(f,S0),polynomial(((0,1),1)))
 cases=[('S',ep(-2,1),ep(-4,1),{'S':S0,'Q':Q}),('S',ep(-2,1),ep(-2,1),{'S':S0}),('S',ep(-1,1),ep(-2,1),{'S':S0}),('S',ep(-1,1),ep(-1,1),{'S':S0}),('T',ep(1),ep(1),{'S':SA}),('T',ep(-1,1),ep(1),{'S':SA}),('T',ep(-1,1),ep(-1,1),{'S':SA})]
 transitions=0
 for family,r,s,G in cases:
  U=quotient(family,r,s)
  assert U.get((),0)==1
  assert sum(U.values())==7
  for Rname,R in {'1':{():1},**G}.items():
   assert R.get((),0)>=0
   for d,p in sections(mul(U,R)).items():
    result=cone_decomposition(p,G);transitions+=1
    if verbose:
     q=f"{family}({fmt(r)},{fmt(s)}) {Rname} digit {fmt(d)}: "
     if 'generator' in result:q+=f"{result['multiple']} x^({fmt(result['shift'])}) {result['generator']} + "
     print(q+polyfmt(result['positive']))
 return len(cases),transitions

if __name__=='__main__':
 import sys
 rows,n,d=delayed_rejections()
 print('All-radix delayed rejections:',rows)
 print('Nonidentity comparisons:',n,'maximum residual constant:',d)
 print('Cone cases and symbolic transitions:',cone_checks('--verbose' in sys.argv))
 print('PASS: all identities hold for every integer L>=8.')
