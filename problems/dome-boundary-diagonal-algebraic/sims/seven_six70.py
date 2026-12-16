#!/usr/bin/env python3
from collections import Counter
from functools import lru_cache
from itertools import combinations
from math import gcd,lcm
from sympy import sqrt
from sympy.polys.rings import ring
from sympy.polys.domains import QQ, GF
import six_reflect70 as S6
from splitter70 import det
from six_depend37 import CASES,geometry,prop
from alltopos37 import triangulations,eds,canon
from cert_gb import certify

# Nonadjacent extra pairs: same canonical order convention as A37.
def nonadjacent():
 C=set()
 for a,b in combinations(range(4),2):
  links={i:[(i-1)%4]+[4+j for j,x in enumerate((a,b)) if x==i]+[i] for i in range(4)}
  cyc=tuple(x for i in range(4) for x in links[i][1:])
  forb={tuple(sorted((x,y))) for L in links.values() for k,x in enumerate(L) for y in L[k+2:]}
  for f in triangulations(cyc):
   E=eds(f)
   if E&forb or (4,5) in E:continue
   C.add(canon(E,a,b))
 return sorted(C)
CASES['nonadj']=nonadjacent()
assert len(CASES['nonadj'])==3

# All coefficients in Q(sqrt(11)) for AC, Q for BD.
def geom(axis):
 K=QQ.algebraic_field(sqrt(11)) if axis=='AC' else QQ
 c=K.convert; s=c(sqrt(11)) if axis=='AC' else c(0)
 A,B,C,D=[tuple(c(x) for x in v) for v in [(-10,0,0),(0,20,10),(10,0,0),(0,-20,10)]]
 if axis=='AC':D=(c(0),(-28-8*s)/3, (14-16*s)/3) # D1=(0,-7/30-s/15,7/60-2s/15)*40
 else:A=(c(10),c(0),c(20))
 pts=[A,B,C,D];M=[];U=[];V=[]
 dot=lambda a,b:sum(x*y*z for x,y,z in zip(a,b,(1,3,3)))
 for i in range(4):
  a,b=pts[i],pts[(i+1)%4];d=tuple((y-x)/40 for x,y in zip(a,b)); assert dot(d,d)==K.one
  w=(d[0]-1,d[1],d[2]); assert dot(w,w)!=K.zero
  def refl(v):return tuple(20*(x-2*dot(w,v)*y/dot(w,w)) for x,y in zip(v,w))
  M.append(tuple((x+y)/2 for x,y in zip(a,b)));U.append(refl((0,1,0)));V.append(refl((0,0,1)))
  assert dot(U[-1],U[-1])==dot(V[-1],V[-1])==c(1200) and dot(U[-1],V[-1])==dot(U[-1],d)==dot(V[-1],d)==K.zero
 return K,M+pts,U,V

