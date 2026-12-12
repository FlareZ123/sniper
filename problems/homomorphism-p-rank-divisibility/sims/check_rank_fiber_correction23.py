"""Check quotient-image rank fibers and Heisenberg baseline/central-polynomial separation."""
from itertools import product
from math import prod

def gauss(n,r,p):
    if n<0 or r<0 or r>n:return 0
    a=prod(p**(n-i)-1 for i in range(r));b=prod(p**(r-i)-1 for i in range(r));assert a%b==0
    return a//b

def GL(n,p):return prod(p**n-p**i for i in range(n))

def encode(x,p):return sum(a*p**i for i,a in enumerate(x))

def decode(x,n,p):
    r=[]
    for _ in range(n):r.append(x%p);x//=p
    return tuple(r)

def spaces(n,j,p):
    from itertools import combinations
    for piv in combinations(range(n),j):
        places=[(i,k) for i in range(j) for k in range(piv[i]+1,n) if k not in piv]
        for vals in product(range(p),repeat=len(places)):
            mat=[[int(k==piv[i]) for k in range(n)] for i in range(j)]
            for (i,k),v in zip(places,vals):mat[i][k]=v
            yield frozenset(tuple(sum(c[i]*mat[i][k] for i in range(j))%p for k in range(n)) for c in product(range(p),repeat=j))

def dim(U,p):
    a=len(U);d=0
    while a>1:
        assert a%p==0;a//=p;d+=1
    return d

def commuting(U,p,heis):
    if not heis:return True
    v={x[:2] for x in U};return len(v)<=p

from collections import Counter
checks=0
for p,n,k,m,heis,J in [(2,2,1,3,False,3),(3,3,1,2,True,3),(3,2,1,2,False,3)]:
    old=[]
    for r in range(J+1):
        for U in spaces(n,r,p):
            if commuting(U,p,heis):old.append((r,dim({x for x in U if all(a==0 for a in x[:n-k])},p)))
    for j in range(1,J+1):
        actual=Counter()
        for U in spaces(n+m,j,p):
            if not commuting(U,p,heis):continue
            S0={x[:n] for x in U};r=dim(S0,p)
            rk=dim({x for x in S0 if all(a==0 for a in x[:n-k])},p)
            img={x[:n-k]+x[n:] for x in U};i=dim(img,p)
            C={x[n-k:] for x in img if all(a==0 for a in x[:n-k])}
            c=dim(C,p);b=j-i
            for s in range(min(c,J)+1):
                T=set(product(range(p),repeat=s));T={x+(0,)*(m-s) for x in T}
                if T<=C:actual[r,rk,b,s]+=1
            checks+=1
        expect=Counter()
        for r,rk in old:
            a=j-r
            if not 0<=a<=m:continue
            for b in range(rk+1):
                c=a+rk-b
                if c>m:continue
                for s in range(c+1):
                    v=gauss(m-s,c-s,p)*gauss(c,a,p)*gauss(rk,b,p)*GL(rk-b,p)*p**((r-rk)*(m-a))
                    expect[r,rk,b,s]+=v
        assert actual==expect,(p,j,actual,expect)
print('elementary subgroups checked',checks)

from math import isqrt
v=w=9
for ell in range(5,3000):
    if any(ell%d==0 for d in range(2,isqrt(ell)+1)):continue
    def Q(x):return (1+v**3*(x-1))%ell
    def B(x):return (Q(x)+(x-1)*(1+3*w)*(3*v*v+(x-3)*v**3))%ell
    assert B(3)==15067%ell
    x=(1-pow(v**3,-1,ell))%ell
    if B(x)==0:assert ell in (7,19),(ell,x)
    t=3%ell;o=1
    while t!=1:t=t*3%ell;o+=1
    s=o
    while s%3==0:s//=3
    if s==1:
        assert B(x)!=0 or Q(x)!=0
        if ell!=13:assert B(3)!=0
print('Heisenberg simultaneous-root exclusion PASS')
