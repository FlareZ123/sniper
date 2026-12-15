"""Exact finite witness/survivor replay for Agent131's structural companion."""
from itertools import combinations, product
from math import isqrt

def restricted(n,h,A):
    return {(i*a+(h-i)*b)%n for a in A for b in A for i in range(h+1)}

def full(n,h,A):
    S={0}
    for _ in range(h):
        S={(a+s)%n for a in A for s in S}
    return S

witnesses=[
    (6,4,[0,1,3,4],5),
    (8,3,[1,3,4,5,7],0),
    (9,3,[0,1,2,4],7),
    (11,4,[0,1,2,4],9),
    (15,3,[0,1,2,5,7,10,12],8),
    (25,3,[1,4,5,6,9,11,14,16,19,20,21,24],0),
    (55,3,[1,2,4,5,7,8,9,10,11,13,14,16,17,18,20,26,28,31,32,34,36,40,43,44,49,52],0),
]
for n,h,A,g in witnesses:
    assert len(set(A))==len(A)
    assert g not in restricted(n,h,A),(n,A,g)
    if n in [6,8]: assert 2*len(A)>n
    elif h==3: assert 5*len(A)>2*n
    else: assert 3*len(A)>n
A=[(0,0),(1,0),(2,0),(0,1)]
assert (1,1) not in {((i*a[0]+(4-i)*b[0])%3,(i*a[1]+(4-i)*b[1])%3) for a,b in product(A,repeat=2) for i in range(5)}
assert 3*len(A)>9

def independent(n):
    left=set(range(n));A=set()
    while left:
        x=min(left); cycle=[]; y=x
        while y not in cycle:
            assert y in left
            cycle.append(y);left.remove(y);y=(-2*y)%n
        assert y==x
        A.update(cycle[:2*(len(cycle)//2):2])
    return A

primes=0
for p in range(7,3000):
    if p==11 or any(p%d==0 for d in range(2,isqrt(p)+1)): continue
    A=independent(p)
    assert 5*len(A)>2*p
    assert not any((-2*a)%p in A for a in A)
    primes+=1
# Exact small positive-group survey. For h>=n-1 ordinary sums of A containing
# zero stabilize; the pair sums are periodic modulo n thereafter. The
# all-length analytic proof in the manuscript does not need this survey.
cases=0
for n in [1,2,3,4,5,10]:
    for k in range(1,n+1):
        for h in range(1,max(2,2*n-1)):
            vals=[(len(full(n,h,(0,)+tail)),len(restricted(n,h,(0,)+tail))) for tail in combinations(range(1,n),k-1)]
            assert min(a for a,b in vals)==min(b for a,b in vals),(n,k,h)
            cases+=1
print("PASS",len(witnesses)+1,"explicit omissions,",primes,"prime cycles,",cases,"survivor size-length pairs")
