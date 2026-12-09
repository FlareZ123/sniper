# Independent reciprocal-invariant calculation for four-club candidate.
from sympy.polys.rings import ring
from sympy.polys.domains import GF
from itertools import permutations
from functools import lru_cache
R,b,u=ring('b,u',GF(2));Z=R.zero;O=R.one
j0=b**6+b**4+b*b*u*u+b*b+1
@lru_cache(None)
def den(d):return b**d[0]*u**d[1]*j0**d[2]
class E:
 def __init__(self,x=0,y=0,d=(0,0,0)):self.x=R(x);self.y=R(y);self.d=d if self.x or self.y else (0,0,0)
 @staticmethod
 def cv(x):return x if isinstance(x,E) else E(x)
 def __add__(self,q):
  q=E.cv(q);d=tuple(max(a,b) for a,b in zip(self.d,q.d));p=den(tuple(a-b for a,b in zip(d,self.d)));v=den(tuple(a-b for a,b in zip(d,q.d)));return E(self.x*p+q.x*v,self.y*p+q.y*v,d)
 __radd__=__add__
 def __mul__(self,q):
  q=E.cv(q);a,c=self.x,self.y;d,e=q.x,q.y;return E(a*d+c*e,a*e+c*d+u*c*e,tuple(a+b for a,b in zip(self.d,q.d)))
 __rmul__=__mul__
 def __pow__(self,n):
  v=E(1);a=self
  while n:
   if n&1:v=v*a
   a=a*a;n//=2
  return v
 def __eq__(self,q):
  t=self+q;return not(t.x or t.y)
 def __repr__(self):return f'({self.x})+r*({self.y}) / {self.d}'
 def strip(self):
  x,y=self.x,self.y;d=list(self.d)
  for i,f in enumerate((b,u,j0)):
   while d[i]:
    xx,rx=x.div(f);yy,ry=y.div(f)
    if rx or ry:break
    x,y=xx,yy;d[i]-=1
  return E(x,y,tuple(d))
r=E(0,1);bb=E(b);uu=E(u)
assert r*r+uu*r+1==0
x=E(0,1,(1,0,0));y=E(b*b*u,b*b);C=bb+bb**3*x+y
assert C==E(b+b*b*u)
def leads(A,B,C,D,n):
 h=[E(1)]
 for k in range(1,n):h.append(sum((v*h[k-j] for j,v in [(1,A),(3,B),(7,C),(15,D)] if k>=j),E()).strip())
 return [sum((h[j] for j in range(k+1) if j&k==j),E()).strip() for k in range(n)]
H=leads(E(1),bb,C,E(),16)
# Candidate v,w independently obtained by Cramer's rule, then verified against both equations.
v=E(b**3*u+b*b+1,b**3*u*u+b**3+b*b*u+b+u,(5,1,0));w=E(b**5*u**3+b**4*u*u+b**4+b**3*u+b*b*u*u+b*b,b**5*u*u+b**5+b**4*u+b**3+b*b*u,(0,1,0))
assert bb*y*y*v+x*x*w==H[11] and bb**4*y*v+x*w==H[13]
P=(v*w+H[9]).strip();assert not P.y
assert P.x==b**5*u**3+(b**6+b**4)*u**2+(b**5+b)*u+b**6+b**4+b*b+1 and P.d==(3,2,0)
def prod(xs):
 v=E(1)
 for x in xs:v=v*x
 return v
# Literal determinant, no formula from A16.
def minor(d,e,indices):
 M=[[E() if i==j else (d[j-i] if i<j else e[i-j])**(1<<min(i,j)) for j in indices] for i in indices]
 return sum((prod(M[i][p[i]] for i in range(len(M))) for p in permutations(range(len(M))) if all(i!=j for i,j in enumerate(p))),E()).strip()
D=(minor([E(),E(1),x,v],[E(),bb,y,w],range(4))+H[15]).strip();assert not D.y
Dsimple=E(b**5*u*u+b*b*u+b)
assert (D+Dsimple).strip()==(P*E(b*b)).strip()
D=Dsimple
H=leads(E(1),bb,C,D,32)
a,B,c,d=bb*w*w,v*v,y**5,x**5
J=(a*d+B*c).strip();assert J==E(j0,0,(0,1,0))
invJ=E(u,0,(0,0,1));p=((H[19]*d+B*H[21])*invJ).strip();q=((a*H[21]+c*H[19])*invJ).strip()
assert a*p+B*q==H[19] and c*p+d*q==H[21]
G=(minor([E(),E(1),x,v,p],[E(),bb,y,w,q],range(5))+H[31]).strip();assert not G.y
assert G.d==(5,4,2)
pp_rat,qq_rat=p,q
# Additional independent 3-column pseudo-remainder certificate: clear only b powers.
Rb,Bb=ring('b',GF(2));Ru,U=ring('u',Rb)
def to_nested(q):
 return Ru.from_dict({(j,):Rb.from_dict({(i,):a for (i,jj),a in q.terms() if jj==j}) for j in range(q.degree(u)+1)})
