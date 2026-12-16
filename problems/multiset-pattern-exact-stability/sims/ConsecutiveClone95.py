"""Literal witness checks for unequal consecutive patterns by copy-cloning all minimum ranks."""
from itertools import product,combinations

def std(w):
    z={x:i for i,x in enumerate(sorted(set(w)))}
    return tuple(z[x] for x in w)

def construct(p,i):
    m=max(p)+1; alpha=[p.count(r) for r in range(m)]; b=min(alpha)
    H=[r for r,a in enumerate(alpha) if a>b]
    L=[r for r,a in enumerate(alpha) if a==b]
    assert H and L
    labels={};N=0
    for r in range(m):
        n=i if r in L else 1
        labels[r]=list(range(N,N+n));N+=n
    w=tuple(labels[r][c if r in L else 0] for c in range(i) for r in p)
    counts=tuple(w.count(x) for x in range(N))
    gap=next(j for j in range(len(H)+1) if any(sum(h<r for h in H)==j for r in L))
    g2=(gap+1)%(len(H)+1)
    hs=[i*alpha[r] for r in H];low=[b]*(i*len(L))
    swapped=tuple(hs[:g2]+low+hs[g2:])
    assert sorted(counts)==sorted(swapped)
    assert not any(all(swapped[x]>=alpha[r] for r,x in enumerate(sub))
                   for sub in combinations(range(N),m))
    return w,swapped

def test(maxk=6):
    n=0
    for k in range(2,maxk+1):
        for m in range(2,k+1):
            for p in product(range(m),repeat=k):
                if len(set(p))!=m or len({p.count(r) for r in range(m)})==1:continue
                for i in range(1,5):
                    w,swapped=construct(p,i)
                    hit=sum(std(w[j:j+k])==p for j in range(len(w)-k+1))
                    assert hit==i,(p,i,w,hit)
                    n+=1
        print(k,n,flush=True)
    print('PASS',n)
if __name__=='__main__':test()
