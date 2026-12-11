"""Exact checks of the homogeneous fair-module parity formula.
No external dependencies. Run with Python 3.10+.
"""
from fractions import Fraction
from itertools import product
from math import factorial


def quotients(q):
    pairs = [(i,j) for i in range(q) for j in range(i+1,q)]
    for bits in product(range(2),repeat=len(pairs)):
        a = [[0]*q for _ in range(q)]
        for (i,j), bit in zip(pairs,bits):
            a[i][j],a[j][i] = bit,1-bit
        yield a


def feasible(r,a,p):
    return all((n*(p+sum(a[j][i]*r[j] for j in range(len(r))))-n*(n-1)//2)%2==0
               for i,n in enumerate(r))


def residue(r,a,p):
    return all(n%4==(0 if n%2==0 else 1+2*((p+sum(a[j][i]*(r[j]%2) for j in range(len(r))))%2))
               for i,n in enumerate(r))


def compositions(m,q):
    if q==1:
        yield (m,)
    else:
        for r in range(m+1):
            for tail in compositions(m-r,q-1):
                yield (r,)+tail


def normalized(m,a,weights):
    q=len(weights); p=(m-1)//2%2; ans=Fraction(0)
    for r in compositions(m,q):
        if feasible(r,a,p):
            prob=Fraction(factorial(m))
            for n,w in zip(r,weights):
                prob*=w**n/factorial(n)
            ans+=prob*2**(sum(n>0 for n in r)-1)
    return ans


def main():
    cases=0
    for q in range(1,5):
        for a in quotients(q):
            for p in (0,1):
                count=0
                for r in product(range(4),repeat=q):
                    assert feasible(r,a,p)==residue(r,a,p)
                    if sum(r)%2 and feasible(r,a,p):
                        assert sum(r)%4==1+2*p
                        count+=1
                    cases+=1
                assert count==2**(q-1)
    print('residue checks:',cases)
    for q in range(1,4):
        a=next(quotients(q)); w=(Fraction(1,q),)*q
        print('q=',q,[(m,float(normalized(m,a,w))) for m in (1,3,7,15,31,63)])


if __name__=='__main__':
    main()
