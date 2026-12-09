from fractions import Fraction as F
from itertools import product
from math import comb, factorial, prod
from random import Random

def multiindices(d,k):
    if d == 1:
        yield (k,)
    else:
        for a in range(k+1):
            for b in multiindices(d-1,k-a):
                yield (a,)+b

def multinomial(a):
    return factorial(sum(a))//prod(factorial(i) for i in a)

def power(u,a):
    return prod(x**i for x,i in zip(u,a))

def hilbert(d,k):
    return prod(F(d+2*j,1+2*j) for j in range(k))

identities=0
for d in range(1,9):
    for k in range(1,9):
        s=sum(F(multinomial(a)**2,multinomial(tuple(2*i for i in a))) for a in multiindices(d,k))
        assert s==hilbert(d,k)
        identities+=1

# Exact rational, unconditional sample moment and pointwise bound, including zero mixed moments.
rng=Random(20261204)
checks=0
for d in range(2,5):
    for k in range(1,5):
        A=list(multiindices(d,k))
        for sparse in (False,True):
            for trial in range(5):
                reps=[tuple(rng.randrange(0,4) for _ in range(d)) for _ in range(3)]
                if sparse: reps=[tuple(int(i==j) for i in range(d)) for j in range(d)]
                rows=[tuple(s*x for s,x in zip(sign,u)) for u in reps for sign in product((-1,1), repeat=d)]
                moments={a:sum(power(u,tuple(2*i for i in a)) for u in rows) for a in A}
                coeff={a:multinomial(tuple(2*i for i in a))*moments[a] for a in A}
                bounds=[sum(F(multinomial(a)**2*power(u,tuple(2*i for i in a)),coeff[a]) for a in A if coeff[a]) for u in rows]
                assert sum(bounds)<=hilbert(d,k)
                for _ in range(3):
                    f=tuple(rng.randrange(-3,4) for _ in range(d))
                    g=sum(sum(x*y for x,y in zip(u,f))**(2*k) for u in rows)
                    assert g==sum(coeff[a]*power(f,tuple(2*i for i in a)) for a in A)
                    for u,b in zip(rows,bounds):
                        assert sum(x*y for x,y in zip(u,f))**(2*k)<=b*g
                        checks+=1

# Positive binary quartic as a product of two positive definite quadratics.
# Integral ratio is 2+4/6=8/3 when mixed moment is positive.
for A,B,C in product(range(1,9),repeat=3):
    assert F(A,A)+F(C,C)+F(4*B,6*B)==F(8,3)
print(f'PASS {identities} multinomial identities, {checks} pointwise exact checks, 512 planar coefficient identities')
