import itertools as I,random
R=random.Random(2104)
# Parent 012 (m7,7,4); odd nonparent high 3 (m5).
# Selected high3 ports: 5,6,7, with last selected 6 at block 10.
# Special loops 1,2 and 3,4; one s->virtual3 path through parent2 dummy.
# Virtual3 loop 6,7 through even high5. Its selected exception 6 and the
# special exception 1 share unused true low 10 and actual high owner 3.
P=[(0,1,2),(0,3,10),(0,3,11),(1,4,12),(1,4,13),(2,3,9),(3,5,10),(3,5,8)]
# Interior cycles: 5-6-7-5, extra parallel 6-7; 0-1-2-4-0, extra parallel 0-1.
E=[(5,6),(6,7),(7,5),(6,7),(6,7),(0,1),(1,2),(2,4),(4,0),(0,1),(0,1)]
def irreducible(ports):
 n=len(ports);gs=sorted(set(sum((list(p) for p in ports),[])));allmask=(1<<n)-1
 masks={g:sum(1<<i for i,p in enumerate(ports) if g in p) for g in gs}
 for k in range(4):
  for deleted in I.combinations(gs,k):
   edges=[masks[g] for g in gs if g not in deleted]
   reached=0;best=0
   while reached!=allmask:
    x=(allmask^reached)&-(allmask^reached)
    while True:
     y=x
     for e in edges:
      if x&e:x|=e
     if x==y:break
    best=max(best,x.bit_count());reached|=x
   if best<n-1:return False
 return True
low=[y for y in range(8,14) for _ in range(3)]
for p in P[1:]:low.remove(p[2])
for attempt in range(100000):
 R.shuffle(low);ports=P+[(*e,y) for e,y in zip(E,low)]
 if len(set(map(frozenset,ports)))!=len(ports):continue
 if irreducible(ports):break
else:raise RuntimeError('no example')
print('attempt',attempt,'ports',ports)
order=sorted(range(1,len(ports)),key=lambda i:(ports[i][2],i!=6,i))
assert [i for i in order if 3 in ports[i][:2]][:3]==[7,5,6]
print('grouped order',order)
# Actual preferred labels: s loops split at 1 and 3, virtual3 at 6.
# Parent2 dummy/path 5 has same label as parent's coordinate2.
# virtual3's other two labels distinct complement of path5.
for parent in [(1,2,3),(1,1,2),(1,2,1),(1,2,2)]:
 rows=[list(parent)]+[[None,None,None] for _ in range(18)]
 for h,j in [(0,1),(1,3)]:
  a,b=[c for c in (1,2,3) if c!=parent[h]]
  rows[j][:2]=[a,b];rows[j+1][:2]=[b,b]
 rows[5][:2]=[parent[2],parent[2]]
 a,b=[c for c in (1,2,3) if c!=parent[2]]
 rows[6][:2]=[a,b];rows[7][:2]=[b,b]
 for j in range(8,19):rows[j][:2]=[1,1]
 for y in range(8,14):
  ids=[j for j,p in enumerate(ports) if j and p[2]==y]
  for ls in I.permutations([1,2,3]):
   if any(j in (1,3,6) and l not in rows[j][:2] for j,l in zip(ids,ls)):continue
   for j,l in zip(ids,ls):rows[j][2]=l
   break
  else:raise RuntimeError('repeat failed')
 for g in range(14):
  v=0
  for j,p in enumerate(ports):
   if g in p:v^=rows[j][p.index(g)]
  assert v==0,(g,parent,rows)
 assert [j for j in range(1,19) if rows[j][0]!=rows[j][1]]==[1,3,6]
 print(parent,' '.join(''.join(map(str,r)) for r in rows))
print('deletion tests',sum(__import__('math').comb(14,k) for k in range(4)))
