#!/usr/bin/env python3
"""Exact rank-five first-failure envelope and sharp multiplicity antichains.

No numerical root tests or external dependencies. All polynomial sign tests
are rational Sturm computations, and the BFS closes without a depth bound.
"""
from collections import Counter, defaultdict, deque
from fractions import Fraction as F
from functools import lru_cache

D = 5
M = D - 2
ZERO = (0,)
ROOT = ((1,), (1,))


def trim(p):
    p = list(p)
    while len(p) > 1 and p[-1] == 0:
        p.pop()
    return tuple(p) if p else ZERO


def expand(p):
    return (p[0],) + tuple(p[i-1]+p[i] for i in range(1,len(p))) + (p[-1],)


def mass(p):
    return sum(c << (D-j) for j,c in enumerate(p))


def derivative(p):
    return trim(i*p[i] for i in range(1,len(p)))


def divmod_poly(a,b):
    assert b != ZERO
    r=list(map(F,a)); b=tuple(map(F,b))
    q=[F(0)]*max(1,len(r)-len(b)+1)
    while len(r)>=len(b) and any(r):
        n=len(r)-len(b); c=r[-1]/b[-1]; q[n]=c
        for i,v in enumerate(b): r[i+n]-=c*v
        r=list(trim(r))
    return trim(q),trim(r)


def quotient(a,b):
    q,r=divmod_poly(a,b); assert r==ZERO
    return q


def gcd(a,b):
    while b!=ZERO:
        a,b=b,divmod_poly(a,b)[1]
    return tuple(F(c)/a[-1] for c in a) if a!=ZERO else ZERO


def variations(s):
    s=[v>0 for v in s if v]
    return sum(a!=b for a,b in zip(s,s[1:]))


def positive_roots_squarefree(p):
    if len(p)<=1:return 0
    seq=[p,derivative(p)]
    while True:
        r=divmod_poly(seq[-2],seq[-1])[1]
        if r==ZERO:break
        seq.append(tuple(-v for v in r))
    return variations(next(c for c in q if c) for q in seq)-variations(q[-1] for q in seq)


@lru_cache(None)
def nonnegative(p):
    """True iff p(x)>=0 for every real x>0."""
    if all(c>=0 for c in p):return True
    if p[-1]<0 or next(c for c in p if c)<0:return False
    # These are exact negative witnesses, never positive certificates.
    for a,b in [(1,4),(1,3),(1,2),(2,3),(3,4),(4,5),(1,1),(5,4),
                (4,3),(3,2),(2,1),(3,1),(4,1),(8,1)]:
        if sum(c*a**i*b**(len(p)-1-i) for i,c in enumerate(p))<0:return False
    if len(p)==3 and p[0]>0:return p[1]>=0 or p[1]**2<=4*p[0]*p[2]
    # Yun square-free decomposition: positive roots of odd multiplicity
    # are precisely the sign-changing roots on (0,infinity).
    f=tuple(map(F,p)); c=gcd(f,derivative(f)); w=quotient(f,c); i=1
    while len(w)>1:
        y=gcd(w,c); z=quotient(w,y)
        if i%2 and positive_roots_squarefree(z)>0:return False
        w=y; c=quotient(c,y); i+=1
    return True


