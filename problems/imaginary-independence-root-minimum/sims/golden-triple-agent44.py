#!/usr/bin/env python3
"""Regenerate all exact exclusions, or replay a complete generated journal with --verify."""
import os,sys,json,time,ctypes as ct,multiprocessing as mp,itertools,subprocess
from pathlib import Path
os.environ.setdefault('OPENBLAS_NUM_THREADS','1')
os.environ.setdefault('OMP_NUM_THREADS','4')
import numpy as np
DIRS=np.array([
[89,0,-34,0],[0,89,0,-34],[34,0,-89,0],[0,34,0,-89],
[89,89,-34,-34],[89,-89,-34,34],[178,89,-68,-34],[178,-89,-68,34],
[89,178,-34,-68],[89,-178,-34,68],[34,34,-89,-89],[34,-34,-89,89],
[924,-1780,-429,680],[890,-1746,-340,591],[856,-1780,-251,680],[890,-1814,-340,769],
[924,-1335,-429,510],[890,-1301,-340,421],[856,-1335,-251,510],[890,-1369,-340,599],
[924,-890,-429,340],[890,-856,-340,251],[856,-890,-251,340],[890,-924,-340,429],
[-4187,8153,1789,-3578],[32,8283,-918,-5528],[1215,-6268,3134,-7029],
[6519,6464,-2590,-3003],[-964,9160,544,-3857],[-225,9042,506,-4234],[-6015,6780,2601,-3330],
[-1262,9121,662,-3843],[-2517,8669,659,-4251],[-7002,6172,2661,-2408],
[-850,9113,571,-3989],[2307,6074,-7584,-518],[2101,8988,-600,-3799],[-2626,8799,1193,-3777],
[167,9261,126,-3766],[-631,9109,524,-4044],[-940,9184,570,-3801],
[-1604,8979,879,-4005],[-6088,6824,2539,-3151]],dtype=np.int32)
f=lib=None
def setup(work):
 global f,lib
 work.mkdir(parents=True,exist_ok=True)
 src=Path(__file__).with_suffix('.cpp')
 so=work/'core.so'
 subprocess.run(['g++','-O3','-march=native','-std=c++17','-fopenmp','-shared','-fPIC',str(src),'-o',str(so)],check=True)
 lib=ct.CDLL(str(so.resolve()))
 lib.build_table.argtypes=[ct.c_void_p];lib.build_table.restype=None
 lib.global_filter.argtypes=[ct.c_void_p,ct.c_void_p,ct.c_uint32,ct.c_void_p,ct.c_uint32];lib.global_filter.restype=ct.c_uint32
 lib.candidates.argtypes=[ct.c_void_p,ct.c_uint32,ct.POINTER(ct.c_uint32)];lib.candidates.restype=ct.POINTER(ct.c_int16)
 lib.release.argtypes=[ct.c_void_p];lib.release.restype=None
 lib.triple_exact.argtypes=[ct.c_void_p,ct.c_uint32,ct.c_void_p,ct.c_void_p];lib.triple_exact.restype=ct.c_uint64
 f=np.memmap(work/'f.bin',dtype='i2',mode='w+',shape=(1<<27,4))
 lib.build_table(f.ctypes.data);f.flush()
 bases=np.array([(1<<27)-1-sum(1<<j for j in c) for c in itertools.combinations(range(27),4)],dtype=np.uint32)
 assert len(bases)==17550
 n=lib.global_filter(f.ctypes.data,bases.ctypes.data,len(bases),DIRS.ctypes.data,len(DIRS))
 return list(map(int,bases[:n]))
def initial(B):
 a,b,c,d=map(int,f[B]);t=np.array([-b,3*a-c,-d,a],dtype=np.int64)
 n=ct.c_uint32();ptr=lib.candidates(f.ctypes.data,B,ct.byref(n))
 if not n.value:return t,np.empty((0,4),dtype=np.int64)
 v=np.ctypeslib.as_array(ptr,shape=(n.value*4,)).reshape(-1,4).astype(np.int64)
 lib.release(ptr);return t,v
