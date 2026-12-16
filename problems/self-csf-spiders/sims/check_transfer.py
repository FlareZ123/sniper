#!/usr/bin/env python3
"""Exact transfer-polynomial replay for Lin-Pierson spider proof.
No external dependencies. Coefficients computed in Z[t]/(t^k).
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations


def parts(n, k, lo=1):
    if k==0:
        if n==0: yield ()
        return
    for a in range(lo,n//k+1):
        for p in parts(n-a,k-1,a):yield (a,)+p


def poly(lens, small, s, k):
    """Four folded specializations, small='center' or 'outer'."""
    def add(a,b):return tuple(x+y for x,y in zip(a,b))
    def mul(a,b):return tuple(sum(a[i]*b[j-i] for i in range(j+1)) for j in range(k+1))
    one=(1,)+(0,)*k
    t=(0,1)+(0,)*(k-1)
    sp=(s,)+(0,)*k
    zero=(0,)*(k+1)
    def single(U,V,W,Z):
        # f_l for parent unselected/selected, parent is torso-side
        g0,g1=one,one
        # Build for l using alternating positions from leaf to torso.
        cache={}
        for l in set(lens):
            a,b=one,one
            for i in range(l,0,-1):
                x,y=(W,Z) if i%2 else (U,V)
                a,b=add(mul(x,a),mul(y,b)),mul(x,a)
            cache[l]=a,b
        p,q=U,V
        for l in lens:
            a,b=cache[l];p,q=mul(p,a),mul(q,b)
        return add(p,q)
    ans=zero
    for a,b in [(one,t),(t,one)]:
        for c,d in [(one,sp),(sp,one)]:
            ans=add(ans,single(a,b,c,d) if small=='center' else single(c,d,a,b))
    return ans


def diff(a,b,small,s,k):return [x-y for x,y in zip(poly(a,small,s,k),poly(b,small,s,k))]


def coeffs(A,B,s):
    a,b=Counter(A),Counter(B)
    d=len(A);E=sum(l//2 for l in A);o=sum(l%2 for l in A);r1=a[1]
    m=min(l//2 for l in a.keys()|b.keys() if a[l]!=b[l]); de=a[2*m]-b[2*m];do=a[2*m+1]-b[2*m+1]
    assert m>=1
    H=F(1+s);s=F(s)
    fe=s**(m+1)*H**(E+o-2*m-2)*((1+s**(d-2))/H**(d-2)-2)
    ge=-(s**(m+1)+s**(E-m))
    fo=sum(W**(E+o)*(Z/W)**(m+1)*((H/W)**r1-1) for W,Z in [(F(1),s),(s,F(1))])
    f,g=diff(A,B,'center',s,m+2),diff(A,B,'outer',s,m+2)
    assert not any(f[:m+1]) and not any(g[:m+1]),(A,B,m,f,g)
    assert f[m+1]==de*fe+do*fo,(A,B,s,m,de,do,f[m+1],de*fe+do*fo)
    assert g[m+1]==de*ge,(A,B,s,m,de,do,g[m+1],de*ge)
    if de==0 and r1==0:
        eps=a[2*m+2]-b[2*m+2];h=E-2*m-3
        assert h>=0,(A,B)
        go=2*(d-2)*s**(m+2)*H**h
        ge2=-s**(m+2)*(1+s**h)
        assert g[m+2]==do*go+eps*ge2,(A,B,s,m,do,eps,g[m+2],do*go+eps*ge2)
        if o==1:
            fe2=s**(m+2)*H**h*((1+s**(d-2))/H**(d-2)-2)
            fo2=s**(m+1)*H**h*((1+s*s)-(1+s**d)/H**(d-2))+(d-2)*s**(m+2)*(1+s**h)
            assert f[m+2]==do*fo2+eps*fe2,(A,B,s,m,do,eps,f[m+2],do*fo2+eps*fe2)
            return 2
        return 1
    return 0


def main(N=19):
    cases=[0,0,0];tested=0
    for n in range(4,N+1):
        groups=defaultdict(list)
        for d in range(3,n):
            for ls in parts(n-1,d):
                groups[d,sum(l%2 for l in ls),ls.count(1)].append(ls)
        for group in groups.values():
            for a,b in combinations(group,2):
                for s in (1,2,3):
                    cases[coeffs(a,b,s)]+=1
                tested+=1
        print(n,tested,cases,flush=True)
    print('PASS exact transfer coefficients',tested,'pairs;',sum(cases),'specializations;',cases)

if __name__=='__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 19)
