from collections import defaultdict, Counter
from functools import lru_cache
from math import comb,factorial
from itertools import combinations

def clean(a):return {k:v for k,v in a.items() if v}
def add(a,b,m=1):
 c=defaultdict(int,a)
 for k,v in b.items():c[k]+=m*v
 return clean(c)
def prod(a,b):
 c=defaultdict(int)
 for k,v in a.items():
  for l,w in b.items():c[tuple(sorted(k+l,reverse=True))]+=v*w
 return clean(c)
@lru_cache(None)
def power(s):
 a={(s,):(-1)**(s-1)*s}
 for i in range(1,s):a=add(a,prod({(i,):1},power(s-i)),(-1)**(i-1))
 return a
@lru_cache(None)
def matching_complement(s,a):
 assert 0<=2*a<=s
 coeff={}
 for t in range(s//2,-1,-1):
  b=(comb(a,t)*factorial(t)*factorial(s-2*t) if t<=a else 0)
  for j,v in coeff.items():
   if j>=t:b-=v*comb(s-2*t,j-t)
  coeff[t]=b
 return clean({tuple(x for x in (s-j,j) if x):v for j,v in coeff.items()})
def excl(poly):
 out=defaultdict(int)
 for k,v in poly.items():
  arr={(0,()):v}
  for m in k:
   tmp=defaultdict(int)
   for (d,l),w in arr.items():
    for t in range(m+1):
     tmp[d+t,tuple(sorted(l+((m-t,) if m-t else ()),reverse=True))]+=w*(-1)**t
   arr=tmp
  for x,w in arr.items():out[x]+=w
 return clean(out)
def root_p3(s):
 a=(s-3)//2;assert s>=3 and s%2==1
 f=defaultdict(int)
 for (d,k),v in excl(matching_complement(s-1,a)).items():f[d+1,k]+=v
 for (d,k),v in excl(matching_complement(s-2,a)).items():f[d+2,k]+=2*v
 return clean(f)
def sumcolor(f):
 out={}
 for (d,k),v in f.items():out=add(out,prod(power(d),{k:v}))
 return out
def multiply_marked(f,g):
 h=defaultdict(int)
 for (d,k),v in f.items():
  for (e,l),w in g.items():h[d+e,tuple(sorted(k+l,reverse=True))]+=v*w
 return clean(h)
def parts(n,lim):
 if n==0:yield ();return
 for k in range(min(n,lim),0,-1):
  for x in parts(n-k,k):yield (k,)+x
def conj(mu):return tuple(sum(x>=i for x in mu) for i in range(1,mu[0]+1)) if mu else ()
@lru_cache(None)
def moncoeff(lam,mu):
 if not mu:return int(sum(lam)==0)
 if max(lam,default=0)>len(mu):return 0
 if mu[0]>sum(x>0 for x in lam):return 0
 v=0
 for c in combinations([i for i,x in enumerate(lam) if x],mu[0]):
  a=list(lam)
  for i in c:a[i]-=1
  v+=moncoeff(tuple(sorted(a,reverse=True)),mu[1:])
 return v
class CompGraph:
 def __init__(self,n,edges):
  self.n=n;self.adj=[0]*n
  for a,b in edges:self.adj[a]|=1<<b;self.adj[b]|=1<<a
  self.cliques=[]
  for i in range(n):
   def rec(c,m):
    yield c
    while m:
     p=m&-m;m-=p;j=p.bit_length()-1
     yield from rec(c|p,m&self.adj[j])
   self.cliques.append(list(rec(1<<i,self.adj[i]&~((1<<(i+1))-1))))
  self.alpha=max(c.bit_count() for l in self.cliques for c in l)
 @lru_cache(None)
 def stable(self,mask):
  if not mask:return {():1}
  i=(mask&-mask).bit_length()-1;out=defaultdict(int)
  for c in self.cliques[i]:
   if c&mask==c:
    for mu,v in self.stable(mask^c).items():out[tuple(sorted(mu+(c.bit_count(),),reverse=True))]+=v
  return dict(out)
 @lru_cache(None)
 def csf(self,mask):
  n=mask.bit_count();out={};m={}
  for mu,v in self.stable(mask).items():
   for w in Counter(mu).values():v*=factorial(w)
   m[mu]=v
  mus=list(parts(n,self.alpha))
  for i,mu in enumerate(mus):
   v=m.get(mu,0)
   if not v:continue
   lam=conj(mu);assert moncoeff(lam,mu)==1;out[lam]=v
   for nu in mus[i:]:m[nu]=m.get(nu,0)-v*moncoeff(lam,nu)
  assert all(v==0 for v in m.values())
  return clean(out)
 def root(self):
  f=defaultdict(int)
  for c in self.cliques[0]:
   for (d,k),v in excl(self.csf(((1<<self.n)-1)^c)).items():f[d+c.bit_count(),k]+=v
  return clean(f)
def cycle_complement(lengths):
 edges=[];start=0
 for l in lengths:
  edges.extend((start+i,start+(i+1)%l) for i in range(l));start+=l
 return CompGraph(start,edges)
def bridge_root(f,g):return add(prod(sumcolor(f),sumcolor(g)),sumcolor(multiply_marked(f,g)),-1)
if __name__=='__main__':
 for cyc,expected in [((8,),(93,0,931968000)),((3,5),(100,9,-776640000)),((5,3),(131,10,-776640000)),((4,4),(86,0,1863936000))]:
  x=bridge_root(cycle_complement(cyc).root(),root_p3(11))
  got=(len(x),sum(v<0 for v in x.values()),x.get((11,4,4),0));print(cyc,got);assert got==expected
 x=bridge_root(root_p3(9),root_p3(11));got=(len(x),sum(v<0 for v in x.values()));print(20,got);assert got==(98,0)
 x=bridge_root(CompGraph(8,[(2*i,2*i+1) for i in range(4)]).root(),root_p3(13));got=(len(x),sum(v<0 for v in x.values()));print(21,got);assert got==(107,0)
