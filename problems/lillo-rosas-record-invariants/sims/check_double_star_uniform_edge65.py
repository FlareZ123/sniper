#!/usr/bin/env python3
"""Independent exact deficit-two and signed moment diagnostics, no dependencies."""
from fractions import Fraction as Q
from math import comb, factorial
from functools import lru_cache

@lru_cache(None)
def J(p,q):
    # Positive half: expand (1-z/2)^p against (1-z)^q.
    # Negative half: exactly one beta term. Expand the smaller exponent
    # if p is large, to avoid excessive integer cancellation.
    if p<=q:
        s=sum((Q((-1)**i*comb(p,i),2**(i+1))*Q(factorial(i)*factorial(q),factorial(i+q+1))
               for i in range(p+1)),Q(0))
        return s+Q((-1)**q*factorial(p)*factorial(q),2**(p+1)*factorial(p+q+1))
    return sum((Q(comb(q,j)*(-2)**j*factorial(j)*factorial(p),factorial(p+j+1))
                for j in range(q+1)),Q(0))

def moments(a,b):
    assert (a+b)%2
    d,e=a+1,b+1;n=d+e;h=n-1
    alpha=Q(a,e*n*h);beta=Q(1,d*e);sig=(-1)**e
    D0=alpha-sig*beta+Q(1,h)+Q(a,d*n)
    D1=alpha*n-sig*beta*d+Q(1,h)
    D2=alpha*comb(n,2)-sig*beta*comb(d,2)
    s0=D0/4
    L0=Q(1,e) if b%2==0 else Q(0)
    L1=Q(1,2)-L0/2
    U0=(L0-J(d,b))/d
    U1=a*U0+(L1-b*J(d+1,b-1))/d
    V0=J(e,a)/e
    V1=b*V0+Q(a,e)*J(e+1,a-1)
    s1=D1/4-s0+U0+V0
    s2=D2/4-D1/4+3*s0/4+U1+V1+Q(1,n*e)
    # Upper selected transposition: integrate lower signed factor from x to 1.
    # int_x^1 (1-2y)^b dy = ((1-2x)^e-(-1)^e)/(2e).
    # int a*x*(1-x)^(a-1)*(1-2x)^e = a*(J(a-1,e)-J(a,e)).
    upper=-Q(a,2*e)*(J(a-1,e)-J(a,e))+Q((-1)**e,2*d*e)
    # Lower selected transposition: prefix integral of upper signed factor.
    lower=-Q(b,2*d)*(Q(1,b*(b+1))-(J(b-1,d)-J(b,d)))
    T2=-Q(1,n*h)+upper+lower
    return s0,s1,s2,T2

def brute(a,b):
    d,e=a+1,b+1;n=d+e
    s=[Q(0)]*3;T=Q(0)
    def take(w,cycles):
        nonlocal T
        F=n-sum(cycles);sg=(-1)**(sum(cycles)-len(cycles))
        for l in range(3):
            s[l]+=w*sg*(comb(F,l) if F>=l else 0)
        T+=w*sg*cycles.count(2)
    for k in range(2,n+1):take(Q(k-1,n*(n-1)),[k])
    for i in range(d):
        for j in range(e):
            L=i+j+1
            w=sum((Q(comb(d,t)*comb(e,L-t),d*e*comb(n,L))
                   for t in range(max(i+1,L-e),min(d,L)+1)),Q(0))
            take(w,[k for k in (i+1,j+1) if k>=2])
    return (*s,T)

def padding(a,b):
    if a%2:return 0 if a>=b-1 or (a,b)==(1,4) else 1
    return 2 if a>b else 3

def deficits(a,b):
    s0,s1,s2,T=moments(a,b);M=padding(a,b)
    p1=s1+M*s0;p2=s2+M*s1+(M*(M-1)//2)*s0
    return p2+T-p1,p2-p1+s0-T

def main():
    ct=0
    for a in range(1,19):
        for b in range(1,19):
            if (a+b)%2:
                got=moments(a,b);want=brute(a,b)
                assert got==want,(a,b,got,want)
                ct+=1
    print("Independent exact signed-moment comparisons:",ct,flush=True)
    bad=[]
    for a in range(1,61):
        for b in range(1,61):
            if (a+b)%2 and min(deficits(a,b))<0:
                bad.append((a,b,padding(a,b)))
    print("Negative deficit-two pairs at exact two-coefficient bound through 60:",bad,flush=True)
    for n in (101,401,1001):
        for a,b in [(1,n-3),(2,n-4),(5,n-7),(10,n-12),(n-4,2),(n-3,1)]:
            if (a+b)%2==0:continue
            val=deficits(a,b)
            print("n,a,b,M, n*deficit2:",n,a,b,padding(a,b),[round(float(n*v),8) for v in val],flush=True)

if __name__=="__main__":main()
