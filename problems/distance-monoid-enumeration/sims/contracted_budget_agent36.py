"""Upper bound for prefix Cramer numerators by contraction of incidence forests."""
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
from math import gcd
from collections import defaultdict

def det(M):
    n=len(M)
    if n==0:return 1
    A=[list(r) for r in M];s=1;d=1
    for k in range(n-1):
        i=next((i for i in range(k,n) if A[i][k]),None)
        if i is None:return 0
        if i!=k:A[k],A[i]=A[i],A[k];s=-s
        p=A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                v=A[i][j]*p-A[i][k]*A[k][j];assert v%d==0;A[i][j]=v//d
            A[i][k]=0
        d=p
    return s*A[-1][-1]

def cols(R):
    # c,L0 denote the same fixed 1 vertex; U_h is the omitted target vertex.
    return tuple(zip(*[(r[0]+r[1],)+r[2:-1] for r in R]))

@lru_cache(None)
def contracted_minor(R):
    e=len(R)
    if e==0:return 1
    # Merge positive parallel columns. The determinant is affine in the
    # allocation of their multiplicities, so an extremum puts them together.
    groups=defaultdict(int)
    for v in cols(R):
        if not any(v):continue
        g=gcd(*v);groups[tuple(x//g for x in v)]+=g
    C=tuple(tuple(g*x for x in v) for v,g in groups.items()); k=len(C)
    if k<e:return 0
    if e==1:return max(sum(max(0,v[0]) for v in C),sum(max(0,-v[0]) for v in C))
    if e>3 and k>9:return None
    if e==3 and k>15:return None
    # Partition columns into e disjoint selected groups and an ignored group.
    # For the last group, optimize the linear determinant by signs.
    W=[(0,)*e]*(1<<k)
    for mask in range(1,1<<k):
        j=(mask&-mask).bit_length()-1;W[mask]=tuple(x+y for x,y in zip(W[mask^(1<<j)],C[j]))
    best=0
    def rec(remaining,V,first):
        nonlocal best
        if len(V)==e-1:
            vals=[det(V+[C[j]]) for j in range(k) if remaining>>j&1]
            best=max(best,sum(max(0,v) for v in vals),sum(max(0,-v) for v in vals));return
        mask=remaining
        while mask:
            # Canonical ordering by increasing least index of each selected group.
            if mask&-mask>first and remaining.bit_count()-mask.bit_count()>=e-len(V)-1:
                rec(remaining^mask,V+[W[mask]],mask&-mask)
            mask=(mask-1)&remaining
    rec((1<<k)-1,[],0)
    return best

def single_cost(r):
    a=(r[0]+r[1],)+r[2:]
    return max(sum(max(0,x) for x in a),sum(max(0,-x) for x in a))

@lru_cache(None)
def budget_cached(E):
    from math import prod
    z=F(1)
    for n in range(1,len(E)+1):
        for S in combinations(E,n):
            N=contracted_minor(S)
            if N is None:
                N=prod(single_cost(r) for r in S)
                for e in range(1,min(3,n)+1):
                    for T in combinations(range(n),e):
                        M=contracted_minor(tuple(S[i] for i in T))
                        if M is not None:N=min(N,M*prod(single_cost(S[i]) for i in range(n) if i not in T))
            z=max(z,F(N,2**n))
    return z

def budget(E):
    for r in E:
        h=(len(r)-3)//2
        assert r[0]<=0 and r[1]<=0 and r[h+2]<=0
    return budget_cached(tuple(sorted(set(E))))

if __name__=='__main__':
    # Compare against naive labelled assignments in small examples.
    import itertools,random
    rng=random.Random(36)
    for e in (1,2,3):
      for _ in range(100):
        R=tuple(tuple(rng.randint(-2,2) for _ in range(7)) for j in range(e));C=cols(R)
        v=max(abs(det([tuple(sum(C[j][i] for j in range(len(C)) if a[j]==t) for i in range(e)) for t in range(e)])) for a in itertools.product(range(e+1),repeat=len(C)))
        assert contracted_minor(R)==v,(R,v,contracted_minor(R))
    print('PASS 300 contracted-minor comparisons')
