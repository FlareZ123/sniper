"""Run: python LiftSix88_94.py distinct.txt same.txt (NumPy)."""
import itertools as it,numpy as np,collections as co,sys
p=11
Tsets=list(it.combinations(range(p),6))
def reps(translations):
 seen=set();R=[]
 for T in Tsets:
  if T in seen:continue
  R.append(T)
  for a in range(1,p):
   for b in (range(p) if translations else (0,)):seen.add(tuple(sorted((a*t+b)%p for t in T)))
 assert len(seen)==len(Tsets)
 return R
pts=np.loadtxt(sys.argv[1],dtype=np.int64);X,Y=pts//p,pts%p
sam=np.loadtxt(sys.argv[2],dtype=np.int64)
assert len(pts)==14530 and [sum(sam[:,0]==g) for g in range(3)]==[550,13596,0]
def moments(x,y,a,b):
 return {j:np.stack([((x**(j-r))*(y**r)).sum(axis=1)-pow(a,j-r,p)*pow(b,r,p) for r in range(j+1)],axis=-1)%p for j in range(5,10)}
# P=(0,0) contributes zero at every positive degree. Q=(a,b).
M={}
for mode in range(4):
 for t in range(p):
  a,b=[(1,0),(1,t),(t,0),(t,1)][mode]
  if a:x,y=(a*X)%p,(Y+b*X)%p
  else:
   A=sam[sam[:,0]==b,1:];x,y=A//p,A%p
   if b:y=(y+1)*6%p
  M[mode,t]=moments(x,y,a,b)
base=11**np.arange(6,dtype=np.int64)
def check(mode,T):
 W=[pow(int(np.prod([(t-s)%p for s in T if t!=s])%p),-1,p) for t in T]
 K=[(M[mode,t][5]*pow(w,-1,p)%p)@base for t,w in zip(T,W)]
 keys=set(K[0])
 for k in K[1:]:keys &= set(k)
 cnt=[len(keys),0,0,0,0,0,0]
 C={}
 for k in range(2,6):
  for j in range(6,k+5):
   n=j-4;C[k,j]=[int(np.prod([(T[k]-T[h])%p for h in range(n) if h!=i]))*pow(int(np.prod([(T[i]-T[h])%p for h in range(n) if h!=i]))%p,-1,p)%p for i in range(n)]
 for key in keys:
  lists=[np.flatnonzero(k==key) for k in K]
  D={j:[M[mode,t][j][I]*pow(w,-1,p)%p for t,w,I in zip(T,W,lists)] for j in range(6,10)}
  indexes=[]
  for k,I in enumerate(lists):
   g=co.defaultdict(list)
   for i in range(len(I)):g[tuple(v for j in range(6,min(10,k+5)) for v in D[j][k][i])].append(i)
   indexes.append(g)
  def rec(chosen):
   k=len(chosen)
   if k==6:return
   if k<2:allowed=range(len(lists[k]))
   else:
    val=[]
    for j in range(6,k+5):val.extend(sum(c*D[j][i][chosen[i]] for i,c in enumerate(C[k,j]))%p)
    allowed=indexes[k].get(tuple(val),[])
   for idx in allowed:cnt[k+1]+=1;rec(chosen+[idx])
  rec([])
 return cnt
for mode in range(4):
 R=reps(mode<2);totals=np.zeros(7,np.int64);n=0
 for T in R:
  if mode==2 and 0 not in T:continue
  n+=1;cnt=check(mode,T);totals+=cnt
  assert cnt[-1]==0,(mode,T,cnt)
 print('PASS mode',mode,'orbits',n,'total groups and depth counts',totals)
