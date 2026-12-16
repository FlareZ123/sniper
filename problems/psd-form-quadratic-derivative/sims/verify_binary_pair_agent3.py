#!/usr/bin/env python3
"""Exact all-angle matrix Bernstein certificates for adaptive binary moment lifts.

Only Python's standard library is needed. The input constants are rational;
all polynomial operations, Bernstein subdivision and fraction-free LDL tests
are exact. The mathematical reduction is in the companion manuscript.
"""
from fractions import Fraction as F
from math import comb, lcm

# k: (h Fourier coefficients g2,g4,..., free zero-mean pair harmonics).
# The free coefficients are ordered (j,abs(j-2)),(j,j+2), without repeats.
DATA={
 9: ([F(v,10**6) for v in [158796,3350]], [F(v,10**6) for v in [-28239,596834,80890,-92639,52710,172128,83811,-51823,59668,54895,84921,79828,118935,201640,16525,348304,94524,177078,-32439]]),
 10: ([F(v,10**6) for v in [248782,6650]], [F(v,10**6) for v in [439422,910288,339992,225859,139951,645522,79110,239557,-34023,289156,-55045,167238,-79036,176515,-140147,130219,-70278,17387,-125757,122179,-46949]]),
 11: ([F(v,10**6) for v in [215128,8502,-133]], [F(v,10**6) for v in [38805,736813,253436,-36034,83885,327824,170907,-23043,72335,119766,121606,-40998,45142,42680,37346,-81579,110374,-138511,126135,-61545,231877,-54113,217155]]),
}

def mul(a,b):
 c=[F(0)]*(len(a)+len(b)-1)
 for i,u in enumerate(a):
  for j,v in enumerate(b):c[i+j]+=u*v
 return c

def chebs(d):
 T=[[F(1)],[F(0),F(1)]]
 for n in range(2,d+1):
  u=mul([F(0),F(2)],T[-1]);v=T[-2]
  for j,c in enumerate(v):u[j]-=c
  T.append(u)
 return T

def rho(r,j):return F(comb(2*r,r-abs(j)),comb(2*r,r)) if abs(j)<=r else F(0)

def power_coefficients(r,k,g,w):
 # c_j(x)=sum c_{jn} T_n(x), n=j mod 2.
 d=k+2;s=k-r;g={0:F(1),**{2*i+2:F(v) for i,v in enumerate(g)}}
 assert len(g)==s//2+1
 T=chebs(d); coeff=[];it=iter(w)
 for j in range(k+1):
  c=[F(0)]*(d+1)
  for l in range(-r,r+1):
   # Terms with an individual exponent +-1 average to zero by isotropy.
   if abs(l)==1 or abs(j-l)==1:continue
   n=abs(2*l-j);a=rho(r,l)*g.get(abs(j-l),F(0))/rho(k,j)
   if a:
    assert n<=d
    for p,v in enumerate(T[n]):c[p]+=a*v
  for n in sorted(set([abs(j-2),j+2])):
   a=F(next(it)); assert (n-j)%2==0
   for p,v in enumerate(T[n]):c[p]+=a*v
  assert all(not a or (p-j)%2==0 for p,a in enumerate(c))
  coeff.append(c)
 assert next(it,None) is None
 return coeff

def to_bern(coeff):
 d=len(coeff[0])-1
 return [tuple(sum((p[j]*F(comb(i,j),comb(d,j)) for j in range(i+1)),F(0)) for p in coeff) for i in range(d+1)]

def midpoint(a,b):return tuple((x+y)/2 for x,y in zip(a,b))

def subdivide(B):
 # Exact de Casteljau, split [0,1] at its midpoint.
 v=list(B);L=[v[0]];R=[v[-1]]
 while len(v)>1:
  v=[midpoint(a,b) for a,b in zip(v,v[1:])];L.append(v[0]);R.append(v[-1])
 return L,list(reversed(R))

def pd_toeplitz(c):
 # Scale by a positive common denominator; fraction-free symmetric elimination.
 n=len(c);D=lcm(*(x.denominator for x in c));a=[int(x*D) for x in c]
 A=[[a[abs(i-j)] for j in range(n)] for i in range(n)];p=1
 for t in range(n):
  q=A[t][t]
  if q<=0:return False
  for i in range(t+1,n):
   for j in range(i,n):
    z=q*A[i][j]-A[i][t]*A[t][j]
    v,r=divmod(z,p);assert not r
    A[i][j]=v;A[j][i]=v
  p=q
 return True

def certify(r,k,g,w,depth_limit=20):
 B=to_bern(power_coefficients(r,k,g,w));stack=[(0,B)];leaves=checks=mx=0;bad=0
 while stack:
  depth,B=stack.pop();mx=max(mx,depth)
  # Each Bernstein coefficient is a whole Toeplitz matrix.
  for c in B:
   checks+=1
   if not pd_toeplitz(c):break
  else:
   leaves+=1;continue
  bad+=1
  assert depth<depth_limit, (r,k,depth)
  L,R=subdivide(B);stack.extend([(depth+1,R),(depth+1,L)])
 return leaves,checks,mx,bad

if __name__=='__main__':
 for k,(g,w) in DATA.items():
  g=[F(x) for x in g];w=[F(x) for x in w]
  print('r=5, k=%d: %s'%(k,certify(5,k,g,w)),flush=True)
