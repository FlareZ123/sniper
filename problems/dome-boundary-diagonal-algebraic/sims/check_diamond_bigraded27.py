"""Exact bihomogeneous certificate. Run with arguments 30 8 101, then 30 8 103."""
import sys,time,itertools
from check_diamond_equal27 import R,x,y,z,t,arc
from sympy.polys.rings import ring
from sympy import GF
import numpy as np

import numpy as np

def prod(A,B,p):
    # Every binary64 product and every partial sum is an integer of magnitude
    # <= k*(p-1)^2 < 2^53, so the BLAS product is exact, not a rank heuristic.
    k=A.shape[-1]
    assert k*(p-1)**2 < 2**53
    C=A.astype(np.float64) @ B.astype(np.float64)
    assert np.all(C==np.rint(C))
    return C.astype(np.int64)

def modrank(M,p,block=32):
    A=np.asarray(M,dtype=np.int64).copy(order='C')%p
    m,n=A.shape;r=0
    for start in range(0,n,block):
        if r==m:break
        end=min(start+block,n)
        base=r; L=np.zeros((m-base,end-start),dtype=np.int64)
        for col in range(start,end):
            piv=np.flatnonzero(A[r:,col])
            if not len(piv):continue
            k=r+int(piv[0]);i=r-base
            if k!=r:
                A[[r,k],start:]=A[[k,r],start:]
                L[[i,k-base],:i]=L[[k-base,i],:i]
            if i and end<n:A[r,end:]=(A[r,end:]-prod(L[i,:i],A[base:r,end:],p))%p
            inv=pow(int(A[r,col]),-1,p)
            A[r,col:]=(A[r,col:]*inv)%p
            if r+1<m:
                fac=A[r+1:,col].copy();L[i+1:,i]=fac
                A[r+1:,col:end]=(A[r+1:,col:end]-fac[:,None]*A[None,r,col:end])%p
            r+=1
            if r==m:break
        if r>base and r<m and end<n:
            A[r:,end:]=(A[r:,end:]-prod(L[r-base:,:r-base],A[base:r,end:],p))%p
    return r

p=int(sys.argv[3]) if len(sys.argv)>3 else 101
F,W,Y,Z,X,T,S=ring('w,y,z,x,T,S',GF(p),'lex')
h=2*X+3*Z
r=2*(X+Z)*h-h*h-(X-Z)**2
u=X+Z+h-2*Y;vv=X+Z+h-2*W

def degdist(f):return max(sum(m[:3]) for m in f.monoms())
def arc_h(k,centre,other1,other2,t0=None):
 f=arc(x,y,z,t if t0 is None else 1,k)
 if t0 is not None and k==1:f=f.exquo((y-1)**2*(z-1)**2)
 d=degdist(f);m=f.degree(t)
 hpow=[h**i for i in range(d+1)]
 result=F.zero
 for (i,j,k0,l),a in f.items():
  fac=a*centre**i*other1**j*other2**k0*hpow[d-i-j-k0]
  if t0 is None:fac*=T**l*S**(m-l)
  result+=fac
 return result,d,m

def degs(f):
 ds={(sum(m[:4]),sum(m[4:])) for m in f.monoms()};assert len(ds)==1,ds
 return ds.pop()

def check(pat=(2,1,2,1),DD=30,EE=6):
 a,b,c,d=pat
 B,_,_=arc_h(b,Y,Z,X,1);Dpoly,_,_=arc_h(d,W,X,Z,1)
 print('B/D',B.degree(Y),Dpoly.degree(W),B.LC,Dpoly.LC,flush=True)
 if b==d:Dpoly=(Dpoly-B).exquo(W-Y)
 B=B.monic();Dpoly=Dpoly.monic(); reducers=[Dpoly,B]
 basis=[(j,i) for i in range(B.degree(Y)) for j in range(Dpoly.degree(W))]
 A,_,_=arc_h(a,X,Y,W);C,_,_=arc_h(c,Z,Y,W)
 if a==c:C=(A-C).exquo(X-Z)
 G=4*r*T*T-(12*r-4*u*vv)*T*S+3*(u-vv)**2*S*S
 fs=[f.div(reducers)[1] for f in [A,C,G]]
 print('reduced',[(degs(f),len(f)) for f in fs],'basis',len(basis),flush=True)
 def rows_for(f):
  out=[];a,b=degs(f)
  for j,i in basis:
   g=(f*W**j*Y**i).div(reducers)[1]
   out.append((g,a+i+j,b))
  return out
 start=time.monotonic();rs=sum((rows_for(f) for f in fs),[]);print('products',len(rs),'secs',time.monotonic()-start,flush=True)
 cols=[]
 for j,i in basis:
  m=DD-i-j
  for l in range(m+1):
   for e in range(EE+1):cols.append((j,i,l,m-l,e,EE-e))
 ind={m:i for i,m in enumerate(cols)}
 rows=[]
 for g,m,b in rs:
  for l in range(DD-m+1):
   for e in range(EE-b+1):
    row=np.zeros(len(cols),np.int64)
    for (j,i,zz,xx,tt,ss),v in g.items():row[ind[(j,i,zz+l,xx+DD-m-l,tt+e,ss+EE-b-e)]]=int(v)%p
    rows.append(row)
 M=np.array(rows);print('matrix',M.shape,flush=True);start=time.monotonic();rank=modrank(M,p);print('rank',rank,'defect',M.shape[1]-rank,'secs',time.monotonic()-start,flush=True)
 if pat==(2,1,2,1) and DD==30 and EE==8: assert M.shape==(4266,3078) and rank==3078
if __name__=='__main__':check(DD=int(sys.argv[1]) if len(sys.argv)>1 else 30,EE=int(sys.argv[2]) if len(sys.argv)>2 else 8)
