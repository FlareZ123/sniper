#!/usr/bin/env python3
"""Exact scalar, rank and cell-count regression; not a proof of prime equidistribution."""
from math import gcd, isqrt

def g(i,j,k):
    return ((i+1)**3 + (j+2)**4 + (k+3)**5 + i*j*k) % 29 - 14

def h(i,j,k):
    return sum(g(u,v,w) for u in range(i+1) for v in range(j+1) for w in range(k+1))

def check_windows():
    n=0
    for a in range(12):
        for c in range(8):
            for k in (0,1):
                lhs=-sum((-1)**i*(h(a+i,c,k)+h(a+i,c+1,k)) for i in range(8))
                rhs=sum(2*sum(g(a+2*j+1,l,w) for l in range(c+1) for w in range(k+1))
                        +sum(g(a+2*j+1,c+1,w) for w in range(k+1)) for j in range(4))
                assert lhs==rhs
                assert rhs%2==sum(g(a+2*j+1,c+1,w) for j in range(4) for w in range(k+1))%2
                n+=1
    print("strip identities:",n)

def cells():
    den=10935
    def indicator(m,i):
        r=m*(2*i+1)%(2*den)
        return 2*den < 3*r < 4*den
    neg=sum(sum(indicator(m,i) for j in range(4) for m in (9**j,5*9**j))%2
            for i in range(den))
    assert neg==5456
    s=[]
    for i in range(15):
        def ind(m):
            return 10 < m*(2*i+1)%30 < 20
        s.append(1 if ind(1)==ind(5) else -1)
    v=s
    for _ in range(3):
        v=[s[i]*sum(v[(9*i+k)%15] for k in range(9)) for i in range(15)]
    assert sum(v)==23 and sum(v)==den-2*neg
    print("exact cells:",den,"negative:",neg,"positive:",den-neg)

def factor(n):
    n=abs(n)
    out={}
    p=2
    while p*p<=n:
        while n%p==0:
            out[p]=out.get(p,0)+1
            n//=p
        p=3 if p==2 else p+2
    if n>1: out[n]=out.get(n,0)+1
    return out

def mu(n):
    f=factor(n)
    return 0 if any(e>1 for e in f.values()) else (-1)**len(f)

def divisors(n):
    return sorted({d for k in range(1,isqrt(n)+1) if n%k==0 for d in (k,n//k)})

def rec(a,Q,n,x0=0,x1=1):
    for _ in range(n):
        x0,x1=x1,a*x1-Q*x0
    return x0

def phi(a,Q,r):
    num=den=1
    for d in divisors(r):
        m=mu(r//d)
        if m==1: num*=rec(a,Q,d)
        if m==-1: den*=rec(a,Q,d)
    assert den and num%den==0
    return num//den

def rank(a,Q,q,r):
    x,y=0,1
    for k in range(1,r+1):
        x,y=y,(a*y-Q*x)%q
        if x==0: return k
    raise AssertionError((a,Q,q,r))

def check_ranks():
    tested=occ=0
    for D,a,h0,V in [(7,1,1,1),(23,3,3,1),(31,1,3,1),(47,9,5,1),(79,7,5,1),(127,1,5,1)]:
        Q=2**h0
        assert a*a+D*V*V==4*Q
        for p in (11,13,19):
            for r0 in (1,3,5,9,15):
                r=p*r0
                A=rec(a,Q,p,2,a)
                ph=phi(a,Q,r)
                if r0==1:
                    assert ph==rec(a,Q,p)
                else:
                    assert ph*phi(a,Q,r0)==phi(A,Q**p,r0)
                kappa=int(D==7 and mu(r)!=0)
                assert ph%4==(-1)**kappa%4
                # Restrict trial factorization by bit size, not by success.
                if abs(ph).bit_length()>36: continue
                f=factor(ph)
                for q,e in f.items():
                    assert q%8 in (1,7) and q!=D and q not in (3,5,p)
                    assert rank(a,Q,q,r)==r
                    x=abs(rec(a,Q,r)*V)
                    v=0
                    while x%q==0: x//=q; v+=1
                    assert v==e
                    occ+=1
                assert sum(e for q,e in f.items() if q%8==7)%2==((ph<0)+kappa)%2
                tested+=1
    assert tested>=10 and occ>=10
    print("factorized exact cyclotomic examples:",tested,"first-rank prime occurrences:",occ)

if __name__=="__main__":
    check_windows()
    cells()
    check_ranks()
    print("PASS")
