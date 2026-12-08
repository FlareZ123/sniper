"""Exact scalar certificate for the prime-overlap classification and new examples.
No external libraries. The analytic proofs reduce a=2,3,4 to these constants;
this script checks the exhaustive integer-divisor census and prime certificates.
"""
from math import comb, gcd, factorial, isqrt, prod

# Full-order Lucas certificates: complete recursively certified factorization of p-1.
CERT = {
    3: (2, {2:1}), 5:(2,{2:2}), 7:(3,{2:1,3:1}),
    11:(2,{2:1,5:1}), 13:(2,{2:2,3:1}), 29:(2,{2:2,7:1}),
    59:(2,{2:1,29:1}), 241:(7,{2:4,3:1,5:1}), 641:(3,{2:7,5:1}),
    12049519:(6,{2:1,3:1,13:1,241:1,641:1}),
    2819587447:(5,{2:1,3:2,13:1,12049519:1}),
    40258069568267:(2,{2:1,11:2,59:1,2819587447:1}),
    322064556546137:(3,{2:3,40258069568267:1}),
    37:(2,{2:2,3:2}),
}

def prime_cert(p):
    if p == 2: return
    a, f = CERT[p]
    assert prod(q**e for q,e in f.items()) == p-1
    for q in f:
        prime_cert(q)
        assert pow(a,(p-1)//q,p) != 1
    assert pow(a,p-1,p) == 1

# Standard order argument: the order of a is p-1, so at least p-1
# nonzero residues are units; hence p is prime.
def B(m,j): return comb(m+j-1,j)
def divisors(n):
    ds=set()
    for d in range(1,isqrt(n)+1):
        if n%d==0: ds.update((d,n//d))
    return sorted(ds)
def constant(a,t,e):
    if e==0: return (a+3*t)*prod(range(t+1,t+a))
    if t==0: return 2*factorial(a) if e==1 else None
    L=factorial(a+t)*2**(t//2)
    return 2*(L//(a+t))+(1+e)*(L//t)
def nd(a,t,e,m):
    num=2*B(m,a+t)+B(m,t)+(e*B(m//2,t//2) if e else 0)
    den=m*B(m,t)
    return num,den

def census():
    rows=[]; tried=0
    for a in range(2,5):
        for t in range(a):
            for e in ([0,1,-1] if a%2 and t%2==0 else [0]):
                C=constant(a,t,e)
                if C is None: continue # analytically impossible t=0,e=-1
                for m in divisors(C):
                    if m<2*a+t or gcd(a,gcd(m,t))!=1:continue
                    if (e!=0)!=(gcd(m,2*a+t)%2==0):continue
                    tried+=1
                    num,den=nd(a,t,e,m)
                    p,rem=divmod(num,den)
                    if rem==0: rows.append((a,t,e,m,p))
    assert rows==[(2,1,0,5,3),(3,1,0,18,37),(4,1,0,21,241)]
    return rows,tried

def verify_example(a,t,e,m,p):
    prime_cert(p)
    q,n,k=a*p,m*p,(2*a+t)*p
    assert q<k<3*q and k<=n and gcd(q,gcd(n,k))==p
    assert (e!=0)==(gcd(m,2*a+t)%2==0)
    num,den=nd(a,t,e,m)
    assert num==p*den
    return q,n,k

if __name__=='__main__':
    rows,tried=census()
    print('PASS exhaustive a=2,3,4:',tried,'admissible integer divisor records, all integral p:',rows)
    for row in rows+[(11,6,0,377,322064556546137)]:
        print('PASS exact equality for every r:',verify_example(*row))
