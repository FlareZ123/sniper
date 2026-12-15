#!/usr/bin/env python3
"""Exact polynomial certificates for the Cartan extension obstruction.

Python 3 standard library only. Variables a,b,c,d are formal real parameters.
Every row operation divides only by a nonzero constant or a monomial in
parameters declared nonzero in its branch. Thus the rank bounds hold at EVERY
real specialization in that branch, not merely sampled points or generic rank.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from math import gcd

N=9
P=list(combinations(range(N),2))
T=list(combinations(range(N),3))
Q=list(combinations(range(N),4))
QI={q:i for i,q in enumerate(Q)}
CLASSES=(((0,1,2),(3,4,5),(6,7,8)),
         ((0,3,6),(1,4,7),(2,5,8)),
         ((0,4,8),(1,5,6),(2,3,7)),
         ((0,5,7),(1,3,8),(2,4,6)))
Z=(0,0,0,0)
ONE={Z:1}
VAR=[{tuple(int(i==j) for j in range(4)):1} for i in range(4)]

# Sparse exact polynomial arithmetic in Z[a,b,c,d]. Empty dict means zero.
def add(p,q,sign=1):
    r=p.copy()
    for m,c in q.items():
        r[m]=r.get(m,0)+sign*c
        if not r[m]: del r[m]
    return r

def mul(p,q):
    r={}
    for a,c in p.items():
        for b,d in q.items():
            m=tuple(x+y for x,y in zip(a,b))
            r[m]=r.get(m,0)+c*d
    return {m:c for m,c in r.items() if c}

def neg(p): return {m:-c for m,c in p.items()}
def square(p): return mul(p,p)
def scale(p,n): return {m:n*c for m,c in p.items() if n*c}
def sum_poly(ps):
    out={}
    for p in ps: out=add(out,p)
    return out

@lru_cache(None)
def signed(a):
    if len(set(a))!=len(a): return (),0
    return tuple(sorted(a)),(-1)**sum(a[i]>a[j] for i in range(len(a)) for j in range(i+1,len(a)))

def coeff(f,inds):
    q,sign=signed(tuple(inds))
    return scale(f.get(q,{}),sign)

def beta(params):
    return {q:p for p,C in zip(params,CLASSES) for q in C if p}

def drow(b,i,j,k):
    """D(i,j,k) = sum_{p<q} beta(i,p,q) gamma(j,k,p,q)."""
    out={}
    for p in P:
        v=coeff(b,(i,*p)); q,e=signed((j,k,*p))
        if v and e:
            idx=QI[q]; out[idx]=add(out.get(idx,{}),v,e)
    return {i:p for i,p in out.items() if p}

def rowadd(r,s,sign=1):
    out=r.copy()
    for i,p in s.items():
        out[i]=add(out.get(i,{}),p,sign)
        if not out[i]:del out[i]
    return out

def constraints(b,allowed=None):
    """D is alternating iff these repeated-index and cyclic equalities hold."""
    rows=[]
    for i,j in P: rows.extend((drow(b,i,i,j),drow(b,j,i,j)))
    for i,j,k in T:
        r=drow(b,i,j,k)
        # Match the order of the two relations D(i,j,k) + D(j,i,k)
        # and D(i,j,k) - D(k,i,j), using alternation in j,k.
        rows.extend((rowadd(r,drow(b,j,i,k)),rowadd(r,drow(b,k,i,j),-1)))
    if allowed is not None: rows=[{i:p for i,p in r.items() if i in allowed} for r in rows]
    return [r for r in rows if r]

def primitive(row,active):
    """Divide out a common integer and a common active-parameter monomial."""
    if not row:return row
    exps=[m for p in row.values() for m in p]
    g=tuple(min(m[j] for m in exps) if j in active else 0 for j in range(4))
    h=0
    for p in row.values():
        for c in p.values():h=gcd(h,abs(c))
    assert h>0
    return {i:{tuple(x-y for x,y in zip(m,g)):c//h for m,c in p.items()} for i,p in row.items()}

def eliminate(rows,active):
    """Sound for all nonzero active parameters; not a numeric rank computation."""
    rows=[dict(r) for r in rows]
    pivots=[]
    while rows:
        freq=Counter(i for r in rows for i in r)
        candidates=[]
        for j,r in enumerate(rows):
            for i,p in r.items():
                if len(p)==1 and all(e==0 or k in active for k,e in enumerate(next(iter(p)))):
                    candidates.append((len(r),freq[i],j,i))
        if not candidates:break
        _,_,j,i=min(candidates)
        pivot=rows.pop(j); p=pivot.pop(i); pivots.append(i)
        nxt=[]
        for row in rows:
            if i in row:
                c=row.pop(i)
                row={k:add(mul(p,row.get(k,{})),mul(c,pivot.get(k,{})),-1) for k in set(row)|set(pivot)}
                row={k:v for k,v in row.items() if v}
                row=primitive(row,active)
            if row:nxt.append(row)
        rows=nxt
    assert len(pivots)==len(set(pivots))
    return pivots,rows

def sigma(b):
    """The alternating Jacobiator: sum over the three oriented pairings."""
    g={}
    for i,j,k,l in Q:
        v=sum_poly(mul(coeff(b,(*p,m)),coeff(b,(*q,m)))
                   for p,q in (((i,j),(k,l)),((i,k),(l,j)),((i,l),(j,k)))
                   for m in range(N))
        if v:g[i,j,k,l]=v
    return g

def check_kernel(b,g,rows):
    for r in rows:
        assert not sum_poly(mul(p,g.get(Q[i],{})) for i,p in r.items())

def bterm(b,p,q):
    return sum_poly(mul(coeff(b,(*p,i)),coeff(b,(*q,i))) for i in range(N))

def cterm(g,p,q):
    return sum_poly(mul(coeff(g,(*p,*r)),coeff(g,(*q,*r))) for r in P)

def obstruction(b,g):
    # Let E = B B^T + u^2 C_sigma^2, so the two Bianchi differences
    # have a sum independent of u. Here we separately check its constant
    # and u^2 coefficient; 2ab != 0 for all branches tested.
    p,q=((0,1),(5,8));r,s=((0,5),(8,1));t,w=((0,8),(1,5))
    for f,expected in [(lambda p,q:bterm(b,p,q),scale(mul(b[0,1,2],b[0,3,6]),2)),(lambda p,q:cterm(g,p,q),{})]:
        got=add(add(scale(f(p,q),2),f(r,s),-1),f(t,w),-1)
        assert got==expected,(got,expected)

def branch_four():
    b=beta(VAR);rows=constraints(b);pivots,tail=eliminate(rows,{0,1,2,3})
    print('four nonzero: pivots',len(pivots),'tail',len(tail),'free',[Q[i] for i in range(len(Q)) if i not in pivots])
    assert len(pivots)==125 and not tail
    g=sigma(b);assert len(g)==54
    check_kernel(b,g,rows);obstruction(b,g)

def branch_three():
    b=beta(VAR[:3]+[{}]);rows=constraints(b);pivots,tail=eliminate(rows,{0,1,2})
    print('three nonzero: pivots',len(pivots),'tail',len(tail),'free',[Q[i] for i in range(len(Q)) if i not in pivots])
    assert len(pivots)==122
    assert all(len(r)==1 for r in tail)
    free=set(range(len(Q)))-set(pivots)
    diffs=[add(square(VAR[i]),square(VAR[j]),-1) for i,j in combinations(range(3),2)]
    forced=set()
    for i in free:
        ps=[r[i] for r in tail if i in r]
        if all(any(p==d or p==neg(d) for p in ps) for d in diffs):forced.add(i)
    print('forced to zero unless all three magnitudes equal:',[Q[i] for i in sorted(forced)])
    assert len(forced)==3
    g=sigma(b);assert len(g)==27
    check_kernel(b,g,rows);obstruction(b,g)
    # Equal magnitudes: pick independent signed unit vectors on the three
    # lines of the missing fourth direction. Each has three entries +/-1/sqrt(3).
    # Since a,b,c = signs/sqrt(3), the absolute evaluation is |integer|/9.
    for signs in product((-1,1),repeat=3):
        b0={q:{Z:s} for s,C in zip(signs,CLASSES[:3]) for q in C}
        groups=CLASSES[3];best=0
        for v in product((-1,1),repeat=9):
            val=0
            for i,j,k in product(range(3),repeat=3):
                val+=coeff(b0,(groups[0][i],groups[1][j],groups[2][k])).get(Z,0)*v[i]*v[3+j]*v[6+k]
            best=max(best,abs(val))
        assert 2*best*best>81
        print('equal triple',signs,'witness numerator',best)

def branch_two():
    # |a|=|b|=1/sqrt(2). Scale beta by sqrt(2), which does not change
    # the homogeneous linear constraints. Comass equality forces gamma to
    # meet, but not contain, each active line (see proof).
    allowed={i for i,q in enumerate(Q) if all(set(q)&set(L) and not set(L)<=set(q) for C in CLASSES[:2] for L in C)}
    assert len(allowed)==45
    for s in (-1,1):
        b=beta([ONE,{Z:s},{},{}]);rows=constraints(b,allowed)
        pivots,tail=eliminate(rows,set())
        print('two nonzero sign',s,'pivots',len(pivots),'tail',len(tail))
        assert len(pivots)==44 and not tail
        g=sigma(b);assert len(g)==9 and all(QI[q] in allowed for q in g)
        check_kernel(b,g,rows)
    # Use the actual, unscaled formal a,b in the Bianchi identity.
    b=beta(VAR[:2]+[{},{}]);g=sigma(b);obstruction(b,g)

if __name__=='__main__':
    branch_four();branch_three();branch_two()
    print('PASS: all parameter strata excluded by exact polynomial certificates and comass bounds.')
