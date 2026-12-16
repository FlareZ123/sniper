#!/usr/bin/env python3
"""Exact replay of sharp two-level full-sign sixth-moment lifts (Agent 40).

Standard library only.  The 28 finite support patterns are certificate data;
all weights are reconstructed over Q(sqrt(D)) by exact elimination.  There is
no floating-point arithmetic, optimization, or numerical tolerance here.
"""
from fractions import Fraction as F
from math import isqrt, perm

class Q:
    """a + b sqrt(D), with one fixed nonnegative nonsquare D per case."""
    D = 0
    def __init__(self, a=0, b=0):
        if isinstance(a, Q):
            self.a, self.b = a.a, a.b
        else:
            self.a, self.b = F(a), F(b)
    def __add__(self, other):
        o = Q(other)
        return Q(self.a + o.a, self.b + o.b)
    __radd__ = __add__
    def __neg__(self):
        return Q(-self.a, -self.b)
    def __sub__(self, other):
        return self + (-Q(other))
    def __rsub__(self, other):
        return Q(other) + (-self)
    def __mul__(self, other):
        o = Q(other)
        return Q(self.a*o.a + self.D*self.b*o.b, self.a*o.b + self.b*o.a)
    __rmul__ = __mul__
    def __truediv__(self, other):
        o = Q(other)
        n = o.a*o.a - self.D*o.b*o.b
        assert n != 0
        return self * Q(o.a/n, -o.b/n)
    def __rtruediv__(self, other):
        return Q(other) / self
    def __pow__(self, n):
        assert isinstance(n, int) and n >= 0
        t = Q(1)
        for _ in range(n):
            t = t*self
        return t
    def __eq__(self, other):
        o = Q(other)
        return self.a == o.a and self.b == o.b
    def sign(self):
        a, b = self.a, self.b
        if b == 0 or self.D == 0:
            return (a > 0) - (a < 0)
        if a == 0:
            return (b > 0) - (b < 0)
        if a*b > 0:
            return (a > 0) - (a < 0)
        c = a*a - self.D*b*b
        assert c != 0  # nonsquare D, a and b nonzero rationals
        return ((a > 0) - (a < 0))*((c > 0) - (c < 0))
    def __repr__(self):
        return f'({self.a})+({self.b})sqrt({self.D})'

# (m,k): pairs (p,q) of high and low support cardinalities.
SUPPORT = {
    (2,1): [(0,1),(1,1)],
    (3,1): [(0,1),(0,2),(1,1),(1,2)],
    (3,2): [(0,1),(1,1),(2,1)],
    (4,1): [(0,2),(0,3),(1,1),(1,2),(1,3)],
    (4,2): [(0,2),(1,1),(1,2),(2,2)],
    (4,3): [(0,1),(1,1),(2,1),(3,1)],
    (5,1): [(0,2),(0,3),(1,1),(1,2),(1,3)],
    (5,2): [(0,2),(0,3),(1,1),(1,2),(2,2),(2,3)],
    (5,3): [(0,2),(1,1),(1,2),(2,1),(2,2),(3,1)],
    (5,4): [(0,1),(2,1),(4,1)],
    (6,1): [(0,3),(0,4),(1,1),(1,3),(1,5)],
    (6,2): [(0,3),(0,4),(1,1),(1,2),(2,3),(2,4)],
    (6,3): [(0,3),(1,1),(1,2),(1,3),(2,1),(2,2),(3,3)],
    (6,4): [(0,2),(2,1),(2,2),(4,2)],
    (6,5): [(1,1),(2,1),(3,1),(4,1)],
    (7,1): [(0,3),(0,4),(1,2),(1,3),(1,5)],
    (7,2): [(0,4),(0,5),(1,2),(1,3),(2,3),(2,4)],
    (7,3): [(0,4),(1,2),(1,4),(2,2),(2,3),(3,1),(3,2)],
    (7,4): [(0,3),(2,1),(2,2),(2,3),(4,3)],
    (7,5): [(0,2),(2,1),(2,2),(3,1),(3,2),(5,1)],
    (7,6): [(1,1),(3,1),(5,1)],
    (8,1): [(0,4),(0,5),(1,2),(1,3),(1,7)],
    (8,2): [(0,5),(0,6),(1,2),(1,3),(2,4),(2,5)],
    (8,3): [(0,5),(1,2),(1,3),(1,5),(2,2),(2,3),(3,4)],
    (8,4): [(0,4),(2,2),(2,4),(4,4)],
    (8,5): [(0,3),(2,1),(2,2),(2,3),(3,1),(3,2),(5,2)],
    (8,6): [(1,1),(2,1),(2,2),(3,2),(4,1),(5,1)],
    (8,7): [(1,1),(3,1),(4,1),(5,1)],
}

