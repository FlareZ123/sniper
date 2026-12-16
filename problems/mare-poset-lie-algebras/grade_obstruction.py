"""Exact dimensions for simply-laced binary Dynkin gradings of E6,E7,E8."""
from itertools import product
from collections import Counter

def cartan(arms):
 n=1+sum(arms); C=[[2*(i==j) for j in range(n)] for i in range(n)];v=1
 for arm in arms:
  u=0
  for _ in range(arm):C[u][v]=C[v][u]=-1;u=v;v+=1
 return C

def roots(C):
 n=len(C);R={tuple(int(i==j) for i in range(n)) for j in range(n)};Q=list(R)
 for a in Q:
  for i in range(n):
   b=list(a);b[i]-=sum(C[i][j]*a[j] for j in range(n));b=tuple(b)
   if b not in R:R.add(b);Q.append(b)
 return R

def screen(arms):
 C=cartan(arms);n=len(C);R=roots(C);out=Counter();bad=[]
 for b in product((0,1),repeat=n):
  if not any(b):continue
  d=Counter(sum(x*y for x,y in zip(a,b)) for a in R);d[0]+=n
  failures=[(k,d[k],d[k-1],d[k+1]) for k in sorted(d) if d[k]>d[k-1]+d[k+1]]
  if failures:out[sum(b)]+=1;bad.append((b,failures))
 return len(R),out,bad
if __name__=='__main__':
 for arms,nroot,total in [((2,2,1),72,11),((3,2,1),126,40),((4,2,1),240,106)]:
  nr,c,bad=screen(arms);assert nr==nroot and len(bad)==total
  print(arms,nr,dict(sorted(c.items())),len(bad))
