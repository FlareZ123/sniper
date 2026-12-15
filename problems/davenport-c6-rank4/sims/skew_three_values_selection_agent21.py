"""Selection-aware replay of A135 certificates (Agent21): actual post-tie selection keys.

Python 3 standard library only.  Run beside skew_three_values135.json.
This verifies profile gaps, Laurent combinations, polynomial memberships (with
an explicit characteristic-4549 check), parametric annihilators and Bezout 2^29.
The companion manuscript proves the Fourier and formal-slice transfer.  Four
pairwise distinct values and nonconstant marked fibers are outside this theorem.
"""
from collections import defaultdict
from fractions import Fraction
from itertools import product,combinations
from pathlib import Path
from math import isqrt
import json

E=(4,5,8,10)
U=tuple(g for g in range(4,16)if g not in E)
CAP=(2,2,2,2)

def clean(a):return {k:v for k,v in a.items()if v}
def decode(a):return {tuple(e):v for e,v in a}
def vadd(p,q,c=1):
 a=dict(p)
 for e,v in q.items():a[e]=a.get(e,0)+c*v
 return clean(a)
def vscale(p,c):return clean({e:a*c for e,a in p.items()})
def vmul(p,q):
 a=defaultdict(int)
 for e,v in p.items():
  for f,w in q.items():a[tuple(i+j for i,j in zip(e,f))]+=v*w
 return clean(a)
def vpow(p,n):
 assert n>=0
 a={(0,)*len(next(iter(p))):1}
 for _ in range(n):a=vmul(a,p)
 return a
def var(n,j):return {tuple(int(i==j)for i in range(n)):1}
def const(n,c):return {(0,)*n:c}if c else {}
def shift(p,e):return {tuple(a+b for a,b in zip(k,e)):v for k,v in p.items()}
def small_unit(n):
 assert n>0
 for p in (2,3,5,7):
  while n%p==0:n//=p
 return n==1

def trim(p):
 p=list(p)
 while p and not p[-1]:p.pop()
 return p
def add(p,q):
 a=[0]*max(len(p),len(q))
 for i,v in enumerate(p):a[i]+=v
 for i,v in enumerate(q):a[i]+=v
 return trim(a)
def scale(p,c):return trim([c*a for a in p])
def mul(p,q):
 if not p or not q:return []
 a=[0]*(len(p)+len(q)-1)
 for i,v in enumerate(p):
  for j,w in enumerate(q):a[i+j]+=v*w
 return trim(a)
def power(p,n):
 assert n>=0
 a=[1]
 while n:
  if n&1:a=mul(a,p)
  p=mul(p,p);n//=2
 return a

def hit(w,g):return (w&g).bit_count()%2
def post_selection(Q0,state):
 return sum(1<<g for g in set(Q0)^set(g for g in U if hit(state,g)))

def profile(v,d,Q0=(6,7)):
 assert 0<=v<16 and len(d)==4 and all(-2<=a<=3 for a in d)
 Q=set(Q0)^set(g for g in U if hit(v,g))
 assert sum(d)+len(Q)==3
 out=[]
 for w in range(16):
  G=sum(hit(w,g)*(1-2*int(g in Q))for g in U)+sum(hit(w,g)*(1-2*a)for g,a in zip(E,d))
  assert G>=0
  if G:continue
  zz=tuple(1-a if hit(w,g)else a for g,a in zip(E,d));s=sum(zz)
  assert s<=1
  if s>=-1:out.append((post_selection(Q0,v^w),s,zz))
 return out

def degrees(s):return [a for a in product(range(s+2),repeat=3)if sum(a)<=s+1]
def monomial(e,kind):
 a,b,c=e
 if kind=='same':return (b,c),1
 if kind=='cross':return (a+b,c),1
 if kind=='same_opposite':return (b+c,),(-1)**(b%2)
 if kind=='cross_opposite':return (a+b,),(-1)**(c%2)
 raise AssertionError(kind)

