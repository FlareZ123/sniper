"""Finite duality of the one-petal strong-obstruction encodings."""
from itertools import combinations
from random import Random

def nu(edges):
    best=0
    for k in range(1,len(edges)+1):
        if any(len(set().union(*C))==sum(map(len,C)) for C in combinations(edges,k)):best=k
        else:break
    return best

def rho(n,edges):
    for k in range(1,len(edges)+1):
        if any(len(set().union(*C))==n for C in combinations(edges,k)):return k
    raise ValueError

def test(n,edges):
    # source-to-target assignment at most one port per source, or no port;
    # duplicated target choices unnecessary for finite optimal matching.
    from itertools import product
    opts=[[-1]+[j for j,e in enumerate(edges) if v in e] for v in range(n)]
    m=len(edges); f=sum(3-len(e) for e in edges)
    maxmatch=maxcover_savings=0
    maxmatch=max(sum(j!=-1 for j in a)+m-len(set(a)-{-1}) for a in product(*opts))
    # arbitrary nonempty selected source subsets, -1 is fallback.
    opts2=[[tuple(c) for k in range(1,len(L)+1) for c in combinations(L,k)] for L in opts]
    # exact objective: source count plus fixed filler/fallback roots plus nonfull base targets
    bestcover=min(sum(map(len,a))+f+n+m-sum(all(j in a[v] for v in e) for j,e in enumerate(edges)) for a in product(*opts2))
    assert maxmatch==n+m-rho(n,edges)
    assert bestcover==2*n+f+m-nu(edges)

rng=Random(320127);count=0
for _ in range(350):
    n=rng.randrange(1,6); candidates=[set(c) for k in range(1,min(3,n)+1) for c in combinations(range(n),k)]
    edges=rng.sample(candidates,rng.randrange(1,min(5,len(candidates))+1))
    if len(set().union(*edges))!=n:continue
    test(n,edges);count+=1
print('PASS',count,'finite exact duality tests')
