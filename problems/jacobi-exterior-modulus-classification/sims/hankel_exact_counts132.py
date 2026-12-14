#!/usr/bin/env python3
"""Exact rational diagnostics for global simplicity and exact positive-real counts.

Requires SymPy and hankel_real_roots132.py in the same folder. Tests polynomial
B_m(t) directly, strips endpoint factors, and checks all remaining complex
roots squarefree by gcd with derivative. Sturm counts (0,1) exactly.
"""
from hankel_real_roots132 import det, interval_multiplicities, t, Poly, Rational, lower, opposite
from sympy import gcd

def expected(lam,m):
    L=int(lam);K=int(2*lam)
    i=opposite(L,min(m,L+1))
    if 2*lam==K:
        j=opposite(L,min(m,K))
    else:
        j=opposite(L,min(m,K+1))+max(m-K-1,0)*(K%2!=L%2)
    return j-i

def peel(p,s):
    f=Poly(t-s,t,domain=p.domain);k=0
    while p.degree()>0 and p.eval(s)==0:
        p=p.exquo(f);k+=1
    return p,k

def check(lam,m,n):
    p=det(lam,m,n);w=n+m-1;D=m*w
    if lam.q==1 and m>2*lam:
        assert p.is_zero,(lam,m,n,'zero')
        return 'zero'
    assert not p.is_zero,(lam,m,n,'nonzero')
    q,v0=peel(p,0);q,v1=peel(q,1)
    if lam.q==1:
        expected_v0=max(m-int(lam),0)*w
        assert (v0,v1,p.degree())==(expected_v0,0,D-expected_v0),(lam,m,n,'degree',v0,v1,p.degree())
        nr=0
    else:
        K=2*lam
        expected_v1=m*(m-int(K)) if K.q==1 and K<m else 0
        assert (v0,v1,p.degree())==(0,expected_v1,D),(lam,m,n,'endpoint',v0,v1,p.degree())
        nr=expected(lam,m)
    assert gcd(q,q.diff()).degree()==0,(lam,m,n,'complex repeated')
    count=interval_multiplicities(p)
    assert count==(nr,nr,int(nr>0)),(lam,m,n,'Sturm',nr,count)
    return 'nonzero'

def main():
    cases=[]
    lamlist=['1/4','1/2','11/20','5/8','3/4','9/10','99/100','1','5/4','3/2','7/4','2','9/4','5/2','11/4','3','13/4','7/2','15/4','4','9/2','5']
    for lam in lamlist:
        for m in range(2,7):
            for n in range(4): cases.append((Rational(lam),m,n))
    # Near-integer on each side, exact half-integer and both adjacent sides.
    for L in range(1,5):
        for lam in [Rational(L)-Rational(1,100),Rational(L)+Rational(1,100),Rational(L)+Rational(49,100),Rational(L)+Rational(51,100)]:
            for m in [L+1,2*L,2*L+1]:
                if 2<=m<=8: cases.append((lam,m,0))
    for m in [7,8]:
        for lam in ['1/2','3/2','5/2','7/2','1','2','3','4','5/4','11/4','15/4','21/4']:
            cases.append((Rational(lam),m,0))
    nzero=0
    for k,(lam,m,n) in enumerate(cases,1):
        nzero+=check(lam,m,n)=='zero'
        if k%50==0: print('PASS prefix',k,'of',len(cases),flush=True)
    print('PASS all',len(cases),'exact cases;',nzero,'identically zero;',len(cases)-nzero,'global squarefree-after-endpoints and exact Sturm counts',flush=True)
if __name__=='__main__': main()
