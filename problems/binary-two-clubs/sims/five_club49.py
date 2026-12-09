"""Exact certificate of the weight-five Dickson principal-minor obstruction.
Python 3 only; no finite ambient-rank cutoff. See manuscript for low-order reductions.
Polynomials over F2 are encoded by bit masks. K = F2(b), R = K[r]/(r^2+t*r+1).
F and G are the corresponding finite coefficient field and quadratic field.
"""
from functools import lru_cache
from itertools import combinations

def mul(a,b):
 c=0
 while b:
  q=b&-b;c^=a<<(q.bit_length()-1);b^=q
 return c

def divmod2(a,b):
 assert b
 q=0
 while a and a.bit_length()>=b.bit_length():
  j=a.bit_length()-b.bit_length();q^=1<<j;a^=b<<j
 return q,a

def div(a,b):
 q,r=divmod2(a,b);assert not r;return q

def gcd(a,b):
 while b:a,b=b,divmod2(a,b)[1]
 return a

def pol(a,v='b'):
 return '+'.join('1' if i==0 else v if i==1 else f'{v}^{i}' for i in reversed(range(a.bit_length())) if a>>i&1) or '0'

class K:
 __slots__=('a','b')
 def __init__(self,a=0,b=1):
  if isinstance(a,K):self.a,self.b=a.a,a.b;return
  assert b
  g=gcd(a,b);self.a,self.b=div(a,g),div(b,g)
 def __add__(self,x):
  if isinstance(x,R):return NotImplemented
  x=K(x);return K(mul(self.a,x.b)^mul(x.a,self.b),mul(self.b,x.b))
 __radd__=__add__;__sub__=__add__;__rsub__=__add__
 def __mul__(self,x):
  if isinstance(x,R):return NotImplemented
  x=K(x);return K(mul(self.a,x.a),mul(self.b,x.b))
 __rmul__=__mul__
 def __truediv__(self,x):
  if isinstance(x,R):return NotImplemented
  x=K(x);return K(mul(self.a,x.b),mul(self.b,x.a))
 def __rtruediv__(self,x):return K(x)/self
 def __pow__(self,p):
  if p<0:return (1/self)**(-p)
  r=K(1);a=self
  while p:
   if p&1:r=r*a
   a=a*a;p>>=1
  return r
 def __bool__(self):return self.a!=0
 def __eq__(self,x):
  if isinstance(x,R):return NotImplemented
  x=K(x);return self.a==x.a and self.b==x.b
 def __repr__(self):return pol(self.a) if self.b==1 else '('+pol(self.a)+')/('+pol(self.b)+')'

class R:
 __slots__=('a','b')
 def __init__(self,a=0,b=0):
  if isinstance(a,R):self.a,self.b=a.a,a.b;return
  self.a,self.b=K(a),K(b)
 def __add__(self,x):
  x=R(x);return R(self.a+x.a,self.b+x.b)
 __radd__=__add__;__sub__=__add__;__rsub__=__add__
 def __mul__(self,x):
  x=R(x);d=self.b*x.b;return R(self.a*x.a+d,self.a*x.b+self.b*x.a+d*t)
 __rmul__=__mul__
 def norm(self):return self.a*self.a+self.a*self.b*t+self.b*self.b
 def conj(self):return R(self.a+self.b*t,self.b)
 def __truediv__(self,x):
  x=R(x);n=x.norm();assert n;return self*x.conj()*R(1/n)
 def __rtruediv__(self,x):return R(x)/self
 def __pow__(self,p):
  if p<0:return (1/self)**(-p)
  z=R(1);a=self
  while p:
   if p&1:z=z*a
   a=a*a;p>>=1
  return z
 def __bool__(self):return bool(self.a) or bool(self.b)
 def __eq__(self,x):
  x=R(x);return self.a==x.a and self.b==x.b
 def __repr__(self):return f'[{self.a}, {self.b}]'


b=K(2);t=1+b**-2

MOD=0;DEG=0;TAU=None
class F:
 __slots__=('a',)
 def __init__(self,a=0):
  if isinstance(a,F):self.a=a.a;return
  assert isinstance(a,int),repr(a);self.a=divmod2(a,MOD)[1]
 def __add__(self,x):
  if isinstance(x,G):return NotImplemented
  return F(self.a^F(x).a)
 __radd__=__add__;__sub__=__add__;__rsub__=__add__
 def __mul__(self,x):
  if isinstance(x,G):return NotImplemented
  return F(mul(self.a,F(x).a))
 __rmul__=__mul__
 def __pow__(self,p):
  if p<0:return (1/self)**(-p)
  r=F(1);a=self
  while p:
   if p&1:r=r*a
   a=a*a;p>>=1
  return r
 def __truediv__(self,x):
  if isinstance(x,G):return NotImplemented
  x=F(x);assert x;return self*x**((1<<DEG)-2)
 def __rtruediv__(self,x):return F(x)/self
 def __bool__(self):return self.a!=0
 def __eq__(self,x):
  if isinstance(x,G):return NotImplemented
  return self.a==F(x).a
 def __repr__(self):return str(self.a)
