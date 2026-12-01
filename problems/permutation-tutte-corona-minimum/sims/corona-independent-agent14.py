"""Direct-event / positive Bernstein exact replay for Csikvari Conj. 7.4."""
from fractions import Fraction
from math import factorial, comb
from itertools import permutations

def positive_product(u, v, w):
    # (1+t)^D P(t/(1+t)), P=(4-z)^u(2-z)^v(2-z*z)^w.
    a = [1]
    for count, factor in ((u, (4, 3)), (v, (2, 1)), (w, (2, 4, 1))):
        for _ in range(count):
            b = [0] * (len(a) + len(factor) - 1)
            for i, x in enumerate(a):
                for j, y in enumerate(factor):
                    b[i+j] += x*y
            a = b
    return a

def integral(s, u, v, w):
    a = positive_product(u, v, w)
    D = len(a)-1
    weight = factorial(s)*factorial(D)
    num = a[0]*weight
    for j in range(1, D+1):
        weight, rem = divmod(weight*(s+j), D-j+1)
        assert rem == 0
        num += a[j]*weight
    return Fraction(num, factorial(s+D+1))

def axis(p, q):
    assert p >= 0 and q >= 0 and p+q > 0
    ans = Fraction(0)
    if p:
        ans += p*integral(p+q-1, q, p, q)
    if q:
        ans += 2*q*integral(p+q-1, q-1, p+1, q)
    ans += (p+2*q)*sum(Fraction(comb(q,j)*2**(q-j), 2*p+2*q+2*j)
                       for j in range(q+1))
    ans -= 3**q
    return ans/4**q

def brute(p,q):
    c=p+q; n=2*p+4*q
    A=set(range(c)); B=set(range(c,2*c)); adj=[set() for _ in range(n)]
    def edge(i,j): adj[i].add(j);adj[j].add(i)
    for a in range(c):
        for b in range(c,2*c):edge(a,b)
    for i in range(p,c):
        u=2*c+i-p; v=2*c+q+i-p
        edge(i,u);edge(i+c,v);B.add(u);A.add(v)
    out=0
    for perm in permutations(range(n)):
        seen=set(); weight=1
        for i in perm:
            if not adj[i]&seen:
                if i in B:weight=0;break
                weight*=2
            seen.add(i)
        out+=weight
    return Fraction(out,factorial(n))

if __name__ == '__main__':
    for p,q in ((1,0),(0,1),(2,0),(1,1),(0,2),(2,1)):
        a,b=axis(p,q),brute(p,q)
        assert a==b
        print('brute',p,q,a,flush=True)
    for k in (1043,1044):
        rat=axis(2,k-1)/axis(0,k)
        scale=10**12
        lo=rat.numerator*scale//rat.denominator
        assert Fraction(lo,scale)<=rat<Fraction(lo+1,scale)
        print(k,lo,lo+1,'/ 10^12',flush=True)
        if k==1043:assert rat>1
        if k==1044:assert rat<1
