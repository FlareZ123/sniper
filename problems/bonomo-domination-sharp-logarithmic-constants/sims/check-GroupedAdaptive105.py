# Exact all-law log-adversary certificate: total mass, adaptive thinning,
# conditional Bernstein averaging and a one-extra-mark tail refinement.
from fractions import Fraction as F
from math import factorial, comb
from pathlib import Path
import sys
import numpy as np
nb,N,bn,bd,emax,K,split=16,9,13,20,7,2,12
M=int(sys.argv[1]) if len(sys.argv)>1 else 400
end=int(sys.argv[2]) if len(sys.argv)>2 else 7*M//10
a=F(sys.argv[3]) if len(sys.argv)>3 else F(77,50)
target=F(sys.argv[4]) if len(sys.argv)>4 else F(771,500)
D=10**9; C=10**8; Q=nb*bd; B=F(bn,bd); q=1-B; cut=Q-bn*nb;d=F(cut,Q)
assert d==q and 0<end<M and F(end,M)<=F(N,N+1)
p=Path(f'weighted-{nb}-{N}-{bn}-{bd}-{emax}.bin')
count,nk=map(int,np.fromfile(p,dtype='<u8',count=2)); assert count==comb(nb+N-1,N)
kernels=np.fromfile(p,dtype='<i4',offset=16,count=4*nk).reshape(nk,4); assert p.stat().st_size==16+16*nk+4*count*nk
f=np.memmap(p,dtype='<u4',offset=16+16*nk,mode='r',shape=(nk,count))
x={tuple(map(int,row)):f[j].astype('int64') for j,row in enumerate(kernels) if row[1] in (0,1)}
assert set(x)=={(n,k,0,0) for n in range(2,N+1) for k in (0,1)}
assert all(z.min()>=0 and z.max()<=D for z in x.values())
pp=Path(f'adaptive-{nb}-{N}-{bn}-{bd}-{emax}-{K}.bin')
cc,kk=map(int,np.fromfile(pp,dtype='<u8',count=2));assert cc==count
ks=np.fromfile(pp,dtype='<i4',offset=16,count=4*kk).reshape(kk,4);assert pp.stat().st_size==16+16*kk+4*count*kk
ff=np.memmap(pp,dtype='<u4',offset=16+16*kk,mode='r',shape=(kk,count));idx={tuple(map(int,row)):i for i,row in enumerate(ks)}
early={(n,s,r):ff[idx[n,s,r,cut]].astype('int64') for n in range(2,emax+1) for s in range(K+1) if n+s<=N for r in range(K-s+1)}
assert all(v.max()<=D for v in early.values())
p=Path(f'tail-{nb}-{N}-{bn}-{bd}-{split}.bin');assert p.stat().st_size==8+9*count
assert int(np.fromfile(p,dtype='<u8',count=1)[0])==count
group=np.fromfile(p,dtype='u1',offset=8,count=count);assert group.min()==0 and group.max()==N
loextra=np.fromfile(p,dtype='<u4',offset=8+count,count=count).astype('int64');hiextra=np.fromfile(p,dtype='<u4',offset=8+5*count,count=count).astype('int64');assert np.all(loextra<=hiextra) and hiextra.max()<=D

