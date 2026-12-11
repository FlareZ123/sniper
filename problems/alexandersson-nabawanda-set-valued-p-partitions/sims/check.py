"""Independent exact test: direct set supports vs compressed LW coefficients.
All naturally indexed posets on <=4 elements, all realizable strict cover masks,
all degrees from size to 7. Uses only Python's standard library.
"""
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import permutations
from math import comb

@lru_cache(None)
def compositions(n):
    if n == 0:
        return ((),)
    return tuple((a,)+b for a in range(1,n+1) for b in compositions(n-a))

@lru_cache(None)
def basis_row(a):
    """Monomial coefficients of the paper's hat-psi_a (Eq.4 divided by z_a)."""
    if not a:
        return {(): Fraction(1)}
    out = {}
    s = 0
    den = 1
    for k,x in enumerate(a,1):
        s += x
        den *= s
        for tail,c in basis_row(a[k:]).items():
            out[(s,)+tail] = c/den
    return out

def posets(n):
    pairs = [(i,j) for i in range(n) for j in range(i+1,n)]
    for mask in range(1 << len(pairs)):
        r = frozenset(p for i,p in enumerate(pairs) if mask >> i & 1)
        if any((i,k) not in r for i,j in r for j2,k in r if j==j2):
            continue
        covers = tuple(sorted((i,j) for i,j in r
                              if not any((i,k) in r and (k,j) in r for k in range(n))))
        yield r,covers

def edge_types(n,covers):
    return sorted({tuple(w[i] > w[j] for i,j in covers) for w in permutations(range(n))})

def coeffs(n,r,covers,strict,N):
    full=(1<<n)-1
    masks=range(1,full+1)
    sizes={b:b.bit_count() for b in masks}
    # Previous columns containing an upper element forbid later lower elements.
    forbidden=[0]*(full+1)
    for seen in range(full+1):
        for u,v in covers:
            if seen >> v & 1:
                forbidden[seen] |= 1<<u
    # For direct set-valued partition enumeration, a strict cover cannot share a color.
    equal_ok={b:not any(s and (b>>u&1) and (b>>v&1)
                       for (u,v),s in zip(covers,strict)) for b in masks}
    strict_edges={e:s for e,s in zip(covers,strict)}
    # A support column that is realizable has convex induced subposet, so its
    # induced covers are original covers. Nonconvex subsets are impossible and
    # deliberately excluded here. This local calculation uses only original edges.
    info={}
    for b in masks:
        verts=[v for v in range(n) if b>>v&1]
        if any((u,w) in r and (w,v) in r and not (b>>w&1)
               for u in verts for v in verts for w in range(n)):
            continue
        win={v for u,v in covers if u in verts and v in verts and not strict_edges[u,v]}
        sout={u for u,v in covers if u in verts and v in verts and strict_edges[u,v]}
        if win & sout or len(set(verts)-win-sout)!=1:
            continue
        info[b]=(len(verts),len(verts)-len(win),(-1)**len(sout))
    direct={}; psi={}
    for a in compositions(N):
        @lru_cache(None)
        def direct_rec(i,seen):
            if i==len(a):
                return int(seen==full)
            return sum(direct_rec(i+1,seen|b) for b in masks
                       if sizes[b]==a[i] and equal_ok[b] and not(b&forbidden[seen]))
        @lru_cache(None)
        def signed_rec(i,seen):
            if i==len(a):
                return int(seen==full)
            total=0
            for b,(c,h,sgn) in info.items():
                d=a[i]-c
                if d>=0 and not(b&forbidden[seen]):
                    total += signed_rec(i+1,seen|b)*sgn*(-1)**d*comb(d+h-1,h-1)
            return total
        direct[a]=direct_rec(0,0)
        psi[a]=signed_rec(0,0)
    # This is an independent change-of-basis check, not a second use of LW.
    recovered=defaultdict(Fraction)
    for a,c in psi.items():
        for b,w in basis_row(a).items():
            recovered[b]+=c*w
    assert all(recovered[a]==direct[a] for a in direct),(n,r,covers,strict,N,direct,psi,recovered)
    assert direct[(1,)*N]>0
    if N>n or any(strict):
        assert direct[(N,)]==0 and min(psi.values())<0<max(psi.values())
    else:
        assert min(psi.values())>=0
    return len(direct)

def main():
    cases=terms=0
    for n in range(1,5):
        for r,covers in posets(n):
            for strict in edge_types(n,covers):
                for N in range(n,8):
                    terms += coeffs(n,r,covers,strict,N)
                    cases += 1
        print('n',n,'cases',cases,'coefficients',terms,flush=True)
    print('PASS',cases,terms)

if __name__=='__main__':
    main()
