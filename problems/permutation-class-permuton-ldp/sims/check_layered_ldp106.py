"""Exact finite diagnostics for layered-logspeed-agent106.md.
No sampling, no numerical asymptotics. The mathematical proof is independent.
"""
from itertools import permutations, combinations, product
from functools import lru_cache
from math import comb

@lru_cache(None)
def layered(n):
    if n == 0:
        return ((),)
    out = []
    for mask in range(1 << (n - 1)):
        cuts = [0] + [i for i in range(1, n) if (mask >> (i-1)) & 1] + [n]
        out.append(tuple(x for a,b in zip(cuts,cuts[1:]) for x in range(b,a,-1)))
    return tuple(out)

@lru_cache(None)
def colayered(n):
    return tuple(tuple(n+1-x for x in p) for p in layered(n))

@lru_cache(None)
def sums(k,n):
    if k==0:
        return frozenset([()]) if n==0 else frozenset()
    return frozenset(p+tuple(m+x for x in q)
                     for m in range(n+1) for p in colayered(m) for q in sums(k-1,n-m))


def components(p):
    a=0
    for b in range(1,len(p)+1):
        if max(p[:b])==b:
            yield tuple(x-a for x in p[a:b]);a=b


def atom_count(p):
    out=0;single=False
    for q in components(p):
        if len(q)==1:
            if not single:out+=1
            single=True
        else:
            if q not in colayered(len(q)):return None
            out+=1;single=False
    return out


def standardize(p):
    p=tuple(p)
    ranks={x:i+1 for i,x in enumerate(sorted(p))}
    return tuple(ranks[x] for x in p)


def member(p,k):
    a=atom_count(p)
    return p in layered(len(p)) or a is not None and a<=k


def poly_mul(a,b,N):
    c=[0]*(N+1)
    for i,x in enumerate(a):
        for j,y in enumerate(b[:N-i+1]):c[i+j]+=x*y
    return c


def atom_gf(k,N):
    one=[0]+[1]*N
    q=[0,0]+[2**(n-1)-1 for n in range(2,N+1)]
    out=[1]+[0]*N
    for r in range(1,k+1):
        for w in product((0,1), repeat=r):
            if any(x==y==0 for x,y in zip(w,w[1:])):continue
            v=[1]+[0]*N
            for b in w:v=poly_mul(v,q if b else one,N)
            out=[x+y for x,y in zip(out,v)]
    return out


def main():
    checked=0;basis_checks=0
    for k in (2,3,4):
        gf=atom_gf(k,9)
        for n in range(10):
            assert len(sums(k,n))==gf[n]
            assert len(layered(n))==(1 if n==0 else 2**(n-1))
            assert len(set(layered(n)))==len(layered(n))
            assert len(set(colayered(n)))==len(colayered(n))
        for n in range(8):
            for p in permutations(range(1,n+1)):
                c=atom_count(p)
                assert (c is not None and c<=k)==(p in sums(k,n)), (p,k,c)
                checked+=1
                if p not in sums(k,n) and n>2*k+2:
                    assert any(standardize(p[i] for i in js) not in sums(k,len(js))
                               for js in combinations(range(n),2*k+2))
                    basis_checks+=1
    # Complete finite check of cut masks with arbitrary forced bits, up to 8 slots.
    constraints=0
    for m in range(9):
        words=list(product((0,1),repeat=m))
        for cs in product((-1,0,1),repeat=m):
            assert sum(all(a==-1 or a==b for a,b in zip(cs,w)) for w in words)==2**cs.count(-1)
            constraints+=1
    print('PASS:',checked,'permutation/atom tests;',basis_checks,'finite obstruction checks;',constraints,'cut constraints; exact GF through n=9, k=2,3,4')

if __name__=='__main__':main()
