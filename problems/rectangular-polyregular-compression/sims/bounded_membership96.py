#!/usr/bin/env python3
"""Exact polynomial moment summation and generic affine-path witnesses.

Supporting algebra for bounded-input polyregular membership. This is not
the for-transducer/gap-type compiler. Uses SymPy and exact rationals.
"""
import sympy as sp
from itertools import product
from functools import lru_cache
import random

@lru_cache(None)
def stirling2(n,k):
    if n==0:return int(k==0)
    if k==0 or k>n:return 0
    return k*stirling2(n-1,k)+stirling2(n-1,k-1)

def binpoly(x,r):
    return sp.prod(x-j for j in range(r))/sp.factorial(r)

def sum_over_compositions(F,groups,sums):
    """Sum F over nonnegative gaps with each group sum fixed."""
    xs=[x for g in groups for x in g]
    out=0
    for exponents,c in sp.Poly(F,*xs).terms():
        term=c
        off=0
        for g,S in zip(groups,sums):
            h=len(g); a=exponents[off:off+h]; off+=h
            q=0
            for rs in product(*(range(v+1) for v in a)):
                coeff=sp.prod(stirling2(v,r)*sp.factorial(r) for v,r in zip(a,rs))
                if coeff:
                    q+=coeff*binpoly(S+h-1,sum(rs)+h-1)
            term*=q
        out+=term
    return sp.expand(out)

def comps(n,h):
    if h==1:
        yield (n,);return
    for i in range(n+1):
        for v in comps(n-i,h-1):yield (i,)+v

def sum_only(F,groups,sums):
    q=sp.expand(F.subs({g[-1]:S-sum(g[:-1]) for g,S in zip(groups,sums)},simultaneous=True))
    return q if not any(x in q.free_symbols for g in groups for x in g) else None

def nonuniform_pair(F,groups):
    for g in groups:
        for i in range(1,len(g)):
            der=sp.expand(sp.diff(F,g[0])-sp.diff(F,g[i]))
            if der!=0:return g[0],g[i],der
    return None

def avoid_zeros(polynomials,xs):
    """Exact finite-grid avoidance of finitely many nonzero Q-polynomials."""
    ps=[sp.expand(p) for p in polynomials]
    assert all(p!=0 for p in ps)
    ans={}
    for x in xs:
        B=sum(int(sp.degree(p,x)) for p in ps)
        for v in range(B+1):
            q=[sp.expand(p.subs(x,v)) for p in ps]
            if all(p!=0 for p in q):ps=q;ans[x]=v;break
        else:raise AssertionError("finite-grid avoidance failed")
    return ans

def affine_witness(F,groups,sums,collision_polys):
    """Construct gap values u_a=b_a+t,u_b=b_b+s-t,other u=b+s.

    For 0<=t<=s all gaps nonnegative. Every group sum is affine in s,
    positive slope. Each supplied nonzero collision polynomial in group sums
    is nonzero along the path; F genuinely varies in t for all sufficiently
    large s (its derivative at s=t=0 is nonzero).
    """
    a,b,der=nonuniform_pair(F,groups)
    xs=[x for g in groups for x in g]
    sum_sub={S:sum(g) for S,g in zip(sums,groups)}
    bases=avoid_zeros([der]+[p.subs(sum_sub,simultaneous=True) for p in collision_polys],xs)
    s,t=sp.symbols("_s _t")
    sub={x: bases[x]+(t if x==a else s-t if x==b else s) for x in xs}
    G=sp.expand(F.subs(sub,simultaneous=True))
    assert sp.diff(G,t).subs({s:0,t:0})!=0
    path={S:sp.expand(sum(sub[x] for x in g)) for S,g in zip(sums,groups)}
    assert all(sp.diff(v,t)==0 and sp.diff(v,s)>0 for v in path.values())
    assert all(sp.expand(p.subs(path,simultaneous=True))!=0 for p in collision_polys)
    return G,path,sub,s,t

def self_test():
    rng=random.Random(960139)
    checked=0
    for _ in range(70):
        sizes=[rng.randrange(1,4) for _ in range(rng.randrange(1,4))]
        xs=sp.symbols("u:"+str(sum(sizes)))
        sums=sp.symbols("S:"+str(len(sizes)))
        groups=[];off=0
        for h in sizes:groups.append(xs[off:off+h]);off+=h
        rank=sum(rng.randrange(-2,4)*sp.prod(x**rng.randrange(3) for x in xs)
                 for _ in range(3))
        # Sum arbitrary powers of a rank polynomial; degree is unbounded in
        # the proof, and no new threshold is needed when the power increases.
        F=sp.expand(rank**rng.randrange(0,3))
        p=sum_over_compositions(F,groups,sums)
        for values in product(range(4),repeat=len(sizes)):
            expected=0
            for v in product(*(tuple(comps(n,h)) for n,h in zip(values,sizes))):
                flat=tuple(z for g in v for z in g)
                expected+=F.subs(dict(zip(xs,flat)))
            actual=p.subs(dict(zip(sums,values)))
            assert actual==expected,(sizes,F,p,values,actual,expected)
            checked+=1
    a,b,c,d,e=sp.symbols("a b c d e")
    S,T=sp.symbols("S T")
    groups=[(a,b,c),(d,e)]
    assert sum_only((a+b+c)**2*(d+e),groups,(S,T))==S**2*T
    F=(a-b)*(d+e-2)**2+a*c
    G,path,sub,s,t=affine_witness(F,groups,(S,T),[S-T,S**2-3*T,T-1])
    for n in range(12):
        for k in range(n+1):
            values={x:int(v.subs({s:n,t:k})) for x,v in sub.items()}
            assert min(values.values())>=0
            assert G.subs({s:n,t:k})==F.subs(values)
            assert all(sum(values[x] for x in g)==path[P].subs(s,n)
                       for P,g in zip((S,T),groups))
    print("70 random moment sums;",checked,"exact composition comparisons; affine collision-avoidance tests passed")
if __name__=="__main__":self_test()
