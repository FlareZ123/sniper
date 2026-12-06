from itertools import product
from functools import lru_cache
from collections import Counter
P=3; M=11; Q=P**M
MOD=[1,2,1]+[0]*8+[1]
ratios=(2065,174944,30651,38818)
POW=[P**i for i in range(2*M+1)]
def vec(n,m=M): return [(n//POW[i])%P for i in range(m)]
def code(v):return sum(x*POW[i] for i,x in enumerate(v))
@lru_cache(None)
def add(x,y):return code([(a+b)%P for a,b in zip(vec(x),vec(y))])
@lru_cache(None)
def neg(x):return code([(-a)%P for a in vec(x)])
@lru_cache(None)
def mul(x,y):
 a,b=vec(x),vec(y);c=[0]*(2*M-1)
 for i,u in enumerate(a):
  for j,v in enumerate(b): c[i+j]=(c[i+j]+u*v)%P
 for k in range(2*M-2,M-1,-1):
  t=c[k]
  for j in range(M): c[k-M+j]=(c[k-M+j]-t*MOD[j])%P
 return code(c[:M])
def power(x,n):
 r=1
 while n:
  if n&1:r=mul(r,x)
  x=mul(x,x);n//=2
 return r
@lru_cache(None)
def inv(x):assert x;return power(x,Q-2)
def span(xs):
 ans={0}
 for x in xs:ans={add(y,z) for y in ans for z in [0,x,neg(x)]}
 return ans
def rep(x):return min(x,neg(x))
def project(xs):return sorted({rep(x) for x in xs if x})
def quot(X,Y):return {rep(mul(x,inv(y))) for x in project(X) for y in project(Y)}
a,b,c,d=ratios;A=span([1,a]);B=span([1,b]);C=span([1,c]);D=span([1,d]);T=quot(A,B)
# all six scalar-class distinct tests.
for X,Y in [(A,B),(A,C),(A,D),(B,C),(B,D),(C,D)]:
 assert len(quot(X,Y))>4, (X,Y)
# More direct dimension check: A + cA etc.
AC=span([1,a,c,mul(a,c)]);BC=span([1,b,c,mul(b,c)]);AD=span([1,a,d,mul(a,d)]);BD=span([1,b,d,mul(b,d)])
assert all(len(X)==81 for X in (AC,BC,AD,BD))
RC=quot(AC,BC);RD=quot(AD,BD)
print('T',len(T),'RC',len(RC),'RD',len(RD),'intersection',len(RC&RD),'extra',sorted((RC&RD)-T))
assert (RC&RD)==T
# rank-three W0, check all possible extensions with scaled C or D.
def incidence(W,r):return any(mul(w,r) in W for w in W if w)
def extensions(W,r):
 # If W contains scaled r-plane, all extensions qualify.
 if incidence(W,r): return None
 ans=set();U=span([1,r]);
 for w in project(W):
  for v in project(U):
   scale=mul(w,inv(v));W1=span(list(W)+[mul(scale,x) for x in U])
   assert len(W1)==81
   ans.add(tuple(sorted(W1)))
 return ans
stats=[]
for t in sorted(T):
 W=span([1,a,t,mul(t,b)]);assert len(W)==27
 E=extensions(W,c);F=extensions(W,d)
 if E is None or F is None:print('degenerate',t,E is None,F is None);raise Exception('unexpected')
 assert not E&F, (t,E&F)
 stats.append((t,len(E),len(F)))
print('rank-3 extensions:',stats)
print('all pass')
