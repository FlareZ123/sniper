"""Exact small determinant/Heisenberg-fiber checks and finite arithmetic unit criterion."""
from itertools import product, combinations
from collections import Counter
from math import gcd


def H(k, heights):
    return 2**sum(min(k,h) for h in heights)


def down(heights):
    return tuple(h-1 for h in heights if h>1)


def D(k, heights):
    if k==0:return 1
    if k==1:return 3*(H(1,heights)-1)+1
    return 3*2**(k-1)*(H(k,heights)-H(k-1,heights))+2**(2*len(heights))*D(k-2,down(heights))


def brute_D(k,heights):
    q=2**k
    pools=[list(product(range(0,q,2**max(k-h,0)),repeat=2)) for h in heights]
    return sum(all((a*d-b*c)%q==0 for (a,b),(c,d) in combinations(cols,2)) for cols in product(*pools))


def mul(q,g,h):
    a,b,c=g; x,y,z=h
    return ((a+x)%q,(b+y)%q,(c+z+a*y)%q)


def power(q,g,n):
    a,b,c=g
    return (n*a%q,n*b%q,(n*c+n*(n-1)//2*a*b)%q)


def fibers(j,heights):
    q=2**j
    pools=[]
    for h in heights:
        pools.append([g for g in product(range(q),repeat=3) if power(q,g,2**h)==(0,0,0)])
    counts=Counter()
    for gs in product(*pools):
        if all(mul(q,a,b)==mul(q,b,a) for a,b in combinations(gs,2)):
            counts[tuple((a%2,b%2) for a,b,c in gs)]+=1
    zero=((0,0),)*len(heights)
    expected=H(j,heights)*(1 if j==1 else 2**(2*len(heights))*D(j-2,down(heights)))
    assert counts[zero]==expected,(j,heights,counts[zero],expected)
    assert gcd(expected,3)==1
    for parity,n in counts.items():
        if parity==zero:continue
        assert n&(n-1)==0,(j,heights,parity,n)
        assert len(set(parity)-{(0,0)})==1
    return len(counts),sum(counts.values())


def orbit2(ell):
    B={1};v=2%ell
    while v!=1:
        B.add(v);v=v*2%ell
    return B


def first_bad(ell):
    if ell==3:return None
    B=orbit2(ell);diff={(a-b)%ell for a in B for b in B};inv3=pow(3,-1,ell)
    sums={0}
    for r in range(ell):
        if r and inv3 in sums:return 2*r
        if inv3 in {(a+b)%ell for a in B for b in sums}:return 2*r+1
        sums={(a+b)%ell for a in sums for b in diff}
    raise AssertionError('sumset did not fill')


def direct_bad(ell,maxk):
    B=orbit2(ell)
    # E_k = D_k / product Z, modulo ell. 0 occurs iff D_k vanishes.
    vals=[{1},{(3-2*pow(z,-1,ell))%ell for z in B}]
    for k in range(2,maxk+1):
        vals.append({(3*pow(2,k-1,ell)*(1-pow(z,-1,ell))+w*pow(z,-1,ell)*e)%ell for z in B for w in B for e in vals[k-2]})
    return next((k for k in range(1,len(vals)) if 0 in vals[k]),None)


if __name__=='__main__':
    n=0
    for k in range(1,5):
        for r in range(1,4):
            for hs in product(range(1,5),repeat=r):
                if tuple(sorted(hs))!=hs or H(k,hs)**2>400000:continue
                assert D(k,hs)==brute_D(k,hs),(k,hs,D(k,hs),brute_D(k,hs))
                n+=1
    print('determinant recurrence exact cases',n,flush=True)
    n=total=0
    for j in range(1,4):
        for r in range(1,4):
            for hs in product(range(1,5),repeat=r):
                if tuple(sorted(hs))!=hs or 2**(3*sum(min(h,j) for h in hs))>800000:continue
                c,t=fibers(j,hs);n+=1;total+=t
    print('fiber exact cases',n,'commuting tuples',total,flush=True)
    primes=[3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97]
    for ell in primes:
        k=first_bad(ell)
        assert direct_bad(ell,k or 8)==k
        print('prime',ell,'first bad determinant k',k,'last guaranteed height',None if k is None else k+1)