P0=to_nested(P.x)
def strip_b(p):
 if not p:return p
 minb=min(i for q in p.values() for (i,) in q)
 p=Ru.from_dict({j:q.exquo(Bb**minb) for j,q in p.items()})
 while p and all(not q.div(Bb+1)[1] for q in p.values()):
  p=Ru.from_dict({j:q.exquo(Bb+1) for j,q in p.items()})
 return p
def prem(f):
 while f and f.degree()>=3:
  f=strip_b(f*P0.LC+P0*Ru.ground_new(f.LC)*U**(f.degree()-3))
 return f
for name,F in [('J',J.x),('G',G.x)]:
 f=prem(to_nested(F));cols=[prem(f*U**j) for j in range(3)]
 if name=='G':
  expected=Ru.from_dict({(0,):sum(Bb**i for i in [22,20,18,16,14,10,4,2,0]),(1,):sum(Bb**i for i in [15,11,7]),(2,):sum(Bb**i for i in [22,20,10,4,2])})
  assert f==expected
 det=Rb.zero
 for p in permutations(range(3)):
  term=Rb.one
  for i,j in enumerate(p):term*=cols[j].get((i,),Rb.zero)
  det+=term
 fac=[];tmp=det
 for f in [Bb,Bb+1,Bb**2+Bb+1,Bb**3+Bb+1,Bb**6+Bb**5+Bb**2+Bb+1]:
  k=0
  while True:
   q,rr=tmp.div(f)
   if rr:break
   tmp=q;k+=1
  fac.append(k)
 assert fac==([5,2,4,0,0] if name=='J' else [27,0,8,2,2]) and tmp==Rb.one
 print(name,'3x3 factors',fac,'PASS',flush=True)
# Specialize the invariant equations in the smallest coefficient fields, then
# compute monic Euclidean gcd, and prove that each is linear or a power thereof.
def mulbit(a,b):
 c=0
 while b:
  if b&1:c^=a
  b>>=1;a<<=1
 return c
def rembit(a,m):
 while a and a.bit_length()>=m.bit_length():a^=m<<(a.bit_length()-m.bit_length())
 return a
