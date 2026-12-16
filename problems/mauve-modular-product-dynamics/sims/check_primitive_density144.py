from fractions import Fraction
from itertools import product

def local(p, k, n=4):
    m = p**k
    val = [k if x == 0 else next(j for j in range(k+1)
           if x % p**(j+1)) for x in range(m)]
    count = 0
    for a in product(range(m), repeat=n):
        if any(a[i] % p == a[(i+1)%n] % p == 0 for i in range(n)):
            continue
        c = [val[(a[i]+a[(i+1)%n]) % m] for i in range(n)]
        v = max(c)
        if not v:
            count += 1
            continue
        i = c.index(v)
        q = p**v
        lam = a[(i+2)%n] * pow(a[i]*a[(i+1)%n], -1, q) % q
        if all((lam*a[i]*a[(i+1)%n]-a[(i+2)%n]) % p**c[i] == 0
               for i in range(n)):
            count += 1
    return Fraction(count,m**n)

def limit(p):
    if p == 2:
        return Fraction(143,896)
    R = 2 if p % 3 == 1 else 0
    return (Fraction((p-1)*(p**3+p**2-9*p+8)) +
            (4+2*R)*(p-1)*Fraction(p*(p**2-1),p**3-1))/p**4

if __name__ == '__main__':
    for p,kmax in [(2,5),(3,3),(5,2),(7,1),(11,1),(13,1)]:
        target = limit(p)
        for k in range(1,kmax+1):
            v = local(p,k)
            error = v-target
            print(p,k,v,target,error,flush=True)
            assert 0 <= error <= Fraction(6,p**(2*k+2))
