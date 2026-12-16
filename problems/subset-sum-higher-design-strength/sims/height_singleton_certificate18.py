"""Finite tails of direct-order-p-summand singleton theorem.
Analytic cutoff: height-singleton-agent18.md, section 6.
Standard library only. Exact rational/integer arithmetic.
"""
from math import comb, isqrt
from fractions import Fraction as Q
from collections import Counter

def H(K,q):
    n=K//q
    return n*(K+1)-q*n*(n+1)//2

def G(K,p):return H(K,1)-H(K,p)
def U(K,p):return K-K//p

def F(m,p,d,k,eps):
    """Return 2p times F_d using the closed binomial formula."""
    M=m//d;j=k//2;a,r=divmod(k,d);b,w=divmod(j,d);R=r+1
    S=(-1)**a*comb(2*M-1,a);V=(-1)**b*comb(M-1,b)
    Z=(M-1)*((2*M-1)*((p-1)*R*R-(k+1)%p*(p-(k+1)%p))-2*a*(p-1)*d*R)-(p-1)*d*d*a*(M-a)
    L=(p-1)*(j*(M-1)-d*M*b)+(j%p)*(M-1)
    ans=Q(S*Z,(M-1)*(2*M-1))+Q(2*eps*V*L,M-1)
    assert ans.denominator==1
    return ans.numerator

def vp(z,p):
    assert z
    z=abs(z);v=0
    while z%p==0:v+=1;z//=p
    return v

def small_prime_tail():
    counts=Counter(); hits=[]; maxbounds={}
    for p in (3,5,7,11,13):
        Hs=[Q(0)]
        for a in range(1,50*p+1):Hs.append(Hs[-1]+Q(1,a))
        for k in range(p**2+1,50*p*p,2):
            X=k+1;j=k//2
            def sumT(d):
                a=k//d
                return G(k,p)*Hs[a]-Q((p-1)*X*d*a,p)+Q((p-1)*d*d*a*(a+1),4*p)
            def sumR(d):
                b=j//d
                return U(j,p)*Hs[b]-Q((p-1)*d*b,p)
            T=2*(sumT(p*p)-p*sumT(p))
            R=sumR(p*p)-p*sumR(p)
            ell=0
            while p**(ell+1)<=k//p:ell+=1
            for eps in (-1,1):
                l=T+eps*R
                assert l<0
                val=vp(l.numerator,p)-vp(l.denominator,p)
                bound=max(ell,val+2*ell)
                maxbounds[p]=max(maxbounds.get(p,0),bound)
                counts['profiles']+=1
                for h in range(1,bound+1):
                    m=p**(h+2)
                    if k>=m-1:continue
                    counts['trials']+=1
                    if F(m,p,p,k,eps)==F(m,p,p*p,k,eps):
                        hits.append((p,k,eps,m,h,val))
        print(p,dict(counts),maxbounds[p],len(hits),flush=True)
    print('HITS',hits)
    assert not hits and counts=={'profiles':18272,'trials':72960}
    assert maxbounds=={3:14,5:10,7:9,11:8,13:8}

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def roots(p,a,r):
    A=2*r*(r-1)
    B=-3*r*(r-1)-2*a*(p-1)*r-p*(p-1)*a
    C=r*(r-1)+2*a*(p-1)*r+p*(p-1)*a*a
    D=B*B-4*A*C
    if D<0:return []
    s=isqrt(D)
    if s*s!=D:return []
    return sorted({z//(2*A) for z in (-B+s,-B-s) if z>0 and z%(2*A)==0})

def power(n,p):
    if n<1:return False
    while n%p==0:n//=p
    return n==1

def test(p,a,r,minimum,counts,hits):
    k=p*a+r-1
    if k%2 or not (p*p<=k<50*p*p):return
    counts['quadratics']+=1
    for M in roots(p,a,r):
        if M<minimum or not power(M,p) or k>=p*M-1:continue
        counts['candidates']+=1
        hits.append((p,k,p*M))

def quadratic_tail():
    counts=Counter();hits=[]
    for p in range(17,211):
        if not prime(p):continue
        for a in range(p,50*p):
            r=(2*a+1)%p
            if 2<=r<=p-2:test(p,a,r,p*p,counts,hits)
    print('moderate-prime',counts,hits)
    assert counts=={'quadratics':99617} and not hits
    cc=Counter();hh=[]
    for c in range(1,20):
        for delta in (0,1):
            for r in range(2,6):
                L=3*r*r-(2+4*delta+8*c)*r-1
                assert L!=0
                for p in range(211,abs(L)+1):
                    if L%p or not prime(p):continue
                    b2=r-1+delta*p
                    if b2%2:continue
                    b=b2//2
                    if not 0<=b<p:continue
                    cc['divisors']+=1
                    test(p,p*c+b,r,p**3,cc,hh)
    print('large-prime high-order',cc,hh)
    assert cc=={'divisors':5,'quadratics':3} and not hh

if __name__=='__main__':
    small_prime_tail()
    quadratic_tail()
