#!/usr/bin/env python3
"""Cyclotomic-part degree of a nonzero sparse integer polynomial.
No integer factorization of input exponents, no dense degree-n polynomial.
Parameters are the number of terms and the bit length of coefficients/exponents.
"""
from functools import lru_cache
from math import gcd, isqrt
from collections import defaultdict

def clean(a):
    return {k:v for k,v in a.items() if v}

def add(a,b,scale=1):
    z=dict(a)
    for k,v in b.items():z[k]=z.get(k,0)+scale*v
    return clean(z)

def meet(a,b):
    z=defaultdict(int)
    for u,x in a.items():
        for v,y in b.items():z[gcd(u,v)]+=x*y
    return clean(z)

def join(a,b):
    if not a:return dict(b)
    if not b:return dict(a)
    return add(add(a,b),meet(a,b),-1)

@lru_cache(None)
def primes(k):
    return tuple(p for p in range(2,k+1) if all(p%d for d in range(2,isqrt(p)+1)))

@lru_cache(None)
def divisors_primorial(k):
    ds=[(1,())]
    for p in primes(k):ds += [(d*p,ps+(p,)) for d,ps in ds]
    return tuple(sorted(ds))

def ramanujan_square(terms,ps):
    """Sum over primitive roots of unity of |F(eta)|^2, via squarefree Ramanujan sums."""
    ans=0
    for i,(e,c) in enumerate(terms):
        for j in range(i+1):
            f,a=terms[j];k=e-f;v=1
            for p in ps:v*=p-1 if k%p==0 else -1
            ans+=c*a*v*(1 if i==j else 2)
    assert ans>=0
    return ans

