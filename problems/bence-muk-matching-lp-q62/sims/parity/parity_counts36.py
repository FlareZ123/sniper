"""Exact combinatorial enumeration of parity-image and partner fibre sizes."""
import itertools, math
def cat(n):return math.comb(2*n,n)//(n+1)
def images(m,k):
    for z in itertools.combinations_with_replacement(range((m-k)//2+1),k):
        yield tuple(i+1+2*x for i,x in enumerate(z))
def allowed(g):return any(3*(i+1)>v+2 for i,v in enumerate(g))
def fibre(g,m):
    runs=[];l=1
    for a,b in zip(g,g[1:]):
        if b==a+1:l+=1
        else:runs.append(l+1);l=1
    runs.append(l+1 if g[-1]<m else 1)
    return math.prod(runs)
def gmult(g,m):
    a=[(g[0]-1)//2]+[(b-a-1)//2 for a,b in zip(g,g[1:])];b=(m-g[-1]-1)//2
    assert b>=0 and sum(a)+b==(m-len(g)-1)//2
    return math.prod(map(cat,a))*cat(b+1)
for r in range(2,10):
    m=3*r-1; gs=list(images(m,r));a=[g for g in gs if allowed(g)];N=sum(fibre(g,m) for g in a);M=sum(gmult(g,m) for g in a)
    assert sum(fibre(g,m) for g in gs)==math.comb(m,r)
    assert sum(gmult(g,m) for g in gs)==math.comb(m,r-1)-math.comb(m,r-2)
    print(r,'G images',len(gs),'allowed',len(a),'allowed outside',N,'G active pair mass',M,'N>M groups',sum(fibre(g,m)>gmult(g,m) for g in a),'positive mass',sum(max(0,fibre(g,m)-gmult(g,m)) for g in a),'max fibre',max(fibre(g,m) for g in a),'max G fibre',max(gmult(g,m) for g in a))
