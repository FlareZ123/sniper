"""Replay deficit-eight exclusion for p=5. Python 3, NumPy, Numba, C++17."""
import argparse, concurrent.futures, importlib.util, itertools as I, math, pathlib, struct, subprocess
import numpy as np
SRC=pathlib.Path(__file__).resolve().parent
PREV=SRC.parent/'deficit-seven-agent13'
spec=importlib.util.spec_from_file_location('previous',PREV/'replay.py')
prev=importlib.util.module_from_spec(spec);spec.loader.exec_module(prev)
mom=prev.mom;p=5

def quartic(work):
 V=np.array(list(I.product(range(p),repeat=3)),np.int64)
 maps={}
 E={k:[(a,b,k-a-b) for a in range(k,-1,-1) for b in range(k-a,-1,-1)]for k in range(1,5)}
 for j in range(1,5):
  for k in range(1,j+1):maps[j,k]=np.zeros(((j+1)*13*p*p,len(E[k])*p**3),np.int64)
 for i,(e,js,piv)in enumerate(zip(mom.D,mom.JS,mom.PIV)):
  r=np.zeros((2,3),np.int64)
  for l in range(2):r[l,js[l]]=1;r[l,piv]=-e[js[l]]
  R={}
  for k in range(1,5):
   R[k]=np.zeros((k+1,len(E[k])),np.int64)
   for s,ex in enumerate(E[k]):
    co=np.array([1],np.int64)
    for v,power in enumerate(ex):
     for _ in range(power):co=np.convolve(co,r[:,v])
    R[k][:,s]=co
  q=V@r.T;h=q%p;car=(q-h)//p%p;L=h@np.array([p,1])
  for a,z in enumerate(L):
   t=i*p*p+z;cp=[np.array([1],np.int64)]
   for k in range(3):cp.append(np.convolve(cp[-1],car[a]))
   for j in range(1,5):
    for k in range(1,j+1):
     C=maps[j,k];cols=len(E[k]);C[(j+1)*t:(j+1)*(t+1),cols*a:cols*(a+1)]=math.comb(j,k)*np.array([np.convolve(cp[j-k],v)for v in R[k].T]).T
 maps={k:v%p for k,v in maps.items()}
 G1,G2,C=mom.global_maps(p)
 assert np.array_equal(maps[1,1],G1)and np.array_equal(maps[2,2],G2)and np.array_equal(maps[2,1],C)
 A=np.block([[maps[j,k] if k<=j else np.zeros(((j+1)*13*p*p,len(E[k])*p**3),np.int64) for k in range(1,4)] for j in range(1,4)])
 assert A.shape==(2925,2375)
 K=mom.null(A,p);assert K.shape==(2375,564) and not np.any(A@K%p)
 M=np.column_stack([maps[4,4],np.column_stack([maps[4,k]for k in range(1,4)])@K%p])%p
 N4=mom.null(M.T,p).T;assert N4.shape==(390,1625) and not np.any(N4@M%p)
 c,r=N4.T.shape;P=np.zeros((c,(r+63)//64*64),np.uint8);P[:,:r]=N4.T%p
 with (work/'N5_4.bin').open('wb')as f:f.write(struct.pack('=iii',c,r,P.shape[1]));f.write(P.tobytes())

BASE=[
 (0,100000,2862876,2579,18053,0),
 (100000,200000,1962370,1922,13454,0),
 (200000,300000,1406987,1679,11753,0),
 (300000,396803,1068194,4024,28168,0)]
EXT=[
 (0,(0,50000,1900427,0,34012,0,361,167,0)),
 (0,(50000,1400000,31139777,0,503509,0,1181,634,0)),
 (0,(1400000,2862876,28325085,0,169280,0,1,0,0)),
 (1,(0,1962370,27876038,0,75366,0,18,5,0)),
 (2,(0,1406987,15254860,0,25383,0,166,17,0)),
 (3,(0,1068194,10963593,0,0,0,44,0,0))]
WEIGHTED=[
 (None,(4,0,997,997,34895,0,0,0,865,0,0,13,11,0)),
 (None,(5,0,20516,20516,718060,1,35,0,28706,0,0,0,0,0)),
 (None,(6,0,396803,396803,8332863,100,2100,0,80971,0,0,0,0,0)),
 (0,(7,0,2862876,2862876,20040132,0,0,0,26060,0,0,0,0,0)),
 (1,(7,0,1962370,1962370,13736590,0,0,0,2370,0,0,0,0,0)),
 (2,(7,0,1406987,1406987,9848909,0,0,0,4769,0,0,0,0,0)),
 (3,(7,0,1068194,1068194,7477358,0,0,0,2948,0,0,0,0,0))]

def check(w,name,args,expected,allowed):
 rows=prev.run(args,w/(name+'.out'),w/(name+'.log'))
 assert all(t.startswith(allowed) for t in rows),rows[:10]
 done=[tuple(map(int,t.split()[1:])) for t in rows if t.startswith('DONE ')]
 assert done==[expected],(name,done,expected)
 print(name,done[0],flush=True)

def main():
 ap=argparse.ArgumentParser();ap.add_argument('work',type=pathlib.Path);ap.add_argument('--jobs',type=int,default=5);a=ap.parse_args()
 assert a.jobs>=1;w=a.work.resolve();w.mkdir(parents=True,exist_ok=True)
 prev.geometry(w);mom.parity(5,w);prev.cubic(w);quartic(w)
 for source,name in [(SRC.parent/'coarse-support-orbits-agent13.cpp','orbits'),(SRC/'base7.cpp','base7'),(SRC/'extension8.cpp','extension8'),(SRC/'weighted8.cpp','weighted8')]:
  subprocess.run(['g++','-std=c++17','-O3','-march=native','-I',str(w),'-I',str(PREV),str(source),'-o',str(w/name)],check=True)
 for k,n in [(4,997),(5,20516),(6,396803)]:
  with (w/f'orbits5_{k}.txt').open('w') as f:subprocess.run([str(w/'orbits'),'5',str(k)],stdout=f,check=True)
  assert sum(1 for _ in (w/f'orbits5_{k}.txt').open())==n
 def base(i):
  b,e,*_=BASE[i]
  inp=w/f'base7-{i}.txt'
  check(w,f'base7-{i}',[w/'base7',w/'N5_2.bin',w/'orbits5_6.txt',b,e,inp],BASE[i],('DONE ','HIST '))
  assert sum(1 for _ in inp.open())==BASE[i][2]
 with concurrent.futures.ThreadPoolExecutor(max_workers=a.jobs) as pool:list(pool.map(base,range(4)))
 def ext(item):
  i,(sh,exp)=item;b,e,*_=exp
  check(w,f'extension8-{i}',[w/'extension8',w/'N5_1.bin',w/'N5_2.bin',w/'N5_3.bin',w/f'base7-{sh}.txt',b,e],exp,('DONE ','HIST1 ','HIST2 ','HIST3 '))
 def weighted(item):
  i,(sh,exp)=item;k,b,e,*_=exp;inp=w/f'orbits5_{k}.txt' if sh is None else w/f'base7-{sh}.txt'
  check(w,f'weighted8-{i}',[w/'weighted8',w/'N5_2.bin',w/'N5_3.bin',w/'N5_4.bin',k,inp,b,e],exp,('DONE ','HIST '))
 with concurrent.futures.ThreadPoolExecutor(max_workers=a.jobs) as pool:
  tasks=[pool.submit(ext,item)for item in enumerate(EXT)]+[pool.submit(weighted,item)for item in enumerate(WEIGHTED)]
  for t in tasks:t.result()
 assert sum(x[1][2]for x in EXT)==115459780
 assert sum(x[1][4]for x in WEIGHTED)==60188807
 print('PASS deficit eight at n=25 (also coprime signed capacity)',flush=True)
if __name__=='__main__':main()
