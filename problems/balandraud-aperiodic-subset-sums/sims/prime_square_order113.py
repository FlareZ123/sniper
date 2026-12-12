#!/usr/bin/env python3
"""Exact checks for order p^2, including cyclic critical number 2p-1.
No external libraries. Run without Python -O. These checks cover arithmetic
and finite multiplicity partitions, not the analytic addition-theorem bridge.
"""
from math import isqrt
from itertools import permutations, combinations


def need(m):
    return (m + 1)**2 // 4 + 1


def rmax(p):
    return (isqrt(4*p - 3) - 1) // 2


def w(n):
    return n*n // 4


def line_cases(p, planar):
    # p odd, with m in the strip not covered by the balanced-half theorem.
    # Corrected cyclic critical number gives m <= 2p-2.
    for m in range(2*(p-rmax(p))+1, 2*p-1):
        for a in range(1, isqrt(4*p)+1):
            b = max((p+1)//2, need(a))
            if b >= p or 2**a < (p+1)//2:
                continue
            yield m, a, b, m-a


def pair_lower(p, k):
    return min(2*p, k+1+min(k//2, max(0, k-p+2)))


def balanced_layers(y, n):
    q, r = divmod(y, n)
    return 1+(n-r)*(need(q)-1)+r*(need(q+1)-1)


def partitions(total, slots, cap):
    """All nonincreasing positive compositions with at most slots parts <=cap."""
    if total == 0:
        yield ()
        return
    if slots == 0:
        return
    for n in range(min(total, cap), 0, -1):
        if n*slots < total:
            break
        for tail in partitions(total-n, slots-1, n):
            yield (n,)+tail


def layers(ys):
    return 1+sum(need(sum(y>=j for y in ys))-1
                 for j in range(1,max(ys,default=0)+1))


def has_allocation(p, b, ns, target):
    # Try all residual occupancy vectors y, with a canonical nondecreasing
    # order inside blocks of equal n. Fiber growth is sum w(n_i-y_i).
    def rec(i, ys, growth):
        if i == len(ns):
            return min(p,b+growth)*min(p,layers(ys)) >= target
        lo = ys[-1] if i and ns[i]==ns[i-1] else 0
        for y in range(ns[i],lo-1,-1):
            if rec(i+1,ys+(y,),growth+w(ns[i]-y)):
                return True
        return False
    return rec(0,(),0)


def residue_subset_support(p, residues):
    z={0}
    for r in residues:
        z |= {(x+r)%p for x in z}
    return len(z)


def residual_seven(p,m,a,b,occ):
    assert (p,m,a,b)==(7,12,2,4)
    assert occ in ((2,2,2,2,2),(2,2,2,2,1,1))
    count=0
    for ns in sorted(set(permutations(occ+(0,)*(6-len(occ))))):
        bins=[i for i,n in enumerate(ns,1) if n==2]
        # Consume three 2-point cosets: their restricted sums add >=3
        # to b=4 and fill H. Check the actual quotient support, not just layers.
        assert any(residue_subset_support(7,[i for i,n in enumerate(ns,1)
                    if i not in chosen for _ in range(n)])==7
                   for chosen in combinations(bins,3)),ns
        count+=1
    return count


def check():
    nr = 0
    for p in range(5,64,2):
        for m,a,b,k in line_cases(p,False):
            assert b*pair_lower(p,k)>=need(m),(p,m,a,b,k)
            nr += 1
    print('rank>=3 small scalar rows:',nr)
    ns = nb = 0
    # Stronger than required: check all odd integer parameters, not just primes.
    for p in range(17,144,2):
        for m,a,b,k in line_cases(p,True):
            target=need(m)
            if b*min(p,k+1)>=target:
                continue
            D=p-b
            C=(target+p-1)//p
            assert k-(p-1)>=D,(p,m,a,'total growth')
            h=next(h for h in range(2,p+1) if w(h)>=D)
            assert k-h+1>=C,(p,m,a,'large bin')
            ns+=1
            for n in range(2,h):
                if n*(p-1)<k:
                    continue
                y=k-n-2*(D-w(n))
                assert y>=0 and balanced_layers(y,n)>=C,(p,m,a,n,y,C)
                nb+=1
    print('planar medium scalar rows:',ns,'small-bin rows:',nb)
    residual_count=0
    for p in (7,11,13):
        count=0
        for m,a,b,k in line_cases(p,True):
            if b*min(p,k+1)>=need(m):
                continue
            for occ in partitions(k,p-1,p):
                count+=1
                if not has_allocation(p,b,occ,need(m)):
                    residual_count += residual_seven(p,m,a,b,occ)
        print('planar small-prime partitions:',p,count)
    print('residual seven residue assignments:',residual_count)
    print('PASS: all exact scalar and partition checks')


if __name__ == '__main__':
    check()
