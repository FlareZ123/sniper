from itertools import combinations
from collections import Counter
import json

def add(a,b):return tuple(x+y for x,y in zip(a,b))
k=4
D=[]
for i in range(k):
 for s in (-1,1):
  x=[0]*k;x[i]=s;D.append(tuple(x))
A=set(D[:6]);zero=(0,)*k
S=sorted(set(add(a,d) for a in A for d in D)-{zero})
assert len(S)==30
N={x:set(add(x,d) for d in D)-A for x in S}
P=sorted(set().union(*N.values())); ids={x:i for i,x in enumerate(P)}
masks=[sum(1<<ids[y] for y in N[x]) for x in S]
results=[]
cases=0
for t in range(1,6):
 best=999;arg=None;ct=0
 for ids0 in combinations(range(len(S)),t):
  m=0
  for i in ids0:m|=masks[i]
  c=m.bit_count()
  cases+=1
  if c<best:best=c;arg=ids0;ct=1
  elif c==best:ct+=1
 results.append({'size':t,'minimum':best,'minimizers':ct,'witness':[S[i] for i in arg]})
print(json.dumps({'status':'PASS','second_positions':len(S),'free_third_positions':len(P),'subsets_checked':cases,'minima':results},indent=2))
