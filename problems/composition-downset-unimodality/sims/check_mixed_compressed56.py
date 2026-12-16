"""Exact formal marked-capacity and marked-unit expansion checks."""
from itertools import combinations
from random import Random
from check_nested_critical56 import F,add,sub,mul
from check_compressed56 import host,shift


def subsets(T):
    for k in range(len(T)+1):yield from combinations(T,k)


def plus(P,Q,sgn=1):
    R=dict(P)
    for U,p in Q.items():R[U]=add(R.get(U,(0,)),tuple(sgn*x for x in p))
    return R


def times(P,Q):
    R={}
    for U,p in P.items():
        for V,q in Q.items():
            assert U.isdisjoint(V)
            T=U|V;R[T]=add(R.get(T,(0,)),mul(p,q))
    return R


def expansion(a,b,TU,TC,lo=0,hi=None):
    # Subhost uses gaps lo..hi, nonunits lo..hi-1.
    if hi is None:hi=len(b)
    js=[j for j in TC if lo<=j<hi]
    if js:
        j=max(js,key=lambda j:b[j])
        assert b[j]>=max(b[lo:hi])
        L=expansion(a,b,TU,TC,lo,j);R=expansion(a,b,TU,TC,j+1,hi)
        P=times(L,R)
        Q=plus(plus(L,R),P,-1)
        return plus(Q,{U|{('c',j)}:p for U,p in P.items()})
    I=tuple(j for j in TU if lo<=j<=hi)
    z=a[lo:hi+1];v=b[lo:hi]
    base=z.copy()
    for i in I:base[i-lo]=0
    vals={}
    for U in subsets(I):
        q=base.copy()
        for i in U:q[i-lo]=1
        vals[U]=F(host(q,v))
    out={}
    for U in subsets(I):
        p=(0,)
        for V in subsets(U):
            p=add(p,tuple((-1)**(len(U)-len(V))*x for x in vals[V]))
        assert all(x==0 for x in p[:len(U)])
        out[frozenset(('u',i) for i in U)]=p[len(U):] or (0,)
    return out


def check(a,b,TU,TC):
    P=expansion(a,b,TU,TC)
    T=frozenset([('u',i) for i in TU]+[('c',i) for i in TC])
    R0=sum(a[i] for i in range(len(a)) if i not in TU)+sum(b[i] for i in range(len(b)) if i not in TC)
    top=sum(P[T]);assert top>0
    bound=(2**(len(TC)+1)-1)*2**(len(TC)+len(TU))*12**len(TU)*top
    assert sum(sum(abs(x) for x in p) for p in P.values())<=bound
    result=(0,)
    for U,p in P.items():
        assert len(p)-1<=R0
        for k,i in U:
            p=mul(p,(0,)+(1,)*(a[i] if k=='u' else b[i]))
        result=add(result,p)
    assert result==F(host(a,b))


def main():
    rng=Random(5656006)
    for _ in range(500):
        k=rng.randint(0,6);a=[rng.randint(0,15) for _ in range(k+1)];b=[rng.randint(2,20) for _ in range(k)]
        TU=tuple(sorted(rng.sample(range(k+1),rng.randint(0,k+1))))
        TC=tuple(sorted(sorted(range(k),key=lambda j:b[j],reverse=True)[:rng.randint(0,k)]))
        check(a,b,TU,TC)
    print('500 exact mixed marked-capacity/unit expansions and norm bounds PASS')
if __name__=='__main__':main()
