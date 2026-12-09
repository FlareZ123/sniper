#!/usr/bin/env python3
"""Exact ordered-palette arrangement and disjoint-clique packing census."""
from itertools import combinations
from fractions import Fraction as Q
from collections import Counter, defaultdict
from functools import lru_cache
from math import gcd
import argparse, time

def patterns(t,s):
    E=list(combinations(range(t),2)); m=len(E)
    pred=[[k for k,(u,v) in enumerate(E[:i]) if u<=a and v<=b] for i,(a,b) in enumerate(E)]
    vals=[0]*m
    def rec(i):
        if i==m:
            yield tuple(vals); return
        a,b=E[i]
        lo=max((vals[k]+1 for k in pred[i]),default=0)
        hi=s-1-((t-2-a)+(t-1-b))
        for v in range(lo,hi+1):
            vals[i]=v
            yield from rec(i+1)
    yield from rec(0)

def norm(v):
    d=gcd(*v)
    if not d:return ()
    j=next(x for x in v if x)
    return tuple(x//(d if j>0 else -d) for x in v)

def pivot(v):return next(i for i,x in enumerate(v) if x)

def reduce(v,R):
    for row in R:
        i=pivot(row)
        if v[i]:
            v=norm(tuple(row[i]*a-v[i]*b for a,b in zip(v,row)))
            if not v:return ()
    return norm(v)

def extend(R,rows):
    for row in rows:
        r=reduce(row,R)
        if r:
            i=pivot(r)
            R=tuple(sorted((r,*(norm(tuple(r[i]*a-v[i]*b for a,b in zip(v,r))) if v[i] else v for v in R)),key=pivot))
    return R

def data(t,s,p):
    E=list(combinations(range(t),2)); S={e:tuple(int(j<x) for j in range(s-1)) for e,x in zip(E,p)}
    a=tuple(x+y-z for x,y,z in zip(S[0,1],S[0,2],S[1,2]))
    V=[a]+[tuple(2*x-y for x,y in zip(S[0,i],a)) for i in range(1,t)]
    R=extend((),(tuple(x+y-2*z for x,y,z in zip(V[i],V[j],S[i,j])) for i,j in E))
    return R,tuple(V)

def dot(x,y):return sum(a*b for a,b in zip(x,y))

def square_solve(A,b):
    """Return exact rational solution for nonsingular square A, otherwise None."""
    r=len(A); M=[list(map(Q,row))+[Q(v)] for row,v in zip(A,b)]
    for i in range(r):
        j=next((j for j in range(i,r) if M[j][i]),None)
        if j is None:return None
        M[i],M[j]=M[j],M[i]
        a=M[i][i]; M[i]=[x/a for x in M[i]]
        for j in range(r):
            if j!=i and M[j][i]:
                a=M[j][i];M[j]=[x-a*y for x,y in zip(M[j],M[i])]
    return tuple(row[-1] for row in M)

@lru_cache(None)
def feasible(R):
    """Positive rational gap vector or None. Conic Caratheodory via exact bases."""
    if not R:raise ValueError('empty row space not used')
    m=len(R[0]); r=len(R)
    if any(all(v>=0 for v in row) for row in R):return None
    if r==m:return None
    if all(sum(row)==0 for row in R):return (Q(1),)*m
    if r==m-1:
        P=[pivot(row) for row in R];j=next(k for k in range(m) if k not in P)
        g=[Q(1)]*m
        for row,i in zip(R,P):g[i]=Q(-row[j],row[i])
        return tuple(g) if min(g)>0 else None
    b=[-sum(row) for row in R]
    for J in combinations(range(m),r):
        h=square_solve([[row[j] for j in J] for row in R],b)
        if h is not None and min(h)>=0:
            g=[Q(1)]*m
            for j,x in zip(J,h):g[j]+=x
            assert all(dot(row,g)==0 for row in R)
            return tuple(g)
    return None

def form(v,R):
    """Exact linear form restricted to the common kernel, in free coordinates."""
    ps=[pivot(row) for row in R]
    return tuple(Q(v[j])-sum(Q(v[i]*row[j],row[i]) for i,row in zip(ps,R)) for j in range(len(v)) if j not in ps)

def subset(A,R):return all(not reduce(a,R) for a in A)

def pack(masks):
    """Exact maximum set packing; return indices of one optimum."""
    masks=tuple(masks); conflict=[]
    for m in masks:
        conflict.append(sum(1<<j for j,x in enumerate(masks) if m&x))
    @lru_cache(None)
    def rec(state):
        if not state:return ()
        js=[j for j in range(len(masks)) if state>>j&1]
        j=max(js,key=lambda j:(state&conflict[j]).bit_count())
        a=rec(state&~(1<<j)); b=(j,)+rec(state&~conflict[j])
        return a if len(a)>=len(b) else b
    return rec((1<<len(masks))-1)

def witness(R,forms,raw):
    """Find a positive integral gap vector avoiding all nonforced label collisions.
    Starting at positive rational g, perturb in positive rational basis directions
    by powers of a small rational q. A nonzero univariate polynomial has only
    finitely many bad q; search exact choices. Translation and doubling make labels integer.
    """
    g=feasible(R);m=len(g);ps=[pivot(row) for row in R];fs=[j for j in range(m) if j not in ps]
    for b in range(2,100000):
        h=list(g)
        for k,j in enumerate(fs,1):h[j]+=Q(1,b**k)
        for i,row in zip(ps,R):h[i]=-sum(Q(row[j],row[i])*h[j] for j in fs)
        if min(h)<=0:continue
        vs=[[dot(v,h) for v in clique] for clique in raw]
        flat=sum(vs,[])
        if len(set(flat))!=len(flat):continue
        from math import lcm
        d=lcm(*(x.denominator for x in flat+h))
        return [[int(d*x) for x in clique] for clique in vs]
    raise RuntimeError('witness search exceeded limit')

def solve(t,s):
    start=time.monotonic(); P=list(patterns(t,s)); by=defaultdict(list)
    for p in P:
        R,V=data(t,s,p)
        if feasible(R) is not None:by[R].append((p,V))
    base=list(by); print('BASE',t,s,len(P),sum(map(len,by.values())),len(base),Counter(map(len,base)),flush=True)
    # all feasible nonempty intersections (row-space joins), grouped by rank
    seen=set(base); queue=list(base)
    for R in queue:
        for B in base:
            if subset(B,R):continue
            J=extend(R,B)
            if J not in seen and feasible(J) is not None:
                seen.add(J);queue.append(J)
    print('FLATS',len(queue),Counter(map(len,queue)),flush=True)
    best=0; best_w=None; hist=Counter()
    for R in queue:
        ids={};masks=[];raw=[];forms=[]
        for B in base:
            if not subset(B,R):continue
            for p,V in by[B]:
                F=[form(v,R) for v in V]
                assert len(set(F))==t
                mask=0
                for f in F:
                    j=ids.setdefault(f,len(ids));mask|=1<<j
                if mask not in masks:
                    masks.append(mask);raw.append(V);forms.append(F)
        opt=pack(masks);hist[len(opt)]+=1
        if len(opt)>best:
            best=len(opt)
            best_w=witness(R,[forms[j] for j in opt],[raw[j] for j in opt])
            palette={a+b for A in best_w for a,b in combinations(A,2)}
            assert len(palette)<=s and len(set(sum(best_w,[])))==t*best
            print('NEW',best,'palette',sorted(palette),'cliques',best_w,flush=True)
    print('RESULT',t,s,best,'hist',dict(sorted(hist.items())),'witness',best_w,'time',round(time.monotonic()-start,3),flush=True)
    return best,best_w
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('t',type=int);p.add_argument('s',type=int);a=p.parse_args();solve(a.t,a.s)
