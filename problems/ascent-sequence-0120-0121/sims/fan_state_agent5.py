#!/usr/bin/env python3
"""Exact scalar word-state DP for 0120-avoiding ascent sequences.

F = unused rank, I = seen rank with no larger successor, C/T =
continuing/terminal member of a finite-threshold fan. A fan points to
its next seen rank after T, ignoring F. State also stores last rank p.
Run python3 fan_state_agent5.py --max-n 20 --literal-n 8.
"""
from argparse import ArgumentParser
from collections import defaultdict, Counter
from itertools import combinations
from math import comb

F, I, C, T = range(4)
INITIAL = ((I,F),0)

def fan_targets(w):
    seen = [i for i,t in enumerate(w) if t != F]
    h = {}
    pending = []
    for i in seen:
        if pending and w[pending[-1]] == T:
            h.update((j,i) for j in pending)
            pending.clear()
        if w[i] == I:
            assert not pending
            h[i] = None
        else:
            pending.append(i)
    assert not pending and w[-1] == F
    return h

def child(w,p,q,h=None):
    if q == p:
        return w,p
    if h is None:
        h = fan_targets(w)
    dead = {j for j,t in h.items() if t is not None and t < q}
    assert q not in dead
    a = [v for j,v in enumerate(w[:q]) if j not in dead]
    live = [i for i,t in enumerate(a) if t != F]
    for j in live:
        a[j] = C
    if live:
        a[live[-1]] = T
    p_new = len(a)
    a.append(I if w[q] == F else w[q])
    a.extend(v for j,v in enumerate(w[q+1:],q+1) if j not in dead)
    if q > p:
        a.append(F)
    return tuple(a),p_new

def encode_literal(w):
    """Independent first-occurrence/subsequence definition, no recurrence."""
    bound = 1+sum(a<b for a,b in zip(w,w[1:]))
    first = {}
    for j,v in enumerate(w):
        first.setdefault(v,j)
    raw = {}
    for v,j in first.items():
        later = [x for x in w[j+1:] if x>v]
        if any(a<b for a,b in zip(later, later[1:])):
            continue
        raw[v] = min(later) if later else None
    avail = [v for v in range(bound+1) if v in raw or v not in first]
    rank = {v:i for i,v in enumerate(avail)}
    tags = [F]*len(avail)
    seen = sorted(raw)
    for i,v in enumerate(seen):
        t = raw[v]
        if t is None:
            tags[rank[v]] = I
        else:
            assert t in rank and i+1<len(seen)
            tags[rank[v]] = T if seen[i+1]==t else C
    state = tuple(tags),rank[w[-1]]
    h = fan_targets(state[0])
    assert h == {rank[v]:None if t is None else rank[t] for v,t in raw.items()}
    assert all(t == state[1] for j,t in h.items() if j < state[1])
    return state

def avoids_literal(w):
    return not any(w[i] == w[l] and w[i] < w[j] < w[k]
                   for i,j,k,l in combinations(range(len(w)),4))

def literal_counts(n):
    frontier = [(0,)]
    for m in range(1,n+1):
        states = Counter(map(encode_literal,frontier))
        yield m, len(frontier), states
        nxt = []
        for w in frontier:
            B=1+sum(a<b for a,b in zip(w,w[1:]))
            state=encode_literal(w)
            literal_children=[]
            for q in range(B+1):
                v=w+(q,)
                if avoids_literal(v):
                    literal_children.append(encode_literal(v))
                    if m<n: nxt.append(v)
            assert Counter(literal_children)==Counter(child(*state,q) for q in range(len(state[0])))
        frontier = nxt

def main():
    parser=ArgumentParser()
    parser.add_argument('--max-n',type=int,default=20)
    parser.add_argument('--literal-n',type=int,default=8)
    args=parser.parse_args()
    assert 0<=args.literal_n<=args.max_n
    literal={m:(total,states) for m,total,states in literal_counts(args.literal_n)}
    d={INITIAL:1}
    primitive={INITIAL:1}
    primitive_totals=[]
    fib=[0,1]
    for _ in range(2,2*args.max_n+10):fib.append(fib[-1]+fib[-2])
    print('n total primitive states max_K formal_bound')
    for n in range(1,args.max_n+1):
        pt=sum(primitive.values()); primitive_totals.append(pt)
        total=sum(d.values())
        assert total==sum(comb(n-1,m-1)*primitive_totals[m-1] for m in range(1,n+1))
        if n in literal:
            assert (total,d)==literal[n]
        Kmax=2+n//2
        assert max(map(lambda x:len(x[0]),d))==Kmax
        formal_bound=sum(sum(comb(K-1,s)*fib[2*s] for s in range(1,K)) for K in range(2,Kmax+1))
        assert len(d)<=formal_bound
        print(n,total,pt,len(d),Kmax,formal_bound,flush=True)
        if n==args.max_n:break
        nd=defaultdict(int); np=defaultdict(int)
        for (w,p),v in d.items():
            h=fan_targets(w)
            assert all(t==p for j,t in h.items() if j<p)
            pv=primitive.get((w,p),0)
            for q in range(len(w)):
                s=child(w,p,q,h)
                nd[s]+=v
                if q!=p and pv:np[s]+=pv
        d,primitive=dict(nd),dict(np)
    print('PASS: literal definition, child multiset, primitive inflation, sharp live-rank cap, formal-state bound')

if __name__=='__main__':main()
