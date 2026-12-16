"""Exact rational involution coefficients for two-staircase 2-quotients."""
from functools import lru_cache
from fractions import Fraction
from math import comb, factorial
import sympy as sp
import sys
z=sp.Symbol('z')

def stair(a): return tuple(range(a,0,-1))
def hooks(p):
 h=1
 for i,r in enumerate(p):
  for j in range(r): h*=r-j+sum(s>j for s in p[i+1:])
 return h

def contents(p):return [j-i for i,r in enumerate(p) for j in range(r)]

@lru_cache(None)
def branch(p,r):
 """All remaining shapes after r corner removals with path multiplicity."""
 if r==0:return {p:1}
 out={}
 for i,v in enumerate(p):
  if i+1<len(p) and p[i+1]==v:continue
  q=p[:i]+(v-1,)+p[i+1:]
  if q and q[-1]==0:q=q[:-1]
  for x,c in branch(q,r-1).items():out[x]=out.get(x,0)+c
 return out

@lru_cache(None)
def reciprocal(p,q):
 num=sp.Poly(1,z,domain='QQ');den=sp.Poly(2**(sum(p)+sum(q))*hooks(p)*hooks(q),z,domain='QQ')
 for c in contents(p)+contents(q):den*=sp.Poly(z+2*c,z,domain='QQ')
 for i,a in enumerate(p,1):
  for j,b in enumerate(q,1):
   h=z-2*(i+j-1)
   num*=sp.Poly((h+2*a)*(h+2*b),z,domain='QQ')
   den*=sp.Poly(h*(h+2*a+2*b),z,domain='QQ')
 g=sp.gcd(num,den);return num.exquo(g),den.exquo(g)

def add(v,w):
 n,d=v;m,e=w;g=sp.gcd(d,e);f=d.exquo(g);h=e.exquo(g)
 num=n*h+m*f;den=d*h;g=sp.gcd(num,den);return num.exquo(g),den.exquo(g)

def expr(a,b,r):
 p,q=stair(a),stair(b);A,B=sum(p),sum(q);v=(sp.Poly(0,z,domain='QQ'),sp.Poly(1,z,domain='QQ'))
 for s in range(max(0,r-A),min(r,B)+1):
  for pp,c in branch(p,r-s).items():
   for qq,d in branch(q,s).items():
    n,e=reciprocal(pp,qq);v=add(v,(n*((-1)**s*comb(r,s)*c*d),e))
 return v

def shift_positive(poly,z0):
 # Horner shift using exact integers/rationals.
 q=sp.Poly(0,z,domain='QQ');x=sp.Poly(z+z0,z,domain='QQ')
 for c in poly.all_coeffs():q=q*x+c
 cs=q.all_coeffs();return all(c>=0 for c in cs) and cs[-1]>0 or all(c<=0 for c in cs) and cs[-1]<0

def verify_pair(a,b):
 k=sum(stair(a))+sum(stair(b));assert k%2==0 and a>b
 polys=[]
 for r in range(2,k+1,2):
  n,d=expr(a,b,r)
  if n.is_zero:print('ZERO',a,b,r,flush=True);return
  polys.append((r,n,d))
 for t in range(a+b,a+b+1001):
  if all(shift_positive(n,2*t+1) and shift_positive(d,2*t+1) for r,n,d in polys):
   print('PAIR',a,b,'offset',2*k,'threshold',t,'degrees',[(r,n.degree(),d.degree()) for r,n,d in polys],flush=True);return t
 print('No shift threshold <=',a+b+1000,flush=True)

if __name__=='__main__':
 for arg in sys.argv[1:]:verify_pair(*map(int,arg.split(',')))

def shape(t,p,q):
 """Staircase with horizontal double-row and vertical double-column extensions."""
 assert t>=len(p)+len(q)
 cells={(i,j) for i in range(1,t+1) for j in range(1,t+2-i)}
 for i,v in enumerate(p,1):cells.update((i,j) for j in range(t+2-i,t+2-i+2*v))
 for j,v in enumerate(q,1):cells.update((i,j) for i in range(t+2-j,t+2-j+2*v))
 ans=tuple(sum(i==r for i,j in cells) for r in range(1,max(i for i,j in cells)+1))
 assert all((i,j) in cells for i,v in enumerate(ans,1) for j in range(1,v+1))
 assert all(a>=b for a,b in zip(ans,ans[1:]))
 return ans

@lru_cache(None)
def literal(lam,r):
 if r==0:return factorial(sum(lam))//hooks(lam)
 b=set(v+len(lam)-i-1 for i,v in enumerate(lam));ans=0
 for x in b:
  if x>=2 and x-2 not in b:
   c=sorted(b-{x}|{x-2},reverse=True)
   pp=tuple(y-len(lam)+i+1 for i,y in enumerate(c) if y-len(lam)+i+1>0)
   ans+=(-1 if x-1 in b else 1)*literal(pp,r-1)
 return ans

def checks():
 A,B,h,j=sp.symbols('A B h j');d=A-B
 m2=(d+2*h)/2;m3=((d+2*h+1)*m2-(A*h-B+h))/2
 p=sp.Poly(j*(j-1)*(j-2)/(A-2)+(h-j)*(h-j-1)*(h-j-2)/(B-2),j)
 result=sp.factor(p.coeff_monomial(j)+p.coeff_monomial(j**2)*m2+p.coeff_monomial(j**3)*m3)
 target=-d*(d*d-4*(A+B)*h+4*h*h+7*(A+B)-16)/(4*(A-2)*(B-2))
 assert sp.cancel(result-target)==0
 count=0
 for a,b,t in [(5,1,6),(5,2,7),(6,1,7),(6,2,9)]:
  p,q=stair(a),stair(b);k=sum(p)+sum(q);assert verify_pair(a,b)==t
  for tt in (t,t+1):
   lam=shape(tt,p,q);n=sum(lam);H=hooks(lam);hc=hooks(stair(tt))
   assert n==tt*(tt+1)//2+2*k and (H&-H)==2**k
   for r in range(0,k+1,2):
    nu,de=expr(a,b,r);f=sp.Rational(nu.eval(2*tt+1),de.eval(2*tt+1))
    expected=f*factorial(n-2*r)/hc
    assert expected==literal(lam,r) and expected!=0
    count+=1
 print('PASS',count,'literal independent MN comparisons',flush=True)

if __name__=='__main__' and len(sys.argv)==1:checks()
