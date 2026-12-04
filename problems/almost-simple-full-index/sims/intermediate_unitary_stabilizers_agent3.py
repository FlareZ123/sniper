"""Finite arithmetic regression for powered signed-orbit witnesses and residue gates.

Does not enumerate unitary groups; the accompanying unbounded proof is decisive.
"""
from math import gcd


def prime_divisors(n):
    p = 2
    while p*p <= n:
        if n % p == 0:
            yield p
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        yield n


def divisors(n):
    return [d for d in range(1, n+1) if n % d == 0]


def valuation(n, p):
    v = 0
    while n % p == 0:
        n //= p
        v += 1
    return v


def run():
    power, odd_field, involution, in_psu, exact, residue = (0,)*6
    for r in (2,3,5,7,11,13,17,19):
        for f in range(1,13):
            q=r**f
            for e in range(2,31):
                M=q**e-(-1)**e
                T=M//(q+1)
                for z in divisors(gcd(T,q+1)):
                    V=T//z
                    W={pow(-q,i,V) for i in range(e)} if V>1 else {0}
                    if (q>=8 or q>=3 and e>=3 and e%2 or q>=7 and e>=4 and e%2==0):
                        assert len(W)==e,(q,e,z,V)
                        power+=1
                    for p in prime_divisors(f):
                        if p==2:
                            continue
                        u=r**(f//p)
                        assert pow(u,2,V) not in W,(q,e,z,p,V)
                        odd_field+=1
                    if e>=3 and e%2 and not (q==2 and e==3):
                        assert V>2 and q%V not in W,(q,e,z,V)
                        involution+=1
            for n in range(3,31):
                if (n,q)==(3,2):
                    continue
                for p in prime_divisors(n):
                    a=valuation(n,p)
                    if n!=p**a or (q+1)%p or (2*f)%p:
                        continue
                    h=valuation(q+1,p)
                    d=gcd(n,q+1)
                    if (p==2 and h>a) or (p!=2 and h>=a):
                        T=(q**n-(-1)**n)//(q+1)
                        V=T//gcd(T,d)
                        W={pow(-q,i,V) for i in range(n)}
                        assert len(W)==n and valuation(T,p)==valuation(d,p),(q,n,p,d)
                        if p==2:
                            assert q%V not in W,(q,n,p,d)
                        else:
                            assert pow(r**(f//p),2,V) not in W,(q,n,p,d)
                    else:
                        M=q**(n-1)-(-1)**(n-1)
                        assert valuation(M,p)==valuation(d,p),(q,n,p,d)
                    in_psu+=1
                    for c in divisors(d):
                        if (d//c)%p:
                            continue
                        if p!=2:
                            assert (n//p)%c==0
                            T=(q**p+1)//(q+1)
                            assert valuation(T,p)==1
                        else:
                            if q%4==1:
                                assert (q**(n-1)+1)%4==2
                            else:
                                assert (2*f)%4==2
                        exact+=1
                if q%2 and n%2==0:
                    for u in range(3):
                        for v in range(3):
                            # lambda norm -1, t trace zero, det B square
                            k=(q-1)//2+u*(q-1)
                            l=(q+1)//2+v*(q+1)
                            for b in range(3):
                                j=(-n*l//(q+1)-2*b)%(q-1)
                                assert (n*k//(q-1)+j)%2==0,(q,n,k,l,j)
                                residue+=1
    print(f"PASS powers={power} odd_field={odd_field} involution={involution} PSU_exclusion={in_psu} exact={exact} graph_residue={residue}")


if __name__=='__main__':
    run()
