#!/usr/bin/env python3
"""Exact all-d certificate of the even shifted normalized-LC kernel.

No numerical evaluations, symbolic external libraries, or bound on d.
For each requested even t, checks every relevant central interval shape.
An output PASS is an all-d implication for that t by the accompanying proof.
"""
from collections import Counter
from math import comb, factorial
from time import monotonic
import argparse

class Poly:
    __slots__ = ('a',)
    def __init__(self, a=0):
        if isinstance(a, Poly): self.a = a.a
        elif isinstance(a, int): self.a = {(0,0): a} if a else {}
        else: self.a = {ij:c for ij,c in a.items() if c}
    def __add__(self, other):
        b=Poly(other).a; z=self.a.copy()
        for ij,c in b.items(): z[ij]=z.get(ij,0)+c
        return Poly(z)
    __radd__=__add__
    def __neg__(self): return Poly({ij:-c for ij,c in self.a.items()})
    def __sub__(self,other): return self+-Poly(other)
    def __rsub__(self,other): return Poly(other)+-self
    def __mul__(self,other):
        if isinstance(other,int): return Poly({ij:other*c for ij,c in self.a.items()})
        b=Poly(other).a; z={}
        for (i,j),c in self.a.items():
            for (p,q),d in b.items():
                ij=(i+p,j+q); z[ij]=z.get(ij,0)+c*d
        return Poly(z)
    __rmul__=__mul__
    def nonnegative(self): return all(c>=0 for c in self.a.values())

def prod(items):
    p=Poly(1)
    for a in items:p=p*a
    return p

X=Poly({(1,0):1});Y=Poly({(0,1):1})

def shape(t,r,s):
    """P and the support constraint G, with x=1+X and y=1+Y.
    For the symmetric shape (t,0) use y=x+Y, since x<=y WLOG.
    """
    delta=r-s;m=delta//2
    x=1+X;y=1+Y if (r,s)!=(t,0) else x+Y
    E=x+y+delta+t;k=x+r;ek=y+t-s
    scale=factorial(t-1)
    cache={}
    def F(a,l):
        if not 0<=a<=t:return Poly()
        key=(a,l)
        if key not in cache:
            i=x+l
            cache[key]=comb(t,a)*(prod(i+t-h for h in range(t-a))*prod(E-i-h for h in range(a))-(-1)**a*scale*E)
        return cache[key]
    p=Poly(); A=k*ek;B=(k+1)*(ek+1)
    for l in range(m+1):
        a=r-l;b=s+l
        w=prod((x+h)*(y+h) for h in range(l+1,m+1))*prod((x+delta-l+h)*(y+delta-l+h) for h in range(1,l+1))
        p+= (1 if a==b else 2)*w*(2*A*F(a,l)*F(b,delta-l)-B*(F(a-1,l)*F(b+1,delta-l)+F(a+1,l)*F(b-1,delta-l)))
    g=prod(x+t-h for h in range(t))-scale*E
    return p,g

def verify(t):
    assert t>=4 and t%2==0
    stats=Counter()
    for s in range(-1,t+1):
        for r in range(max(s,0),t+2):
            if not 0<=r+s<=t:continue
            stats['shapes']+=1
            if (r,s)==(0,0):
                stats['trivial_square']+=1;continue
            p,g=shape(t,r,s)
            if p.nonnegative():
                stats['direct']+=1;stats['positive_coefficients']+=len(p.a);continue
            # Q*G is a certificate term. G's sole Y monomial is -(t-1)! Y.
            # Thus Q cancels every negative monomial of (t-1)! P exactly;
            # check that the resulting residual has no negative coefficients.
            q={}
            for (i,j),a in p.a.items():
                if a<0:
                    assert j>0,(t,r,s,'no Y factor',i,j,a)
                    q[i,j-1]=-a
            Q=Poly(q)
            R=factorial(t-1)*p-Q*g
            bad=[(ij,a) for ij,a in R.a.items() if a<0]
            assert Q.nonnegative() and not bad,(t,r,s,'negative residual',bad[:10])
            stats['constraint']+=1
            stats['positive_coefficients']+=len(R.a)
            stats['multiplier_coefficients']+=len(Q.a)
    return stats

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--max-t',type=int,default=10);ap.add_argument('--min-t',type=int,default=4)
    a=ap.parse_args()
    for t in range(a.min_t,a.max_t+1,2):
        start=monotonic();z=verify(t)
        print(f't={t} PASS {dict(sorted(z.items()))} seconds={monotonic()-start:.3f}',flush=True)
