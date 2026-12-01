#!/usr/bin/env python3
"""Exact finite regression for rank-pair-newton-agent21.md (SymPy)."""
import functools
import itertools
import sympy as s

B, r, q = s.symbols("B r q")

@functools.lru_cache(None)
def qb(n,k):
    if k < 0 or k > n:
        return s.Integer(0)
    if k == 0 or k == n:
        return s.Integer(1)
    return s.expand(q**k * qb(n-1,k) + qb(n-1,k-1))

def qi(n):
    return sum(q**j for j in range(n))

def T(l,u,k):
    if not max(k,l) <= u <= k+l:
        return 0
    return qb(u,l)*qb(l,k+l-u)*q**((u-l)*(u-k))

def g(k):
    return q**(k*(k-1)//2)*r**k*s.prod(qi(i) for i in range(1,k+1))

def omega(l):
    return B**l*q**(l*(l-1))*r**l*s.prod(qi(i) for i in range(1,l+1))

def G(n):
    return s.prod(1+B*r*qi(i) for i in range(n))

def ratio(u,l):
    return s.prod(1+B*r*qi(i) for i in range(l,u))

@functools.lru_cache(None)
def L(u,v):
    x=sum(omega(l)*ratio(u,l)*sum(T(l,u,k)*T(l,v,k)*g(k)
          for k in range(min(u,v)+1)) for l in range(min(u,v)+1))
    return s.Poly(s.expand(x).subs(q,1+r),B,r)

def minor(U,V):
    out=s.Poly(0,B,r)
    for perm in itertools.permutations(V):
        term=s.Poly(1,B,r)
        for u,v in zip(U,perm):
            term*=L(u,v)
        out+=(-1)**sum(a>b for a,b in itertools.combinations(perm,2))*term
    return out

def A(u,d):
    assert 0<=d<=u
    return sum(q**h-1 for h in range(d,u)) + (
        q**d*qi(u-d)*(q**u+r*qi(u-d-1)) if u>d else 0)

def pos(x):
    return all(c>=0 for c in s.Poly(s.expand(x.subs(q,1+r)),r).coeffs())

def cubic_regression():
    for u in range(2,9):
        assert pos((1+q)*A(u,1)-A(u,0))
        assert pos(qi(u)*qi(u+1)*(A(u,1)+A(u+1,1))
                   -q*qb(u,2)*(A(u,2)+A(u+1,0)))
    for u in range(1,5):
        for d in range(min(2,u)+1):
            v=u+d
            p=q**(d*(d-1)//2)*qb(u,d)
            x=L(u,v).as_expr().expand()
            assert s.expand(x.coeff(B,d)-(p*g(v)).subs(q,1+r))==0
            assert s.expand(x.coeff(B,d+1)-(p*A(u,d)*g(v)).subs(q,1+r))==0
    print("cubic compensation and leading/next coefficient formulas pass")

def main():
    cubic_regression()
    span=0
    for i in range(6):
        for k in range(i+1):
            for l in range(i+1):
                assert s.expand(qb(i,k)*qb(i,l)-sum(qb(i,u)*T(l,u,k)
                       for u in range(i+1))) == 0
                span+=1
    print("span identities:",span)
    for a in range(12):
        assert s.expand(qi(a)*qi(a+1)-q*qb(a,2)
                    -qi(a)*(1+q**a)-q**2*qb(a,2)) == 0
    print("compensation identities: 12")
    # Exact rational normalized kernel evaluations; not floating point.
    count=0
    for q0,b0 in itertools.product((2,3,5),(0,1,2,s.Rational(1,2))):
        sub={q:q0,r:q0-1,B:b0}
        gs=[G(n).subs(sub) for n in range(11)]
        for i,j in itertools.product(range(5),repeat=2):
            rhs=0
            for u in range(i+1):
                for v in range(j+1):
                    rhs+=qb(i,u).subs(q,q0)*qb(j,v).subs(q,q0)*L(u,v).as_expr().subs({r:q0-1,B:b0})/gs[u]
            assert rhs==q0**(i*j)*gs[i+j]/(gs[i]*gs[j])
            count+=1
    print("exact kernel evaluations:",count)
    for m in range(1,5):
        count=0
        for U in itertools.combinations(range(6),m):
            for V in itertools.combinations(range(6),m):
                assert all(x>=0 for x in minor(U,V).coeffs()),(U,V)
                count+=1
        print("polynomial L minors order",m,":",count)

if __name__=="__main__":
    main()
