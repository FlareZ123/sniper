from collections import Counter,defaultdict
from itertools import product
import hashlib
from pathlib import Path
v=[tuple(x//5**i%5 for i in range(4)) for x in range(625)]
def enc(x):return sum((a%5)*5**i for i,a in enumerate(x))
def add(x,y):return enc(a+b for a,b in zip(v[x],v[y]))
def sub(x,y):return enc(a-b for a,b in zip(v[x],v[y]))
def sc(x,k):return enc(a*k for a in v[x])
def basis(xs):
 b=[]; span={0}
 for x in xs:
  if x not in span:
   b.append(x);span={add(y,sc(x,k)) for y in span for k in range(5)}
 return b,span

def parse(p):
 out=[]
 for l in Path(p).read_text().splitlines():
  a=l.split(); a=list(map(int,a[1:] if a[0]=='Y' else a));ys=a[:12];i=12;ds=[]
  while i<len(a): n=a[i];ds.append(a[i+1:i+1+n]);i+=n+1
  assert len(ds)==12 and all(y in d for y,d in zip(ys,ds));out.append((ys,ds))
 return out
if __name__=='__main__':
 for f in ['raw77/direct-domains77.txt','rawone/case-01/direct-domains.out','rawzero/case-01/direct-domains.out']:
  p=Path(f);rows=parse(p);print(f, len(rows),hashlib.sha256(p.read_bytes()).hexdigest()); stats=Counter();examples={}
  for i,(y,d) in enumerate(rows):
   bs=[basis(sub(x,yy) for x in dd)[0] for yy,dd in zip(y,d)];r=len(basis(x for b in bs for x in b)[0]); key=(r,max(map(len,bs)),sum(len(b)>0 for b in bs),sum(len(b)>1 for b in bs));stats[key]+=1;examples[key]=i
  print('rank(diff span),max affine dimension,num nonconstant,num noncollinear:');print(*sorted(stats.items()),sep='\n');print('examples',examples)
