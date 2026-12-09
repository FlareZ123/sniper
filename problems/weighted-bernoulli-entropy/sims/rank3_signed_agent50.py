"""Enumerate all signed realizations of residual unsigned support profiles."""
from itertools import product, combinations
from collections import Counter
from pathlib import Path
import sys
T=[t for t in product(range(-1,2),repeat=3) if any(t) and next(x for x in t if x)>0]
assert len(T)==13

def det(a,b,c):
 return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])

def relations(counts):
 active=[i for i,x in enumerate(counts) if x]
 a,b,c=next((T[i],T[j],T[k]) for i,j,k in combinations(active,3) if det(T[i],T[j],T[k]))
 ca,cb,cc=list(zip(a,b,c));D=det(ca,cb,cc)
 out=[]
 for z in T:
  x=(det(z,cb,cc),det(ca,z,cc),det(ca,cb,z))
  vals=[sum(a*b for a,b in zip(x,T[i])) for i in active]
  if all(v in (0,D,-D) for v in vals):out.append(tuple(v//D for v in vals))
 return active,out

def sig(n,rels):
 parent=list(range(1<<n))
 def root(x):
  while parent[x]!=x:
   parent[x]=parent[parent[x]];x=parent[x]
  return x
 for r in rels:
  a=sum(1<<i for i,x in enumerate(r) if x>0)
  b=sum(1<<i for i,x in enumerate(r) if x<0)
  if not a or not b:return None # cannot be orthogonal to a positive weight vector
  rest=((1<<n)-1)^a^b;j=rest
  while True:
   parent[root(a|j)]=root(b|j)
   if not j:break
   j=(j-1)&rest
 groups={}
 for x in range(1<<n):
  y=root(x)
  if y not in groups:groups[y]=[0]*(n+1)
  groups[y][x.bit_count()]+=1
 return tuple(sorted(map(tuple,groups.values())))

def main(path,out):
 signatures=set();total=invalid=0;profiles=0
 for line in open(path):
  n,tm,*c,Rn=map(int,line.split());assert n==7 and len(c)==13 and sum(c)==n and tm==sum(1<<i for i,x in enumerate(c) if x)
  active,rs=relations(c);assert Rn==len(rs);profiles+=1
  for plus in product(*(range(c[i]+1) for i in active)):
   total+=1
   rv=[]
   for r in rs:
    rv.append(tuple(x for j,i in enumerate(active) for x in [r[j]]*plus[j]+[-r[j]]*(c[i]-plus[j])))
   s=sig(n,rv)
   if s is None:invalid+=1
   else:signatures.add(s)
 with open(out,'w') as f:
  for s in sorted(signatures): f.write(str(len(s))+' '+' '.join(str(x) for r in s for x in r)+'\n')
 print('profiles',profiles,'signed assignments',total,'invalid monotone relation',invalid,'signatures',len(signatures))
if __name__=='__main__':main(*sys.argv[1:])
