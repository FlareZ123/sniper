"""Exact union-find mismatch graph for full support at n=2k-2, k=5.
All choices of doubled positions and right orders, left triple at 0 and natural
ordinary order by relabeling. Classify the entire equality-component partition.
"""
from itertools import product, permutations, combinations
from collections import Counter

def audit(k=5):
 n=2*k-2;m=n-2
 def comps(n,k):
  if k==1:
   if n>0:yield(n,)
   return
  for a in range(1,n-k+2):
   for rest in comps(n-a,k-1):yield(a,)+rest
 states=[(c,s) for c in comps(n,k) for s in permutations(i for i,a in enumerate(c) if a==1)]
 index={x:i for i,x in enumerate(states)}
 words=[x for x in product(range(k),repeat=m) if len(set(x))==k]
 counts=[[x.count(a) for a in range(k)] for x in words]
 left=[]
 for x,c in zip(words,counts):
  cc=c[:];cc[x[0]]+=2
  left.append(index[tuple(cc),tuple(x[i] for i in range(1,m) if cc[x[i]]==1)])
 classes=Counter()
 for uv in combinations(range(m),2):
  right=[]
  for x,c in zip(words,counts):
   cc=c[:];cc[x[uv[0]]]+=1;cc[x[uv[1]]]+=1
   right.append((tuple(cc),frozenset(i for i,a in enumerate(x) if cc[a]==1)))
  for order in permutations(i for i in range(m) if i not in uv):
   par=list(range(len(states)))
   def root(i):
    while par[i]!=i:par[i]=par[par[i]];i=par[i]
    return i
   for a,x,(c,ss) in zip(left,words,right):
    b=index[c,tuple(x[i] for i in order if i in ss)]
    a,b=root(a),root(b)
    if a!=b:par[a]=b
   roots=[root(i) for i in range(len(states))]
   def matches(key):
    by={}; rev={}
    for r,(_,s) in zip(roots,states):
     x=key(s)
     if x in by and by[x]!=r or r in rev and rev[r]!=x:return False
     by[x]=r;rev[r]=x
    return True
   tests={'constant':lambda s:(), 'first':lambda s:s[0], 'last':lambda s:s[-1],
    'first2':lambda s:s[:2], 'last2':lambda s:s[-2:],
    'unordered-first2':lambda s:tuple(sorted(s[:2])), 'unordered-last2':lambda s:tuple(sorted(s[-2:])),
    'second-first':lambda s:s[1], 'second-last':lambda s:s[-2]}
   exact=[name for name,key in tests.items() if matches(key)]
   assert len(exact)==1,(uv,order,len(set(roots)),exact)
   if 0 not in uv:assert exact[0] in ('constant','first','last'),(uv,order,exact)
   classes[('shared' if 0 in uv else 'distinct',exact[0])]+=1
 print('k=%d n=%d full-support states=%d surjective assignments=%d placement/order cases=%d'%(k,n,len(states),len(words),sum(classes.values())))
 for pair,num in sorted(classes.items()):print(*pair,num)
 print('PASS: every component partition equals one listed singleton-selector partition')
if __name__=='__main__':audit()
