"""Exact supplementary checks for the RF common-corank gluing theorem.
Run Python 3; no third-party packages. Infinite proof is in the manuscript.
"""
from fractions import Fraction
from functools import lru_cache
from math import gcd, prod
from heapq import heappop, heappush


def rank(rows):
    a = [list(map(Fraction, r)) for r in rows]
    if not a:
        return 0
    k = 0
    for j in range(len(a[0])):
        h = next((h for h in range(k, len(a)) if a[h][j]), None)
        if h is None:
            continue
        a[h], a[k] = a[k], a[h]
        v = a[k][j]
        a[k] = [x/v for x in a[k]]
        for h in range(k+1,len(a)):
            v = a[h][j]
            if v:
                a[h] = [x-v*y for x,y in zip(a[h],a[k])]
        k += 1
    return k


def frobenius(g):
    m=min(g); dist=[None]*m; dist[0]=0; q=[(0,0)]
    while q:
        d,r=heappop(q)
        if d!=dist[r]: continue
        for a in g:
            z=(r+a)%m; v=d+a
            if dist[z] is None or v<dist[z]:
                dist[z]=v; heappush(q,(v,z))
    assert all(x is not None for x in dist)
    return max(dist)-m


def seed(param):
    b,j=param
    assert b>=5 and b%2 and b%3 and 0<=j<=4
    c = 4*b-3
    return (12,3*b,c,c+3,c+6),9*b-12,2*c+3*j


def factorizer(g):
    suffix = [0]*(len(g)+1)
    for i in reversed(range(len(g))):
        suffix[i] = gcd(g[i],suffix[i+1])
    @lru_cache(None)
    def fac(i,n):
        if n < 0:
            return ()
        if i == len(g):
            return ((),) if n == 0 else ()
        if n % suffix[i]:
            return ()
        return tuple((j,)+r for j in range(n//g[i]+1) for r in fac(i+1,n-j*g[i]))
    return lambda n: fac(0,n)


def rf_rows(g,F,fac):
    out = []
    for i,gi in enumerate(g):
        xs = fac(F+gi)
        assert xs and all(x[i]==0 for x in xs)
        out.append(tuple(tuple(a-(j==i) for j,a in enumerate(x)) for x in xs))
    return out


def seed_check(t):
    g,F,d = seed(t)
    fac = factorizer(g)
    assert not fac(F)
    assert frobenius(g)==F
    assert all(len(fac(gi))==1 for gi in g)
    opts = rf_rows(g,F,fac)
    assert all(sum(x[2:])==0 for rs in opts for x in rs)
    assert all(not fac(F+gi-d) for gi in g)
    cross = fac(F+d)
    assert cross and all(sum(x[2:])==2 for x in cross)
    assert rank([r for rs in opts for r in rs]) == 4
    return len(cross),sum(map(len,opts))


def allrows_for_glue(ts):
    data = [seed(t) for t in ts]
    gs,Fs,ds=zip(*data)
    assert all(gcd(a,b)==1 for i,a in enumerate(ds) for b in ds[i+1:])
    D=prod(ds)
    ps=[D//d for d in ds]
    g=tuple(p*v for p,gg in zip(ps,gs) for v in gg)
    F=sum(p*f for p,f in zip(ps,Fs))+(len(ts)-1)*D
    fac=factorizer(g)
    assert not fac(F)
    # Membership of all residues in one multiplicity-long conductor block.
    # For larger k this is expensive; the direct factorization check below
    # remains independent of the analytic CRT decomposition.
    assert frobenius(g)==F
    assert all(len(fac(gi))==1 for gi in g)
    opts=rf_rows(g,F,fac)
    flat=[r for rs in opts for r in rs]
    k=len(ts)
    assert rank(flat)==5*k-k
    for i,(gg,fi,d) in enumerate(data):
        wi=[0]*(5*k); gi=[0]*(5*k)
        wi[5*i+2:5*i+5]=[1]*3; gi[5*i:5*i+5]=gg
        v=[d*F*w-2*F*x+2*fi*y for w,x,y in zip(wi,gi,g)]
        assert any(v)
        assert all(sum(x*y for x,y in zip(r,v))==0 for r in flat)
    # Choose cross factorizations consistently and a rank-four local matrix.
    # Construct rows by the exact independent local options (not by taking
    # a rank of the union, which alone cannot prove attainable rank).
    local=[]; cross=[]
    for gg,fi,d in data:
        ff=factorizer(gg)
        rr=rf_rows(gg,fi,ff)
        # Choose each tail row j>0 to point to j=0.
        local.append([next(x for x in rows if i<3 or x[2]==1) for i,rows in enumerate(rr)])
        assert rank(local[-1])==4
        cross.append(ff(fi+d)[0])
    matrix=[]
    for i in range(k):
        for j in range(5):
            row=tuple(v for h in range(k) for v in (local[i][j] if h==i else cross[h]))
            assert row in opts[5*i+j]
            matrix.append(row)
    assert rank(matrix)==4*k
    return F,len(flat),rank(matrix)


if __name__=='__main__':
    rows=[seed_check((b,j)) for b in range(5,125,2) if b%3 for j in range(5)]
    print('seed tests',len(rows),'cross options',sum(x for x,y in rows),'RF row options',sum(y for x,y in rows))
    for ts in [((5,0),),((5,0),(5,1)),((5,1),(5,2)),((7,1),(13,1))]:
        print('direct full glue',ts,allrows_for_glue(ts))
    # Explicit unbounded pairwise-coprime recursion, no primality theorem.
    ds=[]; D=1
    for _ in range(8):
        d=seed((6*D+1,1))[2]
        assert all(gcd(d,x)==1 for x in ds) and d%5
        ds.append(d); D*=d
    print('pairwise coprime recursion verified for 8 terms (largest bit length',ds[-1].bit_length(),')')
