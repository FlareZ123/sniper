"""Reproduce the three GF(64) o-polynomial tables used by the Hall certificate.
GF(64)=GF(2)[X]/(X^6+X+1). Formula source: Monzillo--Penttila--Siciliano,
arXiv:2305.03346, pp.12-13; kappa fixed by their Subiaco q-clan formula
in Classification of flocks of the quadratic cone in PG(3,64), p.10.
"""
from itertools import combinations
class GF:
 def __init__(self,m):
  self.q=1<<m
  def mul(a,b):
   z=0
   while b:
    if b&1:z^=a
    a<<=1;b>>=1
    if a&self.q:a^=67
   return z
  self.M=[[mul(a,b) for b in range(self.q)] for a in range(self.q)]
  self.inv=[0]+[self.M[a].index(1) for a in range(1,self.q)]
 def mul(self,a,b):return self.M[a][b]
 def div(self,a,b):
  assert b
  return self.M[a][self.inv[b]]
 def pow(self,a,b):
  z=1
  while b:
   if b&1:z=self.M[z][a]
   a=self.M[a][a];b>>=1
  return z

def hyperoval(F,D):
 mul=F.mul
 return all(mul(a[0],mul(b[1],c[2])^mul(b[2],c[1]))^mul(a[1],mul(b[0],c[2])^mul(b[2],c[0]))^mul(a[2],mul(b[0],c[1])^mul(b[1],c[0])) for a,b,c in combinations(D,3))
F=GF(6);q=64
m=F.mul;div=F.div;p=F.pow

def trace(x):
 s=0
 for _ in range(6):s^=x;x=m(x,x)
 assert s in (0,1);return s

d=next(x for x in range(2,q) if p(x,2)^x^1 and trace(F.inv[x])==1)
k=div(p(d,2)^p(d,5)^p(d,32),m(d,1^d^p(d,2)))
assert trace(k)==1
a=next(x for x in range(2,q) if not(p(x,2)^x^1))
sqrt=lambda x:p(x,32)
def sub1(t):
 num=m(p(d,2),p(t,4)^t^m(1^d^p(d,2),p(t,3)^p(t,2)))
 den=p(p(t,2)^m(d,t)^1,2)
 assert den
 return div(num,den)^sqrt(t)
def g(t):
 den1=p(d,2)^p(d,5)^sqrt(d)
 den2=p(p(t,2)^m(d,t)^1,2)
 num=m(p(d,4),p(t,4))^m(m(p(d,3),1^p(d,2)^p(d,4)),p(t,3))^m(m(p(d,3),1^p(d,2)),t)
 assert den1 and den2
 return div(num,m(den1,den2))^m(div(sqrt(d),den1),sqrt(t))
def sub2(t):
 return div(sub1(t)^m(m(k,a),g(t))^m(sqrt(a),sqrt(t)),1^m(k,a)^sqrt(a))
# Extension K^2, u^2=u+k
# Encode x+y*u as pair

def em(z,w):
 x,y=z;a,b=w
 return (m(x,a)^m(k,m(y,b)),m(x,b)^m(y,a)^m(y,b))
def ep(z,e):
 r=(1,0)
 while e:
  if e&1:r=em(r,z)
  z=em(z,z);e>>=1
 return r
def et(z):
 w=ep(z,64);res=(z[0]^w[0],z[1]^w[1]);assert res[1]==0
 return res[0]
beta=None
for x in range(q):
 for y in range(1,q):
  b=ep((x,y),63)
  if b!=(1,0) and ep(b,5)!=(1,0) and ep(b,13)!=(1,0):beta=b;break
 if beta is not None:break
assert ep(beta,65)==(1,0)
bq=ep(beta,64);tb=et(beta);mb=21
assert tb

def adelaide(t):
 bt=(m(beta[0],t)^bq[0],m(beta[1],t)^bq[1]);den=t^m(tb,sqrt(t))^1
 assert den
 return m(div(et(ep(beta,mb)),tb),t^1)^div(et(ep(bt,mb)),m(tb,p(den,mb-1)))^sqrt(t)
print('d,k,a,beta',d,k,a,beta)
for name,fn in [('Sub1',sub1),('Sub2',sub2),('Adelaide',adelaide)]:
 vals=[fn(t) for t in range(q)]
 D=[(1,t,vals[t]) for t in range(q)]+[(0,1,0),(0,0,1)]
 print(name,'f0,f1',vals[:2], 'hyperoval',hyperoval(F,D),'values',vals)
 assert vals[0]==0 and vals[1]==1 and hyperoval(F,D)
