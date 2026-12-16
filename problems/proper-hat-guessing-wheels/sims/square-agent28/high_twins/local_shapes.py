from shapes import *
from itertools import product

def init(shape):
 edges=[e for e,k in zip(E,shape) for i in range(k)]
 n=25;t=len(edges)
 blocks=[[] for _ in range(5)]
 labels=[]
 for x,y in edges:
  blocks[x].append(len(labels)); labels.append(x)
  blocks[y].append(len(labels)); labels.append(y)
 for i in range(5):
  while len(blocks[i])<5:
   blocks[i].append(len(labels));labels.append(i)
 def valid(l):
  m=sum(1<<j for j in l)
  return all(bool(m&(1<<(2*e)))==bool(m&(1<<(2*e+1))) for e in range(t))
 masks=sorted(sum(1<<j for j in l) for l in product(*blocks) if valid(l))
 dom=[[m for m in masks if m>>j&1] for j in range(n)]
 # twin endpoint column intersection only own pair
 for e in range(t):
  x,y=2*e,2*e+1
  dom[x]=[m for m in dom[x] if any(m&k==(3<<x) for k in dom[y])]
  dom[y]=[m for m in dom[y] if any(m&k==(3<<x) for k in dom[x])]
 return edges,blocks,labels,masks,dom
if __name__=='__main__':
 for t in (8,9,10):
  c=0;good=[]
  for i,s in enumerate(shapes(t)):
   ed,blocks,labels,ms,ds=init(s)
   if all(ds):good.append((i,len(ms),min(map(len,ds)),max(map(len,ds))))
   else:c+=1
  print(t,'basic feasible',len(good),'excluded',c,'masks', sorted(set(x[1] for x in good)))
  print(good[:20])
