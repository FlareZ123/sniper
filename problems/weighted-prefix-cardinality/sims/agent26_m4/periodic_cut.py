from profile_literal_replay import *
fn=ct.CDLL('./periodic_return.so').periodic_return
fn.argtypes=[ct.c_int,ct.c_int,ct.POINTER(ct.c_int),ct.POINTER(ct.c_double),ct.c_int,ct.c_int,ct.c_int,ct.POINTER(ct.c_int64),ct.POINTER(ct.c_int64),ct.POINTER(ct.c_int)]

def periodic_cuts(base,words,x,Q,patterns=500,maxrows=32,limit=5000):
 n=len(words);N=len(base)+n;x=np.clip(x[:n],0.,1.);ws=[int('1'+w,2) for w in base+tuple(words)]
 out=(ct.c_int64*(maxrows*n))();rhs=(ct.c_int64*maxrows)();st=(ct.c_int*2)()
 k=fn(N,len(base),(ct.c_int*N)(*ws),(ct.c_double*n)(*x),limit,patterns,maxrows,out,rhs,st)
 for i in range(k):addrow(Q,[(j,int(out[i*n+j])) for j in range(n) if out[i*n+j]],int(rhs[i]))
 return k,tuple(st)
if __name__=='__main__':
 from profile_gap3 import LiteralBranch
 lines=open('m0s4.txt').readlines();capslines=open('cap4p.txt').readlines()
 for k in [4237,4238,4240,4248,4561,4711,4796,4797,4825,4852,4897,4941,4942,4943,4944,4945,4946,4947,4952]:
  vals=list(map(int,lines[k].split()));i=vals.index(0);q=LiteralBranch(vals[:i],vals[i+1:],*get(k,lines,capslines));status,z=q.prepare([],list(range(len(q.V))),0,0)
  if status!='branch': print(k,status,flush=True);continue
  V,R,N,rr,adj,x,U,red,need=z;t0=time.monotonic();Q={};st=periodic_cuts(q.base,[q.V[i] for i in V],x,Q,patterns=2000)
  print(k,round(U/D-need,4),len(Q),st,round(time.monotonic()-t0,3),'max violation',max((sum(c*x[i] for i,c in row)-b for row,b in Q.items()),default=0),flush=True)
