"""Exact scalar checks for the all-order Sokal Conjecture 1.4 proof.
No external dependencies. Finite checks do not substitute for the proof.
"""
from fractions import Fraction
from math import comb


def mul(a, b, N):
    return [sum(a[k] * b[n-k] for k in range(n+1)) for n in range(N+1)]


def xi_prefix(N):
    a = [1] + [0]*N
    for _ in range(N):
        p = [1] + [0]*N
        out = p.copy()
        for j in range(1, N+2):
            v = j*(j-1)//2
            if v > N:
                break
            p = mul(p,a,N)
            if j >= 2:
                for n in range(v,N+1):
                    out[n] += (-1)**j * p[n-v]
        a = out
    return a


def euler_exponents(a):
    b = [0]
    c = [0]
    for n in range(1,len(a)):
        b.append(n*a[n] - sum(b[k]*a[n-k] for k in range(1,n)))
        num = b[n] - sum(k*c[k] for k in range(1,n) if n%k==0)
        q,r = divmod(num,n)
        assert r == 0
        c.append(q)
    return c


def mobius(n):
    sign=1
    p=2
    while p*p <= n:
        if n%p == 0:
            sign=-sign
            n//=p
            if n%p == 0:
                return 0
        p+=1
    return -sign if n>1 else sign


def primitive_binary(n):
    num=sum(mobius(d)*2**(n//d) for d in range(1,n+1) if n%d==0)
    q,r=divmod(num,n)
    assert r == 0
    return q


def fourth(a,n):
    return sum((-1)**j*comb(4,j)*a[n-j] for j in range(5))


def correction_ratio(n):
    return sum(Fraction(comb(4,j)*(1+(n-j)//d), (n+1)*2**(n-(n-j)//d))
               for d in range(2,n+1) for j in range(5) if (n-j)%d==0)


def main():
    a=xi_prefix(12)
    c=euler_exponents(a)
    assert c == [0,1,1,2,4,10,23,61,157,426,1163,3253,9172]
    assert all(fourth(c,n)>=0 for n in range(5,13))
    p=[0]+[primitive_binary(n) for n in range(1,28)]
    assert all(fourth(p,n)>=0 for n in range(13,28))
    assert all(correction_ratio(n)<1 for n in range(5,20))
    print('xi prefix:',a)
    print('Euler exponents:',c[1:])
    print('fourth differences n=5..12:',[fourth(c,n) for n in range(5,13)])
    print('binary fourth differences n=13..27:',[fourth(p,n) for n in range(13,28)])
    print('correction bound n=5..19:',[str(correction_ratio(n)) for n in range(5,20)])
    print('PASS: all finite scalar checks')


if __name__ == '__main__':
    main()
