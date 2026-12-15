from itertools import product
from collections import defaultdict, Counter
P=list(product(range(3),repeat=3))
V=[tuple(x//3**i%3 for i in range(3)) for x in range(27)]
add=[[sum((a+b)%3*3**i for i,(a,b) in enumerate(zip(u,v))) for v in V] for u in V]
sc=[[sum((s*a)%3*3**i for i,a in enumerate(u)) for u in V] for s in range(3)]
G=[]
for a,b,c,d in product(range(3),repeat=4):
 if (a*d-b*c)%3==0: continue
 for u,v in product(range(3),repeat=2):
  G.append(tuple(s+3*((a*x+b*y+u*s)%3)+9*((c*x+d*y+v*s)%3) for s,x,y in V))
assert len(set(G))==432
qrows=[list(map(int,l.split())) for l in open('/tmp/a21/qclasses.txt')]
rs=defaultdict(list)
for l in open('/tmp/a21/lifts.txt'):
 i,*r=map(int,l.split());rs[i-1].append(tuple(r))
reps=[];h=Counter();count=0
for i,R in rs.items():
 q=qrows[i][:7]; basis=qrows[i][7:10]; nd=qrows[i][11]
 keys=tuple(dict.fromkeys(q)); groups={z:[j for j in range(7) if q[j]==z] for z in keys}
 bg=[q[j] for j in basis]
 co={add[add[sc[a][bg[0]]][sc[b][bg[1]]]][sc[c][bg[2]]]:(a,b,c) for a,b,c in P}
 assert len(co)==27
 stab=[g for g in G if sorted(g[z] for z in q)==sorted(q)]
 def canon(r):
  out=None
  for g in stab:
   rr={z:[] for z in keys}
   for z,t in zip(q,r):rr[g[z]].append(t)
   for a,b,c in product(*(rr[z] for z in bg)):
    gauges={z:add[add[sc[u][a]][sc[v][b]]][sc[w][c]] for z,(u,v,w) in ((z,co[z]) for z in keys)}
    t=[sorted(add[x][sc[2][gauges[z]]] for x in rr[z]) for z in keys]
    for swap in [False,True]:
     tt=tuple(y for group in t for y in (sorted(x//3+3*(x%3) for x in group) if swap else group))
     if out is None or tt<out:out=tt
  return out
 S=sorted(set(map(canon,R)))
 for r in S:reps.append((i+1,1,3,*[9*z+t for z,t in zip(q,r)]))
 h[('disjoint' if nd else 'intersecting',sum(z%3==2 for z in q))]+=len(S)
 count+=len(S)
assert count==496 and len(rs)==78 and h==Counter({('intersecting',0):3,('intersecting',3):438,('intersecting',6):9,('disjoint',3):45,('disjoint',6):1}),h
print('TOTAL',count,'types',len(rs),'distribution',h)
with open('/tmp/a21/canon.txt','w') as f:
 for row in reps: print(*row,file=f)
