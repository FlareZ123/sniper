import itertools as I, numpy as np, struct, sys
from pathlib import Path

assert sys.byteorder == "little"
OUT = Path(sys.argv[1] if len(sys.argv)>1 else ".")
OUT.mkdir(parents=True, exist_ok=True)

def perm_matrix(p):
 a=np.zeros((len(p),len(p)),dtype=np.int16)
 for i,j in enumerate(p): a[j,i]=1
 return a

def f4():
 mats=[]
 for p in I.permutations(range(4)):
  a=perm_matrix(p)
  for sg in I.product((-1,1),repeat=4):mats.append(2*a*np.array(sg,dtype=np.int16)[None,:])
 # Fix first row signs, then enumerate orthogonal +-1 rows.
 rows=list(I.product((-1,1),repeat=4))
 for a in rows:
  aa=np.array(a,dtype=np.int16)
  for b in rows:
   if sum(x*y for x,y in zip(a,b)):continue
   for c in rows:
    if sum(x*y for x,y in zip(a,c)) or sum(x*y for x,y in zip(b,c)):continue
    for d in rows:
     if any(sum(x*y for x,y in zip(z,d)) for z in (a,b,c)):continue
     mats.append(np.array([a,b,c,d],dtype=np.int16))
 return mats,2

def d12w():
 r=np.array([[0,-1],[1,1]],dtype=np.int16);s=np.array([[1,1],[0,-1]],dtype=np.int16)
 a=np.eye(2,dtype=np.int16);d=[]
 for i in range(6):d.extend([a,a@s]);a=a@r
 mats=[]
 for a,b in I.product(d,repeat=2):
  x=np.zeros((4,4),dtype=np.int16);x[:2,:2]=a;x[2:,2:]=b;mats.append(x)
  y=np.zeros((4,4),dtype=np.int16);y[:2,2:]=a;y[2:,:2]=b;mats.append(y)
 return mats,1

def s5c2():
 mats=[]
 for p in I.permutations(range(5)):
  a=perm_matrix(p);x=a[:4,:4]-a[:4,4:5];mats.extend([x,-x])
 return mats,1

def build(name, fn):
 mats,scale=fn();eye=scale*np.eye(4,dtype=np.int16)
 idx={a.tobytes():i for i,a in enumerate(mats)};assert len(idx)==len(mats)
 e=idx[eye.tobytes()];mats[0],mats[e]=mats[e],mats[0];idx={a.tobytes():i for i,a in enumerate(mats)}
 n=len(mats);arr=np.stack(mats);tab=np.empty((n,n),dtype=np.uint16)
 for i,a in enumerate(mats):
  z=a@arr;assert (z%scale==0).all();z=z//scale
  tab[i]=[idx[b.tobytes()] for b in z]
 inv=np.array([np.flatnonzero(tab[i]==0)[0] for i in range(n)],dtype=np.uint16)
 tr=np.array([int(a.trace())//scale for a in mats],dtype=np.int16);assert all(a.trace()%scale==0 for a in mats)
 minus=idx.get((-eye).tobytes(),65535)
 # Choose generators greedily.
 H={0};gens=[]
 def closure(gens):
  q=[0];S={0}
  for x in q:
   for g in gens:
    y=int(tab[x,g]);
    if y not in S:S.add(y);q.append(y)
  return S
 while len(H)<n:
  best=None
  for g in range(n):
   if g not in H:
    K=closure(gens+[g]);
    if best is None or len(K)>len(best[1]):best=(g,K)
    if len(K)==n:break
  gens.append(best[0]);H=best[1]
 print(name,n,'gens',gens,'minus',minus,flush=True)
 with open(OUT/(name+'.bin'),'wb') as f:
  f.write(struct.pack('<HHH',n,minus,len(gens)));f.write(np.array(gens,dtype=np.uint16).tobytes());f.write(tab.tobytes());f.write(inv.tobytes());f.write(tr.tobytes());f.write(arr.tobytes());f.write(struct.pack('<H',scale))
for name,fn in [('f4',f4),('d12w',d12w),('s5c2',s5c2)]:build(name,fn)
