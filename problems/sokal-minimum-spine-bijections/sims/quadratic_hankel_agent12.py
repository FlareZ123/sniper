"""Exact quadratic split-factor staircase certificate (standard library).
Run without -O. Default certifies all rank-three minors and rank-four F_0 corner.
Optional --inspect m K M corner(0/1) prints signed patterns for further research.
"""
from fractions import Fraction as F
from math import comb, lcm
from itertools import combinations, product
from functools import lru_cache
import sys
D=2
class P(dict):
 def __init__(self,a=0):
  if isinstance(a,dict):super().__init__((k,v) for k,v in a.items() if v)
  elif a:super().__init__({(0,0,0):a})
  else:super().__init__()
 def __add__(a,b):
  if not isinstance(b,P):b=P(b)
  c=P(a)
  for k,v in b.items():
   t=c.get(k,0)+v
   if t:c[k]=t
   elif k in c:del c[k]
  return c
 __radd__=__add__
 def __neg__(a):return P({k:-v for k,v in a.items()})
 def __sub__(a,b):return a+-P(b)
 def __rsub__(a,b):return P(b)+-a
 def intbands(a):
  if hasattr(a,'_intbands'):return a._intbands
  if any(k[2] or not isinstance(v,int) or k[0]<0 for k,v in a.items()):a._intbands=None;return None
  bands=[]
  for z in range(D+1):
   vs=[(k[0],v) for k,v in a.items() if k[1]==z]
   if not vs:bands.append((0,[]));continue
   low=min(i for i,v in vs);hi=max(i for i,v in vs);arr=[0]*(hi-low+1)
   for i,v in vs:arr[i-low]=v
   bands.append((low,arr))
  a._intbands=bands;return bands
 def slowmul(a,b):
  c={}
  for (x,z,q),v in a.items():
   for (X,Z,Q),w in b.items():
    if z+Z<=D:
     k=x+X,z+Z,q+Q;c[k]=c.get(k,0)+v*w
  return P(c)
 def __mul__(a,b):
  if not isinstance(b,P):return P({k:v*b for k,v in a.items()}) if b else P()
  if not a or not b:return P()
  if len(a)*len(b)>100:
   A=a.intbands();B=b.intbands()
   if A is not None and B is not None:
    c={}
    for i,(l,v) in enumerate(A):
     if not v:continue
     for j,(L,w) in enumerate(B[:D-i+1]):
      if not w:continue
      # Exact balanced Kronecker packing: coefficient magnitude is bounded
      # by min(len(v),len(w))*max(abs(v))*max(abs(w)).
      ba=max(abs(x).bit_length() for x in v);bb=max(abs(x).bit_length() for x in w)
      width=ba+bb+min(len(v),len(w)).bit_length()+2
      mask=(1<<width)-1;mid=1<<(width-1);base=1<<width
      x=sum(x<<(k*width) for k,x in enumerate(v));y=sum(x<<(k*width) for k,x in enumerate(w));xy=x*y
      for k in range(len(v)+len(w)-1):
       v0=xy&mask
       if v0>=mid:v0-=base
       xy=(xy-v0)>>width
       if v0:
        key=(k+l+L,i+j,0);c[key]=c.get(key,0)+v0
      assert xy==0
    return P(c)
  return a.slowmul(b)
 __rmul__=__mul__
 def sh(a,x=0,z=0,q=0):return P({(i+x,j+z,k+q):v for (i,j,k),v in a.items() if j+z<=D})
 def band(a,z):return P({(i,0,k):v for (i,j,k),v in a.items() if j==z})
 def evalq(a,q):
  c=P()
  for (i,j,k),v in a.items():c=c+P({(i,j,0):v*q**k})
  return c
 def shiftq(a,q):
  c=P()
  for (i,j,k),v in a.items():c=c+P({(i,j,l):v*comb(k,l)*q**(k-l) for l in range(k+1)})
  return c
 def qband(a,q):return P({(i,j,0):v for (i,j,k),v in a.items() if k==q})
 def negs(a,z=None):return [(k,v) for k,v in a.items() if v<0 and (z is None or k[1]==z)]