class G:
 __slots__=('a','b')
 def __init__(self,a=0,b=0):
  if isinstance(a,G):self.a,self.b=a.a,a.b;return
  self.a,self.b=F(a),F(b)
 def __add__(self,x):
  x=G(x);return G(self.a+x.a,self.b+x.b)
 __radd__=__add__;__sub__=__add__;__rsub__=__add__
 def __mul__(self,x):
  x=G(x);d=self.b*x.b;return G(self.a*x.a+d,self.a*x.b+self.b*x.a+d*TAU)
 __rmul__=__mul__
 def __pow__(self,p):
  if p<0:return (1/self)**(-p)
  z=G(1);a=self
  while p:
   if p&1:z=z*a
   a=a*a;p>>=1
  return z
 def norm(self):return self.a*self.a+self.a*self.b*TAU+self.b*self.b
 def __truediv__(self,x):
  x=G(x);n=x.norm();assert n;return self*G(x.a+x.b*TAU,x.b)*G(1/n)
 def __rtruediv__(self,x):return G(x)/self
 def __bool__(self):return bool(self.a) or bool(self.b)
 def __eq__(self,x):
  x=G(x);return self.a==x.a and self.b==x.b
 def __repr__(self):return f'({self.a},{self.b})'

def fields(mod):
 global MOD,DEG,TAU
 MOD=mod;DEG=mod.bit_length()-1
 assert all(divmod2(mod,p)[1] for d in range(1,DEG//2+1) for p in range(1<<d,1<<(d+1)))
 b=F(2);TAU=1+b**-2
 roots=[F(i) for i in range(1<<DEG) if F(i)**2+TAU*F(i)+1==0]
 print('mod',mod,'degree',DEG,'tau',TAU,'roots',roots,flush=True)
 if roots:
  assert len(roots)==2;return [(b,r) for r in roots]
 return [(G(b),G(0,1)),(G(b),G(TAU,1))]

def series(A,B,C,D,E,limit,shift=False):
 cls=type(next(x for x in (A,B,C,D,E) if not isinstance(x,int)))
 A,B,C,D,E=map(cls,(A,B,C,D,E));c=[cls(1)]
 for k in range(1,limit+1):c.append(sum((coef*c[k-j] for j,coef in ((1,A),(3,B),(7,C),(15,D),(31,E)) if k>=j),cls(0)))
 if not shift:return c
 h=[]
 for k in range(limit+1):
  val=cls(0);j=k
  while True:
   val+=c[j]
   if not j:break
   j=(j-1)&k
  h.append(val)
 return h

def matrix(ds,es):
 n=len(ds)+1;cls=type(next(x for x in ds+es if not isinstance(x,int)));ds,es=list(map(cls,ds)),list(map(cls,es))
 return [[cls(0) if i==j else ds[j-i-1]**(2**i) if i<j else es[i-j-1]**(2**j) for j in range(n)] for i in range(n)]

def det(M,S=None):
 if S is None:S=list(range(len(M)))
 cls=type(M[0][0]);k=len(S);v=[cls(0) for _ in range(1<<k)];v[0]=cls(1)
 for mask in range(1<<k):
  i=mask.bit_count()
  if i==k or not v[mask]:continue
  for j in range(k):
   if not (mask>>j&1) and M[S[i]][S[j]]:v[mask|1<<j]+=v[mask]*M[S[i]][S[j]]
 return v[-1]

def check(ds,es,h):
 M=matrix(ds,es);return [(k,det(M,[i for i in range(len(M)) if k>>i&1])+h[k]) for k in range(1,1<<len(M)) if det(M,[i for i in range(len(M)) if k>>i&1])+h[k]]

def linear_rows(ds,es,h):
 j=len(ds)+1;cls=type(next(x for x in ds+es if not isinstance(x,int)));prod=h[1+(1<<j)];rs=[]
 mats=[matrix(ds+[cls(p)],es+[cls(q)]) for p,q in ((0,0),(1,0),(0,1),(1,1))]
 for k in range((1<<j)+1,1<<(j+1),2):
  S=[i for i in range(j+1) if k>>i&1];c,p,q,u=[det(M,S) for M in mats];p+=c;q+=c;u+=p+q+c;rs.append((k,p,q,h[k]+c+u*prod))
 return rs

def step(ds,es,h):
 j=len(ds)+1;rs=linear_rows(ds,es,h);first=None
 for k,a,b,c in rs:
  if not a and not b:
   if c:print('contradiction at minor',k,'0!=',c,flush=True);return None
   continue
  if first is None:first=(k,a,b,c);continue
  k0,d,e,f=first;D=a*e+b*d
  if D:
   P=(c*e+b*f)/D;Q=(a*f+c*d)/D
   bad=[(k2,a2*P+b2*Q+c2) for k2,a2,b2,c2 in rs if a2*P+b2*Q+c2]
   print('j',j,'solve',k0,k,'den',D,'P,Q',P,Q,'prod resid',P*Q+h[1+(1<<j)],'linear residuals',bad,flush=True)
   if bad or P*Q!=h[1+(1<<j)]:return None
   return P,Q
  if a*f+c*d or b*f+c*e:print('singular incompatible',k0,k,first,(k,a,b,c),flush=True);return None
 print('rank<=1 at j',j,'first',first,'product',h[1+(1<<j)],flush=True);return 'rank1',first

def setup(A,B,C,D,E,ds,es,limit=127,cls=K):
 A,B,C,D,E=map(cls,(A,B,C,D,E));ds=list(map(cls,ds));es=list(map(cls,es))
 h=series(A,B,C,D,E,limit,bool(A))
 assert not check(ds,es,h),(A,B,C,D,E,ds,es)
 return h,ds,es

def row_at(ds,es,h,k):
 return next((p,q,c) for kk,p,q,c in linear_rows(ds,es,h) if kk==k)

def solve_at(ds,es,h,k,l):
 a,b,c=row_at(ds,es,h,k);d,e,f=row_at(ds,es,h,l);den=a*e+b*d
 assert den
 return (c*e+b*f)/den,(a*f+c*d)/den,den

def resid(ds,es,h,k,P,Q):
 a,b,c=row_at(ds,es,h,k);return a*P+b*Q+c

def residual_det(ds,es,h,k):
 M=matrix(ds,es);return det(M,[i for i in range(len(M)) if k>>i&1])+h[k]

def exceptional():
 global t
 # A=0, B=1: after low reductions, rows 2,4 coincide even with unknown d5,e5.
 h=series(K(0),K(1),K(0),K(1),b,127);ds=list(map(K,[1,0,1,0]));es=ds[:]
 M=matrix(ds+[K(0)],es+[K(0)]);assert M[2]==M[4] and h[63]==1
 # A=B=0, C=1: minor 23 forces D=0; minor 31 then forces E=0.
 h,ds,es=setup(0,0,1,0,0,[1,0,0,1],[0,1,0,0]);assert residual_det(ds,es,h,31)==0
 # A=B=C=0, D=1, E=b !=0. First four form oriented 4-cycle.
 h,ds,es=setup(0,0,0,1,b,[1,0,0,b],[0,0,1,0]);P,Q,den=solve_at(ds,es,h,35,45)
 assert den==b*b and (P,Q)==(K(1),K(0)) and resid(ds,es,h,47,P,Q)==b*b
 h,ds,es=setup(0,0,0,1,b,[1,0,0,0],[0,0,1,b]);assert row_at(ds,es,h,45)==(K(1),K(0),K(1)) and row_at(ds,es,h,47)==(b*b,K(0),K(0))
 # A=1,b=0,c=1,d=1: low reductions force E=0 from minor 31.
 h,ds,es=setup(1,0,1,1,0,[1,0,1,1],[0,1,1,0]);assert residual_det(ds,es,h,31)==0
 # A=1,b!=0,r=1, hence b=c=d=1 and E=1.
 h,ds,es=setup(1,1,1,1,1,[1,1,1,1],[1,1,1,1]);assert row_at(ds,es,h,63)==(K(0),K(0),K(1))
 # A=1,b!=0, branch I, b!=1. E=b^15.
 h,ds,es=setup(1,b,b**3,b**7,b**15,[1,1,1,1],[b,b,b,b]);P,Q,den=solve_at(ds,es,h,35,37)
 assert den==b**5+b**3 and (P,Q)==(K(1),b) and resid(ds,es,h,63,P,Q)==b**31
 # A=1,B=C=0,D=b !=0. Minor 35 gives Q=0, pair 33 forces E=b.
 # Pair 17 and minor 31 give x=b^-1,y=b^2.
 h,ds,es=setup(1,0,0,b,b,[1,0,0,b**-1],[0,0,b,b*b]);P,Q,den=solve_at(ds,es,h,35,45)
 assert den==b**3 and (P,Q)==(b**-2,K(0)) and resid(ds,es,h,47,P,Q)==b**3+b
 # Therefore b=1. Extend through indices 6,7 (n>=9).
 h,ds,es=setup(1,0,0,1,1,[1,0,0,1,1],[0,0,1,1,0],255);P,Q,den=solve_at(ds,es,h,67,73)
 assert den==1 and (P,Q)==(K(0),K(0));ds+=[P];es+=[Q];assert not check(ds,es,h)
 P,Q,den=solve_at(ds,es,h,135,137);assert den==1 and (P,Q)==(K(0),K(1)) and resid(ds,es,h,255,P,Q)==1
 # A=1,B=C=D=0: oriented 5-cycle, up-step 1 or 2 after transpose.
 # Pair 33 and minor 63 for next coefficients P,Q yield r=bP,
 # Q=b^2/r or b^4/r; r+r^-1=b^-1 or b^-3 respectively.
 for j in (1,2):
  t=b**(-1 if j==1 else -3);r=R(0,1);E=R(b if j==1 else b**3)
  h,ds,es=setup(1,0,0,0,E,[1,0,0,0] if j==1 else [0,1,0,0],[0,0,0,b] if j==1 else [0,0,b,0],cls=R)
  a,c,rhs=row_at(ds,es,h,63)
  assert (a,c,rhs)==((R(b**3),R(1),R(b)) if j==1 else (R(b**7),R(b*b),R(b**3)))
  P=r/R(b);Q=(R(b*b) if j==1 else R(b**4))/r
  assert P*Q==h[33] and a*P+c*Q==rhs
  ds+=[P];es+=[Q];assert not check(ds,es,h)
  P,Q,den=solve_at(ds,es,h,67 if j==1 else 73,93 if j==1 else 85)
  assert den.norm()==(b**6 if j==1 else b**18)
  assert P*Q+h[65]==E
 print('Exceptional cases and branch I: PASS (max minor 255)',flush=True)

def b2_entries(B,r,root_of_7=False):
 C=B*B+B+1;D=B**5+B*B+1;a=r/B;q=B*B/r
 v=(B+1)*B**-3+(B*B+B+1)*B**-5*r
 w=B**5+B**3+B+1+(B**4+B**3+B*B)*r
 if root_of_7:x=y=type(B)(1)
 else:
  x=(B**4+B*B+B+1)*B**-10+(B**7+B**6+B**5+B**4+B**3+B+1)*B**-12*r
  y=B**10+B**7+B**6+B**3+B*B+B+(B**10+B**9+B**8+B**7+B**6+B**4+B**3)*r
 return C,D,[type(B)(1),a,v,x],[B,q,w,y]

def branch_ii():
 global t
 t=1+b**-2;r=R(0,1);B=R(b);C,D,ds,es=b2_entries(B,r)
 h0=series(R(1),B,C,D,R(0),127,True);E=residual_det(ds,es,h0,31)
 assert E==R(b*(b**3+b+1)*(b**6+b**5+b*b+b+1))
 h=series(R(1),B,C,D,E,127,True);assert not check(ds,es,h)
 P,Q,den=solve_at(ds,es,h,35,37)
 assert den==R((b+1)**2*(b**5+b*b+1)**2)
 f=mul(mul(143,213),253)
 assert f==(1<<21)^(1<<18)^(1<<16)^(1<<10)^(1<<9)^(1<<8)^(1<<2)^3
 assert resid(ds,es,h,63,P,Q)==R(K(f))
 print('Branch II generic: E and denominator and degree-21 obstruction identities PASS',flush=True)
 for mod in (7,37,143,213,253):
  for B,r in fields(mod):
   C,D,ds,es=b2_entries(B,r,mod==7);cls=type(B)
   h0=series(cls(1),B,C,D,cls(0),127,True);E=residual_det(ds,es,h0,31)
   assert E
   h=series(cls(1),B,C,D,E,127,True);assert not check(ds,es,h)
   if mod==7:
    P,Q,den=solve_at(ds,es,h,35,37);assert resid(ds,es,h,63,P,Q)==B
   elif mod==37:
    assert row_at(ds,es,h,63)==(cls(0),cls(0),cls(1))
   else:
    P,Q,den=solve_at(ds,es,h,35,37);assert P*Q==h[33]
    ds+=[P];es+=[Q];assert not check(ds,es,h)
    P,Q,den=solve_at(ds,es,h,67,69);assert P*Q==h[65] and resid(ds,es,h,127,P,Q)==1
   print('  finite branch PASS, modulus',mod,'b,r',B,r,flush=True)

if __name__=='__main__':
 exceptional();branch_ii();print('All certificate assertions PASS.')
