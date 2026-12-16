"""Finite exact real-root evidence for shifted nested-binomial polynomials.
Sympy is used for interval discovery; the positive certificates are validated
by exact integer sign evaluation at disjoint rational interval endpoints.
No numerical roots are used. Infinite positive classification is not claimed.
"""
from math import comb
import sympy as sp


def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0


def h_coeff(t,d,k):
    return sum((-1)**j*C(t*d+1,j)*C(C(k-j+t,t),d)
               for j in range(k+1))


def gamma(h):
    s=next(i for i,v in enumerate(h) if v)
    E=len(h)-1
    assert h==h[::-1] and E%2==0
    q=(E-2*s)//2
    a=h[:]
    G=[]
    for i in range(s,s+q+1):
        g=a[i]
        G.append(g)
        for j in range(E-2*i+1):
            a[i+j]-=g*C(E-2*i,j)
    assert not any(a)
    return G,s


def numerator_at(g,x):
    p,q=map(int,sp.Rational(x).as_numer_denom())
    assert q>0
    v=g[-1];scale=q
    for a in reversed(g[:-1]):
        v=v*p+a*scale
        scale*=q
    return v


def positive_certificate(g, intervals):
    if len(intervals)!=len(g)-1:
        return False
    last=None
    for (a,b),m in intervals:
        assert m==1 and a<=b<0
        assert last is None or last<=a
        v,w=numerator_at(g,a),numerator_at(g,b)
        assert (a==b and v==0) or (a<b and v*w<0)
        if last==a:
            assert numerator_at(g,a)!=0
        last=b
    return True


def run():
    z=sp.Symbol('z');count=0
    for t in range(4,26,2):
        for d in range(3,6):
            h=[h_coeff(t,d,k) for k in range(t*(d-1)+1)]
            g,s=gamma(h)
            p=sp.Poly.from_list(list(reversed(g)),z)
            iv=p.intervals(sup=0,eps=sp.Rational(1,1000000))
            if (t,d) in [(4,3),(6,3)]:
                assert p.count_roots(-sp.oo,0)==len(g)-3
                assert p.discriminant()<0
            else:
                # Refine the smallest root interval if its endpoint is zero.
                if any(b==0 for (a,b),m in iv):
                    iv=[(p.refine_root(a,b,steps=8),m) if b==0 and a!=b else ((a,b),m)
                        for (a,b),m in iv]
                assert positive_certificate(g,iv),(t,d)
                count+=1
            print(t,d,s,len(g)-1,len(iv),flush=True)
    print('strict exact positive cases:',count,'; negative exceptions: 2')


if __name__=='__main__':
    run()
