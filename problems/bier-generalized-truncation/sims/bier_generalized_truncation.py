#!/usr/bin/env python3
"""Independent exact finite test: facet-based inverse stacking versus ideal formula."""
from functools import lru_cache
import random

def ideals(n):
    z=[0,1]
    for i in range(n):z=[a|(b<<(1<<i)) for a in z for b in z if b&a==b]
    return z

def down_closure(maxfaces):
    result=0
    for a in maxfaces:
        b=a
        while True:
            result|=1<<b
            if b==0:break
            b=(b-1)&a
    return result

def dual(k,n):
    m=(1<<n)-1
    return sum(1<<s for s in range(m+1) if not (k>>(m^s)&1))

def bier(k,n):
    m=(1<<n)-1
    return tuple(sorted(s|((m^s^i)<<n) for s in range(m+1) if k>>s&1
                  for j in range(n) if (i:=1<<j)&s==0 and not (k>>(s|i)&1)))

def bits(a):
    while a:
        b=a&-a
        yield b
        a^=b

def is_product(facets):
    # Generate all minimal hitting sets of the complements of facets.
    v=0
    for f in facets:v|=f
    hits={0}
    for f in facets:
        c=v^f
        new={h for h in hits if h&c}
        new.update(h|b for h in hits if not h&c for b in bits(c))
        mins=[]
        for h in sorted(new,key=int.bit_count):
            if not any(t&h==t for t in mins):mins.append(h)
        hits=set(mins)
    used=0
    for h in hits:
        if h.bit_count()<2 or used&h:return False
        used|=h
    return used==v

@lru_cache(maxsize=None)
def is_generalized(facets):
    if is_product(facets):return True
    d=facets[0].bit_count()
    v=0
    for f in facets:v|=f
    for b in bits(v):
        star=tuple(f for f in facets if b&f)
        nb=0
        for f in star:nb|=f^b
        if nb.bit_count()!=d or nb in facets:continue
        if set(star)!={b|(nb^c) for c in bits(nb)}:continue
        reduced=tuple(sorted([f for f in facets if not f&b]+[nb]))
        if is_generalized(reduced):return True
    return False

def simplex_isolates(k,n):
    S=0
    for f in range(1<<n):
        if f.bit_count()>=2 and k>>f&1:S|=f
    singles=sum(1<<f for f in (1<<j for j in range(n)) if k>>f&1)
    return k==down_closure([S])|singles

def special(n,i):
    M=((1<<n)-1)^i
    return down_closure([M^j for j in bits(M)]+[i])

def predicted(k,n):
    return n<=3 or simplex_isolates(k,n) or simplex_isolates(dual(k,n),n) or any(k==special(n,i) for i in bits((1<<n)-1))

def main():
    for n in range(2,6):
        allk=ideals(n)[1:-1]
        assert allk[0]==1 and allk[-1]<(1<<(1<<n))-1
        pos=0
        for k in allk:
            p=predicted(k,n);q=is_generalized(bier(k,n))
            assert p==q,(n,k,p,q)
            pos+=p
        print(f'n={n}: checked {len(allk)} ideals; {pos} positive',flush=True)
    rng=random.Random(106)
    for n in (6,7,8):
        checked=set()
        for _ in range(100):
            maxfaces=[rng.randrange(1,(1<<n)-1) for _ in range(rng.randrange(1,12))]
            checked.add(down_closure(maxfaces))
        for s in range(n):
            for k in range(n-s+1):
                f=down_closure([(1<<s)-1]+[1<<i for i in range(s,s+k)])
                checked.update((f,dual(f,n)))
        checked.update(special(n,i) for i in bits((1<<n)-1))
        for k in checked:
            p=predicted(k,n);q=is_generalized(bier(k,n));assert p==q,(n,k,p,q)
        print(f'n={n}: checked {len(checked)} cases including all predicted types',flush=True)
    print('PASS',is_generalized.cache_info(),flush=True)

if __name__=='__main__':main()
