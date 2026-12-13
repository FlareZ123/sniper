# Exact weighted renewal envelope and scalar certificate.
from fractions import Fraction as F
from math import factorial, comb
from pathlib import Path
import sys
import numpy as np
nb,N,bn,bd,emax=map(int,sys.argv[1:6]) if len(sys.argv)>=6 else (16,9,13,20,7)
M=int(sys.argv[6]) if len(sys.argv)>6 else 200
end=int(sys.argv[7]) if len(sys.argv)>7 else 160
a=F(sys.argv[8]) if len(sys.argv)>8 else F(77,50)
b=F(sys.argv[9]) if len(sys.argv)>9 else F(0)
target=F(sys.argv[10]) if len(sys.argv)>10 else F(3083,2000)
D=10**9; C=10**8; Q=nb*bd; B=F(bn,bd); q=1-B
assert 0<=b<a and 0<end<M and a>1+b
path=Path(f'weighted-{nb}-{N}-{bn}-{bd}-{emax}.bin')
count,nk=map(int,np.fromfile(path,dtype='<u8',count=2))
assert count==comb(nb+N-1,N)
kernels=np.fromfile(path,dtype='<i4',offset=16,count=4*nk).reshape(nk,4)
assert path.stat().st_size==16+16*nk+4*count*nk
f=np.memmap(path,dtype='<u4',offset=16+16*nk,mode='r',shape=(nk,count))
x=f.astype('int64'); assert x.min()>=0 and x.max()<=4*D
idx={tuple(map(int,row)):i for i,row in enumerate(kernels)}
assert len(idx)==nk
for j,(n,k,cut,h) in enumerate(kernels):
 if k in (0,1,4,5):assert x[j].max()<=D
cuts=sorted({int(z[2]) for z in kernels if z[1]==4})
for n in range(2,N+1):
 for k in (0,2):assert np.all(x[idx[n,k,0,0]]<=x[idx[n,k+1,0,0]])
