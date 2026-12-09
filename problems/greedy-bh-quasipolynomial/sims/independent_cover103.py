#!/usr/bin/env python3
"""Independent exact integer-affine proof of O'Bryant Conj.9 (no dependencies)."""
from itertools import product, combinations
from functools import cache
from math import gcd
from collections import Counter

# Integer affine expressions in (n,a,b,c), constant last.
Z=(0,0,0,0,0);ONE=(0,0,0,0,1)
n=(1,0,0,0,0);a=(0,1,0,0,0);b=(0,0,1,0,0);c=(0,0,0,1,0)
def add(*xs):return tuple(map(sum,zip(*xs))) if xs else Z
def mul(k,x):return tuple(k*z for z in x)
def const(k):return mul(k,ONE)
def sub(x,y):return add(x,mul(-1,y))
def le(x,y):return sub(x,y) # expression <= 0
def neg(x):return sub(ONE,x) # violation of integer inequality

def simplify(C):
    """Normalize integral variable coefficients, retaining strongest RHS.
    Integer division rounding is sound even after eliminating variables."""
    D={}
    for row in C:
        g=gcd(*row[:4])
        if g==0:
            if row[4]>0:return None
            continue
        key=tuple(t//g for t in row[:4]);rhs=-((-row[4])//g)
        D[key]=max(D.get(key,rhs),rhs)
    for k,v in D.items():
        if mul(-1,k) in D and v+D[mul(-1,k)]>0:return None
    return tuple(sorted(k+(v,) for k,v in D.items()))

@cache
def feasible(C):
    """Necessary feasibility. Eliminate a variable by all opposite-sign pairs.
    Every generated inequality is a nonnegative linear combination and an
    optional valid integer rounding. False is an exact infeasibility proof.
    True is not asserted to prove integer feasibility."""
    if C is None:return False
    if not C:return True
    counts=[(sum(x[i]>0 for x in C)*sum(x[i]<0 for x in C),i) for i in range(4) if any(x[i] for x in C)]
    _,j=min(counts)
    pos=[x for x in C if x[j]>0];minus=[x for x in C if x[j]<0]
    out=[x for x in C if not x[j]]
    for p in pos:
        for q in minus:
            g=gcd(p[j],q[j]);out.append(add(mul(-q[j]//g,p),mul(p[j]//g,q)))
    return feasible(simplify(out))

W=((0,0,0),(0,0,1),(0,1,0),(0,1,1),(1,1,0),(1,1,1),(1,2,0),(2,1,-1),(2,1,0),(2,2,-1),(2,2,0))
V=W[:5]+((2,1,-1),)
ROWS=((5,8,7,6),(5,7,7,9),(4,10,6,4),(7,5,9,3),(6,6,8,8),(6,6,8,6))
# Q,I,J,K affine in n.
D=((0,0,0,1,1),(0,1,0,5,2),(1,1,0,1,1),(2,0,1,5,3),(3,0,1,1,2),(3,1,1,5,5))
def params(r):
    h=add(mul(6,n),const(r));A=add(mul(3,n),const((r+3)//2));B=add(mul(3,n),const((r+1)//2));C=add(mul(3,n),const(r//2));q,i,j,k,l=D[r]
    return h,A,B,C,add(mul(4,n),const(q)),add(n,const(i)),add(n,const(j)),add(mul(k,n),const(l))

def budget(h,A,B,C,d,abc,carry):
    aa,bb,cc=abc;s,u,v=carry
    z=(add(aa,mul(-s,A),const(u)),add(bb,mul(s,B),mul(-u,h),const(v)),add(cc,mul(-s,C),const(-u-v),mul(-v,h)))
    # all nonempty subset sums are <= P, >= -N.
    sums=[add(*(z[i] for i in range(3) if mask>>i&1)) for mask in range(1,8)]
    P=sub(sub(h,d),const(s));N=sub(h,ONE)
    return tuple(x for t in sums for x in (sub(t,P),sub(mul(-1,t),N)))

def lex_lt(x,y):
    """Disjoint integer branches for strict lexicographic inequality."""
    eq=[];out=[]
    for u,v in zip(x,y):
        out.append(tuple(eq+[add(sub(u,v),ONE)]))
        eq.extend([sub(u,v),sub(v,u)])
    return out

def domain(r,prefix):
    h,A,B,C,Q,I,J,K=params(r)
    base=[sub(ONE,n),mul(-1,a),mul(-1,b),mul(-1,c),sub(c,h)]
    for C1,C2,C3 in product(lex_lt((b,c),(h,ONE)),lex_lt((a,b,c),(sub(A,ONE),sub(h,B),add(C,ONE))),lex_lt((a,b,c),(I,J,K)) if prefix else [()]):
        yield simplify(base+list(C1+C2+C3))

# Rather than expanding the full disjunction of each witness into all choices,
# choose a witness whose disjoint first-failed-inequality branches leave the
# fewest feasible cells. Check every retained branch by elimination. All pruning
# is exact and not a heuristic decision about feasibility.
stats=Counter()
def failure_branches(C,w):
    branches=[];cur=C
    for L in w:
        fail=simplify(cur+(neg(L),))
        if feasible(fail):branches.append(fail)
        cur=simplify(cur+(L,))
        if not feasible(cur):break
    return branches

def cover(C,ws,depth=0):
    stats['nodes']+=1
    if not feasible(C):stats['empty']+=1;return
    if not ws:raise AssertionError(('unclosed cell',C))
    best=None
    for j,w in enumerate(ws):
        branches=failure_branches(C,w)
        if not branches:stats['contained']+=1;return
        if best is None or len(branches)<len(best[1]):best=j,branches
    j,branches=best
    for B in branches:cover(B,ws[:j]+ws[j+1:],depth+1)

def check_cover():
    for r in range(6):
        h,A,B,C,Q,I,J,K=params(r)
        for prefix in (False,True):
            d=Q if prefix else sub(Q,ONE);W0=V if prefix else W
            for s,u,v in W0:
                # n>=1 implies e4=d+s>=0 and remaining positive budget >=0.
                for L in (mul(-1,add(d,const(s))),sub(add(d,const(s)),h)):
                    assert L[1:4]==(0,0,0) and L[0]<=0 and L[0]+L[4]<=0
            ws=tuple(budget(h,A,B,C,d,(a,b,c),w) for w in W0)
            stats.clear()
            for cell in domain(r,prefix):cover(cell,ws)
            print('cover',r,int(prefix),dict(stats),'cache',feasible.cache_info(),flush=True)
            feasible.cache_clear()

def check_upper():
    for r in range(6):
        h,A,B,C,Q,I,J,K=params(r)
        # Q>h/2, and canonical digits: verify via affine constraints.
        assert feasible(simplify((sub(ONE,n),sub(mul(2,Q),h)))) is False
        # target is in canonical domain: for all n>=1 each coordinate >=0,
        # c<=h, b<h, a<A-1 (for this table, strict first coordinate suffices).
        for L in (mul(-1,I),mul(-1,J),mul(-1,K),sub(K,h),add(sub(J,h),ONE),add(sub(I,sub(A,ONE)),ONE)):
            assert not feasible(simplify((sub(ONE,n),neg(L)))),(r,L)
        # Exact identity of polynomials verified by evaluating at five integer
        # arguments: both sides degree <=4 in n, so 5 points imply equality.
        for N in range(1,6):
            H=6*N+r;w=(1,H+1,H*H+H+1,((H+3)//2)*H*H+(3*H+2)//2)
            val=lambda L:L[0]*N+L[4]
            T=sum(x*val(L) for x,L in zip(w,(K,J,I,Q)))
            u,v,z,t=ROWS[r]
            assert 6*T==2*H**4+u*H**3+v*H**2+z*H+t
        checked=0
        for carry in product(range(-5,6),range(-5,6),range(-4,5)):
            C0=simplify((sub(ONE,n),)+budget(h,A,B,C,Q,(I,J,K),carry))
            assert not feasible(C0),(r,carry)
            checked+=1
        print('upper',r,checked,flush=True)
        feasible.cache_clear()

def bh(h,ws):
    # Independent literal multiset enumeration, including zeros implicitly.
    from itertools import combinations_with_replacement
    sums=set()
    for idx in combinations_with_replacement(range(len(ws)),h):
        t=sum(ws[i] for i in idx)
        if t in sums:return False
        sums.add(t)
    return True

def check_small():
    for h,T in enumerate((5,20,71,153,366),1):
        w=[0]
        for k in range(5):
            x=w[-1]+1
            while not bh(h,w+[x]):x+=1
            w.append(x)
        assert w[-1]==T
        assert w[:5]==[0,1,h+1,h*h+h+1,((h+3)//2)*h*h+(3*h+2)//2]
        print('small',h,w,flush=True)

if __name__=='__main__':
    check_cover();check_upper();check_small();print('PASS all unbounded residues and all small cases')
