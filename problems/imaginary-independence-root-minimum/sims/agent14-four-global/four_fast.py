#!/usr/bin/env python3
# Exact cuts with an approximate small-hull column-generation direction oracle.
# Usage: four_fast.py survivors.txt previous.jsonl first_index workers
import os,sys,time,json,ctypes as ct,multiprocessing as mp
from pathlib import Path
os.environ['GOLDEN_LIB']='four_global2.so'
import four_local as M
import numpy as np
from scipy.spatial import ConvexHull,QhullError
L=M.L;L.prepare.argtypes=[ct.c_void_p,ct.c_uint32,ct.c_void_p,ct.c_int];L.initindex.argtypes=[];L.rangequery.argtypes=[ct.c_uint32,ct.c_void_p,ct.POINTER(ct.c_uint32)];L.rangequery.restype=ct.POINTER(ct.c_int32)
bs=np.asarray([int(x)for x in Path(sys.argv[1]).read_text().split()],dtype=np.uint32)
prev={r['i'] for line in Path(sys.argv[2]).read_text().splitlines() if line.strip() for r in [json.loads(line)] if r['status']==0}
start=int(sys.argv[3]);todo=[i for i in range(start,len(bs)) if i not in prev]
LEARN=np.loadtxt(Path(__file__).with_name('learned_dirs.txt'),dtype=np.int32,ndmin=2)
assert LEARN.shape[1]==4 and np.all(abs(LEARN)<=10000)
# Global supports are exact, and an exclusion must have a checked direction.
L.filter.argtypes=[ct.c_void_p,ct.c_uint32,ct.c_void_p,ct.c_int,ct.c_void_p,ct.c_int];L.filter.restype=ct.c_uint32
bb=bs[todo].copy();cc=np.empty(len(LEARN),dtype=np.uint32);n=L.filter(bb.ctypes.data,len(bb),LEARN.ctypes.data,len(LEARN),cc.ctypes.data,4);good=set(map(int,bb[:n]));out=[i for i in todo if int(bs[i]) in good];print('learned global supports',len(todo),'->',len(out),file=sys.stderr,flush=True)
for i in todo:
 if i not in set(out):print(json.dumps(dict(i=i,B=int(bs[i]),status=0,stage='learned-global',after=0,pairs=0,witness=[])),flush=True)
todo=out
boundsfile=Path(sys.argv[1]+'.bounds.npy')
if boundsfile.exists():bounds=np.load(boundsfile);assert bounds.shape==(len(bs),43,2)
else:
 bounds=np.empty((len(bs),43,2),dtype=np.int32);L.prepare(bs.ctypes.data,len(bs),bounds.ctypes.data,4);np.save(boundsfile,bounds)
L.initindex()

def getpoints(i):
 b=int(bs[i]);n=ct.c_uint32();ptr=L.rangequery(b,bounds[i].ctypes.data,ct.byref(n));a=np.ctypeslib.as_array(ptr,shape=(5*n.value,)).reshape(n.value,5).copy() if n.value else np.empty((0,5),dtype=np.int32);L.freeme(ptr);t=np.empty(4,dtype=np.int32);L.gettarget(b,t.ctypes.data);return a,t

def propose(a,t,seed):
 # Directions from a small subset are merely proposals. Extreme points are
 # appended after exact support evaluations, improving the approximate hull.
 v=np.ascontiguousarray(a[:,:4]);rng=np.random.default_rng(seed);sample=np.unique(v[rng.choice(len(v),min(128,len(v)),replace=False)],axis=0);ds=[]
 for d in np.vstack((M.OLD[0:12],LEARN)):
  z=v@d;sample=np.vstack((sample,v[z.argmin()],v[z.argmax()]))
 sample=np.unique(sample,axis=0)
 for j in range(12):
  dirs=M.hull_dirs(sample,t)
  if not len(dirs):break
  # Rank proposals by positive violation or near-violation on the sample.
  sp=sample[:,:4]@dirs.T;z=t@dirs.T;gap=np.maximum(z-4*sp.max(axis=0),4*sp.min(axis=0)-z)
  order=np.argsort(gap)[-8:][::-1];new=[];old=len(a)
  for i in order:
   d=dirs[i];p=a[:,:4]@d;z=int(t@d);mn=int(p.min());mx=int(p.max());new.extend([a[p.argmin(),:4],a[p.argmax(),:4]])
   ok=(p>=z-3*mx)&(p<=z-3*mn)
   if not ok.all():a=a[ok];ds.append(list(map(int,d)))
   if not len(a):return a,ds
  sample=np.unique(np.vstack((sample,new)),axis=0)
  if len(a)<old//2:break
  if gap[order[0]]<=0 and len(a)==old:break
 return a,ds

def run(i):
 a,t=getpoints(i);init=len(a);ds=[]
 for j in range(6):
  old=len(a);a,eff=M.cuts(a,t,np.vstack((M.OLD,LEARN)));ds.extend(eff)
  if not len(a) or len(a)==old:break
 afterold=len(a)
 for j in range(15):
  if len(a)<=1:break
  old=len(a)
  if len(a)>10000:a,eff=propose(a,t,i+j*100000);ds.extend(eff)
  if len(a)>1 and (len(a)==old or len(a)<=10000):a,eff=M.cuts(a,t,M.hull_dirs(a,t));ds.extend(eff)
  if not len(a) or len(a)==old:break
 after=len(a);visits=ct.c_uint64();hit=np.zeros(4,dtype=np.uint32);status=0;witness=[]
 if after:
  dd=np.ascontiguousarray(np.array(M.OLD.tolist()+ds,dtype=np.int32));a=np.ascontiguousarray(a)
  status=L.pairs(a.ctypes.data,len(a),t.ctypes.data,dd.ctypes.data,len(dd),hit.ctypes.data,ct.byref(visits),40000000,1500000)
  if status==1:witness=list(map(int,a[hit,4]));assert np.all(a[hit,:4].astype(np.int64).sum(axis=0)==t)
 return dict(i=i,B=int(bs[i]),T=t.tolist(),initial=init,afterold=afterold,after=after,dirs=ds,status=status,pairs=visits.value,witness=witness)
if __name__=='__main__':
 t=time.time();counts=[0,0,0];nn=0;pair=0;maxpts=0
 with mp.get_context('fork').Pool(int(sys.argv[4])) as pool:
  for i,r in enumerate(pool.imap_unordered(run,todo,chunksize=1)):
   print(json.dumps(r,separators=(',',':')),flush=True);counts[r['status']]+=1;nn+=r['after']>0;pair+=r['pairs'];maxpts=max(maxpts,r['after'])
   if i%20==19 or r['status']==1:print('done',i+1,'counts',counts,'after_nonempty',nn,'maxpts',maxpts,'pairs',pair,'sec',time.time()-t,file=sys.stderr,flush=True)
   if r['status']==1:break
 print('complete',counts,'nonempty',nn,'maxpts',maxpts,'pairs',pair,'seconds',time.time()-t,file=sys.stderr,flush=True)