assert all((n,4,cut,k) in idx for cut in cuts for n in range(2,emax+1) for k in range(3))
def ceil(z):return -((-z.numerator)//z.denominator)
def lowexp(z):
 assert z>=0
 return max(F(0),sum((-z)**j/F(factorial(j)) for j in range(16)))
def log_bounds(y,terms=60):
 assert y>0
 if y<1:
  lo,hi=log_bounds(1/y,terms);return -hi,-lo
 z=(y-1)/(y+1);assert 0<=z<1
 lo=2*sum(z**(2*k+1)/F(2*k+1) for k in range(terms))
 return lo,lo+2*z**(2*terms+1)/(F(2*terms+1)*(1-z*z))
def tail_upper(c):
 k=6
 z=F(0)
 for j in range(k+1):
  u=F(1,2**(j+1)) if j<k else F(1,2**k)
  z+=u*sum((-1)**i*comb(j,i)*c**(N+i+1)/F(N+i+1) for i in range(j+1))
 return z

def mulcol(co,k):return co*x[k]

def compute():
 raw=[];which=[]
 for i in range(end):
  l,h=F(i,M),F(i+1,M)
  pc=[ceil(C*a*(-1)**n*(h if n%2==0 else l)**n/n) for n in range(2,N+1)]
  jc=[ceil(C*b*(-1)**n*(h if n%2==0 else l)**n) for n in range(2,N)]
  jc.append(ceil(-C*b*l**N/(1+l)))
  mu=ceil(C*b*(h+h**(N+1))/(1+h)**2)
  bound=(sum(abs(c) for c in pc)+sum(abs(c) for c in jc)*4+abs(mu))*D
  assert bound<2**63
  base=mulcol(mu,idx[1,5,0,0])
  oldP=None
  for n in range(2,N,2):
   for k,cs in ((0,pc),(2,jc)):
    pos,neg=cs[n-2:n];assert pos>=-neg>=0
    hi=x[idx[n,k+1,0,0]];lo=x[idx[n+1,k,0,0]]
    z=pos*hi+neg*np.maximum(hi,lo)
    if n==2 and k==0:oldP=z
    base+=z
  best=(int(base.max()),'none')
  for cut in cuts:
   r=h/F(cut,Q)
   e=lowexp(r*q)
   coeff=[a-b*q,b+(a-b*q)*r,b*r]
   vv=base.copy();tot=bound
   for n in range(2,emax+1):
    for k in range(3):
     co=ceil(-C*e*l**n*coeff[k]);tot+=abs(co)*D
     assert tot<2**63
     vv+=mulcol(co,idx[n,4,cut,k])
   cur=int(vv.max())
   if cur<best[0]:best=(cur,str(cut))
  # Separate high-mark pair credit, integrating exp(-h*s/q) Taylor lower.
  # Coefficient in front of P2 is l^2/(2B-1)^2 * integral_0^q (a-b*s)*s*exp(-h*s/q) ds.
  pair=F(0)
  for j in range(16):
   pair+=(-h/q)**j/F(factorial(j))*(a*q**(j+2)/(j+2)-b*q**(j+3)/(j+3))
  pair=max(F(0),pair)*l*l/(2*B-1)**2
  cb=ceil(C*(a*h*h/2-pair));neg=pc[1]
  hi=x[idx[2,1,0,0]];lo=x[idx[3,0,0,0]]
  first=cb*x[idx[2,int(cb>=0),0,0]]+neg*lo
  if cb>=-neg:first=np.minimum(first,cb*hi+neg*np.maximum(hi,lo))
  assert bound+(abs(cb)+abs(neg)+abs(pc[0])+abs(pc[1]))*D<2**63
  cur=int((base-oldP+first).max())
  if cur<best[0]:best=(cur,'pair')
  delta=(best[0]+C-1)//C+ceil(D*a*tail_upper(h))
  raw.append(delta);which.append(best[1])
  if i%20==19 or i==end-1:print('bracket',i+1,'upper excess',delta/D,'credit',best[1],flush=True)
 np.savez(f'env-weighted-{nb}-{N}-{bn}-{bd}-{emax}-{M}-{end}-{a.numerator}_{a.denominator}-{b.numerator}_{b.denominator}.npz',raw=np.array(raw,dtype='int64'))
 return raw

def certify(raw):
 Llo,Lhi=log_bounds(1/q)
 den=1+a*(Lhi-1+q)-b*(1-q)**2/2;assert den>0
 # Larger root of derivative numerator, smaller root below 1 since a>1+b.
 rlo,rhi=F(1),a
 for j in range(50):
  m=(rlo+rhi)/2
  if m*m-a*m+b<0:rlo=m
  else:rhi=m
 def base(m):
  ml,mh=max(m,rlo),max(m,rhi)
  return ml+a*(Llo-log_bounds(mh)[1])-b*(1/ml-q)
 bounds=[(base(1+F(i,M))-F(d,D))/den for i,d in enumerate(raw)]
 j=min(range(len(bounds)),key=lambda i:bounds[i]);print('small min',float(bounds[j]),'bracket',j,flush=True)
 # Extend from c*=end/M. At c in [u,v] the derivative bound on weighted reward is
 # <= (a-b*q)*(1-lowexp(v-u^2 lowexp(v) I_B))/u.
 I=F(1,2)-(2*B-1)**2/(2*B*B)
 cstar=F(end,M);start=base(1+cstar)-F(raw[-1],D);integ=F(0);large=[]
 H=1000;assert H%M==0
 for i in range(int(cstar*H),2*H):
  u,v=F(i,H),F(i+1,H)
  z=v-u*u*lowexp(v)*I;assert z>=0
  deriv=(a-b*q)*(1-lowexp(z))/u
  # Round cumulative integral outward to 10^-12 to control rational size.
  integ+=F(ceil(10**12*deriv/H),10**12)
  large.append((start+u-cstar-integ)/den)
 print('large min',float(min(large)),'at',int(cstar*H)+large.index(min(large)),flush=True)
 ratio=min(min(bounds),min(large),F(3)/den,1/(q*den))
 print('EXACT lower ratio >',float(ratio), 'target',target,flush=True)
 assert ratio>target,(float(ratio),target)
 print('EXACT PASS',target,flush=True)

if __name__=='__main__':certify(compute())