@lru_cache(None)
def rows(w,j):
    if j==D:return ((w,),)
    u=1 << (D-j)
    return tuple((n,)+v for n in range(w//u+1) for v in rows(w-n*u,j+1))


@lru_cache(None)
def choices(g):
    """All relevant weights: either low successful transition or failure."""
    a=expand(g); out=[]
    for w in range(mass(a)+1):
        rem=w; gp=[]
        for j,c in enumerate(a):
            u=1 << (D-j);k=min(c,rem//u);rem-=k*u;gp.append(c-k)
        gp=trim(gp)
        if rem:out.append((w,None))
        elif any(gp) and len(gp)-1<=M:out.append((w,gp))
        # Empty residual excludes future positive demands. Reaching rank
        # D-1 makes all future demands divisible and payable.
    return tuple(out)


def successors(state):
    g,h=state; H=expand(h); rank=len(H)-1
    assert rank<=D
    for w,gp in choices(g):
        if gp is None and rank<=len(expand(g))-1:continue
        for v in rows(w,0):
            if any(v[rank+1:]) or v[rank]>H[rank] or v[0]>H[0]:continue
            hp=trim(H[i]-v[i] for i in range(len(H)))
            if not nonnegative(hp):continue
            if gp is None:yield 'fail',hp,v
            elif len(hp)-1>=D:yield 'overflow',(gp,hp),v
            else:yield 'step',(gp,hp),v


def graph():
    seen={ROOT};todo=[ROOT];E=defaultdict(list);T=defaultdict(list)
    for s in todo:
        for typ,t,v in successors(s):
            if typ=='step':
                E[s].append((t,v))
                if t not in seen:seen.add(t);todo.append(t)
            else:T[s].append((typ,t,v))
        assert len(seen)<=4410 # fail-closed certificate bound, not a cutoff
    assert len(seen)==4410
    assert sum(map(len,E.values()))==37055
    cnt=Counter(typ for edges in T.values() for typ,t,v in edges)
    assert cnt=={'fail':1287,'overflow':171}
    assert sum(any(c<0 for c in h) for g,h in seen)==1463
    assert len({s for s,edges in T.items() if any(typ=='fail' for typ,t,v in edges)})==53
    assert len({s for s,edges in T.items() if any(typ=='overflow' for typ,t,v in edges)})==24
    return E,T


def dominates(a,b):return all(x<=y for x,y in zip(a,b))


def insert_minimal(L,c):
    if any(dominates(a,c) for a in L):return False
    L[:]=[a for a in L if not dominates(c,a)];L.append(c);return True


def pareto(E,T,no_pure_a=False):
    zero=(0,)*D; caps={ROOT:[zero]}; todo=deque([(ROOT,zero)])
    terminal=defaultdict(list); parent={}
    while todo:
        s,c=todo.popleft()
        if c not in caps[s]:continue
        for typ,t,v in T[s]:
            if no_pure_a and v[0]:continue
            d=tuple(map(max,zip(c,v[1:])))
            if insert_minimal(terminal[typ],d):parent[typ,d]=(s,c,v)
        for t,v in E[s]:
            if no_pure_a and v[0]:continue
            d=tuple(map(max,zip(c,v[1:])))
            if insert_minimal(caps.setdefault(t,[]),d):
                parent[t,d]=(s,c,v);todo.append((t,d))
    witness={}
    for typ,labels in terminal.items():
        for cap in labels:
            s,c,v=parent[typ,cap];seq=[v]
            while (s,c) in parent:
                s,c,v=parent[s,c];seq.append(v)
            assert s==ROOT and c==zero
            witness[typ,cap]=list(reversed(seq))
    return {k:set(v) for k,v in terminal.items()},witness,sum(map(len,caps.values()))


def verify_witness(seq,cap,typ,no_pure_a):
    s=ROOT
    observed=tuple(max(v[j] for v in seq) for j in range(1,D+1))
    assert observed==cap
    for i,v in enumerate(seq,1):
        assert not any(v[i+1:]) and (not no_pure_a or v[0]==0)
        matches=[(k,t) for k,t,w in successors(s) if w==v]
        assert len(matches)==1
        k,s=matches[0]
        assert k==('step' if i<len(seq) else typ)


FULL_FAIL={(0,6,0,1,1),(2,5,0,1,1),(3,0,0,1,1),
           (6,0,1,0,1),(6,0,1,1,0)}
FULL_OVERFLOW={(0,6,0,1,0),(2,5,0,1,0),(3,0,0,1,0),(6,0,1,0,0)}
NO_A_FAIL={(3,0,0,1,1),(6,0,1,0,1),(6,0,1,1,0)}
NO_A_OVERFLOW={(3,0,0,1,0),(6,0,1,0,0)}


def main():
    # Check odd roots, even roots, x=0, and a negative interval missed by
    # common dyadic sample points before replaying the graph.
    assert nonnegative((1,-2,1))
    assert nonnegative((0,1,-2,1))
    assert not nonnegative((1,-3,1))
    # (101x-50)(101x-51), very narrow negative interval.
    assert not nonnegative((2550,-10201,10201))
    E,T=graph()
    for no_a,F0,O0,N0 in [(False,FULL_FAIL,FULL_OVERFLOW,8526),
                          (True,NO_A_FAIL,NO_A_OVERFLOW,5243)]:
        result,witness,n=pareto(E,T,no_a)
        assert result=={'fail':F0,'overflow':O0} and n==N0
        for (typ,cap),seq in sorted(witness.items()):
            verify_witness(seq,cap,typ,no_a)
            print('no_pure_a=',no_a,typ,cap,'witness=',seq)
    print('PASS: 4410 states; 37055 internal edges; 1287 failure and 171 overflow edges; exact Pareto antichains.')


if __name__=='__main__':main()
