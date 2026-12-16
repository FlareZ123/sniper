"""Exact local budget tables for the cubic quarter-integral reduction.
All edge weights are integers in quarter units. Budget is in eighth units.
"""
from functools import lru_cache

def inspect(n,root,ports,edges):
 D=4; full=(1<<n)-1; K=full^(1<<root)
 cuts=[sum(w for u,v,w in edges if (s>>u^s>>v)&1) for s in range(full+1)]
 assert min(cuts[1:full])==2*D
 result={}
 for H in range(full+1):
  if H>>root&1:continue
  internal=sum(w for u,v,w in edges if root not in (u,v) and (H>>u^H>>v)&1)
  candidates=[]
  for T in range(1,full):
   if T>>root&1:continue
   A=T&H;B=T^A
   if not A or not B:continue
   sem=sum(w for u,v,w in edges if (A>>u&1 and B>>v&1) or (A>>v&1 and B>>u&1))
   w=cuts[A]+cuts[B]+cuts[T]-6*D
   assert w>=0
   candidates.append((T,sem,w))
  @lru_cache(None)
  def dfs(i,used):
   out={(0,0,0)}
   for j in range(i,len(candidates)):
    T,sem,w=candidates[j]
    if T&used:continue
    for a,b,c in dfs(j+1,used|T):
     out.add((a+sem,b+w,c+1))
   return out
  states=set()
  for sem,w,count in dfs(0,0):
   assert sem<=internal
   budget=2*(internal-sem)+w
   if budget<=D:states.add((budget,count))
  bits=''.join(str(H>>v&1) for v in ports)
  result.setdefault(bits,set()).update(states)
 return cuts,result

if __name__=='__main__':
 E=[(i,(i+1)%4,3) for i in range(4)]+[(i,4,2) for i in range(4)]
 cuts,Q=inspect(5,4,[0,1,2,3],E)
 for H in range(1,16):
  k=H.bit_count()
  assert cuts[H]==(8 if k in (1,4) else 12 if k==3 else 16 if H in (5,10) else 10)
 assert Q['0000']==Q['1111']=={(0,0)}
 assert all(all(b==4 for b,c in states) for bits,states in Q.items() if bits not in ('0000','1111'))
 assert all(not Q[bits] for bits in ('0101','1010'))
 Ledges=[(u,v,2) for u,v in [(0,1),(1,2),(3,4),(4,5),(0,6),(2,6),(3,6),(5,6)]]+[(u,v,4) for u,v in [(0,3),(1,4),(2,5)]]
 _,L=inspect(7,6,[0,5,2,3],Ledges)
 exact={bits:{c for b,c in states if b==0} for bits,states in L.items() if any(b==0 for b,c in states)}
 assert exact=={'0000':{0},'1111':{0},'1010':{3},'0101':{3},'1001':{1},'0110':{1}}
 assert all(all(b==0 for b,c in states) for bits,states in L.items() if bits.count('1')%2==0)
 print('square',Q)
 print('ladder',L)
 print('PASS: 16 square and 64 ladder local handle assignments; all disjoint local tooth families.')
