from itertools import product
from functools import reduce
from operator import xor

def rank(xs):
 basis={}
 for x in xs:
  while x:
   i=x.bit_length()-1
   if i in basis:x^=basis[i]
   else:basis[i]=x;break
 return len(basis)

def comps(n,k):
 if k==1:yield (n,);return
 for i in range(n+1):
  for t in comps(n-i,k-1):yield (i,)+t

def gl(d):
 for cols in product(range(1,1<<d),repeat=d):
  if rank(cols)!=d:continue
  yield tuple(reduce(xor,(cols[i] for i in range(d) if v>>i&1),0) for v in range(1<<d))

def offsets(counts,d):
 cols=[v for v,c in enumerate(counts) for _ in range(c)]
 assert len(cols)==11
 K=[sum(((cols[i]>>j)&1)<<(i-1) for i in range(1,11)) for j in range(d)]
 bas={}
 for x in K:
  while x:
   i=x.bit_length()-1
   if i in bas:x^=bas[i]
   else:bas[i]=x;break
 free=[i for i in range(10) if i not in bas]
 def rem(x):
  for i,b in sorted(bas.items(),reverse=True):
   if x>>i&1:x^=b
  return sum(((x>>i)&1)<<j for j,i in enumerate(free))
 B=[0]+[rem(1<<i) for i in range(10)]
 assert rank(B)==10-d
 return B

def classify(d):
 G=list(gl(d));seen=set();out=[]
 for cs in comps(11,1<<d):
  if reduce(xor,(v for v,c in enumerate(cs) if c%2),0):continue
  if rank([v for v,c in enumerate(cs) if c])!=d:continue
  if cs in seen:continue
  orbit=[]
  for g in G:
   cc=[0]*len(cs)
   for v,c in enumerate(cs):cc[g[v]]=c
   orbit.append(tuple(cc))
  seen.update(orbit)
  canon=min(orbit)
  B=offsets(canon,d)
  out.append((canon,B))
 return sorted(out)
if __name__=='__main__':
 out=classify(3)
 assert len(out)==63 and sum(len(set(B))==11 for _,B in out)==24
 print(len(out),7)
 for _,B in out:print(*B)
