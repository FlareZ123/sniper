# Exact integer envelope and rational scalar certificate. Requires NumPy.
# First run renewal-coeff-agent111.cpp in this directory.
from fractions import Fraction as F
import numpy as np
from pathlib import Path
nb,N,bn,bd=12,11,5,8
D=10**9; M=200; B=F(bn,bd); q=1-B; R=(q/(2*B-1))**2
path=Path('coeff-12-11-5-8.bin')
count=int(np.fromfile(path,dtype='<u8',count=1)[0])
assert count==705432 and path.stat().st_size==8+4*count*2*(N-1)
f=np.memmap(path,dtype='<u4',offset=8,mode='r',shape=(N-1,2,count))
x=f.astype('int64'); mx=0; env=[]
assert x.min()>=0 and x.max()<=D and np.all(x[:,0]<=x[:,1])
def ceil(x):return -((-x.numerator)//x.denominator)
for i in range(M):
 c0,c1=F(i,M),F(i+1,M)
 b=lambda c:c*c/2-R*(c*c/2-c**3/3)
 cs=[ceil(D*max(b(c0),b(c1)))]+[ceil(D*(-1)**n*(c1 if n%2==0 else c0)**n/n) for n in range(3,N+1)]
 # This bounds every intermediate signed 64-bit sum too.
 assert sum(abs(c) for c in cs)*D<2**63
 v=cs[0]*x[0,int(cs[0]>=0)]
 for n in range(3,N+1):v+=cs[n-2]*x[n-2,int(cs[n-2]>=0)]
 tail=ceil(D*(c1**(N+1)/(N+1)-c1**(N+2)/(2*(N+2))))
 delta=(int(v.max())+D-1)//D+tail
 mx=max(mx,delta);env.append(mx)
print('exact envelope end',mx,'/',D)
def logbounds(x,n=60):
 assert x>=1
 z=(x-1)/(x+1);s=2*sum(z**(2*k+1)/F(2*k+1) for k in range(n));return s,s+2*z**(2*n+1)/((2*n+1)*(1-z*z))
a=F(51,40);target=F(1523,1000); Llo,Lhi=logbounds(1/q)
denhi=1+a*(Lhi-1+q); assert denhi>0
mn=None
for i,d in enumerate(env):
 ml,mh=1+F(i,M),1+F(i+1,M)
 p=max(ml,min(a,mh)) # min of m-a log m on bracket
 lo=p-a*logbounds(p)[1]+a*(Llo-F(d,D))
 ratio=lo/denhi
 if mn is None or ratio<mn[0]:mn=(ratio,i)
 assert lo>target*denhi,(i,float(lo/denhi))
# m >= 2: (1-a/2)m-a/2 log(m) increasing. use extension from c=1.
assert a<F(4,3)
hi_m=2-a*logbounds(F(2))[1]+a*(Llo-F(env[-1],D))
assert hi_m>target*denhi, float(hi_m/denhi)
print('all finite brackets pass, min',float(mn[0]),'at',mn[1],'; m>=2',float(hi_m/denhi))
