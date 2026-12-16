#!/usr/bin/env python3
"""Exact rank-histogram optimizer for weighted binary prefix replacement.

A word of length k and A occurrences of a has mass 2**A.  If marker=True,
append a new depth N with N-K >= 2**(K+1) and demand 2**N. The cost of the
marker is eliminated analytically, so N never enters the computation.
No external solver or floating-point arithmetic is used.
"""
from functools import lru_cache
from math import comb
from dataclasses import dataclass


def canonical(w,k):
    assert w >= 0 and k >= 0
    return tuple((w>>j)&1 for j in range(k))+(w>>k,)


def expand(stock, gap):
    if gap == 0: return stock
    out=[0]*(len(stock)+gap)
    bs=[comb(gap,i) for i in range(gap+1)]
    for i,x in enumerate(stock):
        if x:
            for j,b in enumerate(bs): out[i+j]+=x*b
    return tuple(out)


def mass(stock): return sum(x<<j for j,x in enumerate(stock))


def marker_cost(stock):
    """Return exact min marker count, or None if there is no free prefix."""
    for j in range(len(stock)-1,-1,-1):
        if stock[j]:
            d=len(stock)-1-j
            return max(1<<d, (2<<d)-stock[j])
    return None


def marker_lower(stock):
    for j in range(len(stock)-1,-1,-1):
        if stock[j]: return 1<<(len(stock)-1-j)
    return None


def min_select(stock,w):
    """Descending dyadic greedy; minimum number of coins if feasible."""
    take=[0]*len(stock)
    for j in range(len(stock)-1,-1,-1):
        take[j]=min(stock[j],w>>j)
        w-=take[j]<<j
    return tuple(take) if w==0 else None


def selections(stock,w,budget):
    """All exact histograms of at most budget leaves; no duplicate histograms.
    Canonical coins split into two lower coins. At each rank choose how many
    canonical/arriving coins to split, all other coins are selected leaves.
    """
    k=len(stock)-1
    c=canonical(w,k)
    room=budget-sum(c)
    if room<0: return
    take=[0]*(k+1)
    def visit(j,incoming,remaining):
        a=c[j]+incoming
        if j==0:
            if a<=stock[0]:
                take[0]=a
                yield tuple(take)
            return
        lower=max(0,a-stock[j]); upper=min(a,remaining)
        for s in range(lower,upper+1):
            take[j]=a-s
            yield from visit(j-1,2*s,remaining-s)
    yield from visit(k,0,room)


@dataclass(frozen=True)
class Result:
    cost: int | None
    short: int | None
    marker: int | None
    witness: tuple | None
    nodes: int
    exhausted: bool


