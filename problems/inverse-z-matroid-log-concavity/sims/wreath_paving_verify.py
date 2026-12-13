"""Sparse paving on disjoint pairs, all circuit-hyperplanes unions of k pairs.
Exact full character table of C2 wreath S_m, including irreducibles not
detectable by a single cyclic restriction.
"""
from equivariant_uniform_verify import partitions,character,traces
from collections import Counter
from functools import lru_cache
from itertools import product
from math import comb,factorial,prod
import sys
def bi_parts(n):
    return [(p,q) for a in range(n+1) for p in partitions(a) for q in partitions(n-a)]
def z(p):
    return prod(k**a*factorial(a) for k,a in Counter(p).items())
def point_type(p,q):
    return tuple(sorted(p+p+tuple(2*k for k in q),reverse=True))
@lru_cache(None)
def allocations(p,q):
    a=Counter(p); b=Counter(q);keys=list(a)+list(b);vals=list(a.values())+list(b.values());na=len(a)
    out=[]
    for X in product(*(range(v+1) for v in vals)):
        mult=prod(comb(v,x) for v,x in zip(vals,X));ap=[];aq=[];bp=[];bq=[]
        for i,(k,v,x) in enumerate(zip(keys,vals,X)):
            (ap if i<na else aq).extend([k]*x);(bp if i<na else bq).extend([k]*(v-x))
        out.append((tuple(sorted(ap,reverse=True)),tuple(sorted(aq,reverse=True)),tuple(sorted(bp,reverse=True)),tuple(sorted(bq,reverse=True)),mult))
    return out
def ch(alpha,beta,p,q):
    n=sum(alpha)
    return sum(m*(-1)**len(bq)*character(alpha,tuple(sorted(ap+aq,reverse=True)))*character(beta,tuple(sorted(bp+bq,reverse=True))) for ap,aq,bp,bq,m in allocations(p,q) if sum(ap)+sum(aq)==n)
@lru_cache(None)
def T(m,k,p,q):
    n=2*m;r=2*k
    t=list(traces(n,r,point_type(p,q)))
    for ap,aq,bp,bq,mul in allocations(p,q):
        if sum(ap)+sum(aq)!=k:continue
        tB=traces(r,r,point_type(ap,aq));c=(-1)**len(bq)*mul
        for i in range(k+1):t[i]-=c*tB[min(i,k-1)]
    return tuple(t+t[-2::-1])
def main(N):
    cnt=0;zero=0
    for m in range(3,N+1):
        P=bi_parts(m);den=2**m*factorial(m);sz=[den//(2**(len(p)+len(q))*z(p)*z(q)) for p,q in P]
        assert sum(sz)==den
        W=[[s*ch(a,b,p,q) for s,(p,q) in zip(sz,P)] for a,b in P]
        for row in W:assert sum(v*v//s for v,s in zip(row,sz))==den
        for k in range(2,m):
            t=list(zip(*(T(m,k,p,q) for p,q in P)))
            for a in t:
                for w in W:
                    v=sum(x*y for x,y in zip(a,w));assert v%den==0 and v>=0
            for i in range(1,k+1):
                for j in range(i,2*k-i+1):
                    D=[a*b-c*d for a,b,c,d in zip(t[i],t[j],t[i-1],t[j+1])]
                    for lam,w in zip(P,W):
                        v=sum(x*y for x,y in zip(D,w));assert v%den==0
                        assert v>=0,(m,k,i,j,lam,v//den)
                        cnt+=1;zero+=v==0
        print('PASS',m,len(P),'checks',cnt,'zero',zero,flush=True)
        character.cache_clear();allocations.cache_clear();T.cache_clear()
if __name__=='__main__':
    main(int(sys.argv[1]) if len(sys.argv)>1 else 9)
