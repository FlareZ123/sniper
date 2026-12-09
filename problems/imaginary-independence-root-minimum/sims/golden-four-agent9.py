#!/usr/bin/env python3
"""Exact four-independent replacements on the 27-vertex witness.
Default: reproduce 68 exterior-independent deletion bases. --verify JOURNAL
replays directions without SciPy; --global START END [INPUT] runs global filter.
"""
import os,ctypes as ct,sys,itertools,json,subprocess,tempfile
from pathlib import Path
os.environ.setdefault('OPENBLAS_NUM_THREADS','1')
os.environ.setdefault('OMP_NUM_THREADS','4')
import numpy as np
A=[38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356]
F=(1<<27)-1
B=sorted({F^sum(1<<j for j in (*w,v)) for w in itertools.combinations(range(14,27),4) if all(not A[u]>>v&1 for u,v in itertools.combinations(w,2)) for v in range(27) if v not in w})
assert len(B)==68

def setup(directory):
 src=Path(__file__).with_suffix('.cpp');so=Path(directory)/'core.so'
 subprocess.run(['g++','-O3','-march=native','-std=c++17','-fopenmp','-shared','-fPIC',str(src),'-o',str(so)],check=True)
 L=ct.CDLL(str(so));L.init();L.getlibrary.argtypes=[ct.c_uint32,ct.POINTER(ct.c_uint32)];L.getlibrary.restype=ct.POINTER(ct.c_int32)
 L.freeme.argtypes=[ct.c_void_p];L.gettarget.argtypes=[ct.c_uint32,ct.c_void_p]
 L.global_filter.argtypes=[ct.c_void_p,ct.c_uint32,ct.c_int,ct.c_int,ct.c_void_p];L.global_filter.restype=ct.c_uint32
 return L

def lib(L,b):
 n=ct.c_uint32();ptr=L.getlibrary(b,ct.byref(n))
 a=np.ctypeslib.as_array(ptr,shape=(n.value*5,)).reshape(n.value,5).astype(np.int64) if n.value else np.empty((0,5),dtype=np.int64)
 L.freeme(ptr);t=np.zeros(4,dtype=np.int32);L.gettarget(b,t.ctypes.data);return a,t.astype(np.int64)

def cut(a,t,d):
 d=np.asarray(d,dtype=np.int64);assert d.shape==(4,) and np.all(abs(d)<=10000)
 if not len(a):return a
 m=a[:,:4]@d;return a[m>=int(t@d)-3*m.max()]

def prune(a,t):
 from scipy.spatial import ConvexHull,QhullError
 ds=[]
 for iteration in range(20):
  if len(a)<=1:break
  v=a[:,:4];c=v[0].astype(float);u,s,vt=np.linalg.svd((v-c).T@(v-c),full_matrices=True);rank=np.sum(s>max(s[0]*1e-10,1e-8));d=[]
  if rank<4:d.extend([*u[:,rank:].T,*-u[:,rank:].T])
  try:
   if rank>=2:
    p=(v-c)@u[:,:rank];h=ConvexHull(p);z=h.equations[:,:-1]@((t/4-c)@u[:,:rank])+h.equations[:,-1];d.extend(h.equations[np.argsort(z)[-64:],:-1]@u[:,:rank].T)
   elif rank==1:d.extend([u[:,0],-u[:,0]])
  except QhullError:pass
  if not d:break
  n=len(a)
  for d in np.unique(np.rint(10000*np.array(d)).astype(np.int64),axis=0):
   new=cut(a,t,d)
   if len(new)!=len(a):ds.append(d.tolist());a=new
   if not len(a):break
  if len(a)==n:break
 return a,ds

def exact(a,t):
 if not len(a):return 0
 # These are actual four-tuples, not probabilistic hashes. Repeated points allowed.
 r=[tuple(map(int,v[:4])) for v in a];goal=tuple(map(int,t));pairs=set()
 if len(r)>6000:raise RuntimeError('unresolved: pair table cap; not an exclusion')
 for i,x in enumerate(r):
  for y in r[i:]:
   p=tuple(x[j]+y[j] for j in range(4));q=tuple(goal[j]-p[j] for j in range(4))
   if q in pairs or p==q:raise RuntimeError('four-sum found; reconstruct witness')
   pairs.add(p)
 return len(r)*(len(r)+1)//2

def main(L):
 if '--global' in sys.argv:
  first,last=map(int,sys.argv[2:4]);bs=[F^sum(1<<j for j in w) for w in itertools.combinations(range(27),5)] if first==0 else [int(x) for x in Path(sys.argv[4]).read_text().split()]
  b=np.asarray(bs,dtype=np.uint32);counts=np.zeros(last-first,dtype=np.uint32)
  n=L.global_filter(b.ctypes.data,len(b),first,last,counts.ctypes.data);print('counts',counts.tolist(),file=sys.stderr)
  for x in b[:n]:print(int(x))
  return
 verify='--verify' in sys.argv
 rows={r['B']:r for r in map(json.loads,Path(sys.argv[2]).read_text().splitlines())} if verify else {}
 if verify:assert set(rows)==set(B)
 total=0;initial=0;remaining=0;directions=0
 selected=B[int(os.environ.get("GOLDEN_LO",0)):int(os.environ.get("GOLDEN_HI",len(B)))]
 for b in selected:
  a,t=lib(L,b);n=len(a);initial+=bool(n)
  if verify:
   row=rows[b];assert row['n']==n and row['T']==t.tolist();ds=row['dirs']
   for d in ds:a=cut(a,t,d)
   assert len(a)==row['after']
  else:a,ds=prune(a,t)
  q=exact(a,t);total+=q;remaining+=bool(len(a));directions+=len(ds)
  if not verify:print(json.dumps(dict(B=b,n=n,after=len(a),T=t.tolist(),dirs=ds,pairs=q)),flush=True)
 print('EXACT PASS',len(selected),'bases;',initial,'nonempty initial;',remaining,'nonempty after cuts;',directions,'directions;',total,'pair tests',file=sys.stderr)
if __name__=='__main__':
 with tempfile.TemporaryDirectory() as d:main(setup(d))
