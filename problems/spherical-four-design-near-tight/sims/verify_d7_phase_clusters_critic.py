"""Exact replay of the three-stage d=7 mixed-sign phase exclusion.
All arithmetic affecting acceptance is integer, including outward rounding.
Run without -O: python verify_d7_phase_clusters_critic.py
"""
import base64, struct, zlib, sys
from pathlib import Path
if not __debug__: raise RuntimeError("Run without -O")
from math import isqrt
# Exact outward-rounded fixed point intervals, endpoints are integers / Q.
Q=10**12
class I:
 __slots__=('l','h')
 def __init__(self,l,h=None):self.l=l;self.h=l if h is None else h
 @staticmethod
 def rat(n,d=1):return I(n*Q//d,-(-n*Q//d))
 def __add__(a,b):
  if not isinstance(b,I):b=I.rat(b)
  return I(a.l+b.l,a.h+b.h)
 __radd__=__add__
 def __neg__(a):return I(-a.h,-a.l)
 def __sub__(a,b):return a+-b
 def __rsub__(a,b):return -a+b
 def __mul__(a,b):
  if not isinstance(b,I):b=I.rat(b)
  z=(a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h)
  return I(min(z)//Q,-(-max(z)//Q))
 __rmul__=__mul__
 def __truediv__(a,b):
  if not isinstance(b,I):b=I.rat(b)
  assert b.l>0 or b.h<0,(a.l,a.h,b.l,b.h)
  if b.h<0:return -a/-b
  return a*I(Q*Q//b.h,-(-Q*Q//b.l))
 def sq(a):
  lo=0 if a.l<=0<=a.h else min(a.l*a.l,a.h*a.h)
  hi=max(a.l*a.l,a.h*a.h)
  return I(lo//Q,-(-hi//Q))
 def sqrt(a):
  assert a.l>=0,(a.l,a.h)
  return I(isqrt(a.l*Q),isqrt(a.h*Q)+1)
 def __repr__(a):return f'[{a.l/Q},{a.h/Q}]'
class D:
 __slots__=('v','s','y')
 def __init__(a,v,s=None,y=None):
  a.v=v if isinstance(v,I) else I.rat(v);a.s=I(0) if s is None else s;a.y=I(0) if y is None else y
 def __add__(a,b):
  if not isinstance(b,D):b=D(b)
  return D(a.v+b.v,a.s+b.s,a.y+b.y)
 __radd__=__add__
 def __neg__(a):return D(-a.v,-a.s,-a.y)
 def __sub__(a,b):return a+-b
 def __rsub__(a,b):return -a+b
 def __mul__(a,b):
  if not isinstance(b,D):b=D(b)
  return D(a.v*b.v,a.s*b.v+a.v*b.s,a.y*b.v+a.v*b.y)
 __rmul__=__mul__
 def __truediv__(a,b):
  if not isinstance(b,D):b=D(b)
  return D(a.v/b.v,(a.s*b.v-a.v*b.s)/b.v.sq(),(a.y*b.v-a.v*b.y)/b.v.sq())
 def sq(a):return D(a.v.sq(),2*a.v*a.s,2*a.v*a.y)
 def sqrt(a):
  r=a.v.sqrt();return D(r,a.s/(2*r),a.y/(2*r))
H=I.rat(36,7)

def features(s,y,reflect,u,z,e):
 # y=tan(phi/2) for phi<=pi/2; reflect t for phi>=pi/2.
 v=(1-s.sq()).sqrt(); den=1+y.sq(); t=(1-y.sq())/den; w=2*y/den
 if reflect:t=-t
 a=s*t+v*w;b=s*t-v*w
 # For broad boxes, bound actual cosines in [-1,1] separately (not needed after subdivision).
 # Avoid taking sqrt of a potentially nonpositive interval from naive dependency.
 X=(10-D(H)*a).sqrt()*u if isinstance(s,D) else (10-H*a).sqrt()*u
 Y=(10-D(H)*b).sqrt()*z if isinstance(s,D) else (10-H*b).sqrt()*z
 P=(10+(D(H) if isinstance(s,D) else H)*(1-2*s.sq())).sqrt()*((-1)**e)
 return a,b,P,X,Y,[1,t,t.sq(),X+Y,t*(X+Y),w*(X-Y),X*Y,t*X*Y,u+z]

def moments(s,e):
 v=(1-s.sq()).sqrt(); P=(10+H*(1-2*s.sq())).sqrt()*((-1)**e)
 return [35,-2*s,I.rat(37,2)-2*s.sq(),54-2*P,-2*s*(10+P),-2*v*(10-P),I.rat(193,7)*P-I.rat(74,7),-20*s*P,14+4*e]

def dot(lam,fs):
 if any(isinstance(f,D) for f in fs):return sum((f if isinstance(f,D) else D(f))*D(I(a)) for a,f in zip(lam,fs))
 return sum(f*I(a) for a,f in zip(lam,fs))

def forbidden(a,u,gaps):
 l,h=gaps[int(u<0)]
 lo=2*I(l).sq()-1;hi=2*I(h).sq()-1
 return a.l>=lo.h and a.h<=hi.l

def check_box(lam,e,direction,slo,shi,gaps,maxnodes=300000):
 count=0; pruned=0; stack=[(slo,shi,0,Q,r,u,z,0) for r in [False,True] for u in [-1,1] for z in [-1,1]]
 while stack:
  sl,sh,yl,yh,r,u,z,depth=stack.pop();count+=1
  if count>maxnodes:return False,count,pruned,'budget'
  si,yi=I(sl,sh),I(yl,yh)
  try:
   a,b,P,X,Y,F=features(si,yi,r,u,z,e)
  except (AssertionError,ZeroDivisionError):
   a=None
  if a is not None:
   if forbidden(a,u,gaps) or forbidden(b,z,gaps):pruned+=1;continue
   p=(P-1)/9;x=(X-1)/9;y=(Y-1)/9
   det=1+2*p*x*y-p.sq()-x.sq()-y.sq()
   if det.h<0:pruned+=1;continue
   bound=dot(lam,F); obj=direction*int(u<0 and z<0)
   if bound.h<=obj*Q:continue
   # Mean-value enclosure, with exact derivative intervals on the whole box.
   try:
    Dsi=D(si,I(Q),I(0));Dyi=D(yi,I(0),I(Q))
    _,_,_,_,_,fd=features(Dsi,Dyi,r,u,z,e)
    dd=dot(lam,fd); sm=(sl+sh)//2;ym=(yl+yh)//2
    _,_,_,_,_,fm=features(I(sm),I(ym),r,u,z,e)
    mid=dot(lam,fm);ds=I(sl-sm,sh-sm);dy=I(yl-ym,yh-ym)
    mv=mid+dd.s*ds+dd.y*dy
    if mv.h<=obj*Q:continue
    # Prefer splitting the coordinate whose linear error is larger, but s is typically narrow.
    se=max(abs(dd.s.l),abs(dd.s.h))*(sh-sl)
    ye=max(abs(dd.y.l),abs(dd.y.h))*(yh-yl)
   except (AssertionError,ZeroDivisionError,AttributeError):se=sh-sl;ye=yh-yl
  else:se=sh-sl;ye=yh-yl
  if depth>40 or (sh-sl<=1 and yh-yl<=1):return False,count,pruned,('unresolved',sl,sh,yl,yh,r,u,z)
  # Optional rejection at a demonstrably violating midpoint (never accepts a box).
  if depth>6:
   sm=(sl+sh)//2;ym=(yl+yh)//2
   am,bm,pm,xm,ym0,fm=features(I(sm),I(ym),r,u,z,e)
   def clearly_allowed(a,u):
    l,h=gaps[int(u<0)];lo=2*I(l).sq()-1;hi=2*I(h).sq()-1
    return a.h<lo.l or a.l>hi.h
   pp=(pm-1)/9;xx=(xm-1)/9;yy=(ym0-1)/9
   dm=1+2*pp*xx*yy-pp.sq()-xx.sq()-yy.sq()
   if clearly_allowed(am,u) and clearly_allowed(bm,z) and dm.l>=0 and dot(lam,fm).l>direction*int(u<0 and z<0)*Q:
    return False,count,pruned,('violated',sm,ym,r,u,z)
  if (se>ye and sh-sl>1) or yh-yl<=1:
   mid=(sl+sh)//2;stack.extend([(sl,mid,yl,yh,r,u,z,depth+1),(mid,sh,yl,yh,r,u,z,depth+1)])
  else:
   mid=(yl+yh)//2;stack.extend([(sl,sh,yl,mid,r,u,z,depth+1),(sl,sh,mid,yh,r,u,z,depth+1)])
 return True,count,pruned,'ok'

def verify_row(row,gaps):
 e,direction,lo,hi,threshold,lam=row
 val=dot(lam,moments(I(lo,hi),e))
 if val.l<=threshold*Q:return False,0,0,('objective',val)
 return check_box(lam,e,direction,lo,hi,gaps)

def load_certificate(path):
 data=zlib.decompress(base64.b64decode(Path(path).read_bytes()))
 pos=0
 def take(fmt):
  nonlocal pos
  a=struct.unpack_from(fmt,data,pos);pos+=struct.calcsize(fmt);return a
 ns,=take('>B');assert ns==3
 stages=[];old=[[330000000000,600000000000],[370000000000,620000000000]]
 for _ in range(ns):
  p,q,r,s,n=take('>4qH');new=[[p,q],[r,s]];rows=[]
  for _ in range(n):
   e,d,lo,hi,*lam=take('>Bb2q9i');assert e in (0,1) and d in (-1,1)
   th=(7 if e==0 else 1) if d==1 else (-8 if e==0 else -2)
   rows.append([e,d,lo,hi,th,[v*10**5 for v in lam]])
  stages.append({'old':old,'new':new,'rows':rows});old=new
 assert pos==len(data)
 return stages

def replay(path):
 stages=load_certificate(path);gaps=[[330000000000,600000000000],[370000000000,620000000000]]
 for st in stages:
  assert st['old']==gaps
  new=st['new'];rows=st['rows'];n=p=0
  for e in [0,1]:
   l,h=gaps[e];L,H0=new[e];assert 0<=L<=l<=h<=H0<=Q
   for di,th in [(1,7 if e==0 else 1),(-1,-8 if e==0 else -2)]:
    r=sorted((x for x in rows if x[0]==e and x[1]==di),key=lambda x:x[2]);cur=L
    for row in r:
     ee,dd,a,b,threshold,lam=row
     assert threshold==th and len(lam)==9 and a<b
     if cur==l:cur=h
     assert a==cur and (b<=l or h<=a<=b<=H0)
     ok,nn,pp,detail=verify_row(row,gaps);assert ok,(row,detail);n+=nn;p+=pp;cur=b
    if cur==l:cur=h
    assert cur==H0,(e,di,cur,H0)
  print('PASS stage',new,'rows',len(rows),'boxes',n,'geometry-pruned',p,flush=True);gaps=new
 print('PASS all stages',gaps)

 assert gaps==[[230000000000,610000000000],[260000000000,635000000000]]
 # alpha=acos(c_hi), beta=acos(c_lo); prove alpha<105 degrees,
 # beta>135 degrees, and beta-alpha>45 degrees without trigonometric numerics.
 cl=2*I.rat(26,100).sq()-1;ch=2*I.rat(61,100).sq()-1
 c45=I.rat(1,2).sqrt();c105=(I.rat(2).sqrt()-I.rat(6).sqrt())/4
 cdelta=cl*ch+(1-cl.sq()).sqrt()*(1-ch.sq()).sqrt()
 assert ch.l>c105.h and cl.h<(-c45).l and cdelta.h<c45.l
 # Distinct squarefree radicands for the 4-phase obstruction.
 sf=[]
 for n in range(1,13):
  k=n*(37-3*n);p=2
  while p*p<=k:
   while k%(p*p)==0:k//=p*p
   p+=1
  sf.append(k)
 assert sf==[34,62,21,1,110,114,7,26,10,70,11,3]
 assert len(set(sf))==12
 print('PASS exact angular comparisons and four-support squarefree test')
if __name__=='__main__':
 replay(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('d7_phase_clusters_critic.b64'))
