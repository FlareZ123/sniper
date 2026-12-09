"""Unrestricted C5 two-profile certificate, Agent 21; depends on checked Steps 1-2."""
import sys,itertools as I
from c5_center_masks_agent21 import REPS,orbit
Q=range(5);V={};C=[];nvar=0
def var(key):
 global nvar
 if key not in V:nvar+=1;V[key]=nvar
 return V[key]
def add(*ls):
 if any(x is True for x in ls):return
 C.append([x for x in ls if x is not False])
def neg(x):return not x if isinstance(x,bool) else -x
for i in Q:
 for a,b in I.product(Q,repeat=2):
  row=[var(('g',i,a,b,c)) for c in Q if c!=a and c!=b];add(*row)
  for x,y in I.combinations(row,2):add(-x,-y)
def lit(i,a,b,c):return V.get(('g',i,a,b,c),False)
worlds=[w for w in I.product(Q,repeat=5) if all(w[i]!=w[(i+1)%5] for i in Q)]
for w in worlds:add(*(lit(i,w[i-1],w[(i+1)%5],w[i]) for i in Q))
M=set.union(*(set(orbit(m)) for m in REPS));good=bytearray(65536)
for m in M:
 free=65535^m;s=free
 while True:
  good[m|s]=1
  if s==0:break
  s=(s-1)&free
badmax=[m for m in range(65536) if not good[m] and all(good[m|1<<j] for j in range(16) if not(m>>j&1))]
for i,b in I.product(Q,repeat=2):
 p=[c for c in Q if c!=b];x=[lit(i,p[j],p[k],b) for j,k in I.product(range(4),repeat=2)]
 for m in badmax:add(*(x[j] for j in range(16) if not(m>>j&1)))
T={}
for i,b in I.product(Q,repeat=2):
 xs=[lit(i,a,c,b) for a,c in I.product(Q,repeat=2) if a!=b and c!=b];D={(0,0):True}
 for j,x in enumerate(xs,1):
  D[j,0]=True
  for k in range(1,min(7,j)+1):
   u=D.get((j-1,k),False);v=D[j-1,k-1];t=var(('cnt',i,b,j,k));D[j,k]=t
   add(neg(u),t);add(-x,neg(v),t);add(-t,u,x);add(-t,u,v)
 for k in range(1,8):T[i,b,k]=D[16,k]
 add(T[i,b,4]);add(-T[i,b,7])
for i in Q:
 for b,c in I.combinations(Q,2):add(T[i,b,5],T[i,c,5])
mode=int(sys.argv[1]);assert mode in (0,1)
if mode==0:
 for i,b in I.product(Q,repeat=2):add(T[i,b,5]);add(-T[i,b,6])
 add(lit(0,0,0,1));add(lit(0,0,1,2))
else:
 add(-T[0,0,5]);add(T[0,1,6])
 def orb(m):
  out=set()
  for p0 in I.permutations(range(1,4)):
   p=(0,)+p0;a=b=0
   for i,j in I.product(range(4),repeat=2):
    if m>>(4*i+j)&1:a|=1<<(4*p[i]+p[j]);b|=1<<(4*p[j]+p[i])
   out|={a,b}
  return out
 reps=sorted({min(orb(m)) for m in M if m.bit_count()==4});S=[];x=[lit(0,a,c,0) for a,c in I.product(range(1,5),repeat=2)]
 for m in reps:
  v=var(('mask',m));S.append(v)
  for j in range(16):add(-v,x[j] if m>>j&1 else -x[j])
 add(*S)
assert (nvar,len(C))==[(2675,19497),(2694,19752)][mode]
print(mode,nvar,len(C),flush=True)
with open(f'c5_profiles_clean{mode}.cnf','w') as f:
 print('p cnf',nvar,len(C),file=f)
 for c in C:print(*c,0,file=f)