def residual(cert,kind):
 L={};R={};den=cert['scale'];assert small_unit(den)
 for v,d,ps in cert['rows']:
  weight=decode(ps);R=vadd(R,weight)
  for idx,s,zz in profile(v,d):
   e,sgn=monomial(zz[1:],kind)
   value=vscale(shift(weight,e),sgn)
   for degree in degrees(s):
    a=1
    for k,h in enumerate(degree):a*=zz[k]**h
    key=(idx,s,degree);L[key]=vadd(L.get(key,{}),value,a)
 L={k:vscale(p,Fraction(1,den))for k,p in L.items()if p}
 R=vscale(R,Fraction(1,den))
 return L,R

def matrix_sub(A,B):
 C=dict(A)
 for k,p in B.items():C[k]=vadd(C.get(k,{}),p,-1)
 return {k:p for k,p in C.items()if p}

def mapped_clear(p):
 """x=-(t-1)^2/(t+1), z=t, for a bivariate Laurent polynomial p."""
 assert p
 aa=max(0,max(-2*a for a,b in p));bb=max(0,max(a for a,b in p));cc=max(0,max(-b for a,b in p))
 L=mul(mul(power([-1,1],aa),power([1,1],bb)),power([0,1],cc));R=[]
 for (a,b),c in p.items():
  assert 2*a+aa>=0 and bb-a>=0 and b+cc>=0
  q=mul(mul(power([-1,1],2*a+aa),power([1,1],bb-a)),power([0,1],b+cc))
  R=add(R,scale(q,c*((-1)**(a%2))))
 return L,R

