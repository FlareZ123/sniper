#!/usr/bin/env python3
"""Exact finite regressions for the pair-variance/short-cap reduction.

All coordinates are integers, including scaled rational sphere points.
The tests support the algebra, not the limiting theorem or literature claims.
"""
from functools import lru_cache
from itertools import product
from random import Random

def dot(a,b):
    return sum(x*y for x,y in zip(a,b))
def add(a,b):
    return tuple(x+y for x,y in zip(a,b))
def sub(a,b):
    return tuple(x-y for x,y in zip(a,b))
def mul(c,a):
    return tuple(c*x for x in a)
def sq(a):
    return dot(a,a)

def minimum_matching(points):
    @lru_cache(None)
    def rec(mask):
        if not mask:
            return 0,()
        i=(mask&-mask).bit_length()-1
        rest=mask^(1<<i)
        best=None
        for j in range(i+1,len(points)):
            if (rest>>j)&1:
                val,edges=rec(rest^(1<<j))
                candidate=(val+sq(sub(points[i],points[j])),((i,j),)+edges)
                if best is None or candidate<best:
                    best=candidate
        return best
    return rec((1<<len(points))-1)

def check_matching(rng):
    # Every pair-swap comparison is exact. Midpoint separation is checked in
    # doubled coordinates; the volume bound itself is proved analytically.
    cases=0
    for d in (1,2,3,4):
        for size in (2,4,6,8,10):
            for _ in range(60):
                ps=[tuple(rng.randrange(-7,8) for _ in range(d)) for _ in range(size)]
                t,edges=minimum_matching(ps)
                assert t==sum(sq(sub(ps[i],ps[j])) for i,j in edges)
                for k,(i,j) in enumerate(edges):
                    a,b=ps[i],ps[j]
                    u=sub(a,b)
                    for h,l in edges[:k]:
                        c,e=ps[h],ps[l]
                        v=sub(c,e)
                        p=sub(add(a,b),add(c,e))
                        old=sq(u)+sq(v)
                        x=sq(sub(a,c))+sq(sub(b,e))
                        y=sq(sub(a,e))+sq(sub(b,c))
                        assert 2*x==sq(p)+sq(sub(u,v))
                        assert 2*y==sq(p)+sq(add(u,v))
                        assert old<=min(x,y)
                        assert sq(p)>=sq(u)+sq(v)+2*abs(dot(u,v))
                if d<=2:
                    rad2=max(map(sq,ps))
                    assert t<=24*rad2
                cases+=1
    return cases

def check_counting(rng):
    # Exact fourth-moment and Cauchy/Hölder reductions; use a rational lower
    # bound for sqrt(A/3) to avoid any floating-point comparison.
    from math import isqrt
    cases=0
    for d in (1,2,3,4):
        for k in range(0,9):
            for _ in range(50):
                ws=[tuple(rng.randrange(-4,5) for _ in range(d)) for _ in range(k)]
                u=tuple(rng.randrange(-4,5) for _ in range(d))
                delta=rng.randrange(0,100)
                R2=sq(u)+delta
                T=sum(map(sq,ws))
                A=sum(dot(u,w)**2 for w in ws)
                B=sum(dot(u,w)**4 for w in ws)
                N=1<<k
                c=e2=e4=esq=0
                absx=positive=0
                for signs in product((-1,1),repeat=k):
                    s=tuple(sum(z*w[i] for z,w in zip(signs,ws)) for i in range(d))
                    x=dot(u,s)
                    margin=2*abs(x)+delta-sq(s)
                    assert min(sq(add(u,s)),sq(sub(s,u)))==sq(u)+sq(s)-2*abs(x)
                    assert (margin>=0)==(min(sq(add(u,s)),sq(sub(s,u)))<=R2)
                    c+=margin>=0
                    e2+=x*x
                    e4+=x**4
                    esq+=sq(s)
                    absx+=abs(x)
                    positive+=max(margin,0)
                assert e2==N*A and e4==N*(3*A*A-2*B) and esq==N*T
                assert absx*absx*e4>=e2**3  # interpolation, same denominator N^3
                assert positive>=2*absx+N*(delta-T)
                # Cauchy with exact expanded second moment of 2|X|+delta.
                assert positive**2<=c*(4*e2+4*delta*absx+N*delta*delta)
                D=1000
                lower=isqrt((A*D*D)//3)
                upper=isqrt(A*D*D)
                if upper*upper<A*D*D:
                    upper+=1
                num=max(0,2*lower+D*(delta-T))
                den=2*upper+D*delta
                if den:
                    assert c*den*den>=N*num*num
                else:
                    assert A==0 and delta==0
                cases+=1
    return cases

def check_anchor_averaging(rng):
    # Orthogonal anchors are sufficient but not necessary: the averaging
    # identity works for any equal-norm anchors, regardless of cross terms.
    cases=0
    for d in (2,3,4,5):
        for m in range(1,5):
            for _ in range(100):
                # Signed permuted (3,4,0,...) have squared norm 25.
                anchors=[]
                for _ in range(m):
                    a=[3,4]+[0]*(d-2)
                    rng.shuffle(a)
                    anchors.append(tuple(v*rng.choice((-1,1)) for v in a))
                s=tuple(rng.randrange(-7,8) for _ in range(d))
                values={}
                for eta in product((-1,1),repeat=m):
                    y=tuple(s[i]+sum(z*a[i] for z,a in zip(eta,anchors)) for i in range(d))
                    values[eta]=sq(y)
                for j,u in enumerate(anchors):
                    sign=-1 if dot(s,u)>=0 else 1
                    selected=[value for eta,value in values.items() if eta[j]==sign]
                    mean_num=len(selected)*(25*m+sq(s)-2*abs(dot(s,u)))
                    assert sum(selected)==mean_num
                    assert min(values.values())<=mean_num//len(selected)
                for i in range(m):
                    for j in range(i):
                        # Force two signs with negative cross term; all other
                        # signs averaged, with no S term in this variant.
                        sg=-1 if dot(anchors[i],anchors[j])>=0 else 1
                        vals=[sq(tuple(sum(z*a[k] for z,a in zip(eta,anchors))
                                       for k in range(d)))
                              for eta in product((-1,1),repeat=m)
                              if eta[i]==1 and eta[j]==sg]
                        assert sum(vals)==len(vals)*(25*m-2*abs(dot(anchors[i],anchors[j])))
                cases+=1
    return cases

if __name__=="__main__":
    rng=Random(14820261215)
    print("minimum matching exact cases:",check_matching(rng))
    print("directional count exact cases:",check_counting(rng))
    print("anchor averaging exact cases:",check_anchor_averaging(rng))
    print("PASS")
