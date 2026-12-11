#!/usr/bin/env python3
"""Exact small-gap closure for all composite zero-complement exponents.
No iteration over ranks or group types in the analytic dominance test.
"""
from math import comb, gcd, isqrt
from functools import lru_cache

@lru_cache(None)
def factors(n):
    out=[]
    x=n
    d=2
    while d*d<=x:
        while x%d==0:
            out.append(d);x//=d
        d=3 if d==2 else d+2
    if x>1:out.append(x)
    return tuple(out)

@lru_cache(None)
def divisors(n):
    ans={1}
    for p in factors(n):ans|={p*x for x in ans}
    return tuple(sorted(ans))

@lru_cache(None)
def dominance(E,a,b):
    D=a-b
    if D<4:return False
    if D>=24 and E<=4*(D+1)**3:return True
    if D>=22 and E<=2*(D+1)**3:return True
    if D>=22 and 80*E<=7*D**4:return True
    return 4*b*b*comb(3*D-1,D-1)>9*E**3*a*a

def lane(E,p):
    orders=[x for x in divisors(E) if x%p==0]
    return len(orders)>=3 and all(dominance(E,E//f,E//g) for f in orders[:2] for g in orders if g>f)

def parity_lane(E):
    ps=factors(E)
    if len(ps)!=3 or len(set(ps))!=3:return False
    return all(dominance(E,E//p,E//g) for p in ps for g in divisors(E) if g>p and g%p==0) and all(dominance(E,p,1) for p in ps)

def finite_gap_rows():
    count=[0,0,0];fail=[]
    for E in range(10001,48669,2):
        fs=factors(E)
        if len(fs)<3 or min(fs)<5 or len(set(fs))<2:continue
        if len(fs)>=4:
            if E>14000:continue
            cat=0
        elif len(set(fs))==2:
            if E>18522:continue
            cat=1
        else:cat=2
        count[cat]+=1
        if not any(lane(E,p) for p in set(fs)) and not parity_lane(E):fail.append(E)
    return count,fail

def isprime(n):
    return n>=2 and factors(n)==(n,)

def residual(E):
    """All maximal unit scalar candidates under A27 cutoff."""
    phi=sum(gcd(s,E)==1 for s in range(1,E))
    a=0;cnt=0;hinge=[0]*(E+1)
    for u in range(1,E+1):
        a+=cnt;hinge[u]=a
        cnt+=gcd(u,E)==1
    H=3
    while 2**(2*H-2)<=3*H**3*E**3:H+=1
    roots=[];tested=0;oddroot=0;group=0
    for h in range(1,H):
        for u in range(2,E-1):
            a=hinge[u];assert a>0
            A=2*a
            B=6*a+phi*h*(E+2*u)
            C=4*a+4*phi*h*u+2*phi*E*h*h
            tested+=1
            delta=B*B-4*A*C
            if delta<0:continue
            s=isqrt(delta)
            if s*s!=delta:continue
            for num in {B+s,B-s}:
                M,rem=divmod(num,2*A)
                if rem or M<3 or M%2==0 or M>2*E*E+1:continue
                k=E*h+u-1
                if 2*k>E*M-3:continue
                oddroot+=1
                d=M
                for p in set(factors(E)):
                    while d%p==0:d//=p
                if not isprime(d) or d%2==0:continue
                group+=1
                if (k+1)%d:continue
                assert A*M*M-B*M+C==0
                roots.append((E,M,d,h,u,k))
    return H,tested,oddroot,group,roots

def main():
    assert 4*80**3*comb(65,21)>9*23**2*7**3*22**12
    assert 4*comb(65,21)>9*8*23**11
    assert 4*comb(71,23)>9*64*25**11
    assert 15*23**2*22**12>25**2*24**12
    assert 15*23**11>25**11
    assert 15*25**11>27**11
    cnt,rows=finite_gap_rows()
    print('finite gap counts',cnt,'residual exponents',rows)
    assert cnt==[57,139,2098]
    assert rows==[10013,10469,11191,11339,12121,12673,13547,15283,16169,17081,20387,21793]
    total=[];counts=[0,0,0]
    for E in rows:
        rec=residual(E)
        print(E,rec)
        for i in range(3):counts[i]+=rec[i+1]
        total.extend(rec[-1])
    print('total residual rows',total)
    assert counts==[5079568,115,39]
    assert not total
if __name__=='__main__':main()
