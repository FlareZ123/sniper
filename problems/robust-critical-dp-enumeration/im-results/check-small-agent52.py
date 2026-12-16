from itertools import product
E=[tuple(map(int,e)) for e in '01 03 06 12 14 23 27 35 37 45 46 47 57 67'.split()]
W={e:(1,0,3,2) for e in [(2,3),(2,7),(4,6),(6,7)]}

def count(q,edges,twists={},same=None):
 n=8;adj=[[] for _ in range(n)]
 for i,j in edges:
  p=twists.get((i,j),tuple(range(q)));adj[j].append((i,p))
 x=[0]*n
 def rec(v):
  if v==n:return int(same is None or x[same[0]]==x[same[1]])
  total=0
  for c in range(q):
   if all(c!=p[x[u]] for u,p in adj[v]):x[v]=c;total+=rec(v+1)
  return total
 return rec(0)
assert count(3,E)==0
print('critical deletion counts', [(e,count(3,[f for f in E if f!=e])) for e in E]);assert all(count(3,[f for f in E if f!=e])>0 for e in E)
assert count(4,E)==720 and count(4,E,W)==680
print('deletion count canonical, twisted:')
for e in E:
 es=[f for f in E if f!=e];print(e,count(4,es),count(4,es,W))
print('PASS')
