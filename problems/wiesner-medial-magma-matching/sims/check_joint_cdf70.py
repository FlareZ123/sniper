"""Exact directed-rounding checker for A70 joint CDF/charge variance certificates.
No solver or floating arithmetic in check(). Generation may use scipy.
"""
from fractions import Fraction as F
from math import isqrt
import json,sys
Q=10**14
ROWS=[([24,48,74],[43,83,66],1247),([34,57,79],[48,96,48],1201),([29,43,55,84],[47,23,72,50],1221),([23,39,44,65,78],[39,30,36,71,16],1266),([22,41,49,70,73,76,82,87],[38,39,27,48,10,2,9,19],1214),([40,76],[96,96],1207),([56,80],[128,64],1152),([58,77],[128,64],1152),([61,71],[128,64],1152),([62,68],[128,64],1152),([33,43,73,84],[64,64,48,16],1280),([29,41,69,82],[48,80,32,32],1283),([25,36,47,73],[32,32,64,64],1280),([36,48,72],[64,64,64],1280),([64],[192],1152),([48],[192],1344),([44,64],[48,144],1229),([60,72],[120,72],1152),([64,68],[96,96],1152),([56,68],[48,144],1200),([64,68],[48,144],1152)]

def profiles(ts,cap):
 if not ts:yield ()
 else:
  for a in range(cap//ts[0]+1):
   for b in profiles(ts[1:],cap-a*ts[0]):yield (a,)+b

def validate():
 count=0
 # First six inherited A10 affine/matrix rows, C3 of A65.
 # Remaining 15 are A19's scalar rows, checked here for AC activation.
 for ts,ws,rhs in ROWS:
  assert len(ts)==len(ws) and 0<ts[0]<96 and ts[-1]<96 and all(a<b for a,b in zip(ts,ts[1:])) and all(w>0 for w in ws) and sum(ws)==192
 for ts,ws,rhs in ROWS[6:]:
  v=[sum(ws[:i+1]) for i in range(len(ws))]
  for a in profiles(ts,191):
   s=sum(ai*vi for ai,vi in zip(a,v)); q=sum(ai*vi*vi for ai,vi in zip(a,v)); m=max([vi for ai,vi in zip(a,v) if ai]+[0])
   assert s*s-q<=(rhs-768)*(s-m),(ts,a)
   count+=1
 return count

def floorq(x):return (Q*x).__floor__()
def sqrt_upper(x,S):
 assert x>=0
 y=isqrt((x*S*S).__floor__())
 return F(y+(F(y*y,S*S)<x),S)

def base_lower(a,b,d):
 assert 2<=a<b<=F(23,10) and F(139,20)<=d<=7
 assert 1-a+a**3/d>0
 return a*a/d*(1-a+a**3/d)**2+2/b-1

def check(data,a=None,b=None,d=None):
 N=data['N'];S=data['S'];J=N//2
 assert isinstance(N,int) and N%192==0 and isinstance(S,int) and S>0
 if a is None:a=F(str(data['a']))
 if b is None:b=F(str(data['b']))
 if d is None:d=F(str(data['d']))
 assert 2<=a<b<=F(23,10) and F(139,20)<=d<=7
 assert 1-a+a**3/d>0
 # lower mean normalized charge, exactly directed down; cap s by exact sqrt.
 req2=a*a/d*(1-a+a**3/d)**2
 s0=isqrt((req2*S*S).__floor__())
 assert isinstance(data['s'],int)
 s=F(min(data['s'],s0),S)
 assert s>=0 and s*s<=req2
 c=floorq(s*s+2/b);P=[0]*(J+1);C=[0]*(J+1);capcost=[];allowed=[]
 def term(const,pp,qq,lam):
  nonlocal c
  assert lam>=0
  c+=floorq(lam*const)
  for k,v in pp:
   assert 0<=k<=J
   P[k]+=floorq(lam*v)
  for k,v in qq:
   assert 0<=k<=J
   C[k]+=floorq(lam*v)
 assert len(data['tangents'])==J
 for j,tt in enumerate(data['tangents'],1):
  assert sum(w for r,w in tt)<=S
  l,u=F(j-1,N),F(j,N);z=min(max(F(1),a*l),b*u);A=1/z**2
  for r0,w in tt:
   assert 0<=r0<=S and w>=0 and isinstance(r0,int) and isinstance(w,int)
   r=F(r0,S);cc=max(F(0),1-A)-A*r*r;B=2*A*r;de=A*(1-r)**2-1
   term(cc,[(j-1,B)],[(j-1 if de>=0 else j,de)],F(w,S*N))
  h=min(max(1/b,l),u);v=max(F(0),min(1-2*l,1-h-1/(b*b*h)))
  ch=sqrt_upper(v,S);capcost.append(floorq(max(F(0),s-ch)**2 if data['mode']&2 else F(0)))
  allowed.append(b*b*u*(1-u)>=1)
 for desc,w0 in data['global']:
  assert isinstance(w0,int) and w0>=0
  lam=F(w0,S*N);kind=desc[0]
  if kind=='q':
   k=desc[1];assert 0<k<J;term(F(0),[(k,F(-1))],[(k,F(1))],lam)
  elif kind=='s':
   _,k,q0=desc;assert 0<k<J and 0<=q0<=S and isinstance(q0,int)
   L=min(F(1),F((N-1)//k,4));q=F(q0,S)
   term(1-L-(1-L)*q*q,[(k,F(-2))],[(k,2*L+2*(1-L)*q)],lam)
  elif kind=='g':
   _,ix,qs,activated=desc;assert 0<=ix<len(ROWS) and activated in (0,1)
   ts,ws,rhs=ROWS[ix];assert len(qs)==len(ts) and all(0<=q<=S and isinstance(q,int) for q in qs)
   if activated:assert ix>=6
   ks=[t*N//192 for t in ts];w=[F(v,192) for v in ws];L=F(rhs,768)-1
   co=w[:];extra=[F(0)]*len(w)
   if activated:co[0]-=L;extra[0]=2*L
   q=[F(x,S) for x in qs];cc=2-F(rhs,768)-sum(max(F(0),v)*x*x for v,x in zip(co,q))
   cq=[(k,(2*v*x if v>=0 else v)+e) for k,v,x,e in zip(ks,co,q,extra)]
   term(cc,[(k,-2*v) for k,v in zip(ks,w)],cq,lam)
  else:raise AssertionError(kind)
 # The original lower bound dominates this linear expression on feasible laws.
 # Minimize over independent barycentre and cap histograms.
 sp=0;sq=0;mp=None;mq=None
 for j in range(J,0,-1):
  sp+=P[j];sq+=C[j]
  mp=sp if mp is None else min(mp,sp)
  if allowed[j-1]:
   val=sq+capcost[j-1];mq=val if mq is None else min(mq,val)
 assert mp is not None and mq is not None
 return F(c+mp+mq-Q,Q)

def verify_cover(cert):
 d=F(cert['d']);assert F(139,20)<=d<=7
 k=20000;gaps=[]
 for a0,b0,data in cert['intervals']:
  assert a0==k and isinstance(a0,int) and isinstance(b0,int) and a0<b0
  a,b=F(a0,10000),F(b0,10000)
  gap=base_lower(a,b,d) if data is None else check(data,a,b,d)
  assert gap>0,(a,b,gap)
  gaps.append(gap);k=b0
 assert k==23000
 y=F(23,10);L=1-y+y**3/d
 base=y*y/d*L*L+2/y
 der=2*y/d*L*L+2*y*y/d*L*(-1+3*y*y/d)-2/y**2
 assert L>0 and -1+3*y*y/d>0 and base>1 and der>0
 # B is convex for y>=2, since L positive, increasing, convex there.
 return len(gaps),min(gaps)

if __name__=='__main__':
 print('validated',validate(),'scalar profiles')
 for p in sys.argv[1:]:
  print('PASS cover',p,verify_cover(json.load(open(p))))
