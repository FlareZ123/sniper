from fractions import Fraction as Q
from itertools import product
from collections import defaultdict
N=[1,1,1];W=[0,0,1]
for j in range(3,260):N.append(N[j-2]+N[j-3]);W.append(N[j]+W[j-2]+W[j-3])
a=[Q(w,n) for w,n in zip(W,N)];delta=[j-2*x for j,x in enumerate(a)];e=delta[:];e[1]=0;e[6]=Q(7,5)
p=[e[j+1] if j+1<len(e) else 0 for j in range(len(e))];p[0]=0;p[5]=Q(4,3)
def submasks(t):
 s=t
 while True:
  yield s
  if not s:return
  s=(s-1)&t

def poly(g,T,need=1):
 s=T.bit_count();b=2 if s==1 and need==2 else 1
 c=defaultdict(int);w=defaultdict(int);full=(1<<g)-1
 for M in range(1<<max(g-1,0)):
  if M&(M<<1):continue
  covered=M|(M<<1)
  for U in submasks(T&~covered):
   cov=covered|U;unc=full^cov
   if T&~cov or unc&(unc<<1):continue
   for S in submasks(U):
    z=b**((U^S).bit_count())
    c[S]+=z;w[S]+=z*(M.bit_count()+U.bit_count())
 return b*s,c,w

def check(g,threshold,need=1,internal=False):
 bad=[];tested=0;minv=None
 for T in range(1,1<<g):
  if internal and (T&1 or T>>(g-1)&1):continue
  k,c,w=poly(g,T,need)
  for S in submasks(T):
   v=(g+k-threshold)*c[S]-2*w[S]+sum(c[S^(1<<i)] for i in range(g) if S>>i&1)
   if v<0:bad.append((T,S,v))
   tested+=1;minv=v if minv is None else min(minv,v)
   # exactly one doubled exponent coefficient = c[S]>=0
 print('g',g,'thr',threshold,'need',need,'int',internal,'tested',tested,'min',minv,'bad',bad[:4])
 return not bad
if __name__=='__main__':
 for g in range(1,10):
  assert check(g,e[g]);assert check(g,p[g])
  if g>=6:assert check(g,1+delta[g-3],2,True)
 assert check(6,delta[6],2)

# Closed rational intervals. Large a,b are independent length flags; linear
# length terms cancel algebraically before any interval computation.
class I:
 def __init__(self,l,h=None):self.l=Q(l);self.h=Q(l if h is None else h);assert self.l<=self.h
 def __add__(x,y):
  y=cv(y);return I(x.l+y.l,x.h+y.h)
 __radd__=__add__
 def __neg__(x):return I(-x.h,-x.l)
 def __sub__(x,y):return x+-cv(y)
 def __rsub__(x,y):return cv(y)+-x
 def __mul__(x,y):
  y=cv(y);v=[a*b for a in (x.l,x.h) for b in (y.l,y.h)];return I(min(v),max(v))
 __rmul__=__mul__
 def __truediv__(x,y):
  y=cv(y);assert y.l>0;return x*I(1/y.h,1/y.l)
def cv(x):return x if isinstance(x,I) else I(x)
def mini(*xs):
 xs=[cv(x) for x in xs];return I(min(x.l for x in xs),min(x.h for x in xs))
l,u=Q(132471795,10**8),Q(132471796,10**8)
ell=lambda r:(r+1)/(2*r+3)
el,eu=ell(l),ell(u)
gl=2*el+l/(l+1)*el-1-(2*u/(2*u+3))*eu
gu=2*eu+u/(u+1)*eu-1-(2*l/(2*l+3))*el
eps=Q(1,100000);q=Q(2,3)
assert l**3-l-1<0<u**3-u-1
assert Q(41,100)<=el<=eu<=Q(103,250)
assert -Q(9,50)<=gl-eps<=gu+eps<=-Q(1,20)
for j in range(3,49):
 assert -Q(1,4)<=a[j]-j*eu<=a[j]-j*el<=-Q(1,20)
 if j>=7:assert -Q(9,50)<=a[j]-j*eu
beta=[(j-e[j])/2 for j in range(len(e))]
assert -Q(1,4)<=beta[6]-6*eu<=beta[6]-6*el<=-Q(1,20)
for i,j in product(range(7),repeat=2):assert beta[i+j+1]>=beta[i]+beta[j]
assert 2*(3*Q(103,250)+Q(1,5)-1)<Q(9,10)
assert 4*q**49*(7+2*49)/(1-4*q**49)<eps
assert 4*(q**49+q**50)/(1-4*q**50)<eps
c=I(1-2*eu,1-2*el);h=I(-2*gu,-2*gl);t=I(1/u-eps,1/l+eps)

def check_pair(A,B,typ):
 # None denotes >=50. a<=b by reflection.
 large=B is None;both=A is None
 if not large:
  g=A+B+1;T=e[g] if typ=='e' else p[g] if typ=='p' else 1+delta[g-3]
  def diff(u,v,k):return I(delta[A+u]+(e if k=='e' else p)[B+v]-T)
 else:
  s=0 if typ=='e' else 1 if typ=='p' else -3;const=1 if typ=='inf' else 0
  def diff(u,v,k):
   v+=k=='p'
   if both:return c*(u+v-1-s)+h-const+I(-6*eps,6*eps)
   if v==A+1+s:return I(delta[A+u]-const)
   return delta[A+u]+c*(v-A-1-s)-const+I(-4*eps,4*eps)
 ta=t if both else I(Q(N[A-1],N[A])) if A else I(0)
 vals=[1+diff(0,0,'e')]
 if A!=0:vals.append(2+diff(-1,0,'e'))
 if B!=0:vals.append(2+diff(0,-1,'e'))
 if typ!='inf':
  v=diff(0,0,'e')
  if A!=0:v+=ta*(1+diff(-1,0,'e'))
  if B!=0:
   C=1+diff(0,-1,'e');v+=mini(C,C/2,1)
 else:
  v=diff(0,0,'p')+ta*(1+diff(-1,0,'p'))
  C0=1+diff(0,-1,'p');C1=1+diff(0,-1,'e')
  v+=mini(C0/2,C0,(C1+1)/2,C1+1,1)
 vals.append(v)
 return min(x.l for x in vals)

if __name__=='__main__':
 for typ in ['e','p','inf']:
  tested=0;worst=None
  for A in list(range(50))+[None]:
   if A==0 and typ!='e':continue
   for B in (list(range(A,50))+[None]) if A is not None else [None]:
    if B is not None and A+B+1<=9:continue
    v=check_pair(A,B,typ)
    if worst is None or v<worst[0]:worst=(v,A,B)
    assert v>=0,(typ,A,B,v)
    tested+=1
  print(typ,'boxes',tested,'min',worst[0],'at',worst[1:])
