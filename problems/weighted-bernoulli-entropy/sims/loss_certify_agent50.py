"""Exact interval bound for the entropy loss of a collision partition."""
from rank3_certify_agent50 import S,ceil,der,enc
import sys
import numpy as np
from scipy.sparse import csr_matrix
from functools import lru_cache
U=1<<40
@lru_cache(maxsize=16384)
def log_at(z):
 # z/U in [1,2]. Bound atanh argument and powers on an integer grid.
 a,b=z-U,z+U
 xl=U*a//b;xh=ceil(U*a,b)
 lo=hi=0;vl=xl;vh=xh
 for j in range(12):
  d=(2*j+1)*U
  lo+=2*S*vl//d;hi+=ceil(2*S*vh,d)
  vl=vl*xl*xl//(U*U);vh=ceil(vh*xh*xh,U*U)
 hi+=ceil(2*S*vh*U,25*(U*U-xh*xh))
 return lo,hi
L2,U2=log_at(2*U)
def neglog(num,den):
 assert 0<num<=den
 e=den.bit_length()-num.bit_length();u=num<<e
 if u<den:u*=2;e+=1
 assert den<=u<2*den
 lo,_=log_at(U*u//den);_,hi=log_at(ceil(U*u,den))
 return max(0,e*L2-hi),e*U2-lo

def certify(n,r,filename):
 sigs=[];fibers={};data=[]
 for line in open(filename):
  v=list(map(int,line.split()));assert len(v)%(n+2)==0
  sig=[];mass=0
  for i in range(0,len(v),n+2):
   m=v[i];c=tuple(v[i+1:i+n+2]);assert m>0 and any(c) and min(c)>=0
   mass+=m*sum(c)
   if sum(c)==1:continue
   if c not in fibers:
    fibers[c]=len(data);data.append((c,[(k,m) for k,m in enumerate(c) if m]))
   sig.append((fibers[c],m))
  assert mass==1<<n
  sigs.append(tuple(sig))
 if not sigs:return True
 rows=[];cols=[];vals=[]
 for j,sig in enumerate(sigs):
  for i,m in sig:rows.append(j);cols.append(i);vals.append(m)
 mat=csr_matrix((np.array(vals,dtype=np.int64),(rows,cols)),shape=(len(sigs),len(data)))
 K=14
 while n*(n-1)+4*K*n*n*(n-1)>=r*(1<<K):K+=1
 stack=[(1,1<<(K-1),1<<K)];passed=0;maxdepth=0
 basis=[tuple(int(i==k) for i in range(n+1)) for k in range(n+1)]
 second=[der(der(c)) for c in basis]
 while stack:
  a,b,D=stack.pop();dl=[];dh=[]
  for k in (n,n-2):
   dl.append([a**i*(D-b)**(k-i) for i in range(k+1)])
   dh.append([b**i*(D-a)**(k-i) for i in range(k+1)])
  tlo=a*(D-a);thi=b*(D-b)
  d2=[enc(c,dl[1],dh[1]) for c in second]
  upper=[]
  for c,ks in data:
   ql,qh=enc(c,dl[0],dh[0]);qh=min(qh,D**n);assert ql>0
   val=0;pair=0
   for j,(k,m) in enumerate(ks):
    z=-d2[k][0]
    if z>=0:
     _,h=neglog(dl[0][k],qh);val+=m*z*h
    else:
     l,_=neglog(min(dh[0][k],ql),ql);val+=m*z*l
    for l,m2 in ks[:j]:pair+=m*m2*dh[0][k]*dh[0][l]*(k-l)**2
   val+=ceil(S*D**2*pair,ql*tlo*tlo)
   upper.append(ceil(val*thi,D**n))
  if max(map(abs,upper),default=0)*(1<<n)<(1<<63):
   worst=int((mat@np.array(upper,dtype=np.int64)).max())
  else:worst=max(sum(upper[i]*m for i,m in sig) for sig in sigs)
  if worst<r*S:passed+=1;maxdepth=max(maxdepth,D.bit_length());continue
  if D>=2**60:
   print('FAIL',n,r,a,b,D,worst,'p',a/D,b/D,flush=True);return False
  stack.append((a+b,2*b,2*D));stack.append((2*a,a+b,2*D))
 print('PASS LOSS',n,r,'signatures',len(sigs),'nontrivial fibers',len(data),'intervals',passed,'bits',maxdepth,flush=True);return True
if __name__=='__main__':assert certify(int(sys.argv[1]),int(sys.argv[2]),sys.argv[3])
