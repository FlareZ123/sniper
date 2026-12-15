"""Exact finite diagnostics for the analytic cofactor-descent theorem.

These test conductor counts, support-budget arithmetic, and upper witnesses;
they do not independently establish a Fourier lower bound for arbitrary f.
"""
from functools import lru_cache
from math import gcd, isqrt

def phi(n):
    r, x, d = n, n, 2
    while d*d <= x:
        if x % d == 0:
            r = r//d*(d-1)
            while x%d == 0:
                x//=d
        d += 1
    if x > 1:
        r = r//x*(x-1)
    return r

def good(A,m):
    return m <= 2*A and (m%3 != 0 or 2*m <= 3*A)

def least_prime(n):
    return next((d for d in range(2,isqrt(n)+1) if n%d==0),n)

def no_top(p,a,m):
    E=p**a
    if m%2:
        return E+m-1
    v=m//2
    if m%4 == 0:
        return min(E+m-1,2*E-E//p+v-1)
    assert v>=3
    l=least_prime(v)
    D=max([0]+[2*(p**j-1)-(phi(p**j)-1)*(l-1) for j in range(1,a)])
    assert D == (2*E//(p*p) if l==3 and a>=2 else 0)
    return min(E+m-1,2*E+v-1-D)

@lru_cache(None)
def recursive_lb(p,a,m):
    E=p**a; A=phi(E)
    if m==2:
        return E+1
    if m==3:
        return min(E+2,2*A)
    terms=[no_top(p,a,m),4*A]
    if m%4==0:
        terms.append(recursive_lb(p,a,m//2)+A)
    if m%3==0:
        terms.append(recursive_lb(p,a,m//3)+A)
    return min(terms)

def diag():
    small=[e for e in range(3,20001) if phi(e)<4]
    assert small==[3,4,6],small
    collapse_cases=0
    for m in range(3,5001):
        for e,l in ((3,3),(4,2),(6,3)):
            if m%e: continue
            chars=[(m//e)*j for j in range(e) if gcd(j,e)==1]
            assert len(chars)==2
            assert len({j%(m//l) for j in chars})==1
            collapse_cases+=1
    grid=near=0
    for p in (3,5,7,11,13,17,19,23,29,31):
        for a in range(1,7):
            E=p**a; q=E//p; A=E-q
            assert 2*E<=3*A
            for j in range(1,a):
                h=p**j
                assert 2*(phi(h)-1)>=h-1
            for m in range(2,min(1600,2*A+4)):
                if gcd(E,m)!=1: continue
                if m>2 and m<=2*A:
                    assert no_top(p,a,m)>=E+m-1
                if not good(A,m): continue
                assert 4*A>=E+m-1
                if m%4==0:
                    assert good(A,m//2) and m//2+A>=m
                if m%3==0 and m>=6:
                    assert good(A,m//3) and m//3+A>=m
                assert recursive_lb(p,a,m)>=E+m-1
                if E*(p-2)<p*(m-1):
                    near+=1
                grid+=1
    # Signed witness, literal opposite products; Fourier conductor support
    # of each pure axis follows by the nonzero real part identity.
    witnesses=0
    for E,m in [(3,4),(9,14),(25,24),(27,32),(49,54),(81,100),(125,144)]:
        assert gcd(E,m)==1
        H=lambda x: int(1<=x<=E//2)
        f=lambda x,y: int(y==0)-H(x)
        assert f(0,0)==1
        for x in range(E):
            for y in range(m):
                if x or y: assert f(x,y)*f(-x%E,-y%m)==0
        # The mean times 2Em is 2E-m(E-1), exactly nonzero.
        assert 2*E-m*(E-1)!=0
        # Direct integral symmetry identity for H.
        assert all(H(x)+H(-x%E)==int(x!=0) for x in range(E))
        witnesses+=1
    E=3**7; m=2800
    assert good(phi(E),m) and gcd(E,m)==1
    assert E+m-1==4986
    assert recursive_lb(3,7,m)==4986
    print("PASS:",collapse_cases,"degree-two restriction tests,",grid,
          "exact-region arithmetic cases,",near,"outside old uniform bound,",
          witnesses,"literal witnesses")

if __name__=="__main__":
    diag()
