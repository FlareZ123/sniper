#!/usr/bin/env python3
"""Verify two unrestricted unique-representation certificates beyond the census.

Uses only the Python standard library. The mathematical dependencies are the
A7 residue-matrix rank upper bound and A55 minimal-rank uniqueness theorems.
No factorization or probable-prime oracle is used in verification.
"""
from functools import lru_cache
from math import comb,gcd,isqrt,prod
import json

# Full p-1 factorizations and Lucas/Pratt witnesses for all nontrivial primes.
CERT = json.loads(r'''{"109":{"a":6,"factors":[[2,2],[3,3]]},"1093":{"a":5,"factors":[[2,2],[3,1],[7,1],[13,1]]},"11":{"a":2,"factors":[[2,1],[5,1]]},"113":{"a":3,"factors":[[2,4],[7,1]]},"11700281":{"a":6,"factors":[[2,3],[5,1],[53,1],[5519,1]]},"122011405781":{"a":3,"factors":[[2,2],[5,1],[11,1],[61,1],[9091759,1]]},"127":{"a":3,"factors":[[2,1],[3,2],[7,1]]},"13":{"a":2,"factors":[[2,2],[3,1]]},"1301273423":{"a":5,"factors":[[2,1],[31,1],[113,1],[185737,1]]},"1367":{"a":5,"factors":[[2,1],[683,1]]},"1429319":{"a":11,"factors":[[2,1],[11,1],[64969,1]]},"157":{"a":5,"factors":[[2,2],[3,1],[13,1]]},"16369":{"a":7,"factors":[[2,4],[3,1],[11,1],[31,1]]},"167729":{"a":3,"factors":[[2,4],[11,1],[953,1]]},"16871":{"a":17,"factors":[[2,1],[5,1],[7,1],[241,1]]},"17":{"a":3,"factors":[[2,4]]},"173":{"a":2,"factors":[[2,2],[43,1]]},"185737":{"a":5,"factors":[[2,3],[3,1],[71,1],[109,1]]},"19":{"a":2,"factors":[[2,1],[3,2]]},"19139":{"a":2,"factors":[[2,1],[7,1],[1367,1]]},"229":{"a":6,"factors":[[2,2],[3,1],[19,1]]},"2357":{"a":2,"factors":[[2,2],[19,1],[31,1]]},"241":{"a":7,"factors":[[2,4],[3,1],[5,1]]},"26187063769026857":{"a":3,"factors":[[2,3],[61,1],[16369,1],[3278270873,1]]},"2707":{"a":2,"factors":[[2,1],[3,1],[11,1],[41,1]]},"29":{"a":2,"factors":[[2,2],[7,1]]},"3":{"a":2,"factors":[[2,1]]},"31":{"a":3,"factors":[[2,1],[3,1],[5,1]]},"3278270873":{"a":3,"factors":[[2,3],[67,1],[6116177,1]]},"3350590175434890399761":{"a":3,"factors":[[2,4],[5,1],[7,1],[79,1],[347,1],[167729,1],[1301273423,1]]},"347":{"a":2,"factors":[[2,1],[173,1]]},"41":{"a":6,"factors":[[2,3],[5,1]]},"4144673455496830759253":{"a":2,"factors":[[2,2],[17,1],[53,1],[68767,1],[1429319,1],[11700281,1]]},"43":{"a":3,"factors":[[2,1],[3,1],[7,1]]},"457":{"a":13,"factors":[[2,3],[3,1],[19,1]]},"5":{"a":2,"factors":[[2,2]]},"509":{"a":2,"factors":[[2,2],[127,1]]},"53":{"a":2,"factors":[[2,2],[13,1]]},"5519":{"a":13,"factors":[[2,1],[31,1],[89,1]]},"59":{"a":2,"factors":[[2,1],[29,1]]},"61":{"a":2,"factors":[[2,2],[3,1],[5,1]]},"6116177":{"a":3,"factors":[[2,4],[11,1],[19,1],[31,1],[59,1]]},"6361261":{"a":2,"factors":[[2,2],[3,1],[5,1],[97,1],[1093,1]]},"64969":{"a":13,"factors":[[2,3],[3,1],[2707,1]]},"67":{"a":2,"factors":[[2,1],[3,1],[11,1]]},"683":{"a":5,"factors":[[2,1],[11,1],[31,1]]},"68767":{"a":3,"factors":[[2,1],[3,1],[73,1],[157,1]]},"7":{"a":3,"factors":[[2,1],[3,1]]},"71":{"a":7,"factors":[[2,1],[5,1],[7,1]]},"73":{"a":5,"factors":[[2,3],[3,2]]},"79":{"a":3,"factors":[[2,1],[3,1],[13,1]]},"7901":{"a":2,"factors":[[2,2],[5,2],[79,1]]},"89":{"a":3,"factors":[[2,3],[11,1]]},"9091759":{"a":3,"factors":[[2,1],[3,1],[13,1],[229,1],[509,1]]},"953":{"a":3,"factors":[[2,3],[7,1],[17,1]]},"956951":{"a":7,"factors":[[2,1],[5,2],[19139,1]]},"97":{"a":5,"factors":[[2,5],[3,1]]}}''')


