"""Exact diagnostics for multi-exception equal-axis and early anisotropic laws.

The proof is analytic; these finite checks test corner covers, density mirror
inequalities and integrated inventory identities. Coordinates use integers or
Fraction; no floating-point predicates.
"""
from fractions import Fraction as Q
from itertools import product
import random


def equal_g(x,b,t,a,k):
    """Effective group-minimum density in units of 1/k (outside = 0)."""
    if not b<x<t:return 0
    if x>a:return k
    if b>=a/2:return 1
    if x<a/2:return 2
    if x<a-b:return 0
    return 1


def check_density():
    cases=checks=0
    for S in range(3,81):
        S=Q(S)
        for A in range(1,int(2*S/3)+1):
            a=Q(A)
            for T in range(int(S/2)+1,int(S)+1):
                t=Q(T);b=S-t
                if t<=a or b>=a:continue
                for j in (1,2,3,6):
                    k=2**j
                    cuts={b,t,a,a/2,a-b,S/2}
                    cuts|={S-x for x in cuts}
                    cuts=sorted(x for x in cuts if b<=x<=t)
                    integral=Q(0)
                    for l,u in zip(cuts,cuts[1:]):
                        x=(l+u)/2;g=equal_g(x,b,t,a,k)
                        integral+=Q(g,k)*(u-l)
                        if x<S/2:
                            assert g<=equal_g(S-x,b,t,a,k),(S,a,t,j,x)
                            checks+=1
                    assert integral==t-a+(a-b)/k,(S,a,t,j,integral)
                    cases+=1
    print(cases,'exact density inventories;',checks,'mirror checks')


def covers_equal(a,r,j):
    R=a-r
    for z in product(range(2*a+1),repeat=j):
        v=[int(x>a) for x in z]
        d=[min(x,2*a-x) for x in z]
        rad=r if sum(v)%2 else R
        if max(d)<=2*rad:continue
        assert rad==r
        failed=next(i for i,x in enumerate(d) if x>2*r)
        d[failed]=2*a-d[failed]
        assert max(d)<=2*R,(a,r,j,z)
        yield 1


def check_covers():
    cases=repairs=0
    for a in range(1,9):
        for r in range(a//2+1):
            for j in range(1,5):
                repairs+=sum(covers_equal(a,r,j));cases+=(2*a+1)**j
    rng=random.Random(31010)
    for _ in range(20000):
        j=rng.randrange(1,10);a=rng.randrange(1,1000);r=rng.randrange(a//2+1);R=a-r
        z=[rng.randrange(2*a+1) for _ in range(j)]
        v=[int(x>a) for x in z];d=[min(x,2*a-x) for x in z]
        rad=r if sum(v)%2 else R
        if max(d)>2*rad:
            assert rad==r
            i=next(i for i,x in enumerate(d) if x>2*r);d[i]=2*a-d[i]
            assert max(d)<=2*R;repairs+=1
        cases+=1
    print(cases,'transverse point covers;',repairs,'nontrivial repairs')


def check_early_anisotropic():
    rng=random.Random(31011);cases=0
    for _ in range(10000):
        j=rng.randrange(1,10);a=[rng.randrange(1,100) for _ in range(j)]
        r=rng.randrange((max(a)+1)//2,101)
        z=[rng.randrange(2*x+1) for x in a]
        for x,A in zip(z,a):
            if r>=A:assert max(x,2*A-x)<=2*r
            else:assert min(x,2*A-x)<=2*r
        cases+=1
    print(cases,'early anisotropic nearest-corner checks')


if __name__=='__main__':
    check_density();check_covers();check_early_anisotropic()