def coeffs(m,k):
    l = m-k
    return l*(k+20), 2*l*(k+8)+4*(16-k), l*k

def upper_root(m,k):
    a,b,c = coeffs(m,k)
    D = b*b-4*a*c
    d = isqrt(D)
    Q.D = 0 if d*d == D else D
    return Q(F(b+d,2*a)) if Q.D == 0 else Q(F(b,2*a),F(1,2*a))

def parts(k,s):
    return [e for e in [(),(1,),(2,),(1,1),(3,),(2,1),(1,1,1)]
            if sum(e)==s and len(e)<=k]

def rows(m,k):
    l=m-k
    return [(e,f) for s in range(4) for e in parts(k,s) for f in parts(l,3-s)]

def target(e,f,r):
    if len(e)+len(f)==1:
        return 15*(r if e else Q(1))
    if len(e)+len(f)==2:
        if e and f:
            return 6*r+1 if sum(e)==2 else r+6
        return 7*(r if e else Q(1))
    return len(e)*r+len(f)

def orbit_moment(p,q,A,B,e,f,k,l):
    # Orbit average with p high entries A and q low entries B.
    if len(e)>p or len(f)>q:
        return Q(0)
    return (F(perm(p,len(e)),perm(k,len(e))) *
            F(perm(q,len(f)),perm(l,len(f))) * A**sum(e)*B**sum(f))

def solve(mat,rhs):
    """Overdetermined full-column-rank linear system, exact consistency."""
    n=len(mat[0]); z=[list(row)+[rhs[i]] for i,row in enumerate(mat)]
    for j in range(n):
        p=next(i for i in range(j,len(z)) if z[i][j]!=0)
        z[j],z[p]=z[p],z[j]
        a=z[j][j]; z[j]=[x/a for x in z[j]]
        for i in range(len(z)):
            if i==j: continue
            b=z[i][j]
            z[i]=[x-b*y for x,y in zip(z[i],z[j])]
    assert all(all(x==0 for x in row) for row in z[n:])
    w=[z[j][-1] for j in range(n)]
    assert all(sum(x*y for x,y in zip(row,w))==b for row,b in zip(mat,rhs))
    return w

def main():
    assert set(SUPPORT)=={(m,k) for m in range(2,9) for k in range(1,m)}
    equations=weights=0
    for (m,k),labels in SUPPORT.items():
        l=m-k; r=upper_root(m,k); a,b,c=coeffs(m,k)
        assert (r-1).sign()>0 and a*r*r-b*r+c==0
        A=l*((k+5)*r+2-k)/(r*(16-k)); B=l*(3*r-2)/(r*(16-k))
        # Schur complement and normal equations.  The U equation is
        # vacuous at k=1, and its coefficient is still a valid formula.
        p=k-1
        assert 15*r*A-7*p*r*B==l*(6*r+1)
        assert 7*p*r*A-p*(3*p+4)*r*B==p*l*(2*r+1)
        assert l*(l*r+2*l+4)-A*l*(6*r+1)+B*p*l*(2*r+1)==0
        E=rows(m,k); vectors=[]
        for h,j in labels:
            assert 0<=h<=k and 1<=j<=l
            if h==0:
                x,y=Q(0),Q(1)
            else:
                x,y=Q(1),(A-B*(h-1))/j
                assert y.sign()>0
            vectors.append((h,j,x,y))
        mat=[[orbit_moment(*v,e,f,k,l) for v in vectors] for e,f in E]
        w=solve(mat,[target(e,f,r) for e,f in E])
        assert all(v.sign()>0 for v in w)
        equations+=len(E);weights+=len(w)
    # Uniform multiplier from the 16-coordinate 8-subset moment, restriction
    # to any m<=16.  All three normalized moments are exactly 15,7,3.
    assert [F(30*perm(8,j),perm(16,j)) for j in (1,2,3)]==[15,7,3]
    # R_{m,1} is the least of the sharp two-level upper roots, by exact sign
    # of each upward quadratic at r=R_{m,1} (its lower root is below 1).
    comparisons=0
    for m in range(2,9):
        r=upper_root(m,1)
        for k in range(1,m):
            a,b,c=coeffs(m,k)
            assert a-b+c==4*(m-16)<0
            assert (a*r*r-b*r+c).sign()<=0
            comparisons+=1
    print(f'PASS {len(SUPPORT)} sharp endpoints, {equations} exact orbit moments, {weights} positive algebraic weights, {comparisons} exact ratio comparisons')

if __name__=='__main__':main()
