"""Exact middle-size contrast: compare closed cohort formula with full spatial sum."""
from math import comb,prod,gcd
from itertools import product
from collections import Counter
from mixed_finite18 import char_types,char_k
from mixed_target_finite18 import Problem,coeff

def factor(n):
    out=[];p=3
    while p*p<=n:
        if n%p==0:
            e=0
            while n%p==0:n//=p;e+=1
            out.append((p,e))
        p+=2
    if n>1:out.append((n,1))
    return tuple(out)

def closed(m,A,t,eps):
    total=0;cells=0
    for ex in product(*(range(part[-1]+1) for p,part in A)):
        d=prod(p**e for (p,part),e in zip(A,ex))
        if d==1:continue
        phi=L=S=1;off=0
        for (p,part),e in zip(A,ex):
            v=t[off:off+len(part)];off+=len(part)
            if not e:continue
            K=char_k(p,part,e);K0=char_k(p,part,e-1)
            mod=[p**min(e,f) for f in part];prev=[p**min(e-1,f) for f in part]
            ord1=max(x//gcd(x,y) for x,y in zip(mod,v))
            ord0=max(x//gcd(x,y) for x,y in zip(prev,v))
            phi*=K-K0;L*=K//ord1-K0//ord0
            S*=(K if ord1==1 else 0)-(K0 if ord0==1 else 0)
        n=phi-L;c=S-L
        assert n>=0 and -n<=2*c<=n
        M=m//d;b=(M-1)//2
        a=comb(2*M-2,M-1);B=comb(M-1,b)
        assert d*a>3*B
        value=d*a*(n+c)+eps*(-1)**b*B*(c-n)
        assert value>=0 and (value>0)==(n>0)
        total+=value;cells+=1
    assert total>0
    return total,cells

def run():
    counts=Counter()
    for m in range(5,102,2):
        for A in char_types(factor(m)):
            counts['groups']+=1
            for eps in [-1,1]:
                P=Problem(m,A,m-1,eps)
                for prim in (False,True):
                    for t in P.targets(prim):
                        neg=tuple((-x)%d for x,d in zip(t,P.mods))
                        v,c=closed(m,A,t,eps)
                        assert v==P.value(t,t)-P.value(neg,t),(m,A,t,eps,v)
                        counts['targets']+=1;counts['cohorts']+=c
            coeff.cache_clear()
    print(dict(counts))
    assert counts==Counter(groups=62,targets=390,cohorts=978)
if __name__=='__main__':run()
