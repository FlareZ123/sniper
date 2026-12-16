import sys,itertools as it,numpy as np
from collections import Counter
from rank2_basis27 import normalize,solve
T=np.loadtxt(sys.argv[1],dtype=int).reshape(-1,2,4,3)
D=np.loadtxt(sys.argv[2],dtype=int)
perms=list(it.permutations(range(4)))
def tup(a):return tuple(map(tuple,a.tolist()))
def greedy(a):
 for J in it.combinations(range(4),3):
  if len(solve(a[list(J)].T,[0]*3,3)[1])==0:return list(J)
def dec(x):return np.array([(x//5**i)%5 for i in range(4)],dtype=np.int16)
def enc(a):return tuple(map(int,a@np.array([1,5,25,125])))
# Stabilizers as 3x3 local change-of-basis matrices, with swap flag.
S=[]
for a,c in T:
 sa=[];J=greedy(a);K=greedy(c)
 for swap in (0,1):
  x,y=(c,a) if swap else (a,c)
  for p in perms:
   xx=x[list(p)]
   if normalize(tup(xx),3)!=tup(a):continue
   for s in range(4):
    q=[p[i]^p[0]^s for i in range(4)];yy=y[q]
    if normalize(tup(yy),3)!=tup(c):continue
    sa.append((swap,xx[J],yy[K]))
 S.append(sa)
A=np.eye(4,dtype=np.int16)[:3]
# Inversion via small exact modular elimination, faster than full NumPy generic solve.
def inverse(M):
 x=np.concatenate([M.copy(),np.eye(4,dtype=np.int16)],axis=1)
 for j in range(4):
  p=next((k for k in range(j,4) if x[k,j]),None)
  if p is None:return None
  x[[j,p]]=x[[p,j]];x[j]=x[j]*pow(int(x[j,j]),-1,5)%5
  for k in range(4):
   if k!=j and x[k,j]:x[k]=(x[k]-x[k,j]*x[j])%5
 return x[:,4:]
keep=[];ct=Counter()
for row in D:
 i,x,y,z,r,s=map(int,row);P=np.array([dec(x),dec(y),dec(z)]);key=(x,y,z);ok=True
 for swap,U,V in S[i]:
  A0,C0=(P,A) if swap else (A,P);aa=U@A0%5;cc=V@C0%5
  for j in range(3):
   inv=inverse(np.concatenate([aa,cc[j:j+1]],axis=0))
   if inv is not None:break
  assert inv is not None
  k=enc(cc@inv%5)
  if k<key:ok=False;break
 if ok:keep.append(row);ct[40-r]+=1
print('stabilizer sizes',Counter(len(s) for s in S));print('canonical',len(keep),'dims',ct,'Z assignments',sum(v*5**k for k,v in ct.items()))
np.savetxt(sys.argv[3],keep,fmt='%d')
