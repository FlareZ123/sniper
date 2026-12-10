"""Exact verifier primitives: outward-rounded dyadic intervals, no floating point."""
from fractions import Fraction as F
from math import isqrt, comb, factorial, prod
from functools import lru_cache
D=1<<40

@lru_cache(maxsize=2048)
def cv(x):
 x=F(x); n=x.numerator*D; d=x.denominator
 return n//d,-((-n)//d)
def iv(a,b=None):return cv(a)[0],cv(a if b is None else b)[1]
Z=(0,0);ONE=(D,D)
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return add(a,neg(b))
def mul(a,b):
 p=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]]
 return min(p)//D,-((-max(p))//D)
def sq(a):
 lo=0 if a[0]<=0<=a[1] else min(a[0]*a[0],a[1]*a[1]);hi=max(a[0]*a[0],a[1]*a[1]);return lo//D,-((-hi)//D)
def sqrt(a):
 if a[1]<0:raise ValueError(a)
 lo=isqrt(max(0,a[0])*D);hi=isqrt(max(0,a[1])*D)
 return lo,hi+(hi*hi!=max(0,a[1])*D)
def scale(a,c):return mul(a,cv(c))
def inter(a,b):return max(a[0],b[0]),min(a[1],b[1])
def overlap(a,b):return max(a[0],b[0])<=min(a[1],b[1])
def U(y):return scale(sub(cv(70),scale(sq(y),63)),F(1,36))
def ybox(s,lo,hi):
 a=sqrt(scale(sub(cv(70),scale(iv(lo,hi),36)),F(1,63)))
 return a if s==1 else neg(a)

def polycoef(w,su,sv,cu=None,cv_=None):
 # coefficients of symmetric bivariate quartic, w length 12, already fractions
 pairs=[(0,0),(0,1),(0,2),(1,1),(0,3),(1,2),(0,4),(1,3),(2,2)]
 mat=[[F(0) for _ in range(5)] for _ in range(5)]
 for (i,j),val in zip(pairs,w):
  mat[i][j]+=val
  if i!=j:mat[j][i]+=val
 mat[0][0]+=w[9]*(su+sv)+w[10]*int(su==sv==-1)
 if cu is not None:mat[0][0]+=w[11]*(q(su,cu)+q(sv,cv_))
 elif w[11]:raise ValueError('q without count states')
 return mat

def q(s,c):return c-(2 if s==-1 else 7)

def coeff_iv(mat):
 # sparse nonzero terms as (i,j,coefficient interval)
 return [(i,j,cv(v)) for i,row in enumerate(mat) for j,v in enumerate(row) if v]

def evalp(poly,y,z):
 yp=[ONE,y,sq(y)];zp=[ONE,z,sq(z)]
 yp+=[mul(yp[2],y),sq(yp[2])];zp+=[mul(zp[2],z),sq(zp[2])]
 r=Z
 for i,j,c in poly:r=add(r,mul(c,mul(yp[i],zp[j])))
 return r

def derivatives(mat):
 dy=[[F(0) for _ in range(5)] for _ in range(5)];dz=[[F(0) for _ in range(5)] for _ in range(5)]
 for i,row in enumerate(mat):
  for j,v in enumerate(row):
   if i:dy[i-1][j]=v*i
   if j:dz[i][j-1]=v*j
 return coeff_iv(dy),coeff_iv(dz)

def lower(poly,dy,dz,y,z):
 # first ordinary interval, then first-order centered mean-value enclosure
 a=evalp(poly,y,z)
 if a[0]>=0:return a[0]
 cy=(y[0]+y[1])//2;cz=(z[0]+z[1])//2
 p=evalp(poly,(cy,cy),(cz,cz))[0]
 ay=evalp(dy,y,z);az=evalp(dz,y,z)
 ry=max(cy-y[0],y[1]-cy);rz=max(cz-z[0],z[1]-cz)
 err=(max(abs(ay[0]),abs(ay[1]))*ry+max(abs(az[0]),abs(az[1]))*rz+D-1)//D
 return max(a[0],p-err)

def phase_possible(x,y,z):
 if x[0]<=-D and x[1]>=D:return True
 u=inter(U(y),(-D,D));v=inter(U(z),(-D,D))
 if u[0]>u[1] or v[0]>v[1]:return False
 uv=mul(u,v)
 # phase Gram relation: x = uv +/- sqrt((1-u^2)(1-v^2))
 r=sqrt(mul(sub(ONE,sq(u)),sub(ONE,sq(v))))
 return overlap(x,add(uv,r)) or overlap(x,sub(uv,r))

def domain_verify(w,x,allowed,max_boxes=200000):
 # allowed list of tuples (s,c,lo,hi), c=None permitted iff q coefficient 0
 nb=0
 if not w[11]:
  merged=[]
  for s in (-1,1):
   rs=sorted((lo,hi) for sg,c,lo,hi in allowed if sg==s)
   for lo,hi in rs:
    if merged and merged[-1][0]==s and lo<=merged[-1][3]:
     a,b,c,d=merged[-1];merged[-1]=(a,b,c,max(d,hi))
    else:merged.append((s,None,lo,hi))
  allowed=merged
 for ia,(su,cu,lu,hu) in enumerate(allowed):
  for sv,cv_,lv,hv in allowed[ia:]:
   mat=polycoef(w,su,sv,cu,cv_);poly=coeff_iv(mat);dy,dz=derivatives(mat)
   stack=[(ybox(su,lu,hu),ybox(sv,lv,hv))]
   while stack:
    y,z=stack.pop();nb+=1
    if nb>max_boxes:return False,nb,('budget',su,cu,sv,cv_,y,z)
    if lower(poly,dy,dz,y,z)>=0:continue
    if not phase_possible(x,y,z):continue
    if max(y[1]-y[0],z[1]-z[0])<=D//(1<<20):return False,nb,('unresolved',su,cu,sv,cv_,y,z)
    if y[1]-y[0]>=z[1]-z[0]:
     m=(y[0]+y[1])//2;stack.extend([((y[0],m),z),((m,y[1]),z)])
    else:
     m=(z[0]+z[1])//2;stack.extend([(y,(z[0],m)),(y,(m,z[1]))])
 return True,nb,None

