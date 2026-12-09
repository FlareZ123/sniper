from itertools import combinations, permutations
from pathlib import Path
import json
N=6; P=list(combinations(range(N),2))
rowpair=[sum(1<<k for k,(i,j) in enumerate(P) if b>>i&1 and b>>j&1) for b in range(64)]
perms=[tuple(sum(1<<p[j] for j in range(N) if b>>j&1) for b in range(64)) for p in permutations(range(N))]
def mincost(d,r):
 if not r:return 10**9 if d else 0
 q,s=divmod(d,r);return r*q*(q-1)//2+s*q

def bases(m):
 z0=(3*m+15)//2
 for z in range(z0+1,m-1,-1):
  allset=set();nodes=0
  def dfs(lo,used,rows,d):
   nonlocal nodes
   nodes+=1;r=m-len(rows)
   if d<r or d>6*r or mincost(d,r)>15-used.bit_count():return
   if not r:
    assert d==0;allset.add(tuple(rows));return
   for b in range(lo,64):
    if rowpair[b]&used:continue
    dfs(b,used|rowpair[b],rows+[b],d-b.bit_count())
  dfs(1,0,[],z)
  if allset:break
 nbase=len(allset);rep=[]
 while allset:
  a=min(allset);rep.append(a)
  for p in perms:allset.discard(tuple(sorted(p[b] for b in a)))
 print(m,z,nbase,len(rep),nodes,flush=True)
 return dict(m=m,z=z,bases=rep,count=nbase)
if __name__=='__main__':
 assert __debug__
 out=[bases(m) for m in range(10,15)];Path('bases.json').write_text(json.dumps(out))
 assert [(b['z'],b['count'],len(b['bases'])) for b in out]==[(22,1635,7),(24,100,2),(25,840,6),(27,20,1),(28,135,3)]
 for b in out:print(b)
