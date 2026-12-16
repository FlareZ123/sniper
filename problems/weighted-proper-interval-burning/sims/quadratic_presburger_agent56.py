#!/usr/bin/env python3
"""Bounded-template Presburger elimination and exact univariate quadratic search.

This is the arithmetic decision engine used in the compressed binary-run theorem,
not an implementation of the graph-specific branch generator. It accepts a DNF
of affine integer inequalities and (possibly negated) congruences. Existential
variables are eliminated with symbolic coefficients; remaining variables m,z
are evaluated on z=m*m. All arithmetic is integer.
"""
from dataclasses import dataclass
from itertools import product
from math import lcm
from random import Random


@dataclass(frozen=True)
class Atom:
    coeff: tuple
    const: int = 0
    kind: str = 'ge'
    mod: int = 1

    def holds(self, x):
        v = self.const + sum(a*b for a,b in zip(self.coeff,x))
        if self.kind == 'ge':
            return v >= 0
        return (v % self.mod == 0) == (self.kind == 'mod')


def simplify(conj):
    out=[]
    for a in conj:
        if not any(a.coeff):
            if not a.holds(()):
                return None
        elif a not in out:
            out.append(a)
    return tuple(out)


def eliminate_conjunction(conj, i):
    """Return DNF for exists integer x_i: conjunction.

    Coefficients and divisibility moduli of the symbolic template control the
    branch count; numerical free parameters must remain variables here.
    """
    if not conj:
        return [()]
    dim=len(conj[0].coeff)-1
    L=lcm(1,*(abs(a.coeff[i]) for a in conj if a.coeff[i]))
    independent=[]
    scaled=[]
    for a in conj:
        k=a.coeff[i]
        rest=a.coeff[:i]+a.coeff[i+1:]
        if k==0:
            independent.append(Atom(rest,a.const,a.kind,a.mod))
        else:
            f=L//abs(k);sgn=1 if k>0 else -1
            scaled.append((sgn,tuple(f*v for v in rest),f*a.const,
                           a.kind,a.mod*f if a.kind!='ge' else 1))
    if not scaled:
        out=simplify(independent)
        return [] if out is None else [out]
    # y=L*x_i, with congruence y=0 mod L.
    scaled.append((1,(0,)*dim,0,'mod',L))
    P=lcm(1,*(d for _,_,_,k,d in scaled if k!='ge'))
    lower=[(tuple(-v for v in c),-b) for s,c,b,k,d in scaled if k=='ge' and s==1]
    upper=[(c,b) for s,c,b,k,d in scaled if k=='ge' and s==-1]
    if lower:
        base=lower;offset=range(P)
    elif upper:
        base=upper;offset=range(-P+1,1)
    else:
        base=[((0,)*dim,0)];offset=range(P)
    out=set()
    for c0,b0 in base:
        for h in offset:
            y0=b0+h
            atoms=list(independent)
            for s,c,b,k,d in scaled:
                atoms.append(Atom(tuple(v+s*w for v,w in zip(c,c0)),b+s*y0,k,d))
            got=simplify(atoms)
            if got is not None:
                out.add(got)
    return sorted(out,key=repr)


def eliminate(dnf, count):
    """Eliminate the first count variables of every branch."""
    for _ in range(count):
        dnf=list({q for conj in dnf for q in eliminate_conjunction(conj,0)})
    return sorted(dnf,key=repr)


