"""Exact labelled ternary skeleton enumeration from canonical gluing trees."""
from collections import Counter, defaultdict
from itertools import permutations, product
from math import factorial, comb, prod
from canonical_tree138 import cat, simplex

def fall(n,k):
    return prod(range(n-k+1,n+1)) if n>=k else 0

def types(m):
    yield (1,3,0,1)
    if m>=3: yield (3,6,0,36)
    for d in range(4,m+1): yield(d,2*d,0,factorial(d)*6**d//(4*d))
    if m>=4: yield (4,9,1,72)

def profiles(m):
    ts=list(types(m))
    def visit(i,left,counts):
        if i==len(ts):
            if not left:yield counts
            return
        d,*_=ts[i]
        for k in range(left//d+1): yield from visit(i+1,left-k*d,counts+[k])
    for c in visit(0,m,[]):yield [(t,k) for t,k in zip(ts,c) if k]

def census_active(m):
    out=Counter()
    for profile in profiles(m):
        k=sum(c for t,c in profile)
        n=sum(s*c for (_,s,_,_),c in profile)
        q=sum(q*c for (_,_,q,_),c in profile)
        denom=prod(factorial(d)**c*factorial(c) for (d,_,_,_),c in profile)
        assert factorial(m)%denom==0
        block_choices=factorial(m)//denom
        seed_choices=prod(a**c for (_,_,_,a),c in profile)
        tree_choices=1 if k==1 else prod(s**c for (_,s,_,_),c in profile)*fall(n-k,k-2)
        out[n-2*(k-1),q]+=block_choices*seed_choices*tree_choices
    return out

def census_padded(d):
    out=Counter()
    for m in range(1,d+1):
        for key,v in census_active(m).items():out[key]+=comb(d,m)*3**(d-m)*v
    return out

def containing_zero(d):
    numerator=sum(s*n for (s,q),n in census_padded(d).items())
    assert numerator%3**d==0
    return numerator//3**d

def orbit_size(V):
    """Direct full monomial orbit (only used for small primitive seeds)."""
    d=len(V[0]);seen=set()
    for p in permutations(range(d)):
        for syms in product(tuple(permutations(range(3))),repeat=d):
            seen.add(tuple(sorted(tuple(syms[i][v[p[i]]] for i in range(d)) for v in V)))
    return len(seen)

if __name__=='__main__':
    assert orbit_size(cat(3))==36
    assert orbit_size(cat(4))==1944
    assert orbit_size(simplex())==72
    print('d active padded contain_0 size_distribution_active')
    old={1:1,2:6,3:53,4:940,5:25985,6:885026,7:34765381}
    for d in range(1,11):
        active=census_active(d);padded=census_padded(d);zero=containing_zero(d)
        print(d,sum(active.values()),sum(padded.values()),zero,dict(sorted(active.items())))
        if d in old:
            assert zero==old[d], (d,zero,old[d])
    print('PASS: independent published repository census through dimension 7')
