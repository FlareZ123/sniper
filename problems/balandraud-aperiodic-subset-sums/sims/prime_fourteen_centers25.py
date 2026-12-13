import sys
import prime_thirteen_two25 as c
from itertools import combinations
from math import gcd
from collections import Counter
Q=14;c.Q=Q
UNITS=tuple(u for u in range(1,Q) if gcd(u,Q)==1)
def representatives(o):
 seen=set()
 for L in combinations(range(1,Q),o):
  if L in seen:continue
  seen|={tuple(sorted(j*u%Q for j in L)) for u in UNITS};yield L
def residues(L):
 us=[u for u in UNITS if tuple(sorted(j*u%Q for j in L))==L];T=sum(L)%Q;seen=set()
 for r in range(Q):
  if r in seen:continue
  orb={(u*r)%Q for u in us}|{(T-u*r)%Q for u in us}
  if Q//2 in L:orb|={(a+Q//2)%Q for a in list(orb)}
  seen|=orb;yield r
def main():
 stats=Counter();bad=[]
 with open(sys.argv[1] if len(sys.argv)>1 else '/tmp/center14data.txt','w') as f:
  for o in range(10,14):
   for L in representatives(o):
    for r in residues(L):
     R=[c.row(m,o) for m in range(1<<o) if c.res(m,L)==r]
     try:B,d,Minv=c.basis(R,o+1)
     except AssertionError:bad.append((L,r,'rank'));continue
     if d!=Q:bad.append((L,r,d));continue
     M=[[int(Q*x) for x in v] for v in Minv]
     assert all(c.dot(v,col)%Q==0 for v in R for col in zip(*M))
     stats[o]+=1
     f.write(f'{o} {r}\n'+ ' '.join(map(str,L))+'\n')
     f.write('\n'.join(' '.join(map(str,v)) for v in B)+'\n')
     f.write('\n'.join(' '.join(map(str,v)) for v in M)+'\n');f.flush()
   print('o',o,'bases',stats[o],'bad',len(bad),flush=True)
 print('stats',stats,'bad',bad,flush=True);assert not bad and tuple(stats[o] for o in range(10,14))==(238,63,12,2)
 L=tuple(j for j in range(1,14) if j not in {1,6,8,13});o=len(L)
 for r in range(Q):
  R=[c.row(m,o) for m in range(1<<o) if c.res(m,L)==r]
  if r not in (0,7):
   B,d,M=c.basis(R,o+1);assert d==14;continue
  D=[tuple(x-y for x,y in zip(v[1:],R[0][1:])) for v in R[1:]];w=(-1,2,-2,1,0,-1,2,-2,1)
  assert all(c.dot(v,w)==0 for v in D) and w[L.index(7)]==0
  d,_=c.invdet([D[i][1:] for i in (0,1,2,3,4,6,11,21)]);assert abs(d)==2
 print('o=9 constant-fiber minors 12 det14, 2 det2, PASS')
if __name__=='__main__':main()