def ceildiv(a,b):
    assert b>0
    return -((-a)//b)


def poly_value(p,x):
    a,b,c=p
    return (a*x+b)*x+c


def turn(p):
    a,b,_=p
    if a>0:
        return ceildiv(-a-b,2*a)
    if a<0:
        return ceildiv(a+b,-2*a)
    return None


def monotone_nonnegative(p,lo,hi):
    """All x in interval satisfying p(x)>=0, assuming p is monotone there."""
    if lo>hi:
        return None
    u,v=poly_value(p,lo),poly_value(p,hi)
    if u>=0 and v>=0:
        return lo,hi
    if u<0 and v<0:
        return None
    if u<0:  # increasing
        l,r=lo,hi
        while l<r:
            m=(l+r)//2
            if poly_value(p,m)>=0:r=m
            else:l=m+1
        return l,hi
    l,r=lo,hi  # decreasing
    while l<r:
        m=(l+r+1)//2
        if poly_value(p,m)>=0:l=m
        else:r=m-1
    return lo,l


def quadratic_branch(conj,lo,hi):
    """Find integer m in [lo,hi] with all atoms true at (m,m*m)."""
    if lo>hi:
        return None
    assert all(len(a.coeff)==2 for a in conj)
    P=lcm(1,*(a.mod for a in conj if a.kind!='ge'))
    for rho in range(P):
        if any(not a.holds((rho,rho*rho)) for a in conj if a.kind!='ge'):
            continue
        l,r=ceildiv(lo-rho,P),(hi-rho)//P
        if l>r:
            continue
        polys=[]
        for at in conj:
            if at.kind!='ge':continue
            b,a=at.coeff;c=at.const
            polys.append((a*P*P,2*a*rho*P+b*P,a*rho*rho+b*rho+c))
        cuts={l,r}
        for p in polys:
            t=turn(p)
            if t is not None and l<t<r:cuts.add(t)
        cuts=sorted(cuts)
        segments=list(zip(cuts,cuts[1:])) or [(l,r)]
        for left,right in segments:
            for p in polys:
                ans=monotone_nonnegative(p,left,right)
                if ans is None:break
                left,right=ans
            else:
                m=rho+P*left
                assert lo<=m<=hi and all(a.holds((m,m*m)) for a in conj)
                return m
    return None


def quadratic_sat(dnf,lo,hi):
    for conj in dnf:
        got=quadratic_branch(conj,lo,hi)
        if got is not None:
            return got
    return None


def tests():
    rng=Random(560711)
    # Direct degree-two/congruence search versus exhaustive enumeration.
    for _ in range(3000):
        lo=rng.randrange(-50,30);hi=lo+rng.randrange(100)
        conj=tuple(Atom((rng.randrange(-9,10),rng.randrange(-5,6)),
                        rng.randrange(-300,301),rng.choice(['ge']*4+['mod','nmod']),
                        rng.randrange(1,8)) for _ in range(rng.randrange(1,7)))
        got=quadratic_sat([conj],lo,hi)
        want=any(all(a.holds((m,m*m)) for a in conj) for m in range(lo,hi+1))
        assert (got is not None)==want
    # Symbolic elimination with one or two integer variables, including
    # variable coefficients +/-2, bounded boxes, and modular constraints.
    for _ in range(240):
        q=rng.randrange(1,3);dim=q+2
        conj=[]
        for i in range(q):
            c=tuple(int(j==i) for j in range(dim))
            conj.extend([Atom(c,2),Atom(tuple(-v for v in c),3)])
        for i in range(rng.randrange(1,4)):
            c=tuple(rng.randrange(-2,3) for j in range(dim))
            conj.append(Atom(c,rng.randrange(-6,7),rng.choice(['ge']*4+['mod','nmod']),rng.randrange(1,4)))
        dnf=eliminate([tuple(conj)],q)
        for m in range(-4,5):
            want=any(all(a.holds(x+(m,m*m)) for a in conj)
                     for x in product(range(-2,4),repeat=q))
            assert any(all(a.holds((m,m*m)) for a in branch) for branch in dnf)==want
        got=quadratic_sat(dnf,-4,4)
        want=any(all(a.holds(x+(m,m*m)) for a in conj)
                 for m in range(-4,5) for x in product(range(-2,4),repeat=q))
        assert (got is not None)==want
    # Exponentially long search range, exact algebraic boundary and modulus.
    N=10**100+1234567
    conj=(Atom((0,1),-N*N),Atom((0,-1),(N+100)**2),Atom((1,0),-17,'mod',101))
    got=quadratic_sat([conj],0,2*N)
    assert N<=got<=N+100 and got%101==17
    print('PASS 3000 quadratic formulas; 240 symbolic eliminations / 2160 pointwise checks; 101-digit range')

if __name__=='__main__':tests()
