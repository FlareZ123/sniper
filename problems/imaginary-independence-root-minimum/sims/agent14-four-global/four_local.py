#!/usr/bin/env python3
import os,sys,ctypes as ct, numpy as np, multiprocessing as mp, json, re, time
from pathlib import Path
os.environ['OPENBLAS_NUM_THREADS']='1';os.environ.setdefault('OMP_NUM_THREADS','1')
from scipy.spatial import ConvexHull,QhullError
ROOT=Path(__file__).parent
SRC=(ROOT/'four_global.cpp').read_text(); OLD=np.array([list(map(int,x.split(','))) for x in re.findall(r'\{(-?\d+,-?\d+,-?\d+,-?\d+)\}',SRC.split('const R olddirs[]=')[1].split('};')[0])],dtype=np.int32)
assert len(OLD)==43
L=ct.CDLL(str(ROOT/os.environ.get('GOLDEN_LIB','four_global.so')));L.init();L.points.argtypes=[ct.c_uint32,ct.POINTER(ct.c_uint32),ct.c_void_p,ct.c_int,ct.c_int];L.points.restype=ct.POINTER(ct.c_int32);L.freeme.argtypes=[ct.c_void_p];L.gettarget.argtypes=[ct.c_uint32,ct.c_void_p];L.pairs.argtypes=[ct.c_void_p,ct.c_uint32,ct.c_void_p,ct.c_void_p,ct.c_int,ct.c_void_p,ct.POINTER(ct.c_uint64),ct.c_uint64,ct.c_uint64];L.pairs.restype=ct.c_int

def getpoints(b):
 n=ct.c_uint32();ptr=L.points(b,ct.byref(n),OLD.ctypes.data,12,4)
 a=np.ctypeslib.as_array(ptr,shape=(5*n.value,)).reshape(n.value,5).copy() if n.value else np.empty((0,5),dtype=np.int32);L.freeme(ptr);t=np.empty(4,dtype=np.int32);L.gettarget(b,t.ctypes.data);return a,t

def cut(a,t,d):
 if not len(a):return a
 d=np.asarray(d,dtype=np.int32);assert np.all(abs(d)<=10000)
 p=a[:,:4]@d;z=int(t@d);mn=int(p.min());mx=int(p.max());return a[(p>=z-3*mx)&(p<=z-3*mn)]

def cuts(a,t,dirs):
 eff=[]
 for d in dirs:
  old=len(a);a=cut(a,t,d)
  if len(a)!=old:eff.append(list(map(int,d)))
  if not len(a):break
 return a,eff

def hull_dirs(a,t):
 v=a[:,:4].astype(float);c=v[0];u,s,_=np.linalg.svd((v-c).T@(v-c),full_matrices=True);rank=np.sum(s>max(s[0]*1e-10,1e-8));ds=[]
 if rank<4:ds.extend([*u[:,rank:].T,*-u[:,rank:].T])
 try:
  if rank>=2:
   p=(v-c)@u[:,:rank];h=ConvexHull(p);z=h.equations[:,:-1]@((t/4-c)@u[:,:rank])+h.equations[:,-1];ds.extend(h.equations[np.argsort(z)[-48:],:-1]@u[:,:rank].T)
  elif rank==1:ds.extend([u[:,0],-u[:,0]])
 except QhullError:pass
 return np.unique(np.rint(10000*np.array(ds)).astype(np.int32),axis=0) if len(ds) else np.empty((0,4),dtype=np.int32)

def run(b):
 a,t=getpoints(b);init=len(a);ds=[]
 for j in range(4):
  old=len(a);a,eff=cuts(a,t,OLD);ds.extend(eff)
  if not len(a) or len(a)==old:break
 afterold=len(a)
 for j in range(15):
  if len(a)<=1:break
  old=len(a);a,eff=cuts(a,t,hull_dirs(a,t));ds.extend(eff)
  if not len(a) or len(a)==old:break
 after=len(a);visits=ct.c_uint64();hit=np.zeros(4,dtype=np.uint32);status=0;witness=[]
 if after:
  dd=np.ascontiguousarray(np.array(OLD.tolist()+ds,dtype=np.int32));a=np.ascontiguousarray(a)
  status=L.pairs(a.ctypes.data,len(a),t.ctypes.data,dd.ctypes.data,len(dd),hit.ctypes.data,ct.byref(visits),40000000,1500000)
  if status==1:witness=list(map(int,a[hit,4]));assert np.all(a[hit,:4].astype(np.int64).sum(axis=0)==t)
 return dict(B=int(b),T=t.tolist(),initial=init,afterold=afterold,after=after,dirs=ds,status=status,pairs=visits.value,witness=witness)
if __name__=='__main__':
 bs=[int(x) for x in Path(sys.argv[1]).read_text().split()];start=int(sys.argv[2]) if len(sys.argv)>2 else 0;end=int(sys.argv[3]) if len(sys.argv)>3 else len(bs);workers=int(sys.argv[4]) if len(sys.argv)>4 else 3
 t=time.time();counts=[0,0,0];nn=0;pair=0;maxpts=0
 with mp.get_context('fork').Pool(workers) as pool:
  for i,r in enumerate(pool.imap_unordered(run,bs[start:end],chunksize=1)):
   print(json.dumps(r,separators=(',',':')),flush=True);counts[r['status']]+=1;nn+=r['after']>0;pair+=r['pairs'];maxpts=max(maxpts,r['after'])
   if i%50==49 or r['status']==1:print('done',i+1,'counts',counts,'after_nonempty',nn,'maxpts',maxpts,'pairs',pair,'sec',time.time()-t,file=sys.stderr,flush=True)
   if r['status']==1:break
 print('complete',counts,'nonempty',nn,'maxpts',maxpts,'pairs',pair,'seconds',time.time()-t,file=sys.stderr,flush=True)
