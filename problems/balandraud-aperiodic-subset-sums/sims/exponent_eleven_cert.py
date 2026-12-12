#!/usr/bin/env python3
"""Exact scalar/projective certificate and fibre checker for BGGH exponent 11.
Optional --generate uses scipy HiGHS; normal verification uses only stdlib.
"""
import argparse, csv, gzip, itertools, math, functools, collections, fractions
from pathlib import Path
F=lambda m:(m+1)**2//4+1
p=11;h=5;U=(960,842,416,655,143);D=1000
SCALE=10**14; OS=10**16
C=fractions.Fraction
# Fixed absolute-value class order: 2^i modulo sign, i=0..4.
CL=(1,2,4,3,5)

@functools.lru_cache(None)
def profiles():
 out=set()
 for a in itertools.product(range(3),repeat=5):
  n=sum(a); S={0}
  for i,r in enumerate(a):
   for _ in range(r):S|={(x+CL[i])%11 for x in S}
  if len(S)<11:
   assert len(S)>=F(n)
   assert n<=5
   if n:out.add((n,n*(n-1),sum(x*(x-1) for x in a)))
 return sorted(out)

def check_constants():
 # P(2cos(theta))=0 for odd theta/pi = 1/11,3/11,...,9/11.
 # Check Chebyshev factorization via exact polynomial convolution.
 def mul(a,b):
  q=[0]*(len(a)+len(b)-1)
  for i,x in enumerate(a):
   for j,y in enumerate(b):q[i+j]+=x*y
  return q
 P=[-1,3,3,-4,-1,1]
 a,b=[2],[0,1]
 for _ in range(10):
  c=[0]+b; c=[x-(a[i] if i<len(a) else 0) for i,x in enumerate(c)];a,b=b,c
 b[0]+=2
 assert mul([2,1],mul(P,P))==b
 # Tight isolating intervals for 2*C_j. For even j, -2*C_j is a root.
 lo=(1918985947,1682507065,830830026,1309721467,284629676)
 hi=tuple(x+2 for x in lo);den=10**9
 def polynum(x):return sum(c*x**i*den**(5-i) for i,c in enumerate(P))
 for i,j in enumerate(CL):
  l,u=lo[i],hi[i];a,b=(l,u) if j%2 else(-u,-l)
  assert polynum(a)*polynum(b)<0
  assert 1000*u<=2*U[i]*den
 # log via atanh expansion and exact rational tail bound.
 def logint(x):
  y=(x-1)/(x+1);N=32
  s=2*sum(y**(2*i+1)/ (2*i+1) for i in range(N))
  tail=2*abs(y)**(2*N+1)/((2*N+1)*(1-y*y))
  return s-tail,s+tail
 logs=[(logint(C(a,den))[0],logint(C(b,den))[1]) for a,b in zip(lo,hi)]
 L=logs[0];assert L[0]>0
 el=[(C(1),C(1))]
 for a,b in logs[1:]:
  v=[x/y for x in (a,b) for y in L];el.append((min(v),max(v)))
 # round outward to a small rational grid; certifies all subsequent log bounds.
 Q=100000
 low=(100000,79823,-28434,41395,-192785)
 high=(100000,79824,-28433,41396,-192784)
 for i,(l,u) in enumerate(el):assert C(low[i],Q)<=l<=u<=C(high[i],Q)
 E=list(zip((C(x,Q) for x in low),(C(x,Q) for x in high)))
 assert E[1][0]>=C(79,100)
 def iprod(x,y):
  a=[u*v for u in x for v in y];return min(a),max(a)
 def isum(xs):return sum(x[0] for x in xs),sum(x[1] for x in xs)
 # 5 times the variance over ten residues.
 assert 10*sum(max(l*l,u*u) for l,u in E)<58
 R=[isum(iprod(E[i],E[(i+j)%5]) for i in range(5)) for j in range(3)]
 sqlo=C(2236067,10**6);sqhi=C(2236068,10**6)
 assert sqlo*sqlo<5<sqhi*sqhi
 c1=((sqlo-1)/4,(sqhi-1)/4);c2=(-(sqhi+1)/4,-(sqlo+1)/4)
 for a,b in [(c1,c2),(c2,c1)]:
  z=isum([R[0],iprod(R[1],(2*a[0],2*a[1])),iprod(R[2],(2*b[0],2*b[1]))])
  assert z[1]<9
 # quotient cut k<=.69m: for k>=10 use (100/31)^2<11;
 # for smaller k check finite bases and expand square inequality at a=20.
 assert 100**2<11*31**2
 for k in range(1,10):
  for a in range((31*k+68)//69,20):assert F(a+k)<=min(11,k+1)*F(a)
  assert min(k,2*((k+1)*21-(21+k)),(k+1)*21**2-(21+k)**2)>=0
 # unbounded cutoff m>=372; 100-step induction with 69 more nonzero residues.
 for m in range(372,472):
  k=69*m//100+1;assert F(m)*U[0]**k<=D**k
 X=D**69;Y=U[0]**69
 assert min(X-Y,2*(373*X-473*Y),X*(373**2+1)-Y*(473**2+4))>=0
 assert profiles()

# Coarse first-stage Fourier bound using logarithmic variance.
def coarse(m,d,k,t):
 M=p**d;e=t*k
 den=2**e*D**e*k*k
 num=(M-1)*D**e*k*k+58*m*(M//p)*(2*U[0])**e
 return num,den

def candidates():
 for m in range(1,372):
  f=F(m)
  for d in range(2,min(m,(f-1).bit_length()-1)+1):
   M=p**d
   if 2**d>=f or (p-1)*m>5*(M-1):continue
   if d==2 and m>=20:continue # Mann-Wou
   for k in range(69*m//100+1,m+1):
    a=m-k
    if d==3 and a>=20:continue
    if a<d-1 or a*(M-1)<m*(M//p-1):continue
    if F(a)>=M//p or (p-1)*a>5*(M//p-1) or min(p,k+1)*F(a)>=f:continue
    if min(p,k+1)*2**(d-1)>=f:continue
    n,z=coarse(m,d,k,1)
    if n<z:continue
    n,z=coarse(m,d,k,2)
    if M*z>(f-1)*(z+n):continue
    yield m,d,k

# Fibre lower bound for rank three, sufficiently large maximal plane.
def large_fibre(m,d,k):
 a=m-k
 if d!=3 or a<15 or k<30:return False
 if 11*min(121,F(a)+k-20)>=min(1331,F(m)):return True
 if (m,d,k)==(69,3,53):return extra_large_fibre()>=F(m)
 return False

@functools.lru_cache(None)
def extra_large_fibre():
 k=53;B=73;tab={}
 for r in range(1,6):
  for n in range(k+1):
   v=[-10000]*11
   for j in range(n+1):
    z=min(j,n-j);g=0 if z==0 else (n+1)//2-1 if z==1 else n-z
    v[j*r%11]=max(v[j*r%11],g)
   tab[r,n]=tuple(v)
 # Each target residue requires a finite max-plus convolution. Precompute
 # all 2-class and 3-class partial compositions by total length.
 def cv(a,b):
  out=[-10000]*11
  for i,x in enumerate(a):
   if x<0:continue
   y=b[-i:]+b[:-i] if i else b
   out=[max(u,x+v) for u,v in zip(out,y)]
  return tuple(out)
 left=[set() for _ in range(k+1)];right=[set() for _ in range(k+1)]
 for n in range(k+1):
  for a in range(n+1):left[n].add(cv(tab[1,a],tab[2,n-a]))
  for a in range(n+1):
   for b in range(n-a+1):right[n].add(cv(cv(tab[3,a],tab[4,b]),tab[5,n-a-b]))
 best=1331
 for n in range(k+1):
  for a in left[n]:
   for b in right[k-n]:
    v=cv(a,b);assert min(v)>=0
    best=min(best,sum(min(121,B+x) for x in v))
 assert best==1266
 return best

# Geometric defect bounds for m>=60 in rank three; exact elementary finite
# verification of the lower bounds in verify_geometry() below.
def defects(m):
 E=(m-28)//3
 Ds={3:max(0,m-71),4:m-49,5:m-27+max(0,m-71),6:m-5+2*max(0,m-71),7:2*m-32+max(0,m-71)}
 return tuple(min([q-1 for q,v in Ds.items() if v>q*e]+[12]) for e in range(E+1))

def geom_bounds(m,d):return defects(m) if d==3 and 60<=m<=78 else ()

# Certified rational objective bound. g is convex in composition vector;
# max at capped simplex vertices. A second bound is affine in B=sum b(b-1).
@functools.lru_cache(None)
def cap(k,s,t):
 l,r=divmod(k,s);b=(s,)*l+((r,) if r else ())+(0,)*(5-l-int(bool(r)))
 # cyclic representatives only
 P=[tuple(u**(t*i) for i in range(k+1)) for u in U]
 best=0
 for q in set(itertools.permutations(b)):
  if q!=min(q[i:]+q[:i] for i in range(5)):continue
  val=0
  for i in range(5):
   z=1
   for j in range(5):z*=P[j][q[(i+j)%5]]
   val+=z
  best=max(best,2*val)
 return C(best,D**(t*k))

@functools.lru_cache(None)
def env(k,s,t):
 if t==0:return ((0,0),)
 v,r=divmod(k-s,4);lo=s*(s-1)+(4-r)*v*(v-1)+r*(v+1)*v
 l,r=divmod(k,s);hi=l*s*(s-1)+r*(r-1)
 g=cap(k,s,t)
 z=100*s+79*(k-s)
 coef=C(18*10000*U[0]**(t*s)*U[1]**(t*(k-s)),D**(t*k)*z*z)
 b=C(10,2**(t*k))+coef*(k-C(k*k,5))
 cross=(g-b)/coef
 points={lo,hi};x=cross.numerator//cross.denominator
 for i in (x,x+1):
  if lo<i<hi:points.add(i)
 def ceil(x):return -((-x.numerator)//x.denominator)
 return tuple((B,ceil(OS*min(g,b+coef*B))) for B in sorted(points))

@functools.lru_cache(None)
def data(m,d,A,t):
 M=p**d;N=(M-1)//10;bounds=geom_bounds(m,d);ng=len(bounds)
 R=(N,m*((M//p-1)//10),m*(m-1)*((M//p**2-1)//10),m*(m-1)*2*(M//p**2),m,N,*bounds)
 V=[];G=[]
 for a in range(A+1):
  k=m-a
  for s in range((k+4)//5,k+1):
   e=k-s
   geom=tuple(int(e<=i) for i in range(ng))
   if t==0:
    # feasibility columns: both feasible extremal B values suffice.
    v,r=divmod(k-s,4);lo=s*(s-1)+(4-r)*v*(v-1)+r*(v+1)*v
    l,r=divmod(k,s);hi=l*s*(s-1)+r*(r-1)
    es=[(lo,0),(hi,0)]
   else:es=env(k,s,t)
   for B,g in es:V.append((1,a,a*(a-1),B,0,0,*geom));G.append(g)
 W=[(0,0,-((M//p-M//p**2)//10)*P,2*(M//p**2)*P-(M//p)*Q,n,1,*([0]*ng)) for n,P,Q in profiles()]
 return R,V,G,W

def dot(x,y):return sum(a*b for a,b in zip(x,y))

def valid(m,d,A,t,y):
 R,V,G,W=data(m,d,A,t)
 if len(y)!=len(R) or min(y[5:])<0:return False
 if any(OS*dot(y,v)<SCALE*g for v,g in zip(V,G)):return False
 if any(dot(y,v)<0 for v in W):return False
 s=dot(y,R);M=p**d
 return s<0 if t==0 else s<SCALE if t==1 else (s+SCALE)*(F(m)-1)<M*SCALE

def repair(m,d,A,t,y):
 R,V,G,W=data(m,d,A,t);y=list(y)
 y[5:]=[max(0,x) for x in y[5:]]
 y[0]+=max(0,max((SCALE*g+OS-1)//OS-dot(y,v) for v,g in zip(V,G)))
 y[4]+=max(0,max((-dot(y,v)+v[4]-1)//v[4] for v in W))
 return y

# Small fibres. DdSH in fields gives restricted sum size min(p,1+j(n-j)).
# A bounded-multiplicity multiset splits into two balanced distinct sets.
@functools.lru_cache(None)
def L(n,j):
 u=(n+1)//2;v=n//2
 return min(p,1+max(x*(u-x)+(j-x)*(v-j+x) for x in range(max(0,j-v),min(u,j)+1)))
@functools.lru_cache(None)
def contrib(n,r):
 a=[-10000]*p
 for j in range(n+1):a[j*r%p]=max(a[j*r%p],L(n,j)-1)
 return tuple(a)
@functools.lru_cache(None)
def conv(A,B):return tuple(max(A[i]+B[(q-i)%p] for i in range(p)) for q in range(p))
@functools.lru_cache(None)
def subdp(total,classes):
 if classes==0:return {tuple([0]+[-10000]*(p-1))} if total==0 else set()
 return {conv(contrib(n,classes),v) for n in range(total+1) for v in subdp(total-n,classes-1)}

def small_fibre(m,d,k):
 if k>30:return False
 a=m-k;B=F(a);goal=min(p**d,F(m))
 # Every partial sum X is aperiodic. Any nonzero period of a resulting fibre
 # forces its size to be >= |X|+1 and a multiple of that period's order.
 # Aperiodic fibres get Kneser growth by L factors.
 def bound(t):
  if t<0:return 0
  return min(B+t,min(max(p**i*((B+p**i)//p**i),p**i*min(p,max(0,a-5*((p**i-1)//(p-1)))+1)) for i in range(1,d)))
 # d=2: small max line and small F(m) gives validity of both antisymmetric
 # halves, whose BGGH Theorem 1.2 xi is 1 (see manuscript).
 if d==2 and a<=2 and F(m)<=60:return True
 vals=subdp(k,5);z=min(sum(bound(t) for t in v) for v in vals)
 if z>=goal:return True
 # Special m=21,d=3,A=5: span or graph argument, see proof.
 if (m,d,k) in ((21,3,16),(22,3,17)):return z>=121 and min(min(v) for v in vals)>=1 and min(min(v) for v in vals)+B>=13
 return False

# Geometry: q projective functionals of a common dual plane can be normalized
# so the first two are x,y with distinguished classes +/-1. Each nonzero
# projected +/- pair has capacity 22, zero projection capacity 5. Enumerate
# the remaining projective directions and their distinguished absolute class.
# For a choice, total defects is at least the sum of the m cheapest costs.
# We need only the following affine lower bounds; checking at breakpoints
# suffices because the cheapest-cost sum is convex piecewise affine in m.
def verify_geometry():
 # Bitset masks on 60 opposite pairs of F11^2\{0}. Dynamic histogram of misses.
 pts=[(x,y) for x in range(11) for y in range(11) if (x or y) and (x,y)<((-x)%11,(-y)%11)]
 assert len(pts)==60
 masks=[]
 for d in range(12):
  mm=[]
  for s in range(1,6):
   z=0
   for i,(x,y) in enumerate(pts):
    r=x if d==0 else y if d==1 else (x+(d-1)*y)%11
    if r not in (0,s,11-s):z|=1<<i
   mm.append(z)
  masks.append(mm)
 allmask=(1<<60)-1
 def add(H,M):
  # H[j] are disjoint masks of exactly j misses.
  return [H[0]&~M]+[(H[i]&~M)|(H[i-1]&M) for i in range(1,len(H))]+[H[-1]&M]
 start=add(add([allmask],masks[0][0]),masks[1][0]);counts=collections.Counter()
 # For a given q, D_q(m) is piecewise linear at m=71 (and initial q3).
 # Check m=60,71,78 and cheapest-cost breakpoints in [60,78].
 def verify(H,q):
  n=5;cost=0;vals={}
  for j,b in enumerate(H):
   cap=22*b.bit_count()
   if cap:
    for m in range(max(60,n+1),min(78,n+cap)+1):
     v={3:max(0,m-71),4:m-49,5:m-27+max(0,m-71),6:m-5+2*max(0,m-71),7:2*m-32+max(0,m-71)}[q]
     assert cost+(m-n)*j>=v,(q,m,cost+(m-n)*j,v)
    n+=cap;cost+=cap*j
    if n>=78:break
  counts[q]+=1
 def rec(i,q,H):
  if q>=3:verify(H,q)
  if q==7:return
  for d in range(i,12):
   for M in masks[d]:rec(d+1,q+1,add(H,M))
 rec(2,2,start)
 assert counts=={q:math.comb(10,q-2)*5**(q-2) for q in range(3,8)}
 return dict(counts)

def solve(m,d,A,t):
 import numpy as np
 from scipy.optimize import linprog
 R,V,G,W=data(m,d,A,t)
 X=np.array(V+W,dtype=float);b=np.array(R,dtype=float)
 scales=np.maximum(np.maximum(np.max(abs(X),axis=0),abs(b)),1.)
 X=X/scales;b=b/scales;g=np.r_[np.array(G,dtype=float)/OS,np.zeros(len(W))]
 bounds=[(None,None)]*5+[(0,None)]*(len(R)-5)
 lp=linprog(-g,A_eq=X[:,:5].T,b_eq=b[:5],A_ub=X[:,5:].T,b_ub=b[5:],bounds=(0,None),method='highs')
 if lp.success:
  yy=-np.r_[lp.eqlin.marginals,lp.ineqlin.marginals]/scales
  y=repair(m,d,A,t,[round(float(z)*SCALE) for z in yy])
  if valid(m,d,A,t,y):return t,y
 elif lp.status==2:
  # Farkas certificate for an empty feasible set.
  R,V,G,W=data(m,d,A,0)
  X=np.array(V+W,dtype=float)/scales
  lp=linprog(np.zeros(len(R)),A_ub=np.vstack([-X,b]),b_ub=np.r_[np.zeros(len(X)),-1],bounds=bounds,method='highs')
  if lp.success:
   y=repair(m,d,A,0,[round(float(z)*SCALE) for z in lp.x/scales])
   if valid(m,d,A,0,y):return 0,y
 return None

def generate(path):
 check_constants();groups=collections.defaultdict(list);count=collections.Counter();res=[]
 for m,d,k in candidates():
  if large_fibre(m,d,k) or (m<40 and small_fibre(m,d,k)):count['fibre']+=1;continue
  groups[m,d].append(k)
 print('groups',len(groups),'pre-fibre',count,flush=True)
 rows=[]
 for index,((m,d),ks) in enumerate(groups.items(),1):
  for k in sorted(ks):
   A=m-k;z=solve(m,d,A,2)
   if z is None:z=solve(m,d,A,1)
   if z is None:
    res.append((m,d,k));print('RESIDUAL',res[-1],flush=True);continue
   t,y=z;rows.append((m,d,A,t,*y));count[t]+=1;break
  if index%50==0:print('processed',index,'rows',len(rows),'count',count,'res',len(res),flush=True)
 with gzip.open(path,'wt',newline='') as f:
  w=csv.writer(f,lineterminator='\n');w.writerows(rows)
 print('done',count,'residuals',res,flush=True)

def verify(path,geometry=True):
 check_constants()
 if geometry:print('geometry families checked',verify_geometry(),flush=True)
 certs={};count=collections.Counter()
 with gzip.open(path,'rt',newline='') as f:
  for row in csv.reader(f):
   m,d,A,t,*y=map(int,row);assert (m,d) not in certs
   assert valid(m,d,A,t,y),(m,d,A,t);certs[m,d]=A;count[t]+=1
 res=[];c=0
 for m,d,k in candidates():
  c+=1
  if large_fibre(m,d,k):count['large fibre']+=1;continue
  if m<40 and small_fibre(m,d,k):count['small fibre']+=1;continue
  if certs.get((m,d),-1)>=m-k:count['covered']+=1;continue
  res.append((m,d,k))
 print('candidates',c,'counts',dict(count),'residuals',res,flush=True)
 assert not res
 print('PASS exponent eleven exact certificate',flush=True)

if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('--generate',action='store_true');ap.add_argument('--skip-geometry',action='store_true');ap.add_argument('csv',nargs='?',default=str(Path(__file__).with_name('exponent_eleven_certificates.csv.gz')));args=ap.parse_args()
 if args.generate:generate(args.csv)
 verify(args.csv,not args.skip_geometry)
