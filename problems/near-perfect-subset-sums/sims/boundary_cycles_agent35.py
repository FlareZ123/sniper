"""Independent exact regression for signed boundary cycle classification.

Enumerates finite abelian groups in (k,h,kappa) coordinates.  No numerical
approximation or graph library.  Optional argument: largest group order.
"""
from itertools import product
from math import comb
import sys


def verify(k, h, kap):
    n = k*h
    def at(i, j):
        q, i = divmod(i, k)
        return i*h + (j+q*kap) % h
    a = [at(i+1,j) for i in range(k) for j in range(h)]
    b = [at(i+1,j+1) for i in range(k) for j in range(h)]
    delta = [at(i,j+1) for i in range(k) for j in range(h)]
    rel = []
    for g in range(1,n+1):
        if g%k == 0:
            rel = [(g-B,B) for B in range(g+1) if ((g//k)*kap+B)%h == 0]
        if rel:
            break
    def cover(mask):
        incoming = 0
        for x in range(n):
            if mask>>x&1:
                targets = {y for y in (a[x],b[x]) if mask>>y&1}
                if len(targets)!=1:
                    return False
                y = targets.pop()
                if incoming>>y&1:
                    return False
                incoming |= 1<<y
        return incoming == mask
    def sa(v):
        return at(v,0)
    def sb(v):
        return at(v,v)
    predicted = 0
    if h>1 and 2*g<=n:
        numerator = 0
        for A,B in rel:
            bad = A>0 and B>0 and sa(A+1)==b[0] and sb(B+1)==a[0]
            numerator += comb(g,A) - (g if bad else 0)
        assert (n*numerator)%g==0
        predicted = n*numerator//g
    valid = small = 0
    # Every alternating ordered signed pair is the boundary of exactly one
    # bit pattern if it meets every delta orbit; so exhaust these bit patterns.
    for s in range(1,(1<<n)-1):
        v = [(s>>x)&1 for x in range(n)]
        z = [2*v[x]-v[a[x]]-v[b[x]] for x in range(n)]
        D = sum((v[x]==0 and v[delta[x]]==1)<<x for x in range(n))
        E = sum((v[x]==1 and v[delta[x]]==0)<<x for x in range(n))
        ternary = all(abs(x)<=1 for x in z)
        cycles = D!=0 and E!=0 and cover(D) and cover(E)
        assert ternary == cycles, (k,h,kap,s,D,E,z)
        if ternary:
            valid += 1
            w = z.count(1)
            assert w==D.bit_count()==E.bit_count()
            assert w>=g
            if s.bit_count()==g:
                assert w==g
                small += 1
    assert small==predicted, (k,h,kap,g,rel,small,predicted)
    return (1<<n)-2,valid,small


def main(N=12):
    groups=checks=valid=small=0
    for k in range(1,N+1):
        for h in range(1,N//k+1):
            for kap in range(h):
                c,v,s=verify(k,h,kap)
                groups+=1; checks+=c; valid+=v; small+=s
    print(f'PASS groups={groups} binary_masks={checks} valid_switches={valid} minimum_color_masks={small} max_order={N}')

if __name__=='__main__':
    main(int(sys.argv[1]) if len(sys.argv)>1 else 12)
