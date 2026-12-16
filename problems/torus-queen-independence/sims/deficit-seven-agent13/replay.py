"""Replay the deficit-seven exclusion at n=25. Python 3, NumPy, Numba, C++17."""
import argparse, concurrent.futures, importlib.util, itertools as I, pathlib, struct, subprocess
import numpy as np
SRC=pathlib.Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('moments',SRC.parent/'global-moment-lift-agent13.py')
mom=importlib.util.module_from_spec(spec);spec.loader.exec_module(mom)
p=5

def geometry(work):
 def canon(v):
  v=tuple(x%p for x in v);c=next((x for x in v if x),0)
  return tuple(x*pow(c,-1,p)%p for x in v) if c else None
 def cross(a,b):return canon((a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]))
 def dot(a,b):return sum(x*y for x,y in zip(a,b))%p
 D=[canon(v) for v in mom.D];P=sorted(set(canon(v) for v in I.product(range(p),repeat=3))-{None})
 H=sorted(set(cross(a,b) for a,b in I.combinations(D,2)));assert len(D)==13 and len(H)==25 and len(P)==31
 hmask=[sum(1<<i for i,h in enumerate(H) if dot(h,v)==0) for v in P]
 dmask=[1<<D.index(v) if v in D else 0 for v in P]
 pair=[[H.index(cross(a,b)) if a!=b else -1 for b in D]for a in D]
 with (work/'geometry.h').open('w') as f:
  for name,shape,rows in [('P','[31][3]',P),('D','[13][3]',D),('H','[25][3]',H),('pairH','[13][13]',pair)]:
   f.write('int '+name+shape+'={'+','.join('{'+','.join(map(str,v))+'}' for v in rows)+'};\n')
  for name,values in [('pmask',hmask),('dmask',dmask)]:
   f.write('uint32_t '+name+'[31]={'+','.join(map(str,values))+'};\n')