X=P({(1,0,0):1});Z=P({(0,1,0):1});Q=P({(0,0,1):1});ONE=P(1)
def vadd(a,b):return [x+y for x,y in zip(a,b)]
def vmul(a,b):return [x*b for x in a]
def vzero(m):return [P() for _ in range(m+1)]
def at(h,j):return h[j] if 0<=j<len(h) else P()
def dval(h,j):return at(h,j)-at(h,j+1)*(j+2)
def constraint(h):return sum((dval(h,k).sh(z=k)*(-1)**k for k in range(D+1)),P())
def back(h):return [sum((dval(h,j+1+k).sh(z=k)*(comb(j+1+k,k)*(-1)**k) for k in range(D+1)),P()) for j in range(len(h)-1)]
def fromcoef(h):return sum((v.sh(x=i) for i,v in enumerate(h)),P())
@lru_cache(None)
def free(m,q):
 if q<m:return tuple(vzero(m))
 h=[P() for _ in range(max(q+1,2*m+D+2))];h[q]=ONE
 for i in range(m,0,-1):
  w=h
  for _ in range(i-1):w=back(w)
  assert not h[i-1]
  h[i-1]=-constraint(w)
 out=[]
 for i in range(m+1):
  out.append(fromcoef(h))
  if i<m:assert not constraint(h);h=back(h)
 return tuple(reversed(out))
def forward(p):
 out=P()
 for (x,z,q),v in p.items():
  assert q==0
  for j in range(min(D-z,x+1)+1):
   u=F(comb(x+1,j))*v
   for k in range(x+1-j,-1,-1):
    out=out+P({(k,z+j,0):u});u*=k+1
 return out
def corners(v):
 f=ONE;out=[]
 for i in range(1,len(v)):
  out.append(v[i]-X*f*v[0]);f=forward(f)
 return out
ALPHA=F(1,8)
def r(i,M):return min(F(M),ALPHA*max(0,i-1))
def ell(i,M):
 k=min(max(i-2,0),8*M)
 return ALPHA**2*k*(k+1)/2
def vp(i,M):return F(i-1,i)*(1+r(i-2,M))-r(i,M) if i>=2 else F(0)
def ep(i,M):return F(i-1,i+1)*(ell(i-1,M)+r(i-2,M)+F(1,2))-r(i+1,M)*vp(i,M)-ell(i+1,M)
def ra(i,M):
 if i<=0:return F(0)
 v=vp(i+1,M);w=vp(i+2,M);e=ep(i+1,M)
 return (i+1)*(v-e/w)
def bb(i,M):
 if i<=0:return F(0)
 return (i+1)*ep(i+1,M)/vp(i+2,M)
def gamma(i,M):return P(i+1)+Z*((i+1)*(r(i+1,M)-r(i,M)))
@lru_cache(None)
def sheared(m,q,M):
 out=list(free(m,q));k=min(max(q-1,0),8*M)
 for d in range(1,D+1):
  if q-d<m:continue
  e=F(comb(k,d))*ALPHA**d if k>=d else F(0)
  g=F(1)
  for j in range(d):g*=q+1-j
  out=vadd(out,vmul(free(m,q-d),Z.sh(z=d-1)*(g*e)))
 return tuple(out)
@lru_cache(None)
def high(m,M,cor):
 # Symbolic column stripped by x^(q-2m-D), including all shear terms.
 h={0:ONE}
 for d in range(1,D+1):
  e=F(comb(8*M,d))*ALPHA**d if 8*M>=d else F(0);g=ONE
  for j in range(d):g=g*(Q+1-j)
  h[d]=g.sh(z=d)*e
 out=[]
 for s in range(m+1):
  out.append(sum((p.sh(x=2*m+D-l) for l,p in h.items()),P()))
  nh={}
  for l,p in h.items():
   for off,base in ((0,p),(1,-p*(Q-l+1))):
    fac=ONE
    for k in range(D+1):
     ll=l+off+k+1
     nh[ll]=nh.get(ll,P())+base*fac.sh(z=k)*((-1)**k)
     fac=fac*(Q-l-off-k)*F(1,k+1)
  h={l:p for l,p in nh.items() if p}
 out=list(reversed(out))
 return corners(out) if cor else out

def basis(m,K,M,cor,J):
 # C=U R_gamma, U=W B R_rho; cut leaves U_w and C_w.
 p=m+K;b=m;u=p;L=[list(sheared(m,q,M)) for q in range(b,u+1)];tail=[];delta=[]
 for s in range(m+J):
  w=u-(s!=0);t=m+J-s
  # Peel R_gamma; keep all C_w..C_u.
  for h in range(b,w):L[h+1-b]=vadd(L[h+1-b],vmul(L[h-b],gamma(h+1,M)))
  block=[(('C',t,h),L[h-b]) for h in range(w,u+1)]
  L=L[:w-b]
  # U=V R_rho: retain U_w with z-only coefficient.
  L.append(vzero(m))
  for h in range(b,w):L[h+1-b]=vadd(L[h+1-b],vmul(L[h-b],Z*ra(h+1,M)))
  block.insert(0,(('U',t,w),L.pop()))
  # V=W B, V_h=W_h+z B_(h+1) W_(h+1).
  W=[vzero(m) for h in range(b,w+1)]
  for h in range(b,w):
   W[h-b]=vadd(W[h-b],L[h-b]);W[h+1-b]=vadd(W[h+1-b],vmul(L[h-b],Z*bb(h+1,M)))
  L=W;u=w-1;tail=block+tail
  if b==0:delta.append((('D',0,s-m),L.pop(0)))
  else:b-=1
  assert len(L)==u-b+1,(s,b,u,len(L))
 low=delta+[(('C',0,h),L[h-b]) for h in range(b,u+1)]+tail
 if cor:low=[(lab,corners(v)) for lab,v in low]
 return low

