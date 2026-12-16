"""Exact integer certificates for the balanced bad-cross mass-p exclusion.

Run with Python 3 and assertions enabled, beside balanced_badcross135.json.
Only the standard library is used.  This verifies full binary profile gaps,
Laurent identities (including a zero exceptional scalar), three polynomial
annihilators on the exact conic, and integer Bezout constants 1512 and 24.
The actual-position Fourier and formal-slice reductions are proved in the
companion manuscript; this is not a census of odd labels or prime fields.
"""
from collections import defaultdict
from itertools import product
from pathlib import Path
import json

E=(4,5,8,14)
U=tuple(g for g in range(4,16) if g not in E)
CAP=(2,2,2,2)

def hit(w,g): return (w&g).bit_count()%2
def clean(a): return {k:v for k,v in a.items() if v}

def trim(p):
 p=list(p)
 while p and p[-1]==0:p.pop()
 return p
def add(p,q):
 a=[0]*max(len(p),len(q))
 for i,v in enumerate(p):a[i]+=v
 for i,v in enumerate(q):a[i]+=v
 return trim(a)
def scale(p,c):return trim([c*v for v in p])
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

def vadd(p,q,c=1):
 a=dict(p)
 for e,v in q.items():a[e]=a.get(e,0)+c*v
 return clean(a)
def vmul(p,q):
 a=defaultdict(int)
 for e,v in p.items():
  for f,w in q.items():a[tuple(i+j for i,j in zip(e,f))]+=v*w
 return clean(a)
def variable(n,j):return {tuple(int(i==j) for i in range(n)):1}
def constant(n,c):return {(0,)*n:c} if c else {}

def profile(v,d,Q0,top):
 assert 0<=v<16 and len(d)==4
 assert all(-c<=a<=c+1 for a,c in zip(d,CAP))
 Q=set(Q0)^set(g for g in U if hit(v,g))
 assert len(Q)+sum(d)==3
 gaps=[sum(hit(w,g)*(1-2*int(g in Q)) for g in U)
       +sum(hit(w,g)*(1-2*a) for g,a in zip(E,d)) for w in range(16)]
 assert min(gaps)==0
 out=[]
 for w,G in enumerate(gaps):
  if G:continue
  z=tuple(1-a if hit(w,g) else a for g,a in zip(E,d));s=sum(z)
  assert s<=top
  if s>=-1:out.append((v^w,s,z,w))
 return out

def degrees(s):
 return [a for a in product(range(s+2),repeat=3) if sum(a)<=s+1]

def verify_laurent(c,outlier=False):
 L=defaultdict(int);R=defaultdict(int)
 for row in c['rows']:
  if outlier:
   v,d,b,a,e=row;j=c['j']
   assert b in (0,1) and 0<=2+d[j]-b<=4 and e[3]>=0
  else:v,d,a,e=row
  R[tuple(e)]+=a
  for idx,s,z,w in profile(v,d,c['Q'],0):
   bp=b^hit(w,E[j]) if outlier else 0
   if outlier:assert 0<=2+z[j]-bp<=4
   for degree in degrees(s):
    coefficient=1
    for k,h in enumerate(degree):coefficient*=z[k]**h
    if not coefficient:continue
    ex=tuple(e[k]+z[k+1]for k in range(3))
    if outlier:ex=ex+(e[3]+bp,)
    L[idx,s,degree,ex]+=a*coefficient
   if outlier and s==0 and bp:
    ex=tuple(e[k]+z[k+1]for k in range(3))+(e[3],)
    L[idx,'exception',ex]+=a
 assert not clean(L),clean(L)
 rhs={tuple(e):a for e,a in c['rhs']}
 assert clean(R)==rhs,(clean(R),rhs)
 return rhs

