"""Exact arithmetic certificate for the repeated-exception torsion bound (Q12).
Run with Python 3; no dependencies. Does not enumerate bases or prove Q12.
"""
from functools import lru_cache
from math import comb, gcd, isqrt


def primes_upto(n):
    isprime = bytearray(b'\x01')*(n+1)
    isprime[:2] = b'\x00\x00'
    for p in range(2, isqrt(n)+1):
        if isprime[p]:
            isprime[p*p:n+1:p] = b'\x00'*((n-p*p)//p+1)
    return [p for p in range(2,n+1) if isprime[p]]


PRIMES = primes_upto(5000)

def factors(n):
    out = []
    for p in PRIMES:
        if p*p > n:
            break
        if n%p == 0:
            e = 0
            while n%p == 0:
                n //= p
                e += 1
            out.append((p,e))
    if n > 1:
        out.append((n,1))
    return out


def vfact(n,q):
    a=0
    while n:
        n//=q
        a+=n
    return a


def binom_factors(m,r):
    return [(q,v) for q in PRIMES if q<=m
            if (v:=vfact(m,q)-vfact(r,q)-vfact(m-r,q))]


@lru_cache(None)
def log_table(p):
    n=p-1
    ps=[q for q,e in factors(n)]
    g=next(g for g in range(2,p) if all(pow(g,n//q,p)!=1 for q in ps))
    logs={pow(g,i,p):i for i in range(n)}
    assert len(logs)==n
    return logs


def polynomial_gcd_degree(n,coeffs,q):
    a=[0]*(max(coeffs)+1)
    for k,w in coeffs.items():
        a[k]=w%q
    b=[q-1]+[0]*(n-1)+[1]
    def trim(v):
        while v and v[-1]==0:
            v.pop()
    trim(a)
    while a:
        inv=pow(a[-1],-1,q)
        nz=[(i,x) for i,x in enumerate(a) if x]
        while len(b)>=len(a):
            c=b[-1]*inv%q
            off=len(b)-len(a)
            if c:
                for i,x in nz:
                    b[off+i]=(b[off+i]-c*x)%q
            trim(b)
        a,b=b,a
    return len(b)-1


def nr2(p,r):
    # k=j+1,...,p-2, using incremental powers for exact finite differences.
    a,b,c=r*r%p,(r-1)**2%p,(r-2)**2%p
    for k in range(3,p-1):
        if (a-2*b+c)%p==0:
            return False
        a,b,c=a*r%p,b*(r-1)%p,c*(r-2)%p
    return True


def repeated_exception_bound(p,r,c,j):
    m=c*p+j
    n=p-1
    logs=log_table(p)
    u=[logs[r-l] for l in range(j+1)]
    d=gcd(n,*(v-u[0] for v in u[1:]))
    L=n//d
    coeffs={v:(-1)**l*comb(j,l) for l,v in enumerate(u)}
    bad=1
    badqs=[]
    fac=binom_factors(m,r)
    assert dict(fac)[p]==1
    for q,v in fac:
        if q==p:
            continue
        deg=polynomial_gcd_degree(n,coeffs,q)
        assert deg>=d
        if deg!=d:
            bad*=q**v
            badqs.append((q,v,deg))
    a,b=divmod(r,c)
    t,w=divmod(a,d)
    assert t+(w>0)<=L
    ways=comb(L,t)**(d-w)*comb(L,t+1)**w if w else comb(L,t)**d
    return ways>p*bad,d,bad,ways,badqs


def main():
    count=0
    failed=0
    by_c={}
    max_bad=0
    first=None
    max_record=None
    for p in (q for q in PRIMES if 223<=q<=251):
        for c in range(2,7):
            m=c*p+2
            if c+2>=p or 4*m>=p*(p-2):
                continue
            for r in range(220,p):
                # Explicit hypotheses of preceding rigidity and distinct-exception collision.
                if m<2*r or m>=110*r or max(q for q,e in factors(m))>r:
                    continue
                if not (4*c<=r and p>44 and nr2(p,r)):
                    continue
                ok,d,bad,ways,badqs=repeated_exception_bound(p,r,c,2)
                if not ok:
                    failed+=1
                    print('not excluded',m,r,p,c,d,bad,ways)
                    continue
                count+=1
                by_c[c]=by_c.get(c,0)+1
                if first is None:
                    first=(m,r,p,c,d,bad,ways,badqs)
                if bad>max_bad:
                    max_bad=bad
                    max_record=(m,r,p,c,d,bad,ways,badqs)
    print('fully excluded',count,'by c',by_c,'not excluded',failed)
    print('first',first)
    print('max residual',max_record)
    assert count>0

if __name__=='__main__':
    main()
