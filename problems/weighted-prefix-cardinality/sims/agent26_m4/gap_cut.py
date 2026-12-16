from profile_literal_replay import *
import itertools
from scipy.optimize import minimize
lib=ct.CDLL('./gap_return.so');fn=lib.gap_return
fn.argtypes=[ct.c_int,ct.c_int,ct.POINTER(ct.c_int),ct.POINTER(ct.c_int),ct.POINTER(ct.c_double),ct.c_int,ct.c_int,ct.POINTER(ct.c_int64),ct.POINTER(ct.c_int64)]

def gaps(w):return tuple(map(len,w.split('1')))
P=[]
for i in range(11):
 p=[0]*11;p[i]=8;P.append(p)
for i,j in itertools.combinations(range(11),2):
 for a in [2,4,6]:
  p=[0]*11;p[i]=a;p[j]=8-a;P.append(p)
for i,j,k in itertools.combinations(range(7),3):
 for a,b,c in [(4,2,2),(2,4,2),(2,2,4)]:
  p=[0]*11;p[i]=a;p[j]=b;p[k]=c;P.append(p)
P=np.array(P,dtype=np.int32)
@lru_cache(maxsize=256)
def word_matrix(w):
 g=gaps(w);a=np.prod(P[:,g[1:-1]],axis=1,dtype=float)/(8.**(len(g)-1));return a[:,None]*P[:,g[0]:g[0]+6]

def propose(words,xx,number=12):
 M=np.zeros((len(P),6,6))
 for w,x in zip(words,xx):
  if x>1e-9:M[:,:,gaps(w)[-1]]+=word_matrix(w)*x
 rho=np.max(np.abs(np.linalg.eigvals(M)),axis=1)
 ii=np.argsort(rho)[::-1]
 return [(int(i),float(rho[i])) for i in ii[:number] if rho[i]>1+1e-6]

def cut_rows(base,words,x,Q,K=8,limit=25000,number=12):
 n=len(words);N=len(base)+n
 assert all(-1e-6<=float(v)<=1+1e-6 for v in x[:n]);x=np.clip(x[:n],0.,1.).astype(np.float64);allw=base+tuple(words)
 ws=np.array([int('1'+w,2) for w in allw],dtype=np.int32);xx=np.concatenate([np.ones(len(base)),x]);res=[]
 for i,rho in propose(allw,xx,number):
  out=np.zeros((6,n),dtype=np.int64);rhs=np.zeros(6,dtype=np.int64)
  visits=fn(N,len(base),ws.ctypes.data_as(ct.POINTER(ct.c_int)),P[i].ctypes.data_as(ct.POINTER(ct.c_int)),x.ctypes.data_as(ct.POINTER(ct.c_double)),K,limit,out.ctypes.data_as(ct.POINTER(ct.c_int64)),rhs.ctypes.data_as(ct.POINTER(ct.c_int64)))
  for s in range(6):
   v=float(out[s]@x-rhs[s]);norm=max(1,int(out[s].max()),abs(int(rhs[s])))
   if v>1e-6*norm:
    row=tuple((j,int(c)) for j,c in enumerate(out[s]) if c);b=int(rhs[s]);res.append((v/norm,row,b,i,s,rho,visits))
 for v,row,b,*_ in sorted(res,reverse=True)[:16]:addrow(Q,row,b)
 return res

if __name__=='__main__':
 lines=open('m0s4.txt').readlines();capslines=open('cap4p.txt').readlines()
 for k in [1738,1916,2144,2479,3384,4240,4952]:
  vals=list(map(int,lines[k].split()));i=vals.index(0);q=LiteralBranch(vals[:i],vals[i+1:],*get(k,lines,capslines));status,z=q.prepare([],list(range(len(q.V))),0,0)
  if status!='branch': print(k,status,flush=True);continue
  V,R,N,rr,adj,x,U,red,need=z;t0=time.monotonic();Q={};res=cut_rows(q.base,[q.V[i] for i in V],x,Q)
  print(k,len(res),len(Q),round(time.monotonic()-t0,3),'max',sorted([(round(v,5),len(r),b,i,s,round(rho,4),visits) for v,r,b,i,s,rho,visits in res],reverse=True)[:3],flush=True)
