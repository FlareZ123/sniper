import itertools, subprocess, networkx as nx
from collections import defaultdict
import sys
B=sys.argv[1] if len(sys.argv)>1 else './multicycle23'
sets=defaultdict(set)
num=defaultdict(int)
for g in nx.graph_atlas_g():
 n=len(g); m=g.number_of_edges(); r=m-n+1
 if n<4 or r<2 or r>6 or not nx.is_connected(g): continue
 a=[0]*(n+1)
 E=[(1<<u)|(1<<v) for u,v in g.edges()]
 for x in range(1<<n):
  if all(x&e!=e for e in E): a[x.bit_count()]+=1
 while a and not a[-1]:a.pop()
 sets[n,r].add(tuple(a));num[n,r]+=1
for (n,r),expected in sorted(sets.items()):
 L=subprocess.check_output([B,str(n),str(r),'list'],stderr=subprocess.DEVNULL,text=True).splitlines()
 k=len(L)
 for sym in (True,False):
  cmd=[B,str(n),str(r),'0',str(k-1),'allpoly']+([] if sym else ['nosym'])
  z=subprocess.check_output(cmd,stderr=subprocess.DEVNULL,text=True)
  got={tuple(map(int,t[5:].strip(',').split(','))) for t in z.splitlines() if t.startswith('POLY ')}
  assert got==expected,(n,r,sym,got-expected,expected-got)
 print(n,r,'graphs',num[n,r],'polynomials',len(expected),'kernels',k,'both sym modes PASS',flush=True)
print('TOTAL',sum(num.values()),sum(map(len,sets.values())),len(sets),'cells PASS')
