"""Exact degree-one/two moment-lift certificate; run alongside the two C++ sources."""
import collections, itertools as I, pathlib, struct, subprocess, sys
import numpy as np
from numba import njit
D=[e for e in I.product((-1,0,1),repeat=3) if next((a for a in e if a),0)==1]
assert len(D)==13
PIV=[next(j for j,v in enumerate(e) if v) for e in D]
JS=[[i for i in range(3) if i!=k] for k in PIV]
@njit
def rref(A,p):
 A=A.copy()%p;r=0;m,n=A.shape;pivs=np.zeros(min(m,n),np.int64)
 for j in range(n):
  k=r
  while k<m and A[k,j]==0:k+=1
  if k==m:continue
  for l in range(n):A[r,l],A[k,l]=A[k,l],A[r,l]
  u=1
  while u*A[r,j]%p!=1:u+=1
  for l in range(j,n):A[r,l]=A[r,l]*u%p
  for i in range(m):
   if i==r:continue
   t=A[i,j]
   if t:
    for l in range(j,n):A[i,l]=(A[i,l]-t*A[r,l])%p
  pivs[r]=j;r+=1
  if r==m:break
 return A[:r],pivs[:r]
def null(A,p):
 R,P=rref(A,p);F=np.setdiff1d(np.arange(A.shape[1]),P);B=np.zeros((A.shape[1],len(F)),np.int64);B[F,np.arange(len(F))]=1;B[P]=-R[:,F]%p
 return B
def restriction_matrices(p):
 def ev(h):x,y,z=h;return np.array([x*x,x*y,x*z,y*y,y*z,z*z],np.int64)
 R=[]
 for e,j,k in zip(D,JS,PIV):
  h0=[0]*3;h1=[0]*3;h0[j[0]]=1;h0[k]=-e[j[0]];h1[j[1]]=1;h1[k]=-e[j[1]]
  a,b=ev(h0),ev(h1);c=ev([x+y for x,y in zip(h0,h1)])-a-b
  R.append(np.array([a,c,b])%p)
 return R
def global_maps(p):
 V=np.array(list(I.product(range(p),repeat=3)),np.int64)
 G1=np.zeros((26*p*p,3*p**3),np.int64);G2=np.zeros((39*p*p,6*p**3),np.int64);C=np.zeros((39*p*p,3*p**3),np.int64)
 R=restriction_matrices(p)
 for i,(e,j,k) in enumerate(zip(D,JS,PIV)):
  r=np.zeros((2,3),np.int64)
  for l in range(2):r[l,j[l]]=1;r[l,k]=-e[j[l]]
  q=V@r.T;h=q%p;car=(q-h)//p%p;L=h@np.array([p,1])
  for a,z in enumerate(L):
   t=i*p*p+z;G1[2*t:2*t+2,3*a:3*a+3]=r;G2[3*t:3*t+3,6*a:6*a+6]=R[i]
   u,v=car[a];C[3*t:3*t+3,3*a:3*a+3]=2*np.array([u*r[0],u*r[1]+v*r[0],v*r[1]])
 return G1%p,G2%p,C%p
def parity(p,work):
 G1,G2,C=global_maps(p);K1=null(G1,p);assert not np.any(G1@K1%p)
 M=np.column_stack([G2,C@K1%p]);N1=null(G1.T,p).T;N2=null(M.T,p).T
 assert not np.any(N1@G1%p) and not np.any(N2@M%p)
 assert (N1.shape,N2.shape)==({5:((357,650),(372,975)),7:((571,1274),(532,1911))}[p])
 for i,N in enumerate([N1,N2],1):
  c,r=N.T.shape;P=np.zeros((c,(r+63)//64*64),np.uint8);P[:,:r]=N.T%p
  with open(work/f'N{p}_{i}.bin','wb') as f:f.write(struct.pack('=iii',c,r,P.shape[1]));f.write(P.tobytes())
 return N2
def check_exception(p,k,ids,N):
 assert p==5 and k in (5,6) and len(ids)==k
 S=[(a//(p*p),a//p%p,a%p) for a in ids]
 for double in (range(k) if k==5 else [-1]):
  rows=[]
  for i,(e,j,q) in enumerate(zip(D,JS,PIV)):
   m=collections.defaultdict(list)
   for a,v in enumerate(S):m[tuple((v[l]-e[l]*v[q])%p for l in j)].append(a)
   for (u,v),group in m.items():
    if len(group)==1 and double not in group:continue
    z=i*p*p+u*p+v;rows.extend([3*z,3*z+1,3*z+2])
  assert len(rows)-len(rref(N[:,rows],p)[1])==(6 if double>=0 else 0),(ids,double)
EXPECTED={(5,3):{(0,0):49},(5,4):{(0,0):997},(5,5):{(0,0):20515,(0,1):1},(5,6):{(0,0):396703,(0,1):93,(0,2):7},(7,3):{(0,0):188},(7,4):{(0,0):12264},(7,5):{(0,0):785537}}
def run(p,k,work,orbit,rank):
 N=parity(p,work);orb=work/f'orbits{p}_{k}.txt'
 with open(orb,'w') as f:subprocess.run([str(orbit),str(p),str(k)],stdout=f,check=True)
 expected=EXPECTED[p,k];n=sum(expected.values());assert sum(1 for _ in open(orb))==n
 hist=collections.Counter();bad=0;done=0
 # Small ranges keep every exception in the report; no assumed count is used to skip candidates.
 for begin in range(0,n,50000):
  end=min(n,begin+50000)
  s=subprocess.check_output([str(rank),str(p),str(k),str(work/f'N{p}_1.bin'),str(work/f'N{p}_2.bin'),str(orb),str(begin),str(end)],text=True)
  b=0;nonzero=0;finished=False
  for line in s.splitlines():
   t=line.split()
   if t[0]=='HIST':
    g1,g2,c=map(int,t[1:]);hist[g1,g2]+=c
    if g1 or g2:nonzero+=c
   elif t[0]=='BAD':
    ix,g1,g2,*ids=map(int,t[1:]);assert begin<=ix<end and g1==0 and g2>0
    check_exception(p,k,ids,N);b+=1
   elif t[0]=='DONE':assert list(map(int,t[1:]))==[p,k,begin,end];finished=True
   else:raise AssertionError(line)
  assert finished and b==nonzero;bad+=b;done+=end-begin
 assert done==n and hist==expected,(p,k,hist)
 print('PASS',p,k,dict(hist),'checked exceptions',bad,flush=True)
if __name__=='__main__':
 # Usage: python global-moment-lift-agent13.py P K WORK_DIRECTORY
 p,k=map(int,sys.argv[1:3]);work=pathlib.Path(sys.argv[3]).resolve();work.mkdir(parents=True,exist_ok=True)
 src=pathlib.Path(__file__).resolve().parent
 for s,o in [('coarse-support-orbits-agent13.cpp','orbit'),('moment-rank-agent13.cpp','rank')]:
  subprocess.run(['g++','-std=c++17','-O3','-march=native',str(src/s),'-o',str(work/o)],check=True)
 run(p,k,work,work/'orbit',work/'rank')
