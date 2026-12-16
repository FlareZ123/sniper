from math import gcd

def divisors(n):
    ds=[]; i=1
    while i*i<=n:
        if n%i==0:
            ds.append(i)
            if i*i!=n:ds.append(n//i)
        i+=1
    return sorted(ds)

def val(n,q):
    v=0
    while n%q==0:
        v+=1;n//=q
    return v

def factors(n):
    out=[];q=2
    while q*q<=n:
        if n%q==0:
            out.append(q)
            while n%q==0:n//=q
        q+=1
    if n>1:out.append(n)
    return out

def minimum(p,k,m,d,primes=None):
    if d==3:return (1 if p%3==1 else 2)*3**val(k*m,3)
    o=next(j for j in range(1,3*k+1) if pow(p,j,d)==1)
    assert o%3==0
    ell=o//3;v=p**(2*ell)+p**ell+1
    a=ell
    for q in (factors(d) if primes is None else [q for q in primes if d%q==0]):
        a*=q**max(0,val(m,q)+val(d,q)-val(v,q))
    return a

def admissible(p,k,m,a,d):
    g=gcd(a,k); r=m*g//a
    if k//g%3==0:return False
    v=p**(2*g)+p**g+1
    return v//gcd(v,r)%d==0

def embedded_order(p,k,m,a,d):
    # Compute independently inside multiplicative group of the full E=GF(p^(3k)).
    g=gcd(a,k);r=m*g//a
    W=p**(3*k)-1;v=p**(2*k)+p**k+1
    stride=W//(p**(3*g)-1)
    order=v//gcd(v,stride*r)
    return order%d==0

if __name__=='__main__':
    n=npar=0
    for p in (3,5,7,11,13,17,19,31):
        for k in (1,2,3,4,5,6,9):
            v=p**(2*k)+p**k+1
            from sympy import divisors as sd, factorint
            ds=sd(v)[1:]
            primes=list(factorint(v))
            for m in (3,5,7,9,13,15,21,27,45,57,63,91,117):
                As=divisors(k*m)
                for d in ds:
                    amin=minimum(p,k,m,d,primes)
                    assert k*m%amin==0
                    npar+=1
                    for a in As:
                        got=embedded_order(p,k,m,a,d)
                        assert got==admissible(p,k,m,a,d)==(a%amin==0),(p,k,m,a,d,amin)
                        n+=1
    print(npar,'monodromy-order cases;',n,'subfield tests PASS')
    for p,k,m,d in [(3,2,3,91),(3,2,7,91),(7,1,3,3),(7,3,3,3),(7,7,7,57),(3,4,7,91)]:
        v=p**(2*k)+p**k+1
        if v%d==0:print(p,k,m,d,minimum(p,k,m,d))
