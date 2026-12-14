#!/usr/bin/env python3
"""Exact rational regression of the general-beta kernel against the
weighted finite-node subset rule (no algebraic node approximations)."""
from functools import lru_cache
from itertools import product
import sympy as sp
u,x,s,z,y = sp.symbols('u x s z y')
Q=sp.Rational

@lru_cache(None)
def jacobi(a,b,n):
    """Monic orthogonal polynomials and probability-normalized squared norms.
    Solve the self-adjoint Jacobi ODE coefficient-by-coefficient; check
    orthogonality using independent beta moments."""
    a,b=Q(a),Q(b)
    A=a+b
    c=[Q(0)]*(n+1);c[n]=Q(1)
    lam=lambda j:j*(j+A+1)
    for j in range(n-1,-1,-1):
        c[j]=-c[j+1]*(j+1)*(j+a+1)/(lam(n)-lam(j))
    p=sp.Poly(sum(c[i]*u**i for i in range(n+1)),u)
    M=[Q(1)]
    for k in range(2*n):M.append(M[-1]*(a+1+k)/(A+2+k))
    for j in range(n):assert sum(c[i]*M[i+j] for i in range(n+1))==0
    h=sum(c[i]*c[j]*M[i+j] for i in range(n+1) for j in range(n+1))
    assert h>0
    return p,h

def paired(p):
    return sp.Poly(sp.resultant(p.as_expr(),u*u-(1+2*x)*u+x*x,u),x,domain=sp.QQ)

def spectral(a,b,m,q):
    # q=2/beta_Dyson, not necessarily integral.
    _,hm=jacobi(a,b,m)
    A=a+b; c=Q(1); F=sp.Poly(0,x)
    for j in range(m,-1,-1):
        p,h=jacobi(a,b,j)
        F += paired(p).mul_ground(c*hm/h)
        if j:
            i=j-1
            c *= (m+i+A+2)*(m-i-1+q)/((m-i)*(m+i+A+1+q))
    assert F.degree()==2*m and F.LC()==1
    return F

def subsets(a,b,m,q):
    # Product over exact algebraic nodes is a resultant; retain s^m.
    p,_=jacobi(a,b,m+q)
    G=sp.Poly(sp.resultant(p.as_expr(),u*(1-u)+s*(u*u-(1+2*x)*u+x*x),u),s)
    W=sp.Poly(G.nth(m),x)
    assert W.degree()==2*m and W.LC()>0
    return W.monic()

def roots(F,m):
    assert sp.gcd(F,F.diff()).degree()==0
    assert F.eval(-Q(1,4)) and F.eval(0) and F.eval(2)
    assert F.count_roots(-Q(1,4),0)==m and F.count_roots(0,2)==m

def main():
    count=0
    for a,b in [(0,0),(1,3),(3,0),(Q(1,2),Q(4,3)),(Q(-1,2),Q(-1,3))]:
        for m,q in product(range(1,5),range(1,5)):
            F=spectral(Q(a),Q(b),m,Q(q)); W=subsets(Q(a),Q(b),m,q)
            assert F==W,(a,b,m,q)
            roots(F,m);count+=1
    print('exact full-polynomial resultant equalities and squarefree sector counts:',count)
    # A finite (not all-order) look at noninteger reciprocal beta.
    count=0
    for a,b in [(0,0),(1,3),(3,0),(Q(1,2),Q(4,3)),(Q(-1,2),Q(-1,3))]:
        for m,q in product(range(1,7),[Q(1,5),Q(1,2),Q(3,2),Q(5,2),Q(9,2)]):
            F=spectral(Q(a),Q(b),m,q);roots(F,m);count+=1
    print('noninteger-q finite exact squarefree sector tests:',count)
if __name__=='__main__':main()
