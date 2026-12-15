#!/usr/bin/env python3
"""Exact group/coset and Mobius-prefix regressions for the conditional strip theorem.

This tests arbitrary synthetic H satisfying the eventual mod-4 table and odd/even
windows, not the actual overpartition sequence at unbounded arguments.
"""
from collections import Counter
from itertools import product
import random

P = [3,11,19,27]
Q = [5,13,21,29]
U = list(range(1,32,2))
K = {r for r in U if r%8 in (1,3)}
chi = lambda r: 1 if r%4==1 else -1

def groups():
    n=0
    for x,p,q in product(U,P,Q):
        c=[(x*pow(p,i,32)%32,(-1)**i) for i in range(8)]
        c2=[(r*q%32,s) for r,s in c]
        assert Counter(c+c2)==Counter((r,chi(x)*chi(r)) for r in U)
        assert {r for r,s in c}=={x*y%32 for y in K}
        n+=1
    return n

def ftable(rng):
    f=[rng.randrange(4) for _ in range(32)]
    f[1]=-sum(chi(r)*f[r] for r in U if r!=1)%4
    f[0]=-sum((-1)**(r//2)*f[r] for r in range(2,32,2))%4
    assert sum(chi(r)*f[r] for r in U)%4==0
    assert sum((-1)**(r//2)*f[r] for r in range(0,32,2))%4==0
    return f

def divisors(factors):
    for e in product(*(range(k+1) for p,k in factors)):
        d=1
        for (p,k),v in zip(factors,e): d*=p**v
        yield d, e

def mu_sub(factors,e):
    k=[a-b for (_,a),b in zip(factors,e)]
    if max(k,default=0)>1:return 0
    return (-1)**sum(k)

def G(H,fac):
    n=1
    for p,k in fac:n*=p**k
    val=0
    support=[p for p,k in fac if k]
    for s in product((0,1),repeat=len(support)):
        d=n
        for p,b in zip(support,s):
            if b:d//=p
        val+=(-1)**sum(s)*H(d)
    return val

def exact_slice(H,p,q,a,c,fac):
    return sum(G(H,[(p,a+2*j+1),(q,c),*fac]) for j in range(4))

def cumulative_slice(H,p,q,a,c,m):
    return sum(H(m*p**(a+2*j+1)*q**c)-H(m*p**(a+2*j)*q**c)
               -H(m*p**(a+2*j+1)*q**(c-1))+H(m*p**(a+2*j)*q**(c-1))
               for j in range(4))

def main():
    print('signed coset cases:',groups())
    rng=random.Random(136)
    n=0; tail=0; prefix=0; sharp=0
    for case in range(30):
        f=ftable(rng)
        threshold=rng.randrange(2,10000)
        # Arbitrary nonperiodic prefix (and H(1)=0).
        def H(t):return f[t%32] if t>=threshold else (t*t+3*t)%4
        bit=2*sum(f[r] for r in K)%4
        sharp+=bit==2
        for p,q in ((3,5),(11,13),(19,29),(43,37)):
            other=[r for r in (3,5,7,11,13,17,19,23,29,31,37,43,47) if r not in (p,q)]
            for a,c in product(range(4),range(1,4)):
                for fac in ([],[(other[0],1)],[(other[1],3)],[(other[2],1),(other[3],2)],[(other[-1],1),(other[-2],1)]):
                    m=1
                    for r,e in fac:m*=r**e
                    base=p**a*q**(c-1)
                    A=lambda d:cumulative_slice(H,p,q,a,c,d)
                    s=exact_slice(H,p,q,a,c,fac)
                    corr=sum(mu_sub(fac,e)*(A(d)-bit) for d,e in divisors(fac) if d*base<threshold)
                    want=(bit*(m==1)+corr)%4
                    assert s%4==want,(p,q,a,c,fac,s,want)
                    n+=1
                    if all(d*base>=threshold for d,e in divisors(fac) if mu_sub(fac,e)):
                        assert s%4==bit*(m==1)
                        tail+=1
                    else:prefix+=1
    print('exact cofactor/prefix cases:',n,'uniform-tail:',tail,'prefix-corrected:',prefix,'nonzero K tables:',sharp)
    # The unweighted mod4 value 2 is allowed by BOTH formal windows.
    f=[0]*32; f[1]=1;f[5]=3
    assert sum(chi(r)*f[r] for r in U)%4==0
    assert sum((-1)**(r//2)*f[r] for r in range(0,32,2))%4==0
    assert 2*sum(f[r] for r in K)%4==2
    for p,q in ((3,5),(11,13),(19,29)):
        assert exact_slice(lambda t:f[t%32],p,q,1,1,[])%4==2
    i3=(2**3-2)//3; i15=(2**15-2**5-2**3+2)//15
    assert (i3,i15)==(2,2182)
    assert (2*i3+2*i15)%8==0 and (2*i3+i15)%8==2
    print('Sharpness and exceptional Deuring-prefix cancellation PASS')
    print('All checks passed')

if __name__=='__main__':main()
