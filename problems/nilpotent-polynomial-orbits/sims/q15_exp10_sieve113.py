#!/usr/bin/env python3
"""Exact exponent-ten reduction and third parameter eliminant, Agent 113.
Python 3 + SymPy. Run without -O. No factorization oracle is used."""
from collections import Counter
from math import gcd,prod,isqrt
from sympy import jacobi_symbol,integer_nthroot,cyclotomic_poly,resultant,symbols,Poly
WITNESSES={419:140581261,569:6821401,2459:199450441,2671:86512561,2851:3506401,3371:10845641,3571:3840541,4219:694361,5821:35728501,5851:99522601,6841:3985461216181,6871:12604421,7411:119881,7589:883199704586581,7741:5639741,8101:305101,8779:860381,8941:238681,9109:1853557009009921,9151:111641,9241:626819441,9461:1101981745481,11399:42114481,11551:3058172441,11971:17276221}
RESIDUAL=[11,349,571,601,881,1129,1291,1489,1531,1699,1709,1861,1889,1931,1949,2269,2281,2591,2659,3001,3041,3469,3989,4021,4211,4561,4799,5281,5441,5471,5651,5669,5749,6421,6581,7069,7151,7759,7829,8209,9311,9539,9929,10039,10069,10259,10271,10601,10861,11059,11161,11779]
def primes(n):
    v=bytearray(b'\x01')*(n+1);v[:2]=b'\x00\x00'
    for p in range(2,isqrt(n)+1):
        if v[p]:v[p*p::p]=b'\x00'*((n-p*p)//p+1)
    return [p for p in range(2,n+1) if v[p]]
def sieve():
    pmax=int(integer_nthroot(2**136-1,10)[0])
    assert pmax**10<2**136<=(pmax+1)**10
    small=[p for p in primes(100000) if p>2 and pow(57,(p-1)//2,p)==p-1]
    neg=[p for p in small if (p-1)//gcd(10,p-1)%2==0]
    cnt=Counter();res=[];used=set()
    for p in primes(pmax):
        if p<5:continue
        x=p**10
        assert x>=65536
        for sign in [1,-1]:
            a=sign*x;Q=abs(a-1);cnt['total']+=1
            if Q%9==0 or Q%361==0:cnt['ramified']+=1;continue
            fac=[p-1,p+1,p**4+p**3+p*p+p+1,p**4-p**3+p*p-p+1] if sign>0 else [p*p+1,p**8-p**6+p**4-p*p+1]
            assert prod(fac)==Q
            reject=False
            for w in fac:
                for ell in [2,3,19]:
                    while w%ell==0:w//=ell
                if w>1 and jacobi_symbol(57,w)==-1:
                    assert Q%w==0
                    reject=True;break
            if reject:cnt['jacobi']+=1;continue
            if any(Q%ell==0 for ell in (small if sign>0 else neg)):
                cnt['smallprime']+=1;continue
            if sign==-1 and p in WITNESSES:
                w=WITNESSES[p]
                assert w>1 and w%2 and Q%w==0 and jacobi_symbol(57,w)==-1
                cnt['additional']+=1;used.add(p);continue
            assert sign==-1
            cnt['residual']+=1;res.append(p)
    assert used==set(WITNESSES) and res==RESIDUAL
    assert cnt==Counter(total=2960,ramified=492,jacobi=1896,smallprime=495,additional=25,residual=52)
    print('EXACT SIEVE',pmax,dict(cnt))
def eliminant():
    A,U=symbols('A U')
    f=U*A*A*(A-1)+14*A*A+A-1
    expect=[2*(U-6),7*(U**6-43*U**5+1037*U**4-14939*U**3+126617*U**2-576269*U+1075873),U**6-43*U**5+1849*U**4-39719*U**3+493697*U**2-3241953*U+8782621]
    for n,e in zip([2,7,14],expect):
        assert Poly(resultant(cyclotomic_poly(n,A),f,A)-e,U).is_zero
    print('EXACT C ELIMINANT')
if __name__=='__main__':sieve();eliminant()