def check():
 data=json.loads(Path(__file__).with_suffix('.json').read_text())
 assert data['schema']==2 and tuple(data['E'])==E and tuple(data['cap'])==CAP
 x,y,z=[variable(3,j)for j in range(3)];one=constant(3,1)
 F1=vadd(vadd(vadd(vmul(vadd(x,y,-1),vadd(x,z,-1)),x,-1),y),z)
 inner=vadd(vadd(vadd(vmul(vadd(x,y,-1),vadd(x,z,-1)),y,-1),z,-1),one)
 F2={e:-a for e,a in vmul(vadd(x,one,-1),inner).items()}
 assert [verify_laurent(c)for c in data['pure']]==[F1,F2]
 x,y,z,r=[variable(4,j)for j in range(4)];one=constant(4,1)
 G=vmul(vadd(r,one,-1),vadd(x,one,-1))
 F1_4=vadd(vadd(vadd(vmul(vadd(x,y,-1),vadd(x,z,-1)),x,-1),y),z)
 H=vmul(vadd(r,one,-1),vadd(vadd(x,z,-1),one,-1))
 assert [verify_laurent(c,True)for c in data['outliers']]==[G,F1_4,G,H]
 assert [c['j']for c in data['outliers']]==[0,0,2,2]

 # Exact scalar conic: x=N/D, y=Y/D, z=-1/D.
 # On its genuine nonzero locus N,Y,D are units.  Multiplication by
 # L=N^2 Y^2 D^3 clears every Laurent denominator used below.
 N=[-1,1,2];Y=[0,0,2];D=[-1,-1,2]
 cache={}
 def monomial(e):
  if e not in cache:
   a,b,c=e
   assert a+2>=0 and b+2>=0 and 3-a-b-c>=0
   cache[e]=scale(mul(mul(power(N,a+2),power(Y,b+2)),power(D,3-a-b-c)),(-1)**(c%2))
  return cache[e]
 cofactors=[]
 F=data['sextic'];assert F==[-2,1,16,-12,-32,4,16]
 for cert in data['univariate']:
  L={};R=[]
  for v,d,weight in cert['rows']:
   assert weight==trim(weight) and all(type(a) is int for a in weight)
   R=add(R,weight)
   for idx,s,z,w in profile(v,d,cert['Q'],1):
    value=mul(weight,monomial(tuple(z[1:])))
    for degree in degrees(s):
     coefficient=1
     for k,h in enumerate(degree):coefficient*=z[k]**h
     key=(idx,s,degree)
     L[key]=add(L.get(key,[]),scale(value,coefficient))
  assert all(not p for p in L.values()),L
  assert R==cert['rhs']
  assert R==scale(mul(mul([0,0,1],F),cert['cofactor']),cert['content'])
  cofactors.append(cert['cofactor'])
 assert [c['content']for c in data['univariate']]==[24,24,4]
 assert [len(p)-1 for p in cofactors]==[9,8,18]

 # Sum A_i H_i=1512. Every RHS is a unit times t^2 F(t) H_i(t),
 # so F(t)=0 in characteristic p>=11. The source mass hypotheses
 # already force p>=11. Swapping the two same-row marked types sends
 # t to -t, forcing F(-t)=0. The final explicit identity equals 24.
 b=data['bezout'];A=b['A'];assert b['constant']==1512
 value=[]
 for a,f in zip(A,cofactors):value=add(value,mul(a,f))
 assert value==[1512] and 1512==2**3*3**3*7
 minusF=[v*((-1)**i)for i,v in enumerate(F)]
 assert add(mul(b['reflection_A'],F),mul(b['reflection_B'],minusF))==[24]
 assert b['reflection_constant']==24 and 24==2**3*3

 # Explicit family-B automorphism swapping the two within-row marks
 # and swapping the singleton marks. Basis images are e0,e1,e2,e3.
 images=(1,3,5,14)
 def transform(g):
  v=0
  for j,a in enumerate(images):
   if g>>j&1:v^=a
  return v
 assert len({transform(g)for g in range(16)})==16
 assert {transform(g)for g in range(4,16)}==set(range(4,16))
 assert tuple(transform(g)for g in E)==(5,4,14,8)
 images=(1,3,5,8)
 assert len({transform(g)for g in range(16)})==16
 assert {transform(g)for g in range(4,16)}==set(range(4,16))
 assert tuple(transform(g)for g in E)==(5,4,8,14)
 print('PASS: 17 pure-profile rows; 25 outlier rows; 99 conic-profile rows;')
 print('      three exact integer polynomial annihilators; Bezout constants1512,24;')
 print('      family-B symmetry. No prime or H-label census is used.')

if __name__=='__main__':check()
