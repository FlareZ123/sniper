from itertools import product
from functools import lru_cache
from math import prod
E=None
Q=(-1,E,E)
R=(-1,E,Q)
W6=(1,E,R)
W8=(1,E,(1,Q,R))

def value(t,e):
    if e is None:return (1,1,0)
    s,l,r=e;a,b,p=value(t,l);c,d,q=value(t,r)
    mark=(s==-1)^q
    return ((t-1)*a*c+s*(t+1)*b*d,t*(a*d+s*b*c),p^q^mark)

def graph(es,xs):
    n=len(es);edges=set();marks=set();par=[]
    def attach(i,j,e):
        nonlocal n
        edges.add(tuple(sorted((i,j))))
        if e is None:return 0
        w=n;n+=1;s,l,r=e
        p=attach(i,w,l);q=attach(w,j,r);d=(s==-1)^q
        if d:marks.add(w)
        return p^q^d
    for i,e in enumerate(es):par.append(attach(i,(i+1)%len(es),e))
    for i,p in enumerate(par):
        if xs[i-1]^xs[i]^p:marks.add(i)
    return n,edges,marks

def trace(t,es,xs):
    ab=[value(t,e)[:2] for e in es];a=[u for u,v in ab];b=[v*(-1)**x for (u,v),x in zip(ab,xs)]
    return prod(t*u+(t+1)*v for u,v in zip(a,b))+prod(t*u-(t+1)*v for u,v in zip(a,b))+2*t*prod(-u for u in a)

def fall(m,k):return prod(range(m-k+1,m+1)) if k<=m else 0

def literal(m,n,edges,marks):
    # Partition vertices into independent color classes, then assign signs to
    # classes, and inject distinct named colors separately within each sign.
    neigh=[0]*n
    for i,j in edges:neigh[i]|=1<<j;neigh[j]|=1<<i
    marked=sum(1<<i for i in marks);ans=0
    @lru_cache(None)
    def classsum(k,r):
        return sum((-1)**sum(sign[:r])*fall(m,sum(sign))*fall(m,k-sum(sign)) for sign in product((0,1),repeat=k))
    def rec(i,blocks):
        nonlocal ans
        if i==n:
            ans+=classsum(len(blocks),sum((b&marked).bit_count()%2 for b in blocks));return
        for j,b in enumerate(blocks):
            if not (b&neigh[i]):
                blocks[j]|=1<<i;rec(i+1,blocks);blocks[j]=b
        blocks.append(1<<i);rec(i+1,blocks);blocks.pop()
    rec(0,[]);return ans

if __name__=='__main__':
    import random
    for t,w in [(2,W6),(3,W8)]:
        xs=(0,1,0,1);es=[w,E,E,E];n,ed,s=graph(es,xs)
        z=trace(t,es,xs);actual=literal(t+1,n,ed,s)
        assert actual==z==0,(t,xs,z,actual)
        assert len(s)==n-1
        v=next(iter(set(range(n))-s));ed2=ed|{(v,n)};s2=set(range(n+1))
        assert literal(t+1,n+1,ed2,s2)==0
        print('witness',2*(t+1),value(t,w),'n',n,'edges',sorted(ed),'marks',sorted(s),'leaf at',v)
    rng=random.Random(16)
    def randexpr(n):
        if n==0:return None
        k=rng.randrange(n)
        return rng.choice([-1,1]),randexpr(k),randexpr(n-1-k)
    ct=0
    for _ in range(600):
        length=rng.randrange(4,8);ns=[0]*length
        for i in range(rng.randrange(0,10-length)):ns[rng.randrange(length)]+=1
        es=list(map(randexpr,ns));xs=[rng.randrange(2) for _ in ns];n,ed,s=graph(es,xs)
        t=rng.randrange(2,8);a=trace(t,es,xs);b=literal(t+1,n,ed,s)
        assert a==b,(t,es,xs,a,b)
        if t>=4 and length in (4,5):assert a
        if t>=3 and length==5:assert a
        if t>length:assert a
        ct+=1
    print('independent literal partition sums:',ct,'PASS')
