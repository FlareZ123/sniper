#!/usr/bin/env python3
import os,sys,time,json,ctypes as ct,multiprocessing as mp
from pathlib import Path
os.environ['GOLDEN_LIB']='four_global2.so'
import four_local as M
import numpy as np
L=M.L;L.prepare.argtypes=[ct.c_void_p,ct.c_uint32,ct.c_void_p,ct.c_int];L.initindex.argtypes=[];L.rangequery.argtypes=[ct.c_uint32,ct.c_void_p,ct.POINTER(ct.c_uint32)];L.rangequery.restype=ct.POINTER(ct.c_int32)
bs=np.asarray([int(x)for x in Path(sys.argv[1]).read_text().split()],dtype=np.uint32)
boundsfile=Path(sys.argv[1]+'.bounds.npy')
if boundsfile.exists():bounds=np.load(boundsfile);assert bounds.shape==(len(bs),43,2)
else:
 bounds=np.empty((len(bs),43,2),dtype=np.int32);L.prepare(bs.ctypes.data,len(bs),bounds.ctypes.data,4);np.save(boundsfile,bounds)
L.initindex()

def getpoints(i):
 b=int(bs[i]);n=ct.c_uint32();ptr=L.rangequery(b,bounds[i].ctypes.data,ct.byref(n));a=np.ctypeslib.as_array(ptr,shape=(5*n.value,)).reshape(n.value,5).copy() if n.value else np.empty((0,5),dtype=np.int32);L.freeme(ptr);t=np.empty(4,dtype=np.int32);L.gettarget(b,t.ctypes.data);return a,t

def run(i):
 a,t=getpoints(i);init=len(a);ds=[]
 for j in range(8):
  old=len(a);a,eff=M.cuts(a,t,M.OLD);ds.extend(eff)
  if not len(a) or len(a)==old:break
 afterold=len(a)
 for j in range(20):
  if len(a)<=1:break
  old=len(a);a,eff=M.cuts(a,t,M.hull_dirs(a,t));ds.extend(eff)
  if not len(a) or len(a)==old:break
 after=len(a);visits=ct.c_uint64();hit=np.zeros(4,dtype=np.uint32);status=0;witness=[]
 if after:
  dd=np.ascontiguousarray(np.array(M.OLD.tolist()+ds,dtype=np.int32));a=np.ascontiguousarray(a)
  status=L.pairs(a.ctypes.data,len(a),t.ctypes.data,dd.ctypes.data,len(dd),hit.ctypes.data,ct.byref(visits),40000000,1500000)
  if status==1:witness=list(map(int,a[hit,4]));assert np.all(a[hit,:4].astype(np.int64).sum(axis=0)==t)
 return dict(i=i,B=int(bs[i]),T=t.tolist(),initial=init,afterold=afterold,after=after,dirs=ds,status=status,pairs=visits.value,witness=witness)
if __name__=='__main__':
 start=int(sys.argv[2]) if len(sys.argv)>2 else 0;end=int(sys.argv[3]) if len(sys.argv)>3 else len(bs);workers=int(sys.argv[4]) if len(sys.argv)>4 else 4
 t=time.time();counts=[0,0,0];nn=0;pair=0;maxpts=0
 # A minimal implementation cross-check: range query equals direct submask scan
 # filtered by the same 43 exact intervals, not a second case proof.
 for i in [min(start,len(bs)-1),min(start+17,len(bs)-1)]:
  a,z=getpoints(i);direct,zz=M.getpoints(int(bs[i]));assert np.all(z==zz)
  p=direct[:,:4]@M.OLD.T;direct=direct[np.all((p>=bounds[i,:,0])&(p<=bounds[i,:,1]),axis=1)]
  assert set(map(tuple,a[:,:4]))==set(map(tuple,direct[:,:4]))
 print('range-query crosschecks PASS',file=sys.stderr,flush=True)
 with mp.get_context('fork').Pool(workers) as pool:
  for i,r in enumerate(pool.imap_unordered(run,range(start,end),chunksize=1)):
   print(json.dumps(r,separators=(',',':')),flush=True);counts[r['status']]+=1;nn+=r['after']>0;pair+=r['pairs'];maxpts=max(maxpts,r['after'])
   if i%100==99 or r['status']==1:print('done',i+1,'counts',counts,'after_nonempty',nn,'maxpts',maxpts,'pairs',pair,'sec',time.time()-t,file=sys.stderr,flush=True)
   if r['status']==1:break
 print('complete',counts,'nonempty',nn,'maxpts',maxpts,'pairs',pair,'seconds',time.time()-t,file=sys.stderr,flush=True)
