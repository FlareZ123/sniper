from itertools import product, combinations
from random import Random

def parameters(D,t,k,extra=False):
    m=D-1; B=k**m; N=2**D
    T=B*m*(k-1)*(2*k-1)//6
    assert 6*T==B*m*(k-1)*(2*k-1)
    a,delta=divmod(t-T,B)
    return a,delta, a>=1+((t-1+N*B-1)//(N*B) if extra else 0)

def make(D,t,k,n=None):
    n=n or 2**D; m=D-1; N=2**D; B=k**m; W=(2*k)**m
    a,delta,ok=parameters(D,t,k,n>N); assert ok
    Q=list(product(range(k),repeat=m)); idx={q:i for i,q in enumerate(Q)}
    def tri(j): return j*(j+1)//2
    def h(q): return a+m*tri(k-1)-sum(map(tri,q))+(idx[q]<delta)
    bad={q for q in Q if idx[q]>=delta and any(0<q[i]<k-1 and idx[q]-k**(m-1-i)<delta for i in range(m))}
    assert len(bad)<=k**(m-1) if delta else not bad
    groups={p:set() for p in product(range(2),repeat=D)}
    U=set(); E=set(); cols={}
    for x in product(range(1-k,k+1),repeat=m):
        q=tuple(max(-z,z-1) for z in x); H=h(q); cols[x]=H
        off=sum(z*(2*k)**i for i,z in enumerate(x))
        for y in range(1-H,H+1):
            v=off+W*y; assert v not in U; U.add(v)
            groups[tuple(z%2 for z in x)+(y%2,)].add(v)
        if q not in bad: E.update((off+W*(1-H),off+W*H))
    assert len(E)==N*(B-len(bad))
    assert all(len(g)==t for g in groups.values())
    assert sum(map(len,groups.values()))==len(U)==N*t
    V=U-E
    checked=0
    for x1,x2 in combinations(cols,2):
        if any((u+v)%2 for u,v in zip(x1,x2)): continue
        x=tuple((u+v)//2 for u,v in zip(x1,x2)); checked+=1
        assert cols[x1]+cols[x2]<=2*cols[x]
        if cols[x1]+cols[x2]==2*cols[x]:
            q=tuple(max(-z,z-1) for z in x); assert q in bad
    gs=list(groups.values())
    if n>N:
        lo=sum((1-k)*(2*k)**i for i in range(m))+W*(2-a)
        assert all(lo+i in V for i in range(t-1))
        for _ in range(n-N):
            gs=[{2*v for v in g} for g in gs]+[{2*lo-1+2*i for i in range(t)}]
            V={2*v for v in V}|set(range(2*lo,2*lo+2*t-3)); lo*=2
        assert len(V)==N*t-len(E)+(n-N)*(t-2)
    assert len(set.union(*gs))==n*t
    assert all(len(g)==t for g in gs)
    return gs,V,len(E),checked

def check():
    cases=pairs=columns=0
    for D in range(2,6):
        for t in range(2,91):
            for k in range(1,8):
                if k**(D-1)>t: break
                for n in (2**D,2**D+1):
                    if not parameters(D,t,k,n>2**D)[2]: continue
                    gs,V,d,c=make(D,t,k,n); cases+=1; columns+=c
                    actual=set()
                    for g in gs:
                        for x,y in combinations(g,2):
                            assert (x+y)%2==0
                            actual.add((x+y)//2); pairs+=1
                    assert actual==V, (D,t,k,n,len(actual),len(V))
    rng=Random(10)
    for D in range(2,6):
        for _ in range(10):
            t=rng.randrange(100,3001)
            n=2**D+1
            ks=[k for k in range(1,20) if parameters(D,t,k,True)[2]]
            k=max(ks); gs,V,d,c=make(D,t,k,n); cases+=1; columns+=c
            for g in gs:
                gg=tuple(g)
                for _ in range(500):
                    x,y=rng.sample(gg,2); assert (x+y)%2==0 and (x+y)//2 in V; pairs+=1
    print(f'PASS {cases} partitions; {pairs} edge checks; {columns} horizontal midpoint checks')

if __name__=='__main__': check()
