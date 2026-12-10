"""Exact polynomial renewal-coefficient diagnostics for all-order rigidity."""
from fractions import Fraction as Q
from itertools import product
from math import comb, factorial
from functools import lru_cache
import random

def ud(C):
    C=set(C); S={y[len(x):] for x in C for y in C if x!=y and y.startswith(x)};seen=set()
    while S:
        if '' in S or S&C:return False
        key=frozenset(S)
        if key in seen:return True
        seen.add(key)
        S={x[len(y):] for x in S for y in C if x.startswith(y)}|{y[len(x):] for x in S for y in C if y.startswith(x)}
    return True

def mass(w,p):return p**w.count('a')*(1-p)**w.count('b')

def check(C,p,m=4):
    K=max(map(len,C));N=2*K+1
    weight=[mass(w,p) for w in C];Fp=sum(weight,Q(0));theta=[w/Fp for w in weight]
    ell=sum((x*len(w) for x,w in zip(theta,C)),Q(0));q=1-p
    zero=(Q(0),)*(m+1);one=(Q(1),)+zero[1:]
    def add(a,b):return tuple(x+y for x,y in zip(a,b))
    def sub(a,b):return tuple(x-y for x,y in zip(a,b))
    def scale(a,c):return tuple(c*x for x in a)
    def mul(a,b):return tuple(sum((a[j]*b[i-j] for j in range(i+1)),Q(0)) for i in range(m+1))
    @lru_cache(None)
    def lam(a,b):
        return tuple(sum((Q(comb(a,j)*comb(b,i-j))*(-1)**(i-j)/p**j/q**(i-j)
                          for j in range(max(0,i-b),min(i,a)+1)),Q(0)) for i in range(m+1))
    def L(w):return lam(w.count('a'),w.count('b'))
    f=[zero]*(K+1);W=[zero]*(K+1);U=[zero]*(K+1);V=[zero]*(K+1)
    for w,x in zip(C,theta):
        k=len(w);f[k]=add(f[k],scale(L(w),x))
        for j in range(1,k+1):
            W[j]=add(W[j],scale(L(w[:j]),x))
            V[j]=add(V[j],scale(L(w[-j:]),x/ell))
            for i in range(k-j+1):U[j]=add(U[j],scale(L(w[i:i+j]),x/ell))
    B=[zero];Z=[zero];checks=0
    for n in range(1,N+1):
        b=zero;z=zero
        for w,x in zip(C,theta):
            b=add(b,scale(mul(L(w[:n]),B[n-len(w)] if n>len(w) else one),x))
            for j in range(len(w)):
                z=add(z,scale(mul(L(w[j:j+n]),B[n-len(w)+j] if n>len(w)-j else one),x/ell))
        B.append(b);Z.append(z)
        rhs=U[n] if n<=K else zero
        lhs=Z[n]
        for j in range(1,min(K,n-1)+1):
            lhs=sub(lhs,mul(f[j],Z[n-j]))
            rhs=add(rhs,mul(V[j],W[n-j]) if n-j<=K else zero)
            if n-j<=K:rhs=sub(rhs,mul(f[j],U[n-j]))
        assert lhs==rhs
        checks+=m+1
    assert lhs==zero
    total=zero
    for v in f:total=add(total,v)
    err=tuple(sub(Z[n],one) for n in range(1,N+1))
    cross=zero
    for j in range(1,K+1):cross=add(cross,mul(f[j],err[N-j-1]))
    assert sub(one,total)==sub(cross,err[N-1])
    if Fp>=Q(1,2) and ud(C):
        delta=1-Fp;kappa=1/min(p,q)
        for d in range(1,m+1):
            deriv=Fp*total[d]*factorial(d)
            assert deriv**2 <= 4**(d+1)*kappa**(2*d)*N**(2*d+1)*delta
            const=2**(d+4)*factorial(d)
            assert deriv**2 <= 2*const**2*kappa**(2*d)*(N**(d+2)*delta+N**(2*d+2)*delta**2)
    return checks

def main():
    rng=random.Random(420335)
    pool=[''.join(x) for k in range(1,5) for x in product('ab',repeat=k)]
    cases=0;cells=0;uds=0
    for _ in range(180):
        C=rng.sample(pool,rng.randint(1,6));p=rng.choice([Q(1,3),Q(1,2),Q(2,3)])
        cells+=check(C,p);cases+=1;uds+=ud(C)
    for K in range(2,13):
        C=['a'*i+'b' for i in range(1,K)]+['b'*i+'a' for i in range(1,K)]
        for p in (Q(1,3),Q(2,3)):
            cells+=check(C,p);cases+=1;uds+=1
    for C in [['a','b'],['aa','ab','b'],['aa','ab','ba','bb']]:
        cells+=check(C,Q(2,3));cases+=1;uds+=1
    print('Exact convolution Taylor-coefficient diagnostics:',cells,'across',cases,'codes;',uds,'UD; squared derivative bounds passed when F>=1/2')
if __name__=='__main__':main()
