"""Exact folded self-residue completion via the same periodic automaton."""
from residue_automaton import automaton,step,SH,indices,F
from residue_complete import labels
from collections import defaultdict
from functools import reduce
from operator import or_
DU=max(abs(x)for f in F for x in f)
FM=defaultdict(list)
for t,f in enumerate(F):
 D=max(map(abs,f))
 for C in range(-D+1,D):
  if C%2==D%2:continue
  L=labels(f,C)
  if len(set(L))<8:continue
  cells=[((abs(x)-1)//2,int(x<0))for x in L];r=min(x for x,k in cells)
  m=sum(1<<(2*(x-r)+k)for x,k in cells);FM[r].append((m,True))
  assert max(x for x,k in cells)<DU

def prefix_step(p,f,r):
 if p&f:return set()
 b=(p|f)&3;M=[(m,False)for m,t,k in SH]+FM[r]
 if b==3:return {p>>2}
 if b:return {(p|m)>>2 for m,fold in M if m&(3^b) and not m&(p|f)}
 S={p>>2}
 for m,fold in M:
  if not m&1 or m&p:continue
  if m&2:S.add((p|m)>>2);continue
  for n,fold2 in M:
   if (fold or fold2)and n&2 and not n&(p|m):S.add((p|m|n)>>2)
 return S

def possible_self(hits):
 if len(set(hits))!=len(hits):return False
 events={}
 for r,k in hits:events[r]=events.get(r,0)|(1<<k)
 S={0}
 for r in range(DU):
  S={z for p in S for z in prefix_step(p,events.get(r,0),r)}
  if not S:return False
 Q,seen,powers,mu,P=automaton();assert all(p in seen for p in S)
 ss=sum(1<<seen[p]for p in S);last=DU-1
 for r,f in sorted(events.items()):
  if r<DU:continue
  g=r-last-1;R=powers[g if g<mu else mu+(g-mu)%P]
  ss=reduce(or_,(R[i] for i in indices(ss)),0)
  ss=reduce(or_,(1<<seen[z] for i in indices(ss)for z in step(Q[i],f)),0)
  if not ss:return False
  last=r
 return bool(ss&1)
if __name__=='__main__':
 assert possible_self([])
 for f in F:
  D=max(map(abs,f))
  for C in range(-40,41):
   if C%2==D%2:continue
   L=labels(f,C)
   if len(set(L))<8:continue
   if not set(L)&set(-x for x in L)or set(L)==set(-x for x in L):
    assert possible_self([((abs(x)-1)//2,int(x<0))for x in L]),(f,C)
 print('PASS folded prefix')