@lru_cache(None)
def prime(p):
    if p==2:return True
    assert p>2 and p%2==1
    rec=CERT[str(p)];a=rec['a'];fac=rec['factors']
    assert all(1<q<p and e>=1 and prime(q) for q,e in fac)
    assert prod(q**e for q,e in fac)==p-1
    assert pow(a,p-1,p)==1
    assert all(gcd(pow(a,(p-1)//q,p)-1,p)==1 for q,e in fac)
    # Every prime divisor l of p must give a of order p-1 modulo l,
    # hence l>=p; so p is prime. Recursive base p=2.
    return True


def leg(a,p):
    z=pow(a%p,(p-1)//2,p);assert z in (1,p-1)
    return int(z==p-1)


def rank2(rows):
    basis={}
    for x in rows:
        r=sum(v<<j for j,v in enumerate(x))
        while r:
            j=r.bit_length()-1
            if j in basis:r^=basis[j]
            else:basis[j]=r;break
    return len(basis)


def B(a):return comb(a+4,4)


def check(a,b,D,fm,fl,c,case):
    assert B(a)+B(b)==D and B(c-1)<D<B(c)
    M=12*D+1;L=32*M-25
    assert all(prime(p) for p,e in fm+fl)
    assert prod(p**e for p,e in fm)==M
    assert prod(q**e for q,e in fl)==L
    assert isqrt(M)**2!=M and isqrt(L)**2!=L
    assert all(p!=5 and p%4==1 for p,e in fm)
    assert all(q!=5 and q%8 in (1,7) for q,e in fl)
    I=[p for p,e in fm if e%2 or not leg(5,p)]
    J=[q for q,e in fl if e%2 or not leg(5,q)]
    K=[[leg(q,p) for q in J] for p in I]
    assert len(I)==len(J)==3 and rank2(K)==2
    assert len(I)+len(J)-2*rank2(K)==2 # A7 rank upper; lower bound=2.
    x,y=2*a+5,2*b+5
    assert (x*x-5)**2+(y*y-5)**2==32*M
    A=x*x+y*y-5;P=x*y
    assert A*A-2*P*P==L
    if case==1:
        assert (13,2) in fm and (7,2) in fl and leg(5,13) and leg(5,7)
        assert all(e<=2 or leg(5,p) for p,e in fm+fl)
        old_weighted_bound=4
        # Both omitted negative even-character primes have two choices;
        # two kernel parity choices for the other three primes.
        assert len(fm)==len(fl)==4
    else:
        assert (41,4) in fm and (31,4) in fl
        assert not leg(5,41) and not leg(5,31)
        assert all(e in (1,4) for p,e in fm+fl)
        assert (x*x-5)%41**2==0 and (y*y-5)%41**2==0
        assert A%31**2==0 and P%31**2==0
        # Exact norm exponent four makes both corresponding allocations
        # central (2,2). All exponent-one allocations are extreme.
        old_weighted_bound=6
    print('PASS case',case,'D',D,'pair',(a,b),'K',K,
          'rank_upper=2; R=2 by minimum-rank theorem;',
          'previous weighted bound',old_weighted_bound)


check(886065,209404,25763726901324261392921,
      [(13,2),(2357,1),(6361261,1),(122011405781,1)],
      [(7,2),(457,1),(16871,1),(26187063769026857,1)],886756,1)
check(111348665,74825578,7711281588500491670537789843936,
      [(41,4),(7901,1),(4144673455496830759253,1)],
      [(31,4),(956951,1),(3350590175434890399761,1)],116636490,2)
print('All recursive prime witnesses and integer certificates verified.')
