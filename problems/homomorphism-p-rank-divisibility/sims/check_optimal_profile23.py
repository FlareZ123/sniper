#!/usr/bin/env python3
"""Finite diagnostics only for the all-modulus optimal host classification."""
from itertools import product, combinations
from math import gcd, prod

def prime(n):
    return n >= 2 and all(n%d for d in range(2, int(n**0.5)+1))
def factors(n):
    return [p for p in range(2,n+1) if n%p == 0 and prime(p)]
def vp(n,p):
    v=0
    while n%p == 0: n//=p; v+=1
    return v
def geo(q,n): return (q**n-1)//(q-1)
def good(q,m):
    return all((q-1)%p==0 for p in factors(m)) and not (q%4==3 and m%8==0)

def check_arithmetic():
    cnt=0; cases=[0]*4
    for q in filter(prime,range(2,42)):
        D2=q*(q-1)**2*(q+1)
        for m in range(1,301):
            if gcd(q,m)>1: continue
            D=m//gcd(m,q-1)
            # Directly enumerate the cyclic subgroup, never assume LTE.
            powers={1%m}; z=q%m
            while z not in powers:
                powers.add(z); z=z*q%m
            rank1={(1+(q-1)*j)%m for j in range(m)}
            assert (powers==rank1)==good(q,m)
            if good(q,m):
                assert len({geo(q,n)%D for n in range(D)})==D
            # Exact number of profiles from independent Gaussian diagonals.
            diag=1; total=1; j=0
            while diag%m:
                j+=1
                diag=diag*q**(j-1)*(q**j-1)%m
                total*=m//gcd(m,diag)
            assert (total==len(powers))==(good(q,m) and D2%m==0)
            bucket=0 if (q-1)%m==0 else (1 if good(q,m) and D2%m==0 else (2 if good(q,m) else 3))
            cases[bucket]+=1; cnt+=1
    print('arithmetic',cnt,'trivial/cyclic/Heisenberg/Jordan',cases)

def check_filter(q,d,blocks):
    L=sum(blocks); X=q**d
    tags=[i for i,n in enumerate(blocks) for _ in range(n)]
    pairs=[(i,j) for i in range(L) for j in range(i+1,L) if tags[i]!=tags[j]]
    vectors=list(product(range(q),repeat=d)); count=0
    for cols in product(vectors,repeat=L):
        if all(all((cols[i][a]*cols[j][b]-cols[i][b]*cols[j][a])%q==0
                   for a,b in combinations(range(d),2)) for i,j in pairs):
            count+=1
    expected=1+geo(q,L)*(X-1)+sum(X**n-1-geo(q,n)*(X-1) for n in blocks)
    assert count==expected,(q,d,blocks,count,expected)
    print('literal cross-block maps',q,d,blocks,count)

def check_group(q):
    def mul(x,y):
        a,b,c=x; u,v,w=y
        return ((a+u)%q,(b+v)%q,(c+w+a*v)%q)
    group=list(product(range(q),repeat=3)); zero=(0,0,0)
    for x in group:
        y=zero
        for _ in range(q): y=mul(y,x)
        assert y==zero
        for y in group:
            assert (mul(x,y)==mul(y,x))==((x[0]*y[1]-y[0]*x[1])%q==0)
    print('literal group powers/commutation',q,len(group),len(group)**2)

if __name__=='__main__':
    check_arithmetic()
    for q,d,blocks in [(3,0,[2,1]),(3,1,[2,2,1]),(3,2,[1,1]),(3,2,[2,1]),(3,2,[2,2]),(3,2,[2,1,1]),(3,3,[1,1,1]),(5,2,[2,1]),(5,2,[1,1,1]),(7,2,[2,1])]:
        check_filter(q,d,blocks)
    for q in (3,5,7): check_group(q)
