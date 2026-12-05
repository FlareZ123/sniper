from collections import Counter
from itertools import combinations
import math

def rank(n, edges):
 p=list(range(n)); r=0
 def find(i):
  while p[i]!=i: i=p[i]
  return i
 for a,b in edges:
  a=find(a);b=find(b)
  if a!=b: p[a]=b;r+=1
 return r

def cores(n):
 with open(f'kernels-{n}.txt') as f:
  m,v,p=map(int,f.readline().split())
  for i,line in enumerate(f):
   x=list(map(int,line.split()));yield i,list(zip(x[::2],x[1::2]))
if __name__=='__main__':
 for n in range(6,11):
  cnt=Counter(); shapes=Counter(); allcnt=0
  for cid,E in cores(n):
   p=len(E)
   for u in range(5,p-5):
    for U in combinations(E,u):
     if len(set(U))!=u:continue
     if u-rank(n,U)!=2:continue
     cnt[p-u,u]+=1
     tri=sum((a,b) in U and (a,c) in U and (b,c) in U for a,b,c in combinations(range(n),3))
     shapes[p-u,u,tri]+=1
  print(n, sorted(cnt.items()), 'by triangles',sorted(shapes.items()), flush=True)
