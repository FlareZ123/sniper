from itertools import combinations, product
from math import gcd


def divisors(n):
    return [d for d in range(1,n+1) if n%d==0]


def affine_count(d):
    if d%2: return 0
    b=0
    while d%2==0: d//=2; b+=1
    ans=1 if b==1 else 1+2**(b-1)
    p=3
    while p*p<=d:
        h=1
        while d%p==0: d//=p; h*=p
        if h>1: ans*=1+h
        p+=2
    if d>1: ans*=1+d
    return ans


def affine_brute(d):
    return sum(gcd(e,d)==1 and (e*e-1)%d==0 and (e+1)*c%d==0
               and c%gcd(e-1,d)!=0 for e,c in product(range(d),repeat=2))


def graphs(n):
    pairs=list(combinations(range(n),2))
    total=0; types={}
    for mask in range(1<<len(pairs)):
        J={(x,y) for i,(a,b) in enumerate(pairs) if mask>>i&1 for x,y in [(a,b),(b,a)]}
        if not J: continue
        x,y=next(iter(J))
        H={((u-x)%n,(v-y)%n) for u,v in J}
        if not all(((u-r)%n,(v-s)%n) in H for u,v in H for r,s in H): continue
        total+=1
        P={u for u,v in J}; p=len(P); k=sum(u==x for u,v in J)
        assert p%k==0
        types[p//k,k]=types.get((p//k,k),0)+1
    expected={(d,k):n//(d*k)*affine_count(d) for d in divisors(n) if d%2==0 for k in divisors(n//d)}
    assert types==expected,(n,types,expected)
    assert total==sum(affine_count(d)*sum(divisors(n//d)) for d in divisors(n))
    return total,types


def single_character(n):
    # All nonempty one-equation torus fibers in exponent coordinates.
    fibers={frozenset((x,y) for x,y in product(range(n),repeat=2) if (a*x+b*y-c)%n==0)
            for a,b,c in product(range(n),repeat=3)}
    fibers.discard(frozenset())
    symmetric_loopfree={J for J in fibers if all(x!=y and (y,x) in J for x,y in J)}
    expected={}
    for J in symmetric_loopfree:
        assert len({x for x,y in J})==n
        k=sum(x==0 for x,y in J)
        expected[n//k,k]=expected.get((n//k,k),0)+1
    assert expected=={(d,n//d):affine_count(d) for d in divisors(n) if d%2==0}
    return len(symmetric_loopfree)


def monotone_gap(n):
    # F2 support patterns for the pair-cover implication.
    hits=lambda m: all(m>>(2*i)&3 for i in range(n))
    bad=[m for m in range(1<<(2*n)) if hits(m)]
    minimal=[m for m in bad if all(not hits(m^(1<<i)) for i in range(2*n) if m>>i&1)]
    assert len(minimal)==2**n
    for m in range(1<<(2*n)):
        for z in [0,1]:
            target=bool(z or not hits(m))
            direct=all(z or m&t!=t for t in minimal)
            # Choose least OR-gate witnesses; any other witness only increases them.
            forced=[bool(m>>(2*i)&3) for i in range(n)]
            projected=any(all(not f or y for f,y in zip(forced,w)) and (z or not all(w))
                          for w in product([0,1],repeat=n))
            assert target==direct==projected
    return len(minimal)

if __name__=='__main__':
    for d in range(1,151): assert affine_count(d)==affine_brute(d),d
    print('150 affine-involution counts PASS')
    for n in range(1,7): print('all graphs',n,graphs(n))
    for n in range(1,17): print('single character',n,single_character(n))
    for n in range(1,7): print('pair-cover',n,monotone_gap(n))