def solve(weights, marker=True, budget=None, node_limit=None):
    """weights[k-1]=W_k. If budget is supplied, optimize among cost <=budget.
    A cost=None, exhausted=True result is an exact infeasibility certificate
    for that budget (or all costs if no budget). A node_limit abort is labelled.
    """
    W=tuple(map(int,weights))
    assert all(w>=0 for w in W)
    K=len(W)
    layers=[(k,w) for k,w in enumerate(W,1) if w]
    if not layers:
        val=1 if marker else 0
        return Result(val if budget is None or val<=budget else None,
                      0 if budget is None or val<=budget else None,
                      val if budget is None or val<=budget else None,
                      () if budget is None or val<=budget else None,1,True)
    # Strictly correct even if weights contain intermediate zero layers.
    residual=1; scalar_lb=1 if marker else 0
    for k,w in enumerate(W,1):
        residual=3*residual-w
        if residual<0 or (marker and residual==0):
            return Result(None,None,None,None,0,True)
        if marker:
            scalar_lb=max(scalar_lb,1<<max(0,k-(residual.bit_length()-1)))
    # A finite global bound on every possible short realization and marker.
    # For no feasible profile, greedy impossibility is NOT needed for correctness.
    best=(budget+1 if budget is not None else (1<<(K+2))+1)
    best_wit=None; best_s=None; best_m=None
    # Fast feasible incumbent: greedy exact short selection.
    st=(1,); prev=0; path=[]; short=0
    for k,w in layers:
        st=expand(st,k-prev); prev=k
        sel=min_select(st,w)
        if sel is None: break
        short+=sum(sel); path.append((k,sel))
        st=tuple(x-y for x,y in zip(st,sel))
    else:
        m=marker_cost(expand(st,K-prev)) if marker else 0
        if m is not None and short+m<best:
            best=short+m; best_wit=tuple(path); best_s=short; best_m=m
    m=len(layers)
    suffix=[0]*(m+1)
    for i in range(m-1,-1,-1):
        k,w=layers[i]; suffix[i]=suffix[i+1]+sum(canonical(w,k))
    seen={}; nodes=0; stopped=False
    def dfs(i,prev,stock,cost,path):
        nonlocal best,best_wit,best_s,best_m,nodes,stopped
        if stopped:return
        nodes+=1
        if node_limit is not None and nodes>node_limit:
            stopped=True;return
        ml=marker_lower(stock) if marker else 0
        if ml is None:return
        ml=max(ml,scalar_lb)
        if cost+suffix[i]+ml>=best:return
        key=(i,stock)
        old=seen.get(key)
        if old is not None and old<=cost:return
        seen[key]=cost
        if i==m:
            mc=marker_cost(expand(stock,K-prev)) if marker else 0
            if mc is not None and cost+mc<best:
                best=cost+mc;best_wit=tuple(path);best_s=cost;best_m=mc
            return
        k,w=layers[i]
        avail=expand(stock,k-prev)
        if mass(avail)<w:return
        cap=best-1-cost-suffix[i+1]-ml
        for x in selections(avail,w,cap):
            c=sum(x)
            # incumbent may improve during enumeration
            if cost+c+suffix[i+1]+ml>=best:continue
            free=tuple(a-b for a,b in zip(avail,x))
            dfs(i+1,k,free,cost+c,path+[(k,x)])
            if stopped:return
    dfs(0,0,(1,),0,[])
    return Result(best if best_wit is not None else None,best_s,best_m,best_wit,nodes,not stopped)


def profile(words):
    K=max(map(len,words),default=0)
    out=[0]*K
    for w in words: out[len(w)-1]+=1<<w.count('a')
    return tuple(out)


def ud(words):
    """Literal Sardinas-Patterson reachability. Words must be distinct."""
    C=tuple(words)
    if not all(C) or len(set(C))!=len(C):return False
    stack=[v[len(u):] for u in C for v in C if u!=v and v.startswith(u)]
    seen=set()
    while stack:
        r=stack.pop()
        if not r:return False
        if r in seen:continue
        seen.add(r)
        for w in C:
            if r.startswith(w):stack.append(r[len(w):])
            if w.startswith(r):stack.append(w[len(r):])
    return True


def check_witness(weights,result,marker=True):
    if result.cost is None:return False
    sel=dict(result.witness)
    st=(1,);cost=0
    for k,w in enumerate(weights,1):
        a=expand(st,1);x=sel.get(k,(0,)*(k+1))
        assert len(x)==k+1 and all(0<=b<=c for b,c in zip(x,a))
        assert mass(x)==w
        st=tuple(c-b for b,c in zip(x,a));cost+=sum(x)
    mc=marker_cost(st) if marker else 0
    assert cost==result.short and mc==result.marker and cost+mc==result.cost
    return True


if __name__=='__main__':
    import argparse,json
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('words',nargs='*')
    parser.add_argument('--weights',type=str,help='comma-separated depth weights')
    parser.add_argument('--budget',type=int)
    parser.add_argument('--node-limit',type=int)
    parser.add_argument('--no-marker',action='store_true')
    a=parser.parse_args()
    W=tuple(map(int,a.weights.split(','))) if a.weights else profile(a.words)
    ans=solve(W,not a.no_marker,a.budget,a.node_limit)
    if ans.cost is not None:check_witness(W,ans,not a.no_marker)
    print(json.dumps(ans.__dict__))
