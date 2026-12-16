"""Exact diagnostics for A30 cyclic Ramanujan contrast proof; not proof premises."""
from math import comb, gcd, isqrt
from fractions import Fraction
from functools import lru_cache


def choose(n,k):
    return comb(n,k) if 0<=k<=n else 0

@lru_cache(None)
def divisors(n):
    return tuple(i for i in range(1,n+1) if n%i==0)

@lru_cache(None)
def mobius(n):
    if n==1: return 1
    p=next(d for d in divisors(n) if d>1)
    return 0 if n%(p*p)==0 else -mobius(n//p)

@lru_cache(None)
def ram(n,t):
    return sum(mobius(n//d)*d for d in divisors(n) if t%d==0)


def isprime(n):
    return n>=2 and all(n%d for d in range(2,isqrt(n)+1))


def prime_power(n,p):
    P=1
    while n%p==0: P*=p; n//=p
    return P,n


def triangle(q,p,r,t,e):
    P=sum((t-i*e)%q<=r-i for i in range(1,r+1) if i%p)
    W=sum((t-i*e)%q<=q+r-i for i in range(r+1,q) if i%p)
    return P,W


def prime_geometry():
    N=0; C=0
    for p in (v for v in range(5,54) if isprime(v)):
        for r in range(p):
            for t in range(p):
                PW=[triangle(p,p,r,t,e) for e in range(p)]
                P=[v[0] for v in PW]; W=[v[1] for v in PW]
                F=[a+b for a,b in PW]
                assert len(set(F[2:]))==1
                if r<=p-2:
                    s=p-2-r
                    for e in (0,1,2,p-1):
                        assert W[e]==p-r-1-triangle(p,p,s,p-1-t,e)[0]
                        C+=1
                for z in (Fraction(1),Fraction(7,6),Fraction(3),Fraction(11)):
                    V=[z*a-b for a,b in PW]
                    if r==p-1 and t==(p-1)//2:
                        assert len(set(V))==1
                    else:
                        assert max(V)-min(V)>=1, (p,r,t,z,V)
                    N+=1
    return N,C


def digit_geometry():
    N=0
    for p,q in ((5,25),(5,125),(7,49),(7,343),(11,121),(13,169),(17,289)):
        h=q//p
        for c in range(1,p+1):
            r=c*h-1
            for ell in range(p):
                t=((2*ell+1)*h-1)//2
                if c<p:
                    E=[(C*h+1)//2 for C in range(1,2*p,2)]
                    P=[triangle(q,p,r,t,e)[0] for e in E]
                    F=[sum(triangle(q,p,r,t,e)) for e in E]
                    assert len(set(F))==1
                    D=sum(min(d,2*c-d) for d in range(1,2*c) if d%p==(2*ell+1)%p)
                    assert 2*p*(p*P[(p-1)//2]-sum(P))==(p-1)*h*(p*D-c*c)
                    assert max(P)>min(P)
                else:
                    assert triangle(q,p,r,t,0)[0]-triangle(q,p,r,t,h)[0]==h*((p-1)//2-ell)
                N+=1
    return N


def coefficients(n,p,q,k,b,t):
    P,H=prime_power(n,p); F=P//q; m=n//q
    assert b%P==1
    C=[0]*q
    for f in divisors(F):
        for d in divisors(H):
            Q=q*f*d; M=n//Q
            for v in range(1,q):
                i=f*d*v
                if v%p==0 or i>k: continue
                L,w=divmod(k-i,Q)
                a=f*(-1)**L*(choose(M-2,L) if M>=3 else 1)
                for e in range(q):
                    C[e]+=a*sum(ram(d,(j*b-t)%d) for j in range((t-i*e)%(f*q),w+1,f*q))
    return C

@lru_cache(None)
def root(n):
    l=next(n*h+1 for h in range(1,2000) if isprime(n*h+1))
    for a in range(2,l):
        z=pow(a,(l-1)//n,l)
        if pow(z,n,l)==1 and all(pow(z,n//p,l)!=1 for p in divisors(n) if isprime(p)):
            return l,z
    raise AssertionError('no primitive root')


def direct_moment(n,q,k,b,t,l,z):
    ans=0
    for a in range(1,n):
        g=gcd(a,n); Q=n//g
        if (n//q)%g: continue
        i=(-(n//q)//g*pow(a//g,-1,Q))%Q
        if not 1<=i<=k: continue
        D=k-i; beta=pow(z,(a*b)%n,l)
        # Uncancelled coefficient, including repeated numerator terms.
        zc=0
        for j in range(D//Q+1):
            v=D-Q*j
            zc+=choose(n//Q-1,j)*(-1)**v*sum(pow(beta,h,l) for h in range(v+1))
        ans+=(-1)**(k+i-2)*pow(z,(-a*t)%n,l)*zc
    return ans%l


def direct_bridges():
    N=0; R=0
    for n,p in ((35,5),(175,5),(245,7),(385,5),(875,5),(1225,5),(1225,7)):
        P,H=prime_power(n,p); l,z=root(n)
        S=sum(abs(mobius(n//d))*d for d in divisors(n))
        for b in (1,1+P,1+2*P):
            if b>=n: continue
            for t in (0,1,4,n//3,n-1):
                for L in (1,5,13,n//2,n+2):
                    assert abs(sum(ram(n,(t-j*b)%n) for j in range(L)))<=S
                    R+=1
                q=p
                while q<=P:
                    for k in sorted({3,min(q+3,(n-3)//2),min(2*q+1,(n-3)//2),min(3*q+2,(n-3)//2)}):
                        C=coefficients(n,p,q,k,b,t)
                        eta=pow(z,n//q,l)
                        assert sum(a*pow(eta,e,l) for e,a in enumerate(C))%l==direct_moment(n,q,k,b,t,l,z), (n,p,q,k,b,t)
                        N+=1
                    q*=p
    return N,R


def margins():
    P=0; D=0
    for p in (5,7,11,17,29,53,101,251):
        # Exact squares rather than floating-point roots.
        m=1
        while m**3<4096*p*p: m+=1
        if m%2==0: m+=1
        for m0 in (m,m+2,2*m+1,4*m+1):
            for s in range(3,(m0-1)//2+1):
                U=choose(m0//5,s//5); B=choose(m0-2,s-1)
                k=min(p*(s+1)-1,(p*m0-3)//2)
                assert B*B>16*k*k*m0*U*U
                P+=1
        m=1
        while m**3<512*p**4: m+=1
        if m%2==0: m+=1
        for m0 in (m,m+2,2*m+1):
            for s in sorted({2,3,4,5,6,7,8,13,(m0-1)//2}):
                U=choose(m0//5,s//5); A=choose(m0-2,s)
                assert A*A>4*p**4*(s+1)**2*m0*U*U
                D+=1
    return P,D

if __name__=='__main__':
    print('prime weighted diameters/complement checks',prime_geometry(),flush=True)
    print('prime-power digit geometry',digit_geometry(),flush=True)
    print('direct character bridges/Ramanujan intervals',direct_bridges(),flush=True)
    print('prime/digit exact margins',margins(),flush=True)
    print('PASS')
