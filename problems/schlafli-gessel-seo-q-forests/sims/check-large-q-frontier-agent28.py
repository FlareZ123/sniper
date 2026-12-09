#!/usr/bin/env python3
"""Exact polynomial and high-precision finite-section diagnostics.
The infinite-Hankel proof is analytic; numerical sections are diagnostics only.
Requires sympy and mpmath.
"""
import sympy as sp
import mpmath as mp


def symbolic():
    p, r, L, z = sp.symbols('p r L z')
    def H(n):
        return sp.prod(L+p**(5-n)+r*p**(5-n+j-1)
                       for j in range(1,n))
    h2,h3,h4,h5 = map(H,range(2,6))
    A = sp.expand((h3-h2**2)/p**2)
    B = sp.expand((h4-h2*h3)/p)
    D = sp.expand(h5-h3**2)
    assert all(t.as_powers_dict().get(p,0)>=0 for e in [A,B,D]
               for t in sp.Add.make_args(e))
    H0=(L+1+r)*(L+1)**3
    assert sp.expand(A.subs(p,0)-(2+r)*L)==0
    assert sp.expand(B.subs(p,0)-(3+r)*L**2)==0
    assert sp.expand(D.subs(p,0)-(H0-L**4))==0
    F=-L**3+(2+r)*((6+3*r)*L**2+(4+3*r)*L+1+r)
    assert sp.expand((A*D-B**2).subs(p,0)-L*F)==0
    q=sp.symbols('q')
    def h(n):
        return sp.prod(z+q**n+r*q**(n-j+1) for j in range(1,n))
    cases=[(h(3)-h(2)**2,[6,3],[1+r,2+r]),
           (h(4)-h(2)*h(3),[12,8,4],[1+r,3+2*r,3+r]),
           (h(2)*h(4)-h(3)**2,[14,12,8,4],[(1+r)**2,1+r,3+2*r,3+r]),
           (h(5)-h(3)**2,[20,15,10,5],[1+r,4+3*r,6+3*r,4+r])]
    for expr, degrees, coeffs in cases:
        pol=sp.Poly(sp.expand(expr),z)
        for k,(degree,lc) in enumerate(zip(degrees,coeffs)):
            pq=sp.Poly(pol.nth(k),q)
            assert pq.degree()==degree
            assert sp.expand(pq.LC()-lc)==0
    print('Exact symbolic limiting cubic and 13 head-coefficient identities: PASS')


def finite(q,r,lam,N):
    z=lam*q**5
    h=[mp.mpf(0)]+[mp.fprod(z+q**n+r*q**(n-j+1)
                          for j in range(1,n)) for n in range(1,2*N)]
    R=mp.matrix(N)
    for i in range(N):
        for j in range(N):
            R[i,j]=h[1+i+j]/mp.sqrt(h[1+2*i]*h[1+2*j])
    C=mp.matrix(N-1)
    for i in range(1,N):
        for j in range(1,N):
            C[i-1,j-1]=(R[i,j]-R[i,0]*R[0,j])*(q if i==1 else 1)*(q if j==1 else 1)
    if N==3:return mp.det(C)
    head=C[:2,:2]; E=C[:2,2:]; tail=C[2:,2:]
    return mp.det(head-E*(tail**-1)*E.T)


def diagnostics():
    mp.mp.dps=75
    for r in map(mp.mpf,['0','0.5','2']):
        A=(2+r)*(6+3*r); B=(2+r)*(4+3*r); C=(2+r)*(1+r)
        F=lambda L:-L**3+A*L**2+B*L+C
        root=mp.findroot(F,(A,A+5))
        shift=(2+r)*(1+r)/(3*root**2-2*A*root-B)
        print('r=',r,'lambda=',mp.nstr(root,12),'shift=',mp.nstr(shift,12))
        for q in map(mp.mpf,[25,100,400,2000,10000]):
            f3=lambda L:finite(q,r,L,3)
            f6=lambda L:finite(q,r,L,6)
            a=mp.findroot(f3,(root*mp.mpf('0.9'),root*mp.mpf('1.1')))
            b=mp.findroot(f6,(a*mp.mpf('0.99'),a*mp.mpf('1.01')))
            observed=q*q*(a-b)
            assert a>b>0
            if q>=10000:
                assert abs(observed/shift-1)<mp.mpf('0.1')
            print(' q=',int(q),'finite3=',mp.nstr(a,12),'finite6=',mp.nstr(b,12),
                  'q^2 gap=',mp.nstr(observed,12))


if __name__=='__main__':
    symbolic()
    diagnostics()
