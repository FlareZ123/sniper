"""Exact scalar checks accompanying the all-residual-triples proof."""
from fractions import Fraction as F
from math import prod, comb, factorial

def b(L,N,d):
    return (d-1)*prod(F(L+i,N+2-L-i) for i in range(1,d+1))
def tail(L,N):
    k=(N+1)//2-L
    return (N-2*L+1)*prod(F(L+i,N+2-L-i) for i in range(1,k+1))
for L in (50,51):
    assert 6*(L+1)*tail(L,3*L+4)<1
assert F(11,10)*F(77,100)**4*F(8,5)**2<1
for L in range(2,50):
    N=6*L+10
    assert max(b(L,N,2),tail(L,N))<F(1,11)
# Independent check of incomplete-beta formula against direct binomial integration.
checks=0
for N in range(6,23):
    for h in range(N+1):
        a=sum(F((-1)**i*comb(N-h,i),2**(h+i)*(h+i+1)) for i in range(N-h+1))
        b0=F(sum(comb(N+1,k) for k in range(h+1,N+2)),2**N*(N+1)*comb(N,h))
        assert a==b0
        a1=4*sum(F((-1)**i*comb(N+1-h,i),2**(h+1+i)*(h+2+i)) for i in range(N+2-h))
        b1=F(sum(comb(N+3,k) for k in range(h+2,N+4)),2**N*(N+3)*comb(N+2,h+1))
        assert a1==b1
        checks+=2
# Direct factorial identity for full two-variable beta-Vandermonde moment.
checks2=0
for L in range(2,15):
    for N in range(3*L+4,3*L+15):
        def bj(j):return F(factorial(L+j)*factorial(N+2-L-j),factorial(N+3))
        for d in range(2,N-2*L+1):
            v=(bj(d+1)*bj(1)-bj(d)*bj(2))/(bj(0)*bj(2)-bj(1)**2)
            assert v==b(L,N,d)
            checks2+=1
print('PASS 2 large-minimum base cases, 1 geometric ratio, 48 small-minimum tails,',checks,'independent incomplete-beta formulas,',checks2,'full beta determinant identities')