def detv(cols):
 n=len(cols)
 if not n:return ONE
 return sum((cols[0][i]*detv([[v[k] for k in range(n) if k!=i] for v in cols[1:]])*((-1)**i) for i in range(n)),P())
@lru_cache(None)
def kostka(lam,mu):
 if sum(lam)!=sum(mu):return 0
 if not lam:return 1
 if len(lam)==1:return int(lam==mu)
 return sum(kostka(nu,mu[:-1]) for nu in product(*(range(lam[i+1],lam[i]+1) for i in range(len(lam)-1))) if sum(nu)==sum(mu[:-1]))

def integral_col(v):
 den=lcm(*(F(a).denominator for p in v for a in p.values()))
 return [P({k:int(a*den) for k,a in p.items()}) for p in v],den

def check(m,K,M,cor,J):
 low=basis(m,K,M,cor,J);labels=[l for l,v in low];L=[v for l,v in low];r=m if cor else m+1;p=m+K+1
 H=[q.shiftq(p) for q in high(m,M,cor)]
 for q in (p,p+1,p+4):
  expected=list(sheared(m,q,M));expected=corners(expected) if cor else expected
  assert [h.evalq(q-p).sh(x=q-2*m-D) for h in H]==expected,('high mismatch',q)
 assert all(k[2]<=m+D and k[0]>=0 for v in H for k in v)
 print('CONFIG',m,K,M,cor,J,'labels',len(L),'high p',p,flush=True)
 L,scales=zip(*(integral_col(v) for v in L)); H,hs=integral_col(H);hd=[[v.qband(i) for v in H] for i in range(m+D+1)]
 allbad=[];out={};total=0
 for k in range(r+1):
  h=r-k;powers=list(combinations(range(m+D+1),h));parts=[tuple(d-i for i,d in reversed(list(enumerate(t)))) for t in powers];km=[[kostka(a,b) for b in parts] for a in parts]
  hid=[ [detv([[hd[d][i] for i in I] for d in t]) for t in powers] for I in combinations(range(r),h)]
  rowsets=list(combinations(range(r),k));others=list(combinations(range(r),h));mp={v:i for i,v in enumerate(others)}
  rules=[]
  for I in rowsets:
   Jrows=tuple(i for i in range(r) if i not in I);sgn=(-1)**(sum(I)-k*(k-1)//2);rules.append((I,sgn,hid[mp[Jrows]]))
  bad=[[],[],[]];ncase=0
  # Streaming exterior products of ordered low columns.
  def visit(ix,w,first):
   nonlocal ncase
   if len(ix)==k:
    ldet=[w.get(sum(1<<i for i in I),P()) for I,_,_ in rules]
    sch=[sum((ldet[j]*rules[j][2][d]*rules[j][1] for j in range(len(rules))),P()) for d in range(len(powers))]
    mono=[sum((sch[d]*km[d][e] for d in range(len(powers)) if km[d][e]),P()) for e in range(len(powers))]
    if any(v.negs() for v in mono):out[ix]=mono
    for z in range(D+1):
     if any(v.negs(z) for v in mono):bad[z].append(ix)
    ncase+=1;return
   for col in range(first,len(L)-(k-len(ix))+1):
    b={}
    for mask,a in w.items():
     if not a:continue
     for i in range(r):
      if mask&(1<<i) or not L[col][i]:continue
      nxt=mask|(1<<i);v=a*L[col][i]
      if (mask>>(i+1)).bit_count()&1:v=-v
      b[nxt]=b.get(nxt,P())+v
    visit(ix+(col,),b,col+1)
  visit((),{0:ONE},0)
  assert ncase==comb(len(L),k);total+=ncase
  print('k',k,'patterns',ncase,'signed counts',list(map(len,bad)),flush=True)
  for z in range(D+1):
   for ix in bad[z][:10]:
    print(' bad',z,[labels[i] for i in ix],[(parts[j],v.negs(z)[:3]) for j,v in enumerate(out[ix]) if v.negs(z)][:3],flush=True)
  allbad.extend((z,ix) for z in range(D+1) for ix in bad[z])
 return labels,out,allbad,total

def quotient(m,K,M,cor,J,ids):
 L=[v for lab,v in basis(m,K,M,cor,J)];r=m if cor else m+1;k=len(ids);h=r-k;p=m+K+1
 H=[v.shiftq(p) for v in high(m,M,cor)];hd=[[v.qband(i) for v in H] for i in range(m+D+1)]
 powers=list(combinations(range(m+D+1),h));parts=[tuple(d-i for i,d in reversed(list(enumerate(t)))) for t in powers];km=[[kostka(a,b) for b in parts] for a in parts]
 sch=[detv([L[i] for i in ids]+[hd[d] for d in t]) for t in powers]
 return {parts[e]:sum((sch[d]*km[d][e] for d in range(len(powers)) if km[d][e]),P()) for e in range(len(powers))}

def check_cut(m,K,M,cor,J,ns):
 p=m+K;L=basis(m,K,M,cor,J);fs=[ONE]
 for _ in range(max(ns)+m):fs.append(forward(fs[-1]))
 def coeff(f,i):return P({(0,z,q):a for (x,z,q),a in f.items() if x==i})
 def C(t,h):
  if t<0 or h<0 or h>t:return P()
  f=fs[t]
  return coeff(f,h)-coeff(f,h+1).sh(z=1)*((h+2)*r(h+1,M))+coeff(f,h+2).sh(z=2)*((h+3)*(h+2)*ell(h+2,M))
 def coord(n,lab):
  c,t,h=lab;t=n-J+t
  if c=='D':return P(n==h)
  if c=='C':return C(t,h)
  if c=='U':return C(t,h)-gamma(h+1,M)*C(t,h+1)
  assert False
 for n in ns:
  v=[fs[n+i] for i in range(m+1)];v=corners(v) if cor else v
  got=[P() for _ in v]
  for lab,w in L:got=vadd(got,vmul(w,coord(n,lab)))
  for q in range(p+1,n+m+1):
   w=list(sheared(m,q,M));w=corners(w) if cor else w
   got=vadd(got,vmul(w,C(n+m,q)))
  assert got==v,(m,K,M,cor,J,n)
 print('PASS cut',m,K,M,cor,J,ns,flush=True)

def pay_corner4():
 m=3;K=40;M=4;cor=True;J=0;p=m+K
 L=basis(m,K,M,cor,J);b=len(L)-1
 assert L[b][0]==('C',m,p)
 highQ=quotient(m,K,M,cor,J,())
 for mu,v in highQ.items():
  assert all(co>=0 or (mu==(0,0,0) and key==(16,0,0) and co==-4) for key,co in v.items())
  if mu==(0,0,0):assert v.get((17,0,0))==1 and v.get((16,0,0))==-4
  assert not any(key[1]==0 and (key[0]>17 or (key[0]==17 and mu!=(0,0,0))) for key in v)
 donor=quotient(m,K,M,cor,J,(b,))
 for mu,v in donor.items():
  assert v.get((p+9,0,0),0)>=int(mu in ((0,0),(1,0),(1,1)))
  assert not v.negs()
 print('PASS rank-four corner predecessor payment',flush=True)

def test_packing():
 import random
 rng=random.Random(44)
 for i in range(100):
  a=P({(rng.randrange(50),rng.randrange(3),0):rng.randrange(-10**30,10**30) for _ in range(100)})
  b=P({(rng.randrange(50),rng.randrange(3),0):rng.randrange(-10**30,10**30) for _ in range(100)})
  assert a*b==a.slowmul(b)
 print('PASS 100 signed exact convolution comparisons',flush=True)

if __name__=='__main__':
 if len(sys.argv)>1 and sys.argv[1]=='--inspect':
  m,K,M,corner=map(int,sys.argv[2:]);check(m,K,M,bool(corner),0 if corner else m)
 else:
  test_packing()
  total=0
  for cor in (True,False):
   J=0 if cor else 2
   labels,out,bad,n=check(2,40,4,cor,J);assert not bad and n==(1036 if cor else 19650);total+=n
   check_cut(2,40,4,cor,J,[0,1,2,3,6,40,41,42,45])
  print('PASS rank three',total,'low subsets, 18 direct cut checks',flush=True)
  labels,out,bad,n=check(3,40,4,True,0);assert bad==[(0,())] and n==17344
  pay_corner4()
  check_cut(3,40,4,True,0,[0,1,2,3,6,41,42,43,46])
  print('PASS rank-four F_0 corner',n,'low subsets, one paid constant band',flush=True)
