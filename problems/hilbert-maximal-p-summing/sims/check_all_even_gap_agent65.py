"""Supplementary exact-rational diagnostic of the analytic Vandermonde gap."""
from fractions import Fraction as Q
from math import comb, factorial, prod

def binom(n,k):
    return comb(n,k) if 0 <= k <= n else 0
def fall(x,a):
    return prod(x-j for j in range(a))
def check(n,r,k):
    x=Q(n,2)
    lhs=sum(Q(binom(r-k,k-a),factorial(a))*fall(x+2*k-1,a)
            *Q(2**a*fall(k,a),fall(2*k,a)) for a in range(k+1))
    target=fall(x+r+k-1,k)/factorial(k)
    vand=sum(Q(binom(r-k,k-a),factorial(a))*fall(x+2*k-1,a)
             for a in range(k+1))
    assert vand==target
    tensor=sum(Q(comb(k,a)*binom(r-k,k-a)*factorial(2*k-a),factorial(2*k))
               *prod(n+2*j for j in range(2*k-a,2*k)) for a in range(k+1))
    assert tensor==lhs
    if k==1:
        assert lhs==target
    else:
        eta=Q(comb(2*k,k)-2**k,comb(r+k,k))
        assert 0<eta<1 and lhs<=target*(1-eta)<target
        uniform=Q(4,(r+1)*(r+2))
        assert lhs<=target*(1-uniform)
        if n==2 and k==2:
            assert lhs==target*(1-uniform)
total=0
for n in (2,3,4,5,10,20,100):
    for r in range(2,31):
        for k in range(1,r+1):
            check(n,r,k)
            total+=1
print(f"PASS {total} exact contraction/Vandermonde comparisons; general proof analytic.")
