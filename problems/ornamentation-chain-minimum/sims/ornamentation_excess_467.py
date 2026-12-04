"""Exact small bases and minimal branch-multiset checks for R=4,6,7.
Python 3 standard library only.  The unbounded induction is in the manuscript.
"""
from functools import lru_cache
from math import factorial, prod
from fractions import Fraction

@lru_cache(None)
def trees(n):
    if n == 1:
        return ((),)
    return tuple(sorted({u for t in trees(n-1) for u in insert(t)}))

def insert(t):
    yield tuple(sorted(t+((),)))
    for i, u in enumerate(t):
        for v in insert(u):
            yield tuple(sorted(t[:i]+(v,)+t[i+1:]))

@lru_cache(None)
def size(t):
    return 1+sum(map(size,t))

@lru_cache(None)
def H(t):
    return sum(size(u)+H(u) for u in t)

@lru_cache(None)
def count(t):
    if len(t) != 1:
        num = factorial(H(t))*prod(count((u,)) for u in t)
        den = prod(factorial(H((u,))) for u in t)
        assert num % den == 0
        return num//den
    parent, depth = [], []
    def walk(v,p,h):
        i=len(parent); parent.append(p); depth.append(h)
        for u in v: walk(u,i,h+1)
    walk(t,-1,0)
    target=tuple(depth[1:]); m=len(target)
    @lru_cache(None)
    def f(s):
        if s == target: return 1
        return sum(f(s[:i]+(k+1,)+s[i+1:]) for i,k in enumerate(s)
                   if k<target[i] and (k==target[i]-1 or s[parent[i+1]-1]>k))
    return f((0,)*m)

def path(n):
    return () if n==1 else (path(n-1),)

def decoration(S,legs):
    assert S>=sum(legs)
    return tuple(sorted([path(x) for x in legs]+[()]*(S-sum(legs))))

DATA=((4,2160,8,(2,3)),(6,302400,7,(4,)),(7,1814400,7,(2,4)))

def items(max_size):
    return sorted((H(u),size(u),Fraction(count((u,)),factorial(H((u,)))),u)
                  for n in range(2,max_size+1) for u in trees(n))

def base():
    expected=(1,1,2,4,9,20,48,115,286,719,1842)
    for n in range(1,12):
        S=n-1; ts=trees(n); assert len(ts)==expected[n-1]
        if n<6: continue
        vals=[(count(t),t,H(t)-S) for t in ts]
        unary=min(e for e,t,d in vals if len(t)==1)
        for R,C,n0,legs in DATA:
            if S>=R+1:
                assert unary*C>factorial(S+R),(n,R,unary)
            if n>=n0:
                a=[(e,t) for e,t,d in vals if d>=R]
                best=min(e for e,t in a)
                assert best*C==factorial(S+R),(n,R,best)
                assert [t for e,t in a if e==best]==[decoration(S,legs)]
        print('base',n,len(ts),'unary',unary,flush=True)

def minimal_groups():
    for R,C,n0,legs in DATA:
        arr=items(R); seen=0; equal=[]
        def rec(a,start,d,sz,c):
            nonlocal seen
            if d>=R:
                if d-a[0][0]>=R: return
                S=max(11,sz)
                ratio=C*c*prod(range(S+R+1,S+d+1))
                assert ratio>=1,(R,a,ratio)
                seen+=1
                if ratio==1: equal.append(tuple(sorted(x[3] for x in a)))
                return
            for i in range(start,len(arr)):
                x=arr[i]; rec(a+[x],i,d+x[0],sz+x[1],c*x[2])
        rec([],0,0,0,Fraction(1))
        assert equal==[tuple(sorted(path(x) for x in legs))]
        print('groups',R,len(arr),seen,'unique equality',equal,flush=True)

def layers():
    prev=Fraction(1); counts=[]; thresholds=[]
    for r in range(1,8):
        arr=[x for x in items(r+1) if x[0]<=r]
        def rec(rem,start):
            if rem==0:
                yield Fraction(1),(); return
            for i in range(start,len(arr)):
                d,s,c,u=arr[i]
                if d<=rem:
                    for v,us in rec(rem-d,i): yield c*v,(u,)+us
        a=list(rec(r,0)); vals=sorted(set(v for v,u in a))
        threshold=int(prev/vals[0])-r+1
        print('layer',r,len(a),len(vals),vals[0],vals[-1],threshold,flush=True)
        counts.append((len(a),len(vals))); thresholds.append(threshold)
        if r==5:
            assert vals[0]==Fraction(1,12960)
            assert [tuple(sorted(us)) for v,us in a if v==vals[0]]==[tuple(sorted((path(2),path(2),path(3))))]
        prev=vals[-1]
    assert counts==[(1,1),(2,2),(4,4),(7,7),(12,11),(23,22),(38,35)]
    assert thresholds==[6,5,16,35,86,854,2174]

if __name__=='__main__':
    base(); minimal_groups(); layers(); print('PASS')
