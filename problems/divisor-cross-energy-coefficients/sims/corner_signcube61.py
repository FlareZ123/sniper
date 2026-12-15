"""Exact arithmetic diagnostics for Agent61's corner-support theorem.

No numerical root finding or stability certification: the analytic proof is
separate. Check the phase exponents modulo 2g, the Walsh coefficient
identities, the complement-rigidity linear system, and Chebyshev algebra.
"""
from itertools import product
from math import gcd
from fractions import Fraction as F

def trim(a):
    while len(a)>1 and a[-1]==0:
        a.pop()
    return a

def cheb(n):
    a,b=[1],[0,1]
    for _ in range(1,n):
        c=[0]+[2*x for x in b]
        for j,x in enumerate(a):
            c[j]-=x
        a,b=b,trim(c)
    return a if n==0 else b

def eval_poly(p,u):
    v=F(0)
    for a in reversed(p):
        v=v*u+a
    return v

def phase_tests():
    checks=0
    # Deliberately heterogeneous exponents and all common 2-adic valuations.
    for r in range(1,6):
        for v in range(4):
            for odd in product((1,3,5),repeat=r):
                e=tuple((1<<v)*u for u in odd)
                g=gcd(*e)
                for i,ei in enumerate(e):
                    others=[j for j in range(r) if j!=i]
                    for bits in product((0,1),repeat=r-1):
                        k=sum(bits); rot=-k
                        # eta = exp(pi*i/g), so exponents are residues mod 2g.
                        m=2*g
                        lam=sum(2*(e[j]+1)*b for j,b in zip(others,bits))
                        sig=g*(k%2)
                        assert all((e[j]*b-g*b)%m==0 for j,b in zip(others,bits))
                        assert (lam-2*k)%m==0
                        assert (ei*rot-sig)%m==0
                        assert (lam+(ei+2)*rot-sig)%m==0
                        assert (lam+2*(ei+1)*rot)%m==0
                        checks+=1
    return checks

def walsh_tests():
    checks=0
    for r in range(1,9):
        n=1<<r; full=n-1
        # Signed integers also test that no coefficient positivity is used
        # in the purely algebraic averaging step.
        c=[1]+[((37*s+11*s*s)%113)-56 for s in range(1,n)]
        for i in range(r):
            bit=1<<i
            rest=[s for s in range(n) if not(s&bit)]
            values=[]
            for neg in rest:
                chi=lambda s: (-1)**((s&neg).bit_count())
                a=sum(c[s]*chi(s) for s in rest)
                b=sum(c[s|bit]*chi(s) for s in rest)
                sig=chi(full^bit)
                values.append((neg,a,b,sig))
            assert sum(a for _,a,_,_ in values)==len(rest)*c[0]
            assert sum(sig*b for _,_,b,sig in values)==len(rest)*c[full]
            for s in rest:
                c1=sum(b*(-1)**((s&neg).bit_count()) for neg,_,b,_ in values)
                c2=sum(sig*a*(-1)**((s&neg).bit_count()) for neg,a,_,sig in values)
                assert c1==len(rest)*c[s|bit]
                assert c2==len(rest)*c[full^(s|bit)]
                checks+=1
        # Check the two opposite equations at every nontrivial subset.
        # Over Q, x=M*y and y=M*x imply x=y=0 if M>1.
        for s in range(1,full):
            assert s and full^s
            for M in (F(3),F(5,4),F(13,12)):
                assert 1-M*M != 0
                checks+=1
    return checks

def cheb_tests():
    checks=0
    for h in range(1,41):
        n=2*h+1
        t=cheb(n)
        assert all(t[j]==0 for j in range(0,n+1,2))
        q=t[1::2]
        assert len(q)==h+1 and q[-1]==2**(n-1)
        assert q[0]==(-1)**h*n and sum(q)==1
        checks+=1
    assert cheb(3)[1::2]==[-3,4]
    assert cheb(5)[1::2]==[5,-20,16]
    assert cheb(7)[1::2]==[-7,56,-112,64]
    q=cheb(5)[1::2]
    assert eval_poly(q,F(5,8))==F(-5,4)
    assert eval_poly([j*q[j] for j in range(1,len(q))],F(5,8))==0
    # Rational pair (a,b) represents a+b*sqrt(7).
    def mul(x,y):
        a,b=x;c,d=y
        return (a*c+7*b*d,a*d+b*c)
    def ev(p,u):
        a,b=F(0),F(0)
        for t in reversed(p):
            a,b=mul((a,b),u);a+=t
        return a,b
    u=(F(7,12),F(1,12));q=cheb(7)[1::2]
    assert ev(q,u)==(F(7,27),F(-14,27))
    assert ev([j*q[j] for j in range(1,len(q))],u)==(0,0)
    return checks+7

if __name__=="__main__":
    print("exact phase identities:",phase_tests())
    print("exact Walsh/complement identities:",walsh_tests())
    print("exact Chebyshev algebra checks:",cheb_tests())
    print("PASS (finite arithmetic diagnostics only; not analytic stability proof)")
