"""Independent C5 review: per-color count thresholds and a combined-profile proof.
No imported generators or SAT libraries. Literal A21 seed data are credited."""
from itertools import product, permutations, combinations
from collections import Counter
Q=range(5)
W=[w for w in product(Q, repeat=5) if all(w[i]!=w[(i+1)%5] for i in Q)]
assert len(W)==1020
REPS=(85,332,327,86,204,92,1166,456,283,91,433,1079,369,465,279,1196,63,1132,344,2190)
# Author's literal candidates, not assumed feasible; prove necessity by UNSAT.
M=set()
for m in REPS:
 for p in permutations(range(4)):
  for tr in (False,True):
   M.add(sum(1<<(4*p[j]+p[i] if tr else 4*p[i]+p[j]) for i,j in product(range(4), repeat=2) if m>>(4*i+j)&1))
assert Counter(m.bit_count() for m in M)=={4:198,5:360,6:72}
# Exact Boolean zeta closure; no external mask data.
good=[int(m in M) for m in range(1<<16)]
for j in range(16):
 for m in range(1<<16):
  if m>>j&1: good[m]|=good[m^(1<<j)]
B=[m for m in range(1<<16) if not good[m] and all(good[m|1<<j] for j in range(16) if not(m>>j&1))]
assert sum(good)==57600 and len(B)==369
class CNF:
 def __init__(self):self.n=0;self.c=[];self.v={}
 def var(self,k):
  if k not in self.v:self.n+=1;self.v[k]=self.n
  return self.v[k]
 def add(self,*a):self.c.append(tuple(a))
 def emit(self,name):
  with open(name+'.cnf','w') as f:
   print('p cnf',self.n,len(self.c),file=f)
   for c in self.c:print(*c,0,file=f)
  print(name,self.n,len(self.c),flush=True)
 def atom(self,i,a,b,z):return self.var((i,a,b,z))
 def row(self,i,a,b):return [self.atom(i,a,b,z) for z in Q if z!=a and z!=b]
 def world(self,w,skip=None):return [self.atom(i,w[(i-1)%5],w[(i+1)%5],w[i]) for i in Q if i!=skip]
 def hits(self,i,z):return [self.atom(i,a,b,z) for a,b in product([x for x in Q if x!=z],repeat=2)]
 def rows(self,ww):
  for i,a,b in sorted({(i,w[(i-1)%5],w[(i+1)%5]) for w in ww for i in Q}):
   r=self.row(i,a,b); self.add(*r)
   for x,y in combinations(r,2):self.add(-x,-y)
 def cuts(self,i,z):
  h=self.hits(i,z)
  for m in B:self.add(*(h[j] for j in range(16) if not (m>>j&1)))
 def thresholds(self,key,xx,kmax):
  # Sequential counter with exact equivalences; begin with false/true unit literals.
  t=self.var(('constant',True));self.add(t)
  row=[t]+[-t]*kmax
  for j,x in enumerate(xx):
   new=[t]
   for k in range(1,kmax+1):
    z=self.var(('counter',key,j,k)); a,b=row[k],row[k-1]
    self.add(-a,z);self.add(-x,-b,z);self.add(-z,a,x);self.add(-z,a,b)
    new.append(z)
   row=new
  return row

def mask():
 c=CNF();ww=[w for w in W if w[0]==0];c.rows(ww)
 for w in ww:c.add(*c.world(w))
 h=c.hits(0,0)
 for m in sorted(M):c.add(*(-h[j] for j in range(16) if m>>j&1))
 c.emit('mask17')

def budget():
 c=CNF();ww=[w for w in W if w[0]<3];c.rows(ww)
 for w in ww:c.add(*c.world(w))
 for z in range(3):c.cuts(0,z)
 # Different counting approach: group into 16-bit per-color exact counters.
 ts=[c.thresholds(z,c.hits(0,z),6) for z in range(3)]
 for a,b,d in product(range(4,7),repeat=3):
  if a+b+d==14:c.add(-ts[0][a],-ts[1][b],-ts[2][d])
 # With all counts >=4 by mask theorem, these six clauses are exactly sum<=13.
 c.emit('budget17')

def profile():
 c=CNF();c.rows(W)
 for w in W:c.add(*c.world(w))
 for i,z in product(Q,repeat=2):c.cuts(i,z)
 for i in Q:
  ts=[c.thresholds((i,z),c.hits(i,z),7) for z in Q]
  for z in Q:c.add(ts[z][4]);c.add(-ts[z][7])
  for a,b in combinations(Q,2):c.add(ts[a][5],ts[b][5])
 c.add(c.atom(0,0,0,1));c.add(c.atom(0,0,1,2))
 c.emit('profile17')

if __name__=='__main__':
 mask();budget();profile()
