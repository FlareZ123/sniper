from avm_tricyclic import canonical, counts
from itertools import combinations
from fractions import Fraction
from math import comb

def complements(n,kmax):
    g=[{0:tuple(0 for _ in range(n))}]
    for k in range(1,kmax+1):
        new={}
        for a in g[-1].values():
            for i,j in combinations(range(n),2):
                if a[i]>>j&1:continue
                b=list(a);b[i]|=1<<j;b[j]|=1<<i;b=tuple(b)
                new.setdefault(canonical(b),b)
        g.append(new)
    return g

def comp(a):
    n=len(a);return tuple(((1<<n)-1)^(1<<i)^a[i] for i in range(n))

def conn(a):
    seen=1;todo=1
    while todo:
        bit=todo&-todo;todo^=bit;u=bit.bit_length()-1
        v=a[u]&~seen;todo|=v;seen|=v
    return seen==(1<<len(a))-1

def edges(a):return [(i,j) for i in range(len(a)) for j in range(i) if a[i]>>j&1]

def mean(a):
    C=counts(a);return Fraction(sum(x*y for x,y in C.items()),sum(C.values()))

def df(n):
    p=1
    while n>0:p*=n;n-=2
    return p

if __name__=='__main__':
  total=0
  for n in range(4,12):
    r=n//2; kmax=min(n-2,7)
    for k,gg in enumerate(complements(n,kmax)):
      total+=len(gg);lo=hi=None; lm=[]; hm=[]
      for a in gg.values():
        b=comp(a)
        if not conn(b):continue
        av=mean(b)
        if lo is None or av<lo:lo=av;lm=[]
        if av==lo:lm.append(a)
        if hi is None or av>hi:hi=av;hm=[]
        if av==hi:hm.append(a)
      if n%2==0:
        assert lo==r-Fraction(k,n-1), (n,k,lo)
        if n>=8 and k<=r:
          P=sum((-1)**j*comb(k,j)*df(n-2*j-1) for j in range(k+1));N=k*sum((-1)**j*comb(k-1,j)*df(n-3-2*j) for j in range(k)) if k else 0
          assert hi==r-Fraction(N,P+N), (n,k,hi,P,N)
          assert len(hm)==1 and all(x.bit_count()<=1 for x in hm[0])
      print(n,k,len(gg),'min',lo,[edges(a) for a in lm], 'max',hi,[edges(a) for a in hm],flush=True)
  print('complement classes',total)
