#!/usr/bin/env python3
# Direct submask palettes for the high-density tail; tiny LPs propose exact cuts.
import os,sys,json,time,ctypes as ct,multiprocessing as mp
from pathlib import Path
os.environ['GOLDEN_LIB']='four_global.so'
import four_local as M
import numpy as np
from scipy.optimize import linprog
LEARN=np.loadtxt(Path(__file__).with_name('learned_dirs.txt'),dtype=np.int32,ndmin=2)
assert LEARN.shape[1]==4 and np.all(abs(LEARN)<=10000)
ALL=np.vstack((M.OLD,LEARN))
bs=[int(x)for x in Path(sys.argv[1]).read_text().split()]
prev=set()
for fn in sys.argv[3:]:
 for l in Path(fn).read_text().splitlines():
  x=json.loads(l);assert bs[x['i']]==x['B']
  if x['status']==0:prev.add(x['i'])
todo=[i for i in range(300,len(bs))if i not in prev]

def lp_cuts(a,t,count=4,maxiter=35):
 if len(a)<=1:return a,[]
 P=[];ds=[];seen=set()
 for d in M.OLD[:4]:
  p=a[:,:4]@d;P.extend([a[p.argmin(),:4],a[p.argmax(),:4]])
 for j in range(maxiter):
  V=np.unique(np.array(P,dtype=np.int32),axis=0);A=np.column_stack(((count*V-t).astype(float),np.ones(len(V))))
  res=linprog([0.,0.,0.,0.,-1.],A_ub=A,b_ub=np.zeros(len(A)),bounds=[(-1.,1.)]*4+[(None,None)],method='highs')
  if not res.success or res.x[-1]<=1e-8:break
  d=np.rint(res.x[:4]*10000).astype(np.int32);k=tuple(d)
  if k in seen:break
  seen.add(k);p=a[:,:4]@d;mn=int(p.min());mx=int(p.max());z=int(t@d)
  P.extend([a[p.argmin(),:4],a[p.argmax(),:4]])
  ok=(p>=z-(count-1)*mx)&(p<=z-(count-1)*mn)
  if not ok.all():a=a[ok];ds.append(list(map(int,d)))
  if len(a)<=1:break
 return a,ds

def run(i):
 b=bs[i];a,t=M.getpoints(b);init=len(a);ds=[]
 for j in range(10):
  old=len(a);a,eff=M.cuts(a,t,ALL);ds.extend(eff)
  if not len(a) or len(a)==old:break
 afterold=len(a)
 for j in range(20):
  if len(a)<=1:break
  old=len(a)
  if len(a)>5000:a,eff=lp_cuts(a,t);ds.extend(eff)
  if len(a)>1 and (len(a)==old or len(a)<=5000):a,eff=M.cuts(a,t,M.hull_dirs(a,t));ds.extend(eff)
  if not len(a) or len(a)==old:break
 after=len(a);visits=ct.c_uint64();hit=np.zeros(4,dtype=np.uint32);status=0;witness=[]
 if after:
  dd=np.ascontiguousarray(np.array(ALL.tolist()+ds,dtype=np.int32));a=np.ascontiguousarray(a)
  status=M.L.pairs(a.ctypes.data,len(a),t.ctypes.data,dd.ctypes.data,len(dd),hit.ctypes.data,ct.byref(visits),40000000,1500000)
  if status==1:witness=list(map(int,a[hit,4]));assert np.all(a[hit,:4].astype(np.int64).sum(axis=0)==t)
 return dict(i=i,B=b,T=t.tolist(),initial=init,afterold=afterold,after=after,dirs=ds,status=status,pairs=visits.value,witness=witness)
if __name__=='__main__':
 t=time.time();counts=[0,0,0];nn=0;pair=0;maxpts=0;print('todo',len(todo),file=sys.stderr,flush=True)
 with mp.get_context('fork').Pool(int(sys.argv[2])) as pool:
  for i,r in enumerate(pool.imap_unordered(run,todo,chunksize=1)):
   print(json.dumps(r,separators=(',',':')),flush=True);counts[r['status']]+=1;nn+=r['after']>0;pair+=r['pairs'];maxpts=max(maxpts,r['after'])
   if i%20==19 or r['status']==1:print('done',i+1,'counts',counts,'after_nonempty',nn,'maxpts',maxpts,'pairs',pair,'sec',time.time()-t,file=sys.stderr,flush=True)
   if r['status']==1:break
 print('complete',counts,'nonempty',nn,'maxpts',maxpts,'pairs',pair,'seconds',time.time()-t,file=sys.stderr,flush=True)