def cubic(work):
 G1,G2,C21=mom.global_maps(p)
 A=np.block([[G1,np.zeros((G1.shape[0],G2.shape[1]),np.int64)],[C21,G2]])
 K12=mom.null(A,p);assert K12.shape==(1125,229) and not np.any(A@K12%p)
 V=np.array(list(I.product(range(p),repeat=3)),np.int64)
 E3=[(a,b,3-a-b) for a in range(3,-1,-1) for b in range(3-a,-1,-1)]
 G3=np.zeros((52*p*p,10*p**3),np.int64)
 C31=np.zeros((52*p*p,3*p**3),np.int64)
 C32=np.zeros((52*p*p,6*p**3),np.int64);R2=mom.restriction_matrices(p)
 for i,(e,j,k) in enumerate(zip(mom.D,mom.JS,mom.PIV)):
  r=np.zeros((2,3),np.int64)
  for l in range(2):r[l,j[l]]=1;r[l,k]=-e[j[l]]
  R=np.zeros((4,10),np.int64)
  for s,ex in enumerate(E3):
   coeff=np.array([1],np.int64)
   for v,power in enumerate(ex):
    for _ in range(power):coeff=np.convolve(coeff,r[:,v])
   assert len(coeff)==4;R[:,s]=coeff
  q=V@r.T;h=q%p;car=(q-h)//p%p;L=h@np.array([p,1])
  for a,z in enumerate(L):
   t=i*p*p+z;G3[4*t:4*t+4,10*a:10*a+10]=R
   for l in range(3):C31[4*t:4*t+4,3*a+l]=3*np.convolve(np.convolve(car[a],car[a]),r[:,l])
   for l in range(6):C32[4*t:4*t+4,6*a+l]=3*np.convolve(car[a],R2[i][:,l])
 M=np.column_stack([G3,np.column_stack([C31,C32])@K12%p])%p
 N3=mom.null(M.T,p).T
 assert N3.shape==(385,1300) and not np.any(N3@M%p)
 c,r=N3.T.shape;P=np.zeros((c,(r+63)//64*64),np.uint8);P[:,:r]=N3.T%p
 with (work/'N5_3.bin').open('wb') as f:f.write(struct.pack('=iii',c,r,P.shape[1]));f.write(P.tobytes())

SPLITS=[(0,100000,2862876,2455524,0,11633,0,9),(100000,200000,1962370,1796120,0,1482,0,0),(200000,300000,1406987,1265488,0,615,0,1),(300000,396803,1068194,974700,0,0,0,0)]
WEIGHTED={4:[4,0,997,997,3988,0,0,0,52,0,0,52,0],5:[5,0,20516,20516,307740,1,15,0,283,0,0,283,0],6:[6,0,396803,396803,2380818,100,600,0,0,0,0,0,0],7:[7,0,10,10,10,0,0,0,10,0,0,10,0]}

def run(args,output,log):
 with output.open('w') as f,log.open('w') as g:subprocess.run(list(map(str,args)),stdout=f,stderr=g,check=True)
 return output.read_text().splitlines()

def main():
 ap=argparse.ArgumentParser();ap.add_argument('work',type=pathlib.Path);ap.add_argument('--jobs',type=int,default=4);a=ap.parse_args()
 assert a.jobs>=1;w=a.work.resolve();w.mkdir(parents=True,exist_ok=True)
 geometry(w);mom.parity(5,w);cubic(w)
 for source,name in [(SRC.parent/'coarse-support-orbits-agent13.cpp','orbits'),(SRC/'extension.cpp','extension'),(SRC/'weighted.cpp','weighted')]:
  subprocess.run(['g++','-std=c++17','-O3','-march=native','-I',str(w),str(source),'-o',str(w/name)],check=True)
 for k,n in [(4,997),(5,20516),(6,396803)]:
  with (w/f'orbits5_{k}.txt').open('w') as f:subprocess.run([str(w/'orbits'),'5',str(k)],stdout=f,check=True)
  assert sum(1 for _ in (w/f'orbits5_{k}.txt').open())==n
 def ext(i):
  b,e,*_=SPLITS[i]
  rows=run([w/'extension',w/'N5_1.bin',w/'N5_2.bin',w/'orbits5_6.txt',b,e],w/f'shard{i}.out',w/f'shard{i}.log')
  done=[tuple(map(int,t.split()[1:])) for t in rows if t.startswith('DONE ')]
  assert done==[SPLITS[i]] and not any(t.startswith('BAD') for t in rows)
  unhit=[t for t in rows if t.startswith('UNHIT ')];assert len(unhit)==SPLITS[i][-1]
  assert all(t.startswith(('DONE ','UNHIT ','REPEATED ','PEEL ')) for t in rows)
  print('EXT',i,done[0],flush=True);return unhit
 with concurrent.futures.ThreadPoolExecutor(max_workers=a.jobs) as pool:unhit=sum(pool.map(ext,range(4)),[])
 assert len(unhit)==10
 (w/'unhit.txt').write_text('\n'.join(unhit)+'\n')
 def weighted(k):
  inp=w/f'orbits5_{k}.txt' if k!=7 else w/'unhit.txt'
  rows=run([w/'weighted',w/'N5_2.bin',w/'N5_3.bin',k,inp,0,-1,'x'],w/f'w{k}.out',w/f'w{k}.log')
  assert all(t.startswith(('DONE ','HIST ')) for t in rows)
  done=[list(map(int,t.split()[1:])) for t in rows if t.startswith('DONE ')]
  assert done==[WEIGHTED[k]],(k,done)
  print('WEIGHTED',k,done[0],flush=True)
 with concurrent.futures.ThreadPoolExecutor(max_workers=a.jobs) as pool:list(pool.map(weighted,[4,5,6,7]))
 print('PASS deficit seven at n=25')
if __name__=='__main__':main()
