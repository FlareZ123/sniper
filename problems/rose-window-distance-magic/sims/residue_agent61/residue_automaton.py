"""Finite pure-side residue automaton and exact eventual periodicity."""
from residue_complete import frames
from functools import reduce,lru_cache
from operator import or_
U=(2,4,1,8);F=frames(U);SH=[]
for t,f in enumerate(F):
 D=max(map(abs,f))
 for k in (0,1):
  m=sum(1<<(2*((D+s*x)//2)+(i//2^k)) for i,x in enumerate(f) for s in (-1,1));SH.append((m,t,k))
def step(p,f=0):
 if p&f:return ()
 b=(p|f)&3
 if b in (0,3):return (p>>2,)
 need=3^b
 return tuple((p|m)>>2 for m,t,k in SH if m&need and not m&(p|f))
@lru_cache(None)
def automaton():
 Q=[0];seen={0:0}
 for p in Q:
  for f in range(4):
   for z in step(p,f):
    if z not in seen:seen[z]=len(Q);Q.append(z)
 E=[tuple(seen[z]for z in step(p))for p in Q]
 R=tuple(1<<j for j in range(len(Q)));hist={R:0};powers=[R]
 while True:
  R=tuple(reduce(or_,(R[j]for j in e),0)for e in E)
  if R in hist:
   mu=hist[R];period=len(powers)-mu;break
  hist[R]=len(powers);powers.append(R)
 assert len(Q)==3179 and mu==17 and period==280
 for f in (1,2):
  s=set(step(0,f));counts=[len(s)]
  for _ in range(4):s={z for p in s for z in step(p)};counts.append(len(s))
  assert counts==[3,2,2,1,0]
 return Q,seen,powers,mu,period

def indices(bits):
 while bits:
  lo=bits&-bits;yield lo.bit_length()-1;bits^=lo

def possible(hits):
 if len(set(hits))!=len(hits):return False
 if not hits:return True
 Q,seen,powers,mu,period=automaton();events={}
 for r,k in hits:events[r]=events.get(r,0)|(1<<k)
 S=1;last=None
 for r,f in sorted(events.items()):
  if last is not None:
   g=r-last-1;assert g>=0
   R=powers[g if g<mu else mu+(g-mu)%period]
   S=reduce(or_,(R[i] for i in indices(S)),0)
  S=reduce(or_,(1<<seen[z] for i in indices(S)for z in step(Q[i],f)),0)
  if not S:return False
  last=r
 return bool(S&1)

if __name__=='__main__':
 Q,seen,powers,mu,period=automaton();print('states',len(Q),'preperiod',mu,'period',period)
 print('isolated-cell state counts 3,2,2,1,0 (both tracks)')
 assert not possible([(-21,1),(-12,0),(-7,0),(2,1)])
 assert possible([(123456789,0),(123456789,1)])
 print('PASS')