@lru_cache(None)
def sphere(a,b):
 # exact polynomial in t, sphere moment of u^a v^b
 n=a+b;out=[F(0)]*5
 if n%2:return tuple(out)
 def pair(k):return factorial(k)//(2**(k//2)*factorial(k//2))
 den=prod(7+2*j for j in range(n//2))
 for k in range(min(a,b)+1):
  if (a-k)%2 or (b-k)%2:continue
  out[k]+=F(comb(a,k)*comb(b,k)*factorial(k)*pair(a-k)*pair(b-k),den)
 return tuple(out)
@lru_cache(None)
def mom(a,b):
 # exact offdiag (k!=i,j) sum of y^a z^b
 out=[F(0)]*5
 for i in range(a+1):
  for j in range(b+1):
   k=F(37*comb(a,i)*comb(b,j)*9**(i+j),3**(a+b))
   for l,v in enumerate(sphere(i,j)):out[l]+=k*v
 # subtract diagonal endpoint terms (10/3)^a*((9t+1)/3)^b and vice versa
 for i,j in [(a,b),(b,a)]:
  for k in range(j+1):out[k]-=F(10**i*comb(j,k)*9**k,3**(i+j))
 return tuple(out)

def target_poly(w,s,c):
 pairs=[(0,0),(0,1),(0,2),(1,1),(0,3),(1,2),(0,4),(1,3),(2,2)]
 out=[F(0)]*5
 for (a,b),v in zip(pairs,w):
  for k,m in enumerate(mom(a,b)):out[k]+=v*m*(1+(a!=b))
 out[0]+=w[9]*2*(8-s)+w[10]*c-w[11]*2*q(s,c)
 return out

def horner(p,x):
 r=Z
 for v in reversed(p):r=add(mul(r,x),v)
 return r

def target_verify(w,s,c,lo,hi):
 p=[cv(v) for v in target_poly(w,s,c)]
 # t=(3*y-1)/9, y signed sqrt((70-36*x)/63)
 t=scale(sub(scale(ybox(s,lo,hi),3),ONE),F(1,9))
 stack=[t];nb=0;worst=-10**100
 while stack:
  x=stack.pop();nb+=1;r=horner(p,x)
  if r[1]<0:worst=max(worst,r[1]);continue
  if r[0]>=0 or x[1]-x[0]<=D//(1<<22):return False,nb,r
  m=(x[0]+x[1])//2;stack.extend([(x[0],m),(m,x[1])])
 return True,nb,worst

def edges(i): return F(i-50,50)

def runs(bins):
 out=[]
 for i in sorted(bins):
  if out and i==out[-1][1]:out[-1]=(out[-1][0],i+1)
  else:out.append((i,i+1))
 return out

def require(condition,reason):
 if not condition:raise RuntimeError(reason)

def main():
 import json
 from pathlib import Path
 data=json.loads(Path(__file__).with_name('phase-certificates-agent107.json').read_text())
 keys=[(-1,1),(-1,2),(-1,3),(1,6),(1,7),(1,8)]
 state={k:set(range(100)) for k in keys}
 require([(s,c,d) for s,c,d,_ in data['initial']]==[(-1,0,1),(-1,4,-1),(1,5,1),(1,9,-1)],'initial bounds')
 nboxes=0;ntarget=0
 for s,c,d,wi in data['initial']:
  require(len(wi)==12 and all(type(i)==int for i in wi),'bad coefficients')
  w=[F(i,10**8) for i in wi]
  require(w[10]==d and w[11]==0,'monotonicity')
  ok,n,_=target_verify(w,s,c,-1,1);ntarget+=n
  require(ok,('initial target',s,c))
  ok,n,wit=domain_verify(w,iv(-1,1),[(-1,None,-1,1),(1,None,-1,1)]);nboxes+=n
  require(ok,('initial domain',s,c,wit))
 print('Initial count bounds verified; domain boxes:',nboxes,flush=True)
 for idx,(s,c,lo,hi,wi) in enumerate(data['elimination'],1):
  require((s,c) in state and type(lo)==type(hi)==int and 0<=lo<hi<=100,('bad state',idx))
  require(len(wi)==12 and all(type(i)==int for i in wi),'bad coefficients')
  require(set(range(lo,hi))<=state[s,c],('repeated removal',idx))
  w=[F(i,10**8) for i in wi]
  allowed=[(sg,ct,edges(l),edges(h)) for (sg,ct),bins in state.items() for l,h in runs(bins)]
  ok,n,_=target_verify(w,s,c,edges(lo),edges(hi));ntarget+=n
  require(ok,('target',idx))
  ok,n,wit=domain_verify(w,iv(edges(lo),edges(hi)),allowed);nboxes+=n
  require(ok,('domain',idx,wit))
  state[s,c].difference_update(range(lo,hi))
  if idx%10==0 or idx==len(data['elimination']):
   print('Certificate',idx,'remaining bins:',[len(state[k]) for k in keys],flush=True)
 require(not any(state.values()),'nonempty final state')
 print('PASS: all pair states eliminated;',nboxes,'domain boxes,',ntarget,'target intervals.')

if __name__=='__main__': main()