def ceil(z):return -((-z.numerator)//z.denominator)
def lowexp(z):return max(F(0),sum((-z)**j/F(factorial(j)) for j in range(16)))
def log_bounds(y,terms=60):
 assert y>0
 if y<1:
  lo,hi=log_bounds(1/y,terms);return -hi,-lo
 z=(y-1)/(y+1);assert 0<=z<1
 lo=2*sum(z**(2*k+1)/F(2*k+1) for k in range(terms))
 return lo,lo+2*z**(2*terms+1)/(F(2*terms+1)*(1-z*z))
def tail_upper(c):
 # Remainder after pairing terms N+1 and N+2 (N+2 is odd).
 k=6;z=F(0);nn=N+2
 for j in range(k+1):
  u=F(1,2**(j+1)) if j<k else F(1,2**k)
  z+=u*sum((-1)**i*comb(j,i)*c**(nn+i+1)/F(nn+i+1) for i in range(j+1))
 return z

def bernmax(row,depth=7):
 # Exact upper via recursive midpoint de Casteljau. Each average rounded up.
 row=[int(v) for v in row]
 if depth==0:return max(row)
 left=[row[0]];right=[row[-1]]
 while len(row)>1:
  row=[(u+v+1)//2 for u,v in zip(row,row[1:])];left.append(row[0]);right.append(row[-1])
 return max(bernmax(left,depth-1),bernmax(right[::-1],depth-1))

def groupmax(v):
 out=np.full(N+1,np.iinfo(np.int64).min,dtype='int64');np.maximum.at(out,group,v)
 assert all(z!=np.iinfo(np.int64).min for z in out)
 return [int(z) for z in out]

def node(c):
 pc=[ceil(C*a*(-1)**n*c**n/n) for n in range(2,N+1)]
 bound=sum(abs(z) for z in pc)*D*2;assert bound<2**63
 base=np.zeros(count,dtype='int64')
 for n in range(2,N,2):
  pos,neg=pc[n-2:n];hi=x[n,1,0,0];lo=x[n+1,0,0,0]
  assert pos>=-neg>=0;base+=pos*hi+neg*np.maximum(hi,lo)
 e=lowexp(c*q/d)
 for (n,s,r),vv in early.items():
  co=ceil(-C*a*e*c**n*(c/d)**(r+s)/F(factorial(r)*factorial(s)))
  bound+=abs(co)*D;assert bound<2**63
  if co:base+=co*vv
 ct=ceil(C*a*(c**(N+1)/(N+1)-c**(N+2)/(N+2)));assert ct>=0 and bound+ct*D<2**63
 L=groupmax(base+ct*loextra);H=groupmax(base+ct*hiextra)
 # Degree N+1 Bernstein coefficient after conditional extra low/high draw.
 row=[]
 for j in range(N+2):
  z=(N+1-j)*(L[j] if j<=N else 0)+j*(H[j-1] if j>=1 else 0)
  row.append((z+N)//(N+1))
 return (bernmax(row)+C-1)//C+ceil(D*a*tail_upper(c))

def curvature():
 # Every underlying fixed-tuple upper bound is M0-semiconvex on [0,cstar].
 # Negative odd log coefficients give lower curvature bound; positive even
 # terms and the positive tail-pair coefficient have nonnegative curvature.
 h=F(end,M);v=a # upper curvature of deterministic cost+failure comparator
 for n in range(3,N+1,2):v+=a*(n-1)*h**(n-2)
 t=q/d
 for n,s,r in early:
  k=n+r+s
  coeff=a*t**(n+r+s)/F(factorial(n)*n*factorial(r)*factorial(s))
  v+=coeff*(k*(k-1)*h**(k-2)+2*t*k*h**(k-1)+t*t*h**k)
 return v

def certify(raw):
 Llo,Lhi=log_bounds(1/q);den=1+a*(Lhi-1+q)
 vals=[1+F(i,M)+a*(Llo-log_bounds(1+F(i,M))[1])-F(z,D) for i,z in enumerate(raw)]
 curv=curvature();err=curv/(8*M*M);print('curvature',float(curv),'mass interpolation error',float(err),flush=True)
 small=[min(vals[i],vals[i+1])-err for i in range(end)]
 I=F(1,2)-(2*B-1)**2/(2*B*B);cstar=F(end,M);start=vals[-1];integ=F(0);large=[]
 H=5*M
 for i in range(end*5,2*H):
  u,v=F(i,H),F(i+1,H);z=v-u*u*lowexp(v)*I;assert z>=0
  deriv=a*(1-lowexp(z))/u
  integ+=F(ceil(10**12*deriv/H),10**12);large.append(start+u-cstar-integ)
 j=min(range(len(small)),key=lambda i:small[i]);k=min(range(len(large)),key=lambda i:large[i]);print('small min',float(small[j]/den),'cell',j,'large min',float(large[k]/den),'at',end*5+k,flush=True)
 ratio=min(min(small),min(large),F(3))/den
 print('EXACT lower ratio >',float(ratio),'target',target,flush=True);assert ratio>target
 print('EXACT PASS',target,flush=True)
if __name__=='__main__':
 raw=[]
 for i in range(end+1):
  row=node(F(i,M));raw.append(row)
  if i%20==0 or i==end:print('node',i,'upper excess',row/D,flush=True)
 np.savez(f'env-grouped-{M}-{end}-{a.numerator}_{a.denominator}.npz',raw=np.array(raw,dtype='int64'))
 certify(raw)
