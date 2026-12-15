"""Exact all-length s=2 log-concavity: bounded edge polynomial certificate.
Analytic interior and proof of the degree bound are in the manuscript.
"""
from fractions import Fraction as F
from itertools import product

from math import comb

def mu(n):
    s=1;p=2
    while p*p<=n:
        if n%p==0:
            n//=p;s=-s
            if n%p==0:return 0
        p+=1
    return -s if n>1 else s

def single(r):
    a=[0]*(r+1)
    for d in range(1,r+1):
        if r%d:continue
        m=mu(d)
        if not m:continue
        for k in range(0,r+1,d):a[k]+=m*(-1)**(k+k//d)*comb(r//d,k//d)
    assert all(x%r==0 and x>=0 for x in a)
    return [x//r for x in a]

def row_factors(r,S):
    # F_s is coefficient z^s of super-symmetric power (not yet divided by 1+t).
    # Logarithmic derivative recurrence, each j contributes a parity-twisted sparse shift.
    a=single(r)
    F=[[1]];rows=[None]
    for s in range(1,S+1):
        f=[0]*(r*s+1)
        for j in range(1,s+1):
            prev=F[s-j]
            for k,c in enumerate(a):
                if not c:continue
                if j%2==0 and k%2:c=-c
                off=j*k
                for i,x in enumerate(prev):
                    if x:f[i+off]+=c*x
        assert all(x>=0 and x%s==0 for x in f)
        f=[x//s for x in f]
        F.append(f)
        q=[f[0]]
        for x in f[1:]:q.append(x-q[-1])
        assert q[-1]==0 and all(x>=0 for x in q)
        rows.append(q[:-1])
    return rows

def check(a):
    down=False;lc=None;uni=None
    for i in range(1,len(a)):
        if a[i]<a[i-1]:down=True
        if a[i]>a[i-1] and down and uni is None:uni=i
        if 0<i<len(a)-1 and a[i]*a[i]<a[i-1]*a[i+1] and lc is None:lc=i
    return uni,lc


R=256
H=13
PRIMES=(3,5,7,11,13)

def binom_q(x,k):
    z=F(1)
    for i in range(k): z=z*(x-i)/(i+1)
    return z

def edge_row(r,primes,upper,eta):
    # r times one-cycle coefficients on the selected edge, extended
    # polynomially for any integer r in a formal divisibility pattern.
    divisors=[(1,1)]
    for p in (2,)+primes:
        divisors += [(d*p,-m) for d,m in divisors if d*p<=H]
    v=[]
    for j in range(H+1):
        x=F(comb(r-1,j)-(-1)**j)
        for d,mu in divisors:
            if d==1 or d>j:continue
            q=j//d
            sign=eta if upper and d%2==0 else 1
            x+=mu*sign*((-1)**(j+q)*binom_q(F(r,d)-1,q)-(-1)**j)
        v.append(x)
    conv=[sum(v[j]*v[k-j] for j in range(k+1)) for k in range(H+1)]
    return [conv[k]+(conv[k-1] if k else 0)+r*(-1)**(k//2+k%2)*v[k//2] for k in range(H+1)]

def newton(values):
    while values:
        yield values[0]
        values=[b-a for a,b in zip(values,values[1:])]

def edge_certificate():
    total=0;min_const=None
    for bits in product([0,1],repeat=len(PRIMES)):
        ps=tuple(p for p,b in zip(PRIMES,bits) if b)
        for upper,eta in [(False,1),(True,1),(True,-1)]:
            rows=[edge_row(R+x,ps,upper,eta) for x in range(2*H+1)]
            assert all(all(a[k]==0 for k in range(3)) for a in rows)
            for k in range(3,H+1):
                ds=list(newton([a[k] for a in rows[:k+1]]))
                if ds[0]<=0 or min(ds)<0:
                    print('COEFF FAIL',ps,upper,eta,k,ds);return False
                total+=len(ds)
            for k in range(3,H):
                ds=list(newton([a[k]**2-a[k-1]*a[k+1] for a in rows[:2*k+1]]))
                if ds[0]<=0 or min(ds)<0:
                    print('DET FAIL',ps,upper,eta,k,ds);return False
                min_const=ds[0] if min_const is None else min(min_const,ds[0])
                total+=len(ds)
    print('EDGE NEWTON PASS',total,'min determinant constant',min_const,flush=True)
    return True

def finite_certificate():
    count=0
    for r in range(2,R,2):
        if r==6:continue
        a=row_factors(r,2)[2]
        u,l=check(a)
        assert u is None and l is None,(r,u,l)
        count+=len(a)-2
    print('FINITE PASS',count,flush=True)

if __name__=='__main__':
    assert edge_certificate()
    finite_certificate()
