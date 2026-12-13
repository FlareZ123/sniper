from fractions import Fraction as F
from random import Random
import math

def partitions(total, length, lo=0):
    if length==0:
        if total==0: yield ()
        return
    if length==1:
        if total>=lo: yield (total,)
        return
    for t in range(lo,total//length+1):
        for r in partitions(total-t,length-1,t): yield (t,)+r

def value(n,beta,a,b,s,ts):
    return s*(n-1)**a + 2**b*sum((2*t+1)*(s+2*t)**a for t in ts)

def exact_checks():
    cases=parts=0
    for n in range(4,28):
        for beta in range(1,n//2):
            d=n-2*beta
            for s in range(1,beta+1):
                T=beta-s
                for ts in partitions(T,s+d):
                    parts+=1
                    w=sum(F(2*t+1,s+2*t) for t in ts)
                    assert w>=F(n-s,beta)
                    assert (s==beta or w>F(n-s,beta))
                    for p in (1,2,3,5):
                        outside=sum(F(2*t+1,(s+2*t)**p) for t in ts)
                        assert outside>=F(n-s,beta**p)
                        for b in (1,3):
                            score=F(s,(n-1)**p)+2**b*outside
                            target=F(beta,(n-1)**p)+2**b*F(n-beta,beta**p)
                            assert (score==target) if s==beta else (score>target)
                            cases+=1
    return parts,cases

def U(n,beta,a,b,s):
    d=n-2*beta
    return s*(n-1)**a + 2**b*((2*beta-2*s+1)*(2*beta-s)**a+(d+s-1)*s**a)

def search(n,beta,a,b):
    if beta==1:return (1,)
    R=lambda s:U(n,beta,a,b,s)/a
    D=lambda s:R(s+1)-R(s)
    l,h=1,beta-1
    while l<h:
        mid=(l+h)//2
        if D(mid)<=D(mid+1):h=mid
        else:l=mid+1
    valley=l
    if D(valley)>=0:return (beta,)
    l,h=1,valley
    while l<h:
        mid=(l+h)//2
        if D(mid)<=0:h=mid
        else:l=mid+1
    return (l,beta)

def numerical_checks():
    rng=Random(5201)
    cases=0
    for _ in range(15000):
        n=rng.randrange(4,1200)
        beta=rng.randrange(1,n//2)
        a=rng.choice((-1,1))*rng.uniform(.002,.998)
        b=(-1 if a>0 else 1)*rng.uniform(.001,5)
        R=lambda s:U(n,beta,a,b,s)/a
        v=max(R(s) for s in range(1,beta+1))
        c=max(R(s) for s in search(n,beta,a,b))
        assert math.isclose(v,c,rel_tol=1e-12,abs_tol=1e-9),(n,beta,a,b,v,c)
        cases+=1
    return cases

if __name__=='__main__':
    print('exact',exact_checks())
    print('numerical log-search',numerical_checks())
