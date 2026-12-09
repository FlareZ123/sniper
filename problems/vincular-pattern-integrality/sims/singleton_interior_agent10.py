"""Exact diagnostics of singleton-interior positive triangular transform."""
from fractions import Fraction
from itertools import combinations, permutations
from random import Random
from functools import lru_cache

rng=Random(55071)
@lru_cache(None)
def std(w):
    p=sorted(range(len(w)),key=w.__getitem__)
    s=[0]*len(w)
    for i,j in enumerate(p): s[j]=i
    return tuple(s)

# pattern=(order type, first length, last length); b=0 denotes contiguous.
def span(expr,w):
    n=len(w);s=Fraction(0)
    for (p,a,b),c in expr.items():
        if b==0:
            if len(p)==n and std(w)==p:s+=c
            continue
        q=len(p)-a-b
        if n<a+b+q:continue
        for I in combinations(range(a,n-b),q):
            v=w[:a]+tuple(w[i] for i in I)+w[n-b:]
            if std(v)==p:s+=c
    return s

def add(E,key,c): E[key]=E.get(key,Fraction(0))+c

def endpoint_relation(E,a,b,q,p,c):
    # Fix underlying endpoint type p, with q interior singletons of any ranks.
    # Either extension of the two ends totals C(g-1,q) on each matching
    # original endpoint pair, where g is gap size (zero when g<=q).
    k=a+b+q+1
    for v in permutations(range(k)):
        if std(v[:a]+v[k-b:])!=p:continue
        add(E,(v,a+1,b),c)
        add(E,(v,a,b+1),1-c)

def random_expr():
    E={}
    for _ in range(8):
        a=rng.randrange(1,3); b=rng.randrange(1,3); q=rng.randrange(0,4)
        n=a+b+q
        p=tuple(rng.sample(range(n),n))
        add(E,(p,a,b),rng.randrange(1,5))
    for _ in range(4):
        n=rng.randrange(1,5)
        p=tuple(rng.sample(range(n),n))
        add(E,(p,n,0),rng.randrange(1,4))
    endpoint_relation(E,1,1,rng.randrange(1,4),tuple(rng.sample(range(2),2)),Fraction(2,7))
    return E

def test(E):
    L=max(a for (p,a,b),c in E.items() if b)
    R=max(b for (p,a,b),c in E.items() if b)
    D_c=max((len(p) for (p,a,b),c in E.items() if not b),default=0)
    while L+R<=D_c:L+=1
    Q=max(len(p)-a-b for (p,a,b),c in E.items() if b)
    @lru_cache(None)
    def W(v,q):
        X=v[L:L+q];P=v[:L];S=v[L+q:]
        ans=span(E,v)
        for r in range(q):
            for I in combinations(range(q),r):
                ans-=W(std(P+tuple(X[i] for i in I)+S),r)
        assert ans.denominator==1 and ans>=0,(v,q,ans)
        expected=Fraction(0)
        for (p,a,b),c in E.items():
            if not b:continue
            j=len(p)-a-b
            if j<q:continue
            pool=tuple(range(a,L))+tuple(range(L+q,len(v)-b))
            for extra in combinations(pool,j-q):
                I=sorted(tuple(range(L,L+q))+extra)
                if std(v[:a]+tuple(v[i] for i in I)+v[-b:])==p:expected+=c
        assert ans==expected
        return ans
    def transformed(w):
        if len(w)<L+R:return span(E,w)
        P=w[:L];S=w[-R:];X=w[L:-R];s=0
        for q in range(min(Q,len(X))+1):
            for I in combinations(range(len(X)),q):
                s+=W(std(P+tuple(X[i] for i in I)+S),q)
        return s
    count=0
    for n in range(1,5):
        for w in permutations(range(n)):
            assert transformed(w)==span(E,w);count+=1
    for n in range(L+R,L+R+Q+6):
        for _ in range(4):
            w=tuple(rng.sample(range(n),n))
            assert transformed(w)==span(E,w);count+=1
    return count,W.cache_info().currsize

def main():
    a=b=0
    for _ in range(4):
        c,d=test(random_expr());a+=c;b+=d
    print('PASS',a,'exact span evaluations;',b,'integer nonnegative coefficients, degree up to 5')
if __name__=='__main__':main()