def rootlift(p,r,powN):
 mod=p
 assert (r*r-11)%mod==0 and 2*r%p
 for i in range(1,powN):
  r+=mod*((-(r*r-11)//mod)*pow(2*r,-1,p)%p);mod*=p
 assert (r*r-11)%mod==0
 return r,mod

class ShiftCore:
 axis='BD'
 def __init__(self,kind,num):
  self.K,M,U,V=geom(self.axis);self.M=M
  if kind=='double':
   self.E={(i,j) for i in range(8) for j in range(i+1,8) if (i<4 and j<4 and (j-i)%2==1) or (i<4<=j and j in (4+i,4+(i+1)%4)) or (i>=4 and (j-i)%2==1)}
   self.N={};self.dep=[];self.D=prop(self.E,[])
  else:self.E,self.N,self.dep=geometry(CASES[kind][num]);self.D=prop(self.E,self.dep)
  R,*t=ring('t0,t1,t2,t3',self.K,'grevlex');self.R=R;self.t=t
  self.M=[tuple(R(x) for x in a) for a in M];U=[tuple(R(x) for x in a) for a in U];V=[tuple(R(x) for x in a) for a in V]
  self.d=[1+x*x for x in t]+[R.one]*4
  self.U=[tuple(U[i][j]*(1-t[i]*t[i])+2*V[i][j]*t[i] for j in range(3)) for i in range(4)]+[(R.zero,)*3]*4
  self.factors=[(d,tuple(2*(i==j) for j in range(4))) for i,d in enumerate(self.d[:4])];self.polys=[];self.keys=set()
  for pair in self.D:self.frac(pair)
 def add(self,f,deg,label):
  f=self.R(f)
  if not f:return
  deg=list(deg)
  for g,d in self.factors:
   if g.is_ground and not any(d):continue
   while all(a>=b for a,b in zip(deg,d)):
    h,r=f.div(g)
    if r:break
    if any(max((e[i] for e in h),default=0)>deg[i]-d[i] for i in range(4)):break
    f=h;deg=[a-b for a,b in zip(deg,d)]
  assert all(all(x<=y for x,y in zip(e,deg)) for e in f),(label,deg,f)
  f=f/f.LC
  key=(tuple(deg),f)
  if key not in self.keys:self.keys.add(key);self.polys.append((label,f,tuple(deg)))
 @lru_cache(None)
 def reduce(self,p,r):
  out=[]
  for name,f,d in self.polys:
   # Scale each polynomial by a nonzero rational factor to primitive Z[s] coefficients.
   cs={e:([c] if self.K==QQ else c.to_list()) for e,c in f.items()}
   D=lcm(*(int(c.denominator) for row in cs.values() for c in row))
   cs={e:[int(c*D) for c in row] for e,row in cs.items()}
   g=gcd(*(c for row in cs.values() for c in row));cs={e:[c//g for c in row] for e,row in cs.items()}
   # Compute reduction at the chosen simple root, dividing by the common local valuation.
   # All arithmetic exact, no assumption of a real embedding at the chosen place.
   n=1
   while True:
    rho,mod=rootlift(p,r,n) if self.K!=QQ else (0,p**n)
    vals={e:sum(c*rho**i for i,c in enumerate(row[::-1]))%mod for e,row in cs.items()}
    if any(vals.values()):break
    n+=1
   div=p**(n-1); assert all(v%div==0 for v in vals.values())
   out.append((name,{e:v//div for e,v in vals.items() if v},d))
  return out
 def chart(self,p,r,mask):
  R,*_=ring('t0,t1,t2,t3',GF(p),'grevlex');out=[]
  for label,f,d in self.reduce(p,r):
   g=R.from_dict({tuple(0 if mask>>i&1 else x for i,x in enumerate(e)):c for e,c in f.items() if all(not mask>>i&1 or x==d[i] for i,x in enumerate(e))})
   if g:out.append(g)
  return out

class ShiftBase(ShiftCore,S6.Base):pass
class ShiftReflect(S6.System,ShiftBase):pass
class ShiftCof(ShiftBase):
 @lru_cache(None)
 def row(self,h,i):
    n,fs=self.frac((i,h));e=self.product(fs);d=self.d[i];N=self.U[i];M=self.M[i]
    coords=[M[k]*d+N[k] for k in range(3)]
    norm=(self.dot(M,M)+1200*(i<4))*d+2*self.dot(M,N)
    return [2*e*coords[0],6*e*coords[1],6*e*coords[2],1600*n*d-e*norm,-e*d],fs+Counter([i] if i<4 else [])
 @lru_cache(None)
 def cof(self,h,inds):
    rows=[self.row(h,i) for i in inds];fs=sum((f for _,f in rows),Counter());M=[r for r,_ in rows]
    v=[(-1)**k*det([row[:k]+row[k+1:] for row in M]) for k in range(5)]
    # cancel common denominators from all entries, safe for real points
    deg=self.degree(fs)
    for g,d in self.factors:
        if g.is_ground and not any(d):continue
        while all(a>=b for a,b in zip(deg,d)):
            qr=[self.R(x).div(g) for x in v]
            if any(r for q,r in qr):break
            if any(any(max((e[i] for e in q),default=0)>deg[i]-d[i] for i in range(4)) for q,r in qr):break
            v=[q for q,r in qr];deg=tuple(a-b for a,b in zip(deg,d))
    return v,deg
 def anchor_sets(self,h,size):
    I=[i for i in range(8) if (i,h) in self.D]
    return sorted(combinations(I,size),key=lambda L:(sum(sum(self.row(h,i)[1].values()) for i in L),L))
 def ranks(self,limit=10):
    for h in (8,9):
        for I in self.anchor_sets(h,5)[:limit]:
            rows=[self.row(h,i) for i in I];fs=sum((f for _,f in rows),Counter());self.add(det([r for r,_ in rows]),self.degree(fs),f'L{h}'+''.join(map(str,I)))
        for I in self.anchor_sets(h,4)[:limit]:
            z,deg=self.cof(h,I);self.add(self.dot(z[:3],z[:3])-z[3]*z[4],tuple(2*a for a in deg),f'S{h}'+''.join(map(str,I)))

def circle(S,num):
 O=4 if num==2 else 5
 a,b=(0,3) if num==2 else (0,1)
 assert set(S.N[8])=={a,b,O,9} and set(S.N[9])=={0,1,2,3,8}
 p,r,A=[S.P[i] for i in (a,b,O)]
 u=S.distance(a,b);v=S.distance(O,9);C=1-2*v/(4-u)
 m=[(x+y)*QQ(1,2) for x,y in zip(p,r)];w=[x-y for x,y in zip(A,m)];e=[x-y for x,y in zip(r,p)]
 n=[3*(e[1]*w[2]-e[2]*w[1]),e[2]*w[0]-e[0]*w[2],e[0]*w[1]-e[1]*w[0]]
 K=[x+C*y for x,y in zip(m,w)];B2=(1-C*C)/(1600*u);LH=[]
 for i in (k for k in range(4) if k not in (a,b)):
  X=S.P[i];d=[x-y for x,y in zip(X,p)];L=2*S.dot(K,d)-S.dot(X,X)+S.dot(p,p);H=2*S.dot(n,d)
  LH.append((L,H));S.eq(L*L-B2*H*H,f'circle{i}')
 (L,H),(l,h)=LH;S.eq(L*h-l*H,'circle-cross')

def build(axis,kind,num,mode=None):
 ShiftReflect.axis=ShiftCof.axis=ShiftBase.axis=axis
 if kind=='double':
  S=ShiftCof(kind,num);S.init();n,fs=S.frac((0,2));m,gs=S.frac((1,3));d,e=S.product(fs),S.product(gs)
  S.add(n*(4*e-m)**2-d*(8*e-3*m)**2,S.degree(fs+gs+gs),'triple-step')
 elif kind=='nonadj':S=ShiftCof(kind,num);S.init()
 elif (kind,num) in [('adj',0),('adj',2),('adj',3),('adj',9),('one',0),('one',3)] or mode=='cof':
  S=ShiftCof(kind,num);S.init();S.ranks(2)
 elif kind=='one' and num in (2,4):S=ShiftReflect(kind,num,0);S.init();circle(S,num)
 else:
  S=ShiftReflect(kind,num,1 if kind=='adj' and num in (4,6,8,11) else 2);S.init();S.edges();S.reflections();S.distances_check()
 return S

def check(S,p,r):
 N=T=0
 for mask in range(16):
  f=S.chart(p,r,mask)
  try:n,t,_=certify(p,4,[{e:int(c)%p for e,c in h.items()} for h in f],[{(0,0,0,0):1}])
  except AssertionError:return False,mask,0
  N+=n;T+=t
 return True,N,T

# Fixed successful certificate choices, not a prime search.
CASES7=[('double',0)]+[('nonadj',i) for i in range(3)]+[('adj',i) for i in range(13)]+[('one',i) for i in range(6)]
SPECIAL={('adj',6):(7,5),('adj',7):(19,7),('adj',8):(19,7),('one',4):(7,5),('nonadj',0):(7,5),('nonadj',1):(19,7)}
if __name__=='__main__':
 import sys,time
 selected=None if len(sys.argv)==1 else (sys.argv[1],sys.argv[2],int(sys.argv[3]))
 N=T=C=0
 for axis in ('AC','BD'):
  for kind,num in CASES7:
   if selected is not None and (axis,kind,num)!=selected:continue
   S=build(axis,kind,num)
   p,r=SPECIAL.get((kind,num),(7,2)) if axis=='AC' else (7,0)
   ok,n,t=check(S,p,r);assert ok,(axis,kind,num,p,r,n)
   N+=n;T+=t;C+=16
   print(axis,kind,num,p,r,'PASS',n,t,flush=True)
 assert C==(736 if selected is None else 16)
 print('TOTAL',C,N,T,flush=True)