class F2:
 def __init__(self,m):
  self.m=m;self.Q=1<<(m.bit_length()-1)
  assert all(rembit(m,p) for d in range(1,(m.bit_length()-1)//2+1) for p in range(1<<d,1<<(d+1)))
 def mul(self,a,b):return rembit(mulbit(a,b),self.m)
 def pow(self,a,n):
  z=1
  while n:
   if n&1:z=self.mul(z,a)
   a=self.mul(a,a);n//=2
  return z
 def inv(self,a):assert a;return self.pow(a,self.Q-2)
 def evalb(self,q,a=2):
  return __import__('functools').reduce(int.__xor__,(self.pow(a,i) for (i,),v in q.items()),0)
 def trim(self,p):
  p=list(p)
  while p and not p[-1]:p.pop()
  return p
 def spec(self,p,a=2):
  return self.trim(self.evalb(p.get((j,),Rb.zero),a) for j in range(p.degree()+1))
 def rem(self,p,q):
  p=self.trim(p);assert q
  while len(p)>=len(q):
   x=self.mul(p[-1],self.inv(q[-1]));d=len(p)-len(q)
   for j,a in enumerate(q):p[j+d]^=self.mul(x,a)
   p=self.trim(p)
  return p
 def gcd(self,p,q):
  while q:p,q=q,self.rem(p,q)
  return [self.mul(x,self.inv(p[-1])) for x in p]
 def eval(self,p,x):
  v=0
  for a in reversed(p):v=self.mul(v,x)^a
  return v
for mod in [7,11,103]:
 f=F2(mod);pp=f.spec(P0);jj=f.spec(to_nested(J.x));gg=f.spec(to_nested(G.x));jg=f.gcd(pp,jj);gg=f.gcd(pp,gg)
 assert (jg,gg)=={7:([2,0,1],[2,0,1]),11:([1],[6,1]),103:([1],[43,1])}[mod]
 print('mod',mod,'gcd J',jg,'gcd G',gg,'PASS',flush=True)
# Endgame in quotient GF(2)[b]/f [r]/(r^2+u*r+1), not a root census.
class Quad:
 def __init__(self,f,u):self.f=f;self.u=u
 def q(self,a):return a if isinstance(a,tuple) else (a,0)
 def add(self,a,b):a,b=self.q(a),self.q(b);return (a[0]^b[0],a[1]^b[1])
 def mul(self,a,b):
  a,b=self.q(a),self.q(b);M=self.f.mul;c=M(a[1],b[1]);return (M(a[0],b[0])^c,M(a[0],b[1])^M(a[1],b[0])^M(self.u,c))
 def pow(self,a,n):
  v=(1,0);a=self.q(a)
  while n:
   if n&1:v=self.mul(v,a)
   a=self.mul(a,a);n//=2
  return v
 def inv(self,a):
  a=self.q(a);M=self.f.mul;norm=M(a[0],a[0])^M(self.u,M(a[0],a[1]))^M(a[1],a[1]);iv=self.f.inv(norm);ans=(M(a[0]^M(self.u,a[1]),iv),M(a[1],iv));assert self.mul(ans,a)==(1,0);return ans
 def div(self,a,b):return self.mul(a,self.inv(b))
 def det(self,d,e,ix):
  D=(0,0)
  for p in permutations(ix):
   t=(1,0)
   for i,j in zip(ix,p):
    if i==j:t=(0,0);break
    t=self.mul(t,self.pow(d[j-i] if i<j else e[i-j],2**min(i,j)))
   D=self.add(D,t)
  return D
 def leads(self,A,B,C,D,n):
  H=[(1,0)]+[(0,0)]*(n-1)
  for i in range(1,n):
   for j,v in [(1,A),(3,B),(7,C),(15,D)]:
    if i>=j:H[i]=self.add(H[i],self.mul(v,H[i-j]))
  return [__import__('functools').reduce(self.add,(H[j] for j in range(k+1) if j&k==j),(0,0)) for k in range(n)]
 def eval(self,g):
  # g rational expression over b,u,r (explicit denominators)
  a=lambda p:__import__('functools').reduce(int.__xor__,(self.f.mul(self.f.pow(2,i),self.f.pow(self.u,j)) for (i,j) in p),0)
  return self.div((a(g.x),a(g.y)),(a(den(g.d)),0))
for mod,uv in [(7,3),(11,6),(103,43)]:
 f=F2(mod);Q=Quad(f,uv);add,mul,pw,inv=Q.add,Q.mul,Q.pow,Q.inv
 bb=(2,0);xx,yy,cc,vv,ww,dd=map(Q.eval,[x,y,C,v,w,D]);H=Q.leads(1,bb,cc,dd,64);di=[(0,0),(1,0),xx,vv];ei=[(0,0),bb,yy,ww]
 print('quotient',mod,'x,y,C,v,w,D',xx,yy,cc,vv,ww,dd,flush=True)
 if mod==7:
  # For one triple equation at j=4, coefficients equal and are units.
  a=mul(bb,pw(ww,2));b0=pw(vv,2);print('singular coeff',a,b0,'rhs',H[19],'pair',H[17],flush=True)
  assert a==b0 and mul(a,inv(a))==(1,0) and H[19]==(0,0) and H[17]==(1,0)
  di.append((1,0));ei.append((1,0))
 else:
  pp,qq=map(Q.eval,[pp_rat,qq_rat]);di.append(pp);ei.append(qq)
  # Any pair of triple equations with unit determinant suffices; find first.
  rows=[]
  for i in range(1,5):rows.append((mul(ei[i],pw(ei[5-i],1<<i)),mul(di[i],pw(di[5-i],1<<i)),H[1+(1<<i)+32]))
  for i,j in __import__('itertools').combinations(range(4),2):
   a,B,h=rows[i];c,d,k=rows[j];j0=add(mul(a,d),mul(B,c))
   try:ij=inv(j0)
   except AssertionError:continue
   ss=mul(add(mul(h,d),mul(B,k)),ij);tt=mul(add(mul(a,k),mul(c,h)),ij);print('unit triple system',i+1,j+1,'det',j0,'inv',ij,'s,t',ss,tt,flush=True);break
  else:raise AssertionError('no unit system')
  di.append(ss);ei.append(tt)
  assert all(add(mul(a,ss),mul(B,tt))==h for a,B,h in rows)
 ix=list(range(len(di)));wt=(1<<len(ix))-1;de=Q.det(di,ei,ix);print('det',de,'H',H[wt],flush=True)
 assert de[1]==H[wt][1]==0 and de[0]!=H[wt][0]
 print('difference unit',inv(add(de,H[wt])),flush=True)

# Explicit rank-six witness in GF(64).
f=F2(67); aa=[1,1,55,7,61,25]; count=[0]*64
for z in range(1,64):
 val=__import__('functools').reduce(int.__xor__,(f.mul(a,f.pow(z,1<<j)) for j,a in enumerate(aa)),0)
 count[f.mul(val,f.inv(z))]+=1
assert count[0]==15 and count.count(1)==48 and count.count(0)==15
print('PASS: independent invariant elimination, all-extension quotient contradictions, GF64 witness')