def apply(v,t,d):
 d=np.asarray(d,dtype=np.int64)
 assert d.shape==(4,) and np.all(abs(d)<=10000)
 if not len(v):return v
 m=v@d;mx=m.max();z=t@d
 if z>3*mx:return v[:0]
 return v[m>=z-2*mx]
def finish(B,t,v,dirs,n0):
 if not len(v):return dict(B=B,n0=n0,n=0,status='empty',dirs=dirs,pairs=0)
 if len(v)>5000:return dict(B=B,n0=n0,n=len(v),status='unresolved',dirs=dirs,pairs=0)
 x=np.ascontiguousarray(v,dtype=np.int16);tt=np.ascontiguousarray(t,dtype=np.int32);w=np.zeros(12,dtype=np.int32)
 r=lib.triple_exact(x.ctypes.data,len(x),tt.ctypes.data,w.ctypes.data)
 if not r:return dict(B=B,n0=n0,n=len(v),status='witness',dirs=dirs,pairs=0,witness=w.reshape(3,4).tolist())
 assert r-1==len(v)*(len(v)+1)//2
 return dict(B=B,n0=n0,n=len(v),status='exact-no',dirs=dirs,pairs=int(r-1))
def one(B):
 # Qhull and SVD merely propose directions. Every removal is exact.
 from scipy.spatial import ConvexHull,QhullError
 t,v=initial(B);n0=len(v);dirs=[]
 for i in range(20):
  if len(v)<=5000:break
  c=v[0].astype(float);u,s,vt=np.linalg.svd((v-c).T@(v-c),full_matrices=True);rank=np.sum(s>max(s[0]*1e-10,1e-8))
  ds=[]
  if rank<4:ds.extend([*u[:,rank:].T,*-u[:,rank:].T])
  try:
   if rank==4:
    h=ConvexHull(v);z=h.equations[:,:-1]@t/3+h.equations[:,-1];ds.extend(h.equations[np.argsort(z)[-48:],:-1])
   elif rank>=2:
    p=(v-c)@u[:,:rank];h=ConvexHull(p);z=h.equations[:,:-1]@((t/3-c)@u[:,:rank])+h.equations[:,-1];ds.extend(h.equations[np.argsort(z)[-48:],:-1]@u[:,:rank].T)
   elif rank==1:ds.extend([u[:,0],-u[:,0]])
  except QhullError:pass
  if not ds:break
  ds=np.unique(np.rint(10000*np.array(ds)).astype(np.int64),axis=0);n=len(v)
  for d in ds:
   w=apply(v,t,d)
   if len(w)!=len(v):dirs.append(d.tolist());v=w
   if not len(v):break
  if len(v)==n or len(v)<=5000:break
 return finish(B,t,v,dirs,n0)
def verify(row):
 t,v=initial(row['B']);n0=len(v);assert n0==row['n0']
 for d in row['dirs']:v=apply(v,t,d)
 new=finish(row['B'],t,v,row['dirs'],n0)
 assert new['status'] in {'empty','exact-no'} and new['pairs']==row['pairs']
 assert new['n']==row.get('n',0)
 return new
def main():
 if len(sys.argv)<2:raise SystemExit('usage: script WORKDIR [--verify]')
 work=Path(sys.argv[1]).resolve();bases=setup(work);path=work/'results.jsonl'
 is_verify='--verify' in sys.argv
 rows=[]
 if is_verify:
  records=[json.loads(l) for l in path.read_text().splitlines()]
  assert len(records)==len(bases) and {r['B'] for r in records}==set(bases)
  with mp.get_context('fork').Pool(4) as pool:
   for row in pool.imap_unordered(verify,records):rows.append(row)
 else:
  if path.exists():raise SystemExit('choose fresh workdir or use --verify')
  with path.open('w',buffering=1) as out,mp.get_context('fork').Pool(4) as pool:
   for row in pool.imap_unordered(one,bases):
    print(json.dumps(row,separators=(',',':')),file=out);rows.append(row)
    if row['status']=='witness':pool.terminate();break
 assert len(rows)==len(bases) and {r['B'] for r in rows}==set(bases)
 assert all(r['status'] in {'empty','exact-no'} for r in rows)
 print('EXACT PASS: 17550 bases;',len(bases),'local cases;',sum(r['pairs'] for r in rows),'pair checks')
if __name__=='__main__':main()
