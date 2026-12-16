from fractions import Fraction as F
from itertools import combinations_with_replacement
from functools import lru_cache
@lru_cache(None)
def h(b,r):return 1/(1-F(1,b)-F(1,r))
@lru_cache(None)
def f(b,r):
 c=h(b,r)
 return c-c*c/(r*h(r,3))
def phi(b):return F(1,b)-F(1,b*b)
def profiles(d):
 a=F(1,d)
 bs=[b for b in range(3,d) if d*(2*b-7)<18*(b-1)]
 for b in combinations_with_replacement(bs,6):
  if b[0]==b[-1]==3:continue
  R=[1-a-F(1,x) for x in b]; c=[1/x for x in R]; C=sum(c)
  if any(a+F(1,x)<=1/(C-ci)+(F(2,3)-F(1,x))/(x-1) for x,ci in zip(b,c)):continue
  diag=[ri*(1-ri)-1/C for ri in R]
  if min(diag)<=0:continue
  kmin=[(1-ci/C)**2/gi-ci+ci*ci/C for ci,gi in zip(c,diag)]
  cap=[(x-1)*h(x,3) for x in b]
  if any(k>=v for k,v in zip(kmin,cap)):continue
  z=phi(d)+(1-F(12,d))/C
  if any(phi(x)<=z for x in b):continue
  fmax=[max(f(x,r) for r in range(3,d)) for x in b]
  yield b,R,c,C,diag,kmin,fmax
