from itertools import combinations
from pathlib import Path
from runpy import run_path
shared=run_path(str(Path(__file__).with_name("drs-agent14.py")))
check_fns,unit_elimination=(shared[k] for k in ("check_fns","unit_elimination"))
V=list(range(16));pairs=list(combinations(range(1,6),2));H={i:set() for i in V}
for i,j in combinations(range(10),2):
 if not set(pairs[i])&set(pairs[j]):H[i].add(j);H[j].add(i)
for i,line in enumerate(['12 13 25 34 45','12 14 23 35 45','12 15 24 34 35','14 15 23 25 34','13 14 24 25 35','13 15 23 24 45'],10):
 for p in line.split():
  j=pairs.index(tuple(map(int,p)));H[i].add(j);H[j].add(i)
E=sorted((i,j) for i in V for j in H[i] if i<j);F={(i,j,k) for i,j in E for k in H[i]&H[j] if j<k}
assert (len(V),len(E),len(F))==(16,45,30)
assert check_fns(V,F)[0]==H
p,res=unit_elimination(E,F);assert p==29 and res and all(x==2 for x in res)
print('PASS 16-vertex Petersen with centers: 29 unit pivots; residual',res)

L='''1 10 11 15 16 17 19 24
0 4 11 16 18 19 23
6 15 17 18 20 21 22
8 13 14 16 20 24
1 5 6 9 14 16 18
4 6 7 9 10 12
2 4 5 7 17 18
5 6 8 12 13 17 19
3 7 13 19 20 23
4 5 10 14 15 21
0 5 9 11 12 15
0 1 10 12 13 18 22
5 7 10 11 13
3 7 8 11 12 14 21 22
3 4 9 13 16 21
0 2 9 10 17 20 21 24
0 1 3 4 14 24
0 2 6 7 15 19
1 2 4 6 11 20 22 23
0 1 7 8 17 23
2 3 8 15 18 23 24
2 9 13 14 15 22
2 11 13 18 21
1 8 18 19 20
0 3 15 16 20'''
H={i:set(map(int,l.split())) for i,l in enumerate(L.splitlines())}
V=list(H);E=sorted((i,j) for i in V for j in H[i] if i<j);F={tuple(sorted((i,j,k))) for i,j in E for k in H[i]&H[j] if j<k};assert check_fns(V,F)[0]==H;assert unit_elimination(E,F)==(55,[])
print('Agent28 25-vertex exact graph and unit matrix verified',flush=True)

from collections import Counter
V=sorted(H);assert V==list(range(25))
visited=set();tree=set()
def dfs(v):
 visited.add(v)
 for w in sorted(H[v],reverse=True):
  if w not in visited:
   tree.add(tuple(sorted((v,w))));dfs(w)
dfs(12);assert len(visited)==25 and len(tree)==24
gens={e:i+1 for i,e in enumerate(e for e in E if e not in tree)}
def signedge(i,j):return gens.get((min(i,j),max(i,j)),0)*(1 if i<j else -1)
def reduce(w):
 s=[]
 for x in w:
  if not x:continue
  if s and s[-1]==-x:s.pop()
  else:s.append(x)
 while len(s)>1 and s[0]==-s[-1]:s=s[1:-1]
 return s
rels=[reduce([signedge(i,j),signedge(j,k),signedge(k,i)]) for i,j,k in sorted(F)]
g=set(gens.values());piv=0
while True:
 cand=[]
 for i,r in enumerate(rels):
  cnt=Counter(map(abs,r))
  for j,x in enumerate(r):
   if cnt[abs(x)]==1:
    # Minimize expression growth and prefer high-index generators.
    occ=sum(sum(abs(y)==abs(x) for y in t) for t in rels)
    cand.append(((len(r)-2)*(occ-1),len(r),-abs(x),i,j,x))
 if not cand:break
 _,_,_,i,j,x=min(cand);r=rels.pop(i);rest=r[j+1:]+r[:j]
 inv=lambda s:[-z for z in reversed(s)]
 word=inv(rest) if x>0 else rest
 assert all(abs(y)!=abs(x) for y in word)
 ix=abs(x);g.remove(ix);piv+=1
 rels=[reduce([z for y in r for z in (word if y==ix else inv(word) if y==-ix else [y])]) for r in rels]
 rels=[r for r in rels if r]
print('pivots',piv,'remaining generators',g,'relators',rels)
assert piv==54 and g=={3,5} and rels==[[3,5,-3,-5,3,-5]]
print('PASS independent DFS Tietze certificate')