def cell(g,d,ps):
    """Indicator of roots z with ord(z**g)==d, as signed sum of mu_N."""
    z={g*d:1}
    for p in ps:z=add(z,meet(z,{g*d//p:1}),-1)
    return z

def root_indicator(sparse):
    """Indicator of distinct roots of unity of sparse polynomial."""
    pairs=tuple(sorted(clean(sparse).items()));t=len(pairs)
    assert t
    if t<2:return {}
    def indices(mask):
        return [i for i in range(t) if mask>>i&1]
    @lru_cache(None)
    def block(mask):
        ids=indices(mask)
        if len(ids)<2:return {}
        b=pairs[ids[0]][0];g=0
        for i in ids[1:]:g=gcd(g,pairs[i][0]-b)
        assert g>0
        terms=[((pairs[i][0]-b)//g,pairs[i][1]) for i in ids]
        z={}
        # Distinct d cells for one block are disjoint.
        for d,ps in divisors_primorial(len(ids)):
            if ramanujan_square(terms,ps)==0:z=add(z,cell(g,d,ps))
        return z
    @lru_cache(None)
    def rec(mask):
        if mask.bit_count()<2:return {}
        first=mask&-mask;rest=mask^first;z={}
        sub=rest
        while sub:
            b=sub|first;left=mask^b
            if left.bit_count()!=1:
                x=block(b)
                if x:
                    if left:x=meet(x,rec(left))
                    z=join(z,x)
            sub=(sub-1)&rest
        return z
    return rec((1<<t)-1)

def root_count(ind):
    return sum(k*v for k,v in ind.items())

def cyclotomic_degree(sparse,verbose=False):
    sparse=clean(sparse);assert sparse and min(sparse)>=0
    s=len(sparse);answer=0;z=None;derivative=sparse
    for j in range(s-1):
        if not derivative:break
        w=root_indicator(derivative)
        z=w if z is None else meet(z,w)
        c=root_count(z);assert c>=0
        if verbose:print('multiplicity >=',j+1,':',c)
        answer+=c
        if not c:break
        derivative=clean({e:c*e for e,c in derivative.items()})
    assert answer<=max(sparse)-min(sparse)
    return answer

def shifted_from_types(r,counts):
    """counts[T] = total multiplicity, including centers, of nonempty type bitmask T."""
    f=[0]*(1<<r)
    for T,a in counts.items():
        assert 0<T<(1<<r) and a>=0
        f[T]+=a
    for i in range(r):
        for J in range(1<<r):
            if J>>i&1:f[J]+=f[J^(1<<i)]
    p=defaultdict(int)
    for J,e in enumerate(f):p[e]+=(-1)**(r-J.bit_count())
    return clean(p)

def disk_from_types(r,counts):
    """Assumes valid graph neighborhood types; proof in arithmetic characterization."""
    p=shifted_from_types(r,counts)
    n=sum(counts.values())
    assert p.get(n)==1 and p.get(0,0)%2
    return cyclotomic_degree(p)==n

# Independent exact dense-degree reference, used only in the regression suite.
def exact_div(a,b):
    a=list(a);q=[0]*(len(a)-len(b)+1)
    assert b[-1]==1 and q
    for k in range(len(q)-1,-1,-1):
        v=a[k+len(b)-1];q[k]=v
        for i,w in enumerate(b):a[k+i]-=v*w
    assert not any(a)
    return tuple(q)

@lru_cache(None)
def phi(d):
    a=(-1,)+(0,)*(d-1)+(1,)
    for j in range(1,d):
        if d%j==0:a=exact_div(a,phi(j))
    return a

def dense_degree_reference(sparse):
    """Independent exact small-degree cyclotomic division for regression only."""
    n=max(sparse);a=[sparse.get(e,0) for e in range(n+1)]
    answer=0
    for m in range(1,2*n*n+1):
        d=sum(gcd(j,m)==1 for j in range(1,m+1))
        if d>n:continue
        b=phi(m)
        while len(a)>=len(b):
            c=list(a);q=[0]*(len(c)-len(b)+1)
            for k in range(len(q)-1,-1,-1):
                v=c[k+len(b)-1];q[k]=v
                for i,w in enumerate(b):c[k+i]-=v*w
            if any(c):break
            a=q;answer+=d
    return answer

def mul(a,b):
    z=defaultdict(int)
    for e,x in a.items():
        for f,y in b.items():z[e+f]+=x*y
    return clean(z)

if __name__=='__main__':
    import random
    cases=[{0:-1,10**40+3:1}, {0:1,10**40+3:1},
           {0:1,1:1,2:2}, {0:1,1:-2,2:1},
           {0:1,5:-1,6:-1,8:1,11:1,13:-1,14:-1,19:1}]
    for a in cases:
        d=cyclotomic_degree(a,True)
        print('degree',max(a),'cyclotomic degree',d)
    assert cyclotomic_degree(cases[0])==10**40+3
    assert cyclotomic_degree(cases[1])==10**40+3
    assert cyclotomic_degree(cases[2])==0
    assert cyclotomic_degree(cases[3])==2
    assert cyclotomic_degree(cases[4])==19
    # Products with large repeated exponents and noncyclotomic residuals.
    p={0:1}
    for a in (10**30+33,10**30+33,10**30+35):p=mul(p,{0:-1,a:1})
    assert cyclotomic_degree(p)==max(p)
    q=mul(p,{0:2,1:1})
    assert cyclotomic_degree(q)==max(p)
    rng=random.Random(49)
    for i in range(100):
        n=rng.randrange(1,13);s=rng.randrange(2,min(6,n+1)+1)
        exps=[0,n]+rng.sample(range(1,n),s-2)
        a={e:rng.choice([-3,-2,-1,1,2,3]) for e in exps}
        got=cyclotomic_degree(a);want=dense_degree_reference(a)
        assert got==want,(a,got,want)
    assert disk_from_types(2,{1:10**30+11,2:10**30+13})
    assert not disk_from_types(2,{1:1,2:1,3:1}) # two overlapping private edges
    print('PASS: 100 independent dense-reference comparisons and compressed graph types')
