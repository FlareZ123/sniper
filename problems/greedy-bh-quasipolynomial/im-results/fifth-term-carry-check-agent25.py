"""Dependency-free exact proof of the linear carry covering claims."""
from itertools import product
from functools import lru_cache
from math import gcd
from collections import Counter
from time import perf_counter

# Affine expression: coefficients of (n,a,b,c), then constant.
D=4
Z=(0,)*5
n,a,b,c=[tuple(int(i==j) for i in range(5)) for j in range(4)]
def const(k): return (0,0,0,0,k)
def plus(*v):return tuple(map(sum,zip(*v))) if v else Z
def scale(k,v):return tuple(k*x for x in v)
def sub(x,y):return plus(x,scale(-1,y))
def affine(m,k):return plus(scale(m,n),const(k))
# Constraint: expression <= 0.
def le(x,y):return sub(x,y)
def eq(x,y):return (le(x,y),le(y,x))
def lt(x,y):return le(plus(x,const(1)),y) # valid for integer arguments

def norm(q):
    g=gcd(*q)
    return tuple(x//g for x in q) if g>1 else q

def simplify(qs):
    best={}
    for q in qs:
        q=norm(q)
        v=q[:-1];k=q[-1]
        if not any(v):
            if k>0:return None
            continue
        # Same coefficient vector: larger constant is stronger.
        if v not in best or k>best[v]:best[v]=k
    return tuple(sorted(v+(k,) for v,k in best.items()))

stats=Counter()
@lru_cache(maxsize=200000)
def feasible(qs):
    """Exact rational feasibility by Fourier-Motzkin elimination."""
    stats['fm']+=1
    qs=simplify(qs)
    if qs is None:return False
    if not qs:return True
    live=[i for i in range(D) if any(q[i] for q in qs)]
    if not live:return True
    i=min(live,key=lambda i: sum(q[i]>0 for q in qs)*sum(q[i]<0 for q in qs))
    pos=[q for q in qs if q[i]>0];neg=[q for q in qs if q[i]<0];zero=[q for q in qs if q[i]==0]
    comb=(plus(scale(-v[i],u),scale(u[i],v)) for u in pos for v in neg)
    r=simplify((*zero,*comb))
    return r is not None and feasible(r)

def lex_branches(xs,ys):
    return [tuple(q for j in range(i) for q in eq(xs[j],ys[j]))+(lt(xs[i],ys[i]),) for i in range(len(xs))]

DIGITS=[[(4,0),(1,0),(1,0),(1,1)],[(4,0),(1,1),(1,0),(5,2)],[(4,1),(1,1),(1,0),(1,1)],[(4,2),(1,0),(1,1),(5,3)],[(4,3),(1,0),(1,1),(1,2)],[(4,3),(1,1),(1,1),(5,5)]]
W=((0,0,0),(0,0,1),(0,1,0),(0,1,1),(1,1,0),(1,1,1),(1,2,0),(2,1,-1),(2,1,0),(2,2,-1),(2,2,0))
V=W[:5]+(W[7],)

def setup(r):
    h=affine(6,r);A=affine(3,(r+3)//2);B=affine(3,(r+1)//2);C=affine(3,r//2)
    Q,I,J,K=map(lambda d:affine(*d),DIGITS[r]);return h,A,B,C,Q,I,J,K

def witness(r,mode,w):
    h,A,B,C,Q,I,J,K=setup(r);s,u,v=w;d4=plus(Q,const(-1)) if mode=='previous' else Q
    x=plus(a,scale(-s,A),const(u));y=plus(b,scale(s,B),scale(-u,h),const(v));z=plus(c,scale(-s,C),const(-u),scale(-v,plus(h,const(1))))
    p=sub(h,plus(d4,const(s)));m=plus(h,const(-1))
    good=[]
    for mask in range(1,8):
        t=plus(*(e for i,e in enumerate((x,y,z)) if mask>>i&1));good.extend([le(t,p),le(scale(-1,t),m)])
    return tuple(good)

def bad(q):return plus(scale(-1,q),const(1)) # q>0 iff -q+1<=0 for integer q

def cover(qs,clauses):
    """Return true iff all leaves of this exact refutation close."""
    stats['node']+=1
    qs=simplify(qs)
    if qs is None or not feasible(qs):return True
    if not clauses:return False
    best=None
    filtered=[]
    for i,cl in enumerate(clauses):
        viable=[];branches=[]
        for q in cl:
            r=simplify((*qs,q))
            if r is not None and feasible(r):
                viable.append(q);branches.append(r)
        if not branches:return True
        filtered.append(tuple(viable))
        branches=list(dict.fromkeys(branches))
        if best is None or len(branches)<len(best[1]):best=(i,branches)
        if len(branches)==1:
            # Keep untested clauses unchanged, and preserve the already-pruned ones.
            filtered.extend(clauses[i+1:]);break
    i,branches=best;rest=tuple(filtered[:i]+filtered[i+1:])
    return all(cover(r,rest) for r in branches)

def prove(r,mode):
    h,A,B,C,Q,I,J,K=setup(r)
    base=(le(const(1),n),le(Z,a),le(Z,b),le(Z,c),le(c,h))
    db=lex_branches((b,c),(h,const(1)))
    dr=lex_branches((a,b,c),(plus(A,const(-1)),sub(h,B),plus(C,const(1))))
    dp=lex_branches((a,b,c),(I,J,K)) if mode=='prefix' else [()]
    clauses=tuple(tuple(bad(q) for q in witness(r,mode,w)) for w in (W if mode=='previous' else V))
    return all(cover((*base,*p,*q,*z),clauses) for p,q,z in product(db,dr,dp))

def target(r):
    h,A,B,C,Q,I,J,K=setup(r)
    domain=(le(const(1),n),*eq(a,I),*eq(b,J),*eq(c,K))
    for s,u,v in product(range(-5,6),range(-5,6),range(-4,5)):
        # If d4+s < 0, the inequalities still relax the exact positive/negative constraints.
        if feasible(tuple(sorted((*domain,*witness(r,'target',(s,u,v)))))):
            return False
    return True

def small():
    expected=(5,20,71,153,366)
    for h in range(1,6):
        g=[1,h+1,h*h+h+1,((h+3)//2)*h*h+(3*h+2)//2]
        forbidden=set()
        for d in product(range(-h,h+1),repeat=4):
            p=sum(max(0,x) for x in d);m=sum(max(0,-x) for x in d)
            if p>h:continue
            q=sum(x*y for x,y in zip(d,g))
            for r in range(1,h-m+1):
                if q>=0 and q%r==0:forbidden.add(q//r)
        mex=next(x for x in range(g[-1]+1,h*g[-1]+2) if x not in forbidden)
        assert mex==expected[h-1]
        print('small',h,mex,flush=True)

if __name__=='__main__':
    for r in ([int(__import__('sys').argv[1])] if len(__import__('sys').argv)>1 else range(6)):
        for mode in ('previous','prefix','target'):
            stats.clear();feasible.cache_clear();t=perf_counter();ok=target(r) if mode=='target' else prove(r,mode)
            print(r,mode,ok,dict(stats),round(perf_counter()-t,3),flush=True)
            assert ok
    small()
