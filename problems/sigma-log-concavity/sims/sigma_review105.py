from math import comb, factorial, prod
from itertools import product

def onto(n,k):return sum((-1)**i*comb(k,i)*(k-i)**n for i in range(k+1))
def ff(n,k):return prod(range(n-k+1,n+1)) if n>=k else 0
def from_values(P,k):return sum((-1)**(k-q)*comb(k,q)*P(q) for q in range(k+1))//factorial(k)

def sun(q,n=29):
 return sum(ff(q,a+b+c)*onto(n,a)*onto(n,b)*onto(n,c)*((q-b-c)*(q-a-c)*(q-a-b))**n//(factorial(a)*factorial(b)*factorial(c)) for a,b,c in product(range(1,q+1),repeat=3) if a+b+c<=q)

def partitions(n):
 def rec(xs,m):
  if len(xs)==n:yield xs;return
  for i in range(m+1):yield from rec(xs+(i,),max(m,i+1))
 return rec((),0)
def core(q,t=34):
 return sum(ff(q,max(p)+1)*(q-sum(p.count(i)>=2 for i in range(max(p)+1)))**t for p in partitions(5) if max(p)<q)

def pathpins(q,ns=(15,15,16,16)):
 if q<3:return 0
 full=(1<<q)-1
 os={(n,k):onto(n,k) for n in set(ns) for k in range(1,q+1)}
 def ps(mask):
  s=mask
  while s:yield s;s=(s-1)&mask
 val=0;products=set()
 for a,b,c in product(range(q),repeat=3):
  if a in (1,2) or b in (2,a) or c==a:continue
  allowed=[full&~((1<<0)|(1<<c)),full&~1,full&~(1<<b),full&~((1<<1)|(1<<c))]
  # Propagate the transfer along the four palette parts.
  f={x:os[ns[0],x.bit_count()] for x in ps(allowed[0])}
  for n,m in zip(ns[1:],allowed[1:]):
   f={y:os[n,y.bit_count()]*sum(v for x,v in f.items() if not x&y) for y in ps(m)}
  val+=sum(f.values())
  if q<=4:
   for A,B,C,D in product(*(list(ps(m)) for m in allowed)):
    if not (A&B or B&C or C&D):products.add(prod(x.bit_count() for x in (A,B,C,D)))
 if q<=4:print('q',q,'max palette product',max(products,default=0))
 return ff(q,3)*val
if __name__=='__main__':
 for name,P,ks in [('sun',sun,[5,6,7]),('core',core,[3,4,5]),('path pins',pathpins,[3,4,5])]:
  vals={q:P(q) for q in range(max(ks)+1)}
  ss=[from_values(vals.__getitem__,k) for k in ks]
  gap=ss[0]*ss[2]-ss[1]**2
  print(name,ss,'gap=',gap);assert gap>0
