#!/usr/bin/env python3
"""Independent exact replay of A69 ternary finite certificates, pinned Lean blob
b80643277e8251d75a15051f68db0a43e1b93c96. No import from A69 or A16 graph search.
Also enumerate all sixteen binary assignments for A91's disjoint exceptional case.
"""
from itertools import product
from collections import defaultdict, deque

CERT8 = [
 [[44],[50],[23],[14]],
 [[44],[79,44,77],[23,237,132],[14,156,123]],
 [[71],[44],[17],[14,66,42]],
 [[50,71,52],[71],[25,51,75],[17]],
 [[44,68,50],[50,128,59,35,227],[23,237,132],[14,38,237,47,65]],
 [[44,70,52],[50,43,115,221,44],[23,221,116],[14,66,48,220,115]],
 [[116,17,209],[50],[23,101,47],[14,172,46]]]
CERT13 = [
 [[404],[377],[368],[401],[374],[134],[125],[158],[131],[77],[50],[41],[14]],
 [[404],[377],[368],[727,377,725],[374,724,376],[134],[125],[158,124,238,122,160],[241,125,239],[77,2181,1131],[50,1452,1104],[41,1209,1095],[14,480,366]],
 [[404],[377],[476],[395],[368],[134],[233],[152],[125],[71],[44],[41,67,43],[14,66,42]],
 [[404],[377],[724],[481],[400],[134],[131,157,133],[238],[157],[79,53,77],[76],[49],[22]],
 [[404],[377],[368,392,374],[401,1127,77,53,2171],[374,724,376],[134],[125,149,131],[230,130,148,124,238],[131,371,59,35,713],[77,2181,1131],[50,1452,1104],[41,119,2181,53,71],[14,714,366,64,46]],
 [[404],[377],[368,394,376],[401,367,1087,2165,395],[374,716,368],[134],[125,151,133],[230,130,148,122,232],[241,161,233,133,151],[77,2165,1115],[50,1436,1088],[41,67,49,1435,1087],[14,66,48,706,358]],
 [[404],[377,455,401],[698],[455],[374],[134,212,158],[125,685,397],[212],[131],[77,155,209],[50],[41,199,127],[14,172,46]]]
SPECIAL=[[],[98,176],[116,17],[221,25],[116,173],[44,204],
 [116,17,209],[44,200,128],[185],[44,147,46],[221],[44,145,22]]

def pairs(a,b,m):
 return [((a,a),(b,b))+((1,1),)*m,
 ((a,b),(b,a))+((1,1),)*m,
 ((a,1),(1,a),(b,b))+((1,1),)*(m-1),
 ((b,1),(1,b),(a,a))+((1,1),)*(m-1),
 ((a,b),(b,1),(1,a))+((1,1),)*(m-1),
 ((a,1),(b,a),(1,b))+((1,1),)*(m-1),
 ((a,1),(b,1),(1,a),(1,b))+((1,1),)*(m-2)]

def good(c): return min(c)>0 and sum(x==1 for x in c)<=1

def edge(p,word):
 assert 0<=word<3**len(p)
 labels=[]
 for _ in p: word,j=divmod(word,3);labels.append(j)
 return tuple((side,tuple(sum(w[side] for j,w in zip(labels,p) if j==i) for i in range(3))) for side in (0,1))

def replay(p,u,v,path):
 for w in path:
  x,y=edge(p,w);assert good(x[1]) and good(y[1]);assert u in (x,y),(p,u,w,x,y)
  u=y if u==x else x
 assert u==v,(p,u,v,path)

# Separately enumerate the literal graph without decoding the certificate words.
# Full labelled nonspecial profiles, all seven pairings; check connectivity by BFS.
def graph(p):
 adj=defaultdict(set)
 for word in product(range(3),repeat=len(p)):
  e=[]
  for side in (0,1):
   cs=[0]*3
   for lab,ws in zip(word,p):cs[lab]+=ws[side]
   e.append((side,tuple(cs)))
  x,y=e
  if good(x[1]) and good(y[1]):adj[x].add(y);adj[y].add(x)
 return adj

def comp(adj,u):
 seen={u};Q=deque([u])
 while Q:
  v=Q.popleft()
  for w in adj[v]-seen:seen.add(w);Q.append(w)
 return seen

np=ne=nc=0
for a,b,n,cert in [(3,2,8,CERT8),(5,3,13,CERT13)]:
 pps=pairs(a,b,n-a-b);allc=[c for c in product(range(1,n-1),repeat=3) if sum(c)==n and good(c)];cs=sorted(c for c in allc if tuple(sorted(c))==c)
 assert len(cs)==(4 if n==8 else 13)
 for p,row in zip(pps,cert):
  assert len(row)==len(cs)
  for c,path in zip(cs,row):replay(p,(0,c),(1,c),path);np+=1;ne+=len(path)
  adj=graph(p)
  for c in allc:assert (1,c) in comp(adj,(0,c));nc+=1
 print('ternary',a,b,n,'sorted profiles',len(cs),'labelled profiles',len(allc),'pairings',len(pps))
p=pairs(3,2,3)[6];targets=[(s,(x,y,8-x-y)) for s in (0,1) for x in (1,2,3) for y in (1,2,3) if x!=y];anchor=(0,(1,2,5));adj=graph(p)
for v,path in zip(targets,SPECIAL):replay(p,anchor,v,path);assert v in comp(adj,anchor);np+=1;ne+=len(path)
assert (np,ne)==(131,283)
print('PASS',np,'pinned certificate paths,',ne,'literal steps;',nc,'independent labelled graph alignments')
D=defaultdict(set)
for word in product((0,1),repeat=4):D[sum(x*y for x,y in zip(word,(3,2,1,1)))].add(sum(x*y for x,y in zip(word,(1,1,3,2))))
assert dict(D)=={0:{0},1:{2,3},2:{1,5},3:{1,3,4},4:{3,4,6},5:{2,6},6:{4,5},7:{7}}
assert all(x in D[y] for x in D for y in D[x]); print('PASS A91 exact 16-assignment binary table')