def check():
 D=json.loads(Path(__file__).with_name('skew_three_values135.json').read_text())
 assert D['schema']==1 and tuple(D['E'])==E and tuple(D['cap'])==CAP
 A=(post_selection((6,7),4),-1,(0,0,0));B=(post_selection((6,7),7),-1,(0,0,0));C=(post_selection((6,7),15),-1,(0,0,0));J=(post_selection((6,7),12),1,(0,2,0))
 y,z=var(2,0),var(2,1);one=const(2,1)
 y2,z2=vpow(y,2),vpow(z,2)
 same={int(i):residual(c,'same')for i,c in D['same'].items()}
 assert same[26]==({C:vscale(shift(vmul(y,vadd(y2,z2,-1)),(0,-2)),-1)}, {})
 assert matrix_sub(same[39][0],same[42][0])=={B:shift(vmul(z,vadd(y2,z2,-1)),(-2,0))}
 assert not vadd(same[39][1],same[42][1],-1)
 ids=[0,28,39,41]
 assert all(set(same[i][0])<={A,B,C}for i in ids)
 P=[decode(p)for p in D['same_minor_polynomials']]
 f=vmul(vadd(y,one,-1),vadd(z,one,-1))
 for k,(i,j)in enumerate(combinations(ids,2)):
  c=vadd(vmul(same[i][0][A],same[j][1]),vmul(same[j][0][A],same[i][1]),-1)
  assert shift(c,D['same_minor_denominators'][k])==vmul(f,P[k])
 G=vmul(vpow(z,5),vmul(vadd(z,one,-1),vadd(z2,one)))
 M=D['same_membership'];assert M['constant']==818820000==2**5*3**2*5**4*4549
 value={}
 for a,p in zip(M['A'],P):value=vadd(value,vmul(decode(a),p))
 assert value==vscale(G,M['constant']) and decode(M['goal'])==G
 Q=vmul(G,vadd(vadd(z2,z,-468),one,-1400))
 M=D['same_4549'];p=M['prime'];assert p==4549 and all(p%d for d in range(2,isqrt(p)+1))
 value={}
 for a,q in zip(M['A'],P):value=vadd(value,vmul(decode(a),q))
 assert not clean({e:int(a)%p for e,a in vadd(value,Q,-1).items()}) and decode(M['goal'])==Q
 assert M['discriminant']==1723==(468**2+4*1400)%p
 assert M['euler']==p-1==pow(1723,(p-1)//2,p)
 L,R=residual(D['same_opposite'],'same_opposite');assert not L
 assert R=={(1,):-10,(-1,):10}
 L,R=residual(D['cross_opposite'],'cross_opposite');assert not L
 assert R=={(1,):-8,(-1,):8}

 # All residuals here use seed {6,7}; keys are actual selected sets.
 # Equal scalars across the two binary rows: projections (1,x,x,z).
 cross={int(i):residual(c,'cross')for i,c in D['cross'].items()}
 x,z=var(2,0),var(2,1);x2,z2=vpow(x,2),vpow(z,2)
 assert cross[26]==({A:vscale(shift(vadd(z2,one,-1),(-2,-2)),-1)}, {})
 assert cross[44]==({A:shift(vmul(vadd(x2,one,-1),vadd(z2,one,-1)),(-2,0)),C:vscale(vadd(z2,one,-1),-1)}, {})
 q=vadd(vadd(vadd(vmul(x,z),x),z2),z,-2);q=vadd(q,one)
 factor=vmul(vmul(vadd(x,one,-1),vadd(x,z,-1)),vadd(z,one,-1))
 assert set(cross[27][0])<={A,C}
 assert cross[27][1]==shift(vmul(factor,q),(-1,-3))
 assert all(set(cross[i][0])<={A,C,J}for i in (10,12))
 c=vadd(vmul(cross[10][0][J],cross[12][1]),vmul(cross[12][0][J],cross[10][1]),-1)
 L,R=mapped_clear(c)
 octic=D['octic'];assert octic==[4,-11,60,-109,144,-109,60,-11,4]
 front=mul([2,-1,1],[1,-1,2])
 assert mul(R,mul(power([-1,1],4),power([1,1],4)))==scale(mul(L,mul(front,octic)),2)
 # Each {6,12} annihilator is a separate full cancellation. No unknown
 # from the {6,7} system is identified with a {6,12} unknown.
 cofactors=[]
 for cert in D['parametric']:
  assert cert['Q']==[6,12]
  allE=[(zz[1]+zz[2],zz[3])for v,d,weight in cert['rows']for idx,s,zz in profile(v,d,cert['Q'])]
  aa=max(0,max(-2*a for a,b in allE));bb=max(0,max(a for a,b in allE));cc=max(0,max(-b for a,b in allE))
  cache={}
  def cleared(e):
   if e not in cache:
    a,b=e
    assert 2*a+aa>=0 and bb-a>=0 and b+cc>=0
    cache[e]=scale(mul(mul(power([-1,1],2*a+aa),power([1,1],bb-a)),power([0,1],b+cc)),(-1)**(a%2))
   return cache[e]
  lhs={};rhs=[]
  for v,d,weight in cert['rows']:
   assert all(type(a)is int for a in weight) and weight==trim(weight)
   rhs=add(rhs,weight)
   for idx,s,zz in profile(v,d,cert['Q']):
    value=mul(weight,cleared((zz[1]+zz[2],zz[3])))
    for degree in degrees(s):
     a=1
     for k,h in enumerate(degree):a*=zz[k]**h
     key=(idx,s,degree);lhs[key]=add(lhs.get(key,[]),scale(value,a))
  assert all(not a for a in lhs.values())
  assert rhs==cert['rhs']
  assert rhs==scale(mul(mul(power([-1,1],2),power([1,1],cert['plus_power'])),cert['cofactor']),-1)
  cofactors.append(cert['cofactor'])
 assert [c['plus_power']for c in D['parametric']]==[2,3]
 value=[]
 for a,p in zip(D['cross_bezout']['A'],[octic]+cofactors):value=add(value,mul(a,p))
 assert value==[2**29] and D['cross_bezout']['constant']==2**29

 # These swaps generate the two repetition orbits and the y/z symmetry.
 def transform(images,g):
  a=0
  for j,v in enumerate(images):
   if g>>j&1:a^=v
  return a
 for images,want in [([1,2,5,8],[5,4,8,10]),([1,2,4,10],[4,5,10,8]),([2,1,8,4],[8,10,4,5])]:
  assert len({transform(images,g)for g in range(16)})==16
  assert {transform(images,g)for g in range(4,16)}==set(range(4,16))
  assert [transform(images,g)for g in E]==want
 print('PASS: selection-aware full quadratic-profile gaps and Laurent residuals; both repetition orbits;')
 print('      integer and characteristic-4549 memberships; nonsquare discriminant1723;')
 print('      two parametric annihilators and integer Bezout constant2^29.')
 print('      Scope: exactly three constant quotient values, all four marked masses>=2.')

if __name__=='__main__':check()
