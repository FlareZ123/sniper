#!/usr/bin/env python3
"""Literal partition-completion diagnostic for the exact Kneser formula."""
from itertools import combinations

def seeds(k,r):
    groups=[tuple(range(i*r,(i+1)*r)) for i in range(k)]
    word=lambda a,j=-1: sum(1<<g[(a+(i==j))%r] for i,g in enumerate(groups))
    trans={word(a) for a in range(r-1)}
    trans.update(word(a,j) for a in range(r-1) for j in range(1,k))
    extra={sum(1<<g[0] for i,g in enumerate(groups) if i!=j+1)|(1<<groups[j][1]) for j in range(k-1)}
    assert len(trans)==(r-1)*k and len(extra)==k-1 and not trans&extra
    return trans,extra

def instance(k,r):
    n=k*r; V=[sum(1<<j for j in c) for c in combinations(range(n),k)];ix={v:i for i,v in enumerate(V)}
    def parts(mask):
        if not mask:
            yield 0;return
        a=mask&-mask
        rest=[i for i in range(n) if (mask^a)>>i&1]
        for c in combinations(rest,k-1):
            v=a|sum(1<<i for i in c)
            for p in parts(mask^v):yield (1<<ix[v])|p
    E=list(parts((1<<n)-1))
    return V,ix,E

def closure(E,x):
    rounds=0
    while True:
        y=x
        for e in E:
            z=e&~x
            if z and z&(z-1)==0:y|=z
        if y==x:return x,rounds
        x=y;rounds+=1

def test(k,r):
    V,ix,E=instance(k,r); A,B=seeds(k,r)
    code=lambda S: sum(1<<ix[v] for v in S)
    trans={v for v in V if all((v>>j*r & ((1<<r)-1)).bit_count()==1 for j in range(k))}
    X,rt=closure(E,code(A));assert X==code(trans)
    Y,rr=closure(E,code(A|B));assert Y==(1<<len(V))-1
    assert len(A|B)==k*r-1
    return len(V),len(E),rt,rr

if __name__=='__main__':
    cases=[(1,r) for r in range(3,10)]+[(k,3) for k in range(2,6)]+[(2,r) for r in range(4,8)]+[(3,4)]
    N=M=0
    for k,r in cases:
        a,b,rt,rr=test(k,r);N+=a;M+=b;print(k,r,a,b,rt,rr,flush=True)
    print('PASS',len(cases),'parameter cases;',N,'vertices;',M,'partition hyperedges')
