#!/usr/bin/env python3
# Exact p>256 closure for the pinned rational 13-point model census.
from math import comb
from collections import Counter,defaultdict
import sys
N=13
B2=lambda t:t*(t-1)//2
M=lambda s,k:k*B2(s//k)+(s%k)*(s//k)
def envelope(t,r,L,cap):
 if B2(t)<r*L:return None
 u=[min(sum(max(0,t-j) for j in range(1,i+1)),B2(t)-(r-i)*L,i*cap) for i in range(r+1)]
 return [u[i+1]-u[i] for i in range(r)]
# p>256: F nonempty by the Dyson dichotomy, c>x, and p>2*|Y|.
# Retain a possibly looser m cap 20 using exact convex energy.
configs=defaultdict(list)
for r in range(12,21):
 for m in range(13,21):
  x=m+9
  if any(sum(1+2*r*(i//11) for i in range(t))>t*t for t in range(1,x+1)):continue
  if M(13*(m-1),x)>12*78:continue
  a=envelope(m,r,m-11,12);z=envelope(x,r,m-2,21)
  if a is None or z is None:continue
  configs[r].append((m,a,z,M(13*(m-1),x),M(13*(m-1),m)))
for r in (18,19,20):
 for m,a,z,loA,loX in configs[r]:
  W=envelope(N,r,1,7)
  assert W is not None
  upper=sum(x*y for x,y in zip(W,a))
  assert upper<loA
  print('rank-cap',r,m,'energy upper at w<=7',upper,'lower',loA)
def gapcap(b):
 d=b[-1]-b[0];ds=[{x-y for x in b} for y in b];ans=0
 for g in range(1,d):
  f=sum(sum(1 for u in range(1,g+1) if u in s or u-g-1 in s) for s in ds)
  if f==0:return None
  ans=max(ans,13*22*g//f)
 return ans

def sumset(a,b):return {(x+u,y+v) for x,y in a for u,v in b}
line=Counter();surv=Counter();maxH=defaultdict(int);maxG=defaultdict(int);best=defaultdict(tuple)
planar=Counter();plane_survivors=Counter();maxdet=defaultdict(int);total_lattice=0
for raw in open(sys.argv[1]):
 a=list(map(int,raw.split()));d=a[0];pts=list(zip(a[1::3],a[2::3],a[3::3]));assert len(pts)==13
 if d==1:
  b=sorted(x for x,y,z in pts);assert all(y==z==0 for x,y,z in pts)
  w=sorted(Counter(b[j]-b[i] for j in range(N) for i in range(j)).values(),reverse=True);r=len(w);line[r]+=1
  ms=[m for m,a,z,loA,loX in configs[r] if sum(x*y for x,y in zip(w,a))>=loA and sum(x*y for x,y in zip(w,z))>=loX]
  if not ms:continue
  surv[r]+=1;m=max(ms);span=b[-1]-b[0];H=m*(span-N+2)+2*N-4;maxH[r]=max(maxH[r],H)
  G=gapcap(b);upper=min(H,m+G) if G is not None else H
  if upper>maxG[r]:maxG[r]=upper;best[r]=(b,m,H,G)
 else:
  assert d==2 and all(z==0 for x,y,z in pts)
  L={(x-u,y-v) for x,y,z in pts for u,v,w in pts};r=(len(L)-1)//2;planar[r]+=1
  w=sorted(Counter(min((x-u,y-v),(u-x,v-y)) for i,(x,y,z) in enumerate(pts) for u,v,t in pts[:i]).values(),reverse=True)
  assert len(w)==r
  ms=[m for m,a,z,loA,loX in configs[r] if sum(x*y for x,y in zip(w,a))>=loA and sum(x*y for x,y in zip(w,z))>=loX]
  if not ms:continue
  # In the balanced case the good-row graph has cycle basis of length <=4
  # and diameter <=3; no order-five test is needed.
  assert ms==[13],(pts,ms)
  plane_survivors[r]+=1
  K={(0,0)}
  for _ in range(4):K=sumset(K,L)
  total_lattice+=len(K);assert max(max(abs(x),abs(y)) for x,y in K)<257
  det=max(abs(x*v-y*u) for x,y in K for u,v in K)
  assert det<257
  maxdet[r]=max(maxdet[r],det)
  print('planar survivor',r,'m',ms,'4D',len(K),'maxDet',det,'coordinates',pts)
print('line counts',sorted(line.items()));print('energy survivors',sorted(surv.items()))
print('max H',sorted(maxH.items()));print('max H+gap',sorted(maxG.items()));print('maximizers',sorted(best.items()))
print('planar',sorted(planar.items()),'energy survivors',sorted(plane_survivors.items()),'lattice points',total_lattice,'max determinants',sorted(maxdet.items()))
assert line=={12:1,13:7,14:50,15:246,16:1030,17:3687,18:11814,19:34505,20:93498}
assert planar=={18:1,19:5,20:17}
assert max(maxG.values())==156
assert plane_survivors=={18:1,19:1}
print('PASS: every exact model is excluded for p>256')
