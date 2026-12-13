#!/usr/bin/env python3
"""Exact relaxed-profile bound and rank-filter oracle for Testart M(k)."""

def canonical_bound(k):
    if k < 3:
        raise ValueError('k must be at least 3')
    if k == 3:
        return 13
    B = 2*k-4
    t = k
    T = t
    for j in range(B-1, 0, -1):
        t = (j+5-t)//2
        assert 2 <= t <= k
        T += t
    return 2*T-k+6

def independent_suffix_dp(k):
    """Optimize all relaxed overlap profiles, no chain-reduction premise."""
    neg = -10**9
    p = {0: [neg]*2 + list(range(2,k+1))}
    best = 3*k-2
    for b in range(1,2*k-2):
        if b > 1:
            q = {}
            for o in range(b):
                if 2*b-o > 2*k-2:
                    continue
                h = 2*(k-b+1)+o
                row = [neg]*(k+1)
                base = max(p.get(o,[neg]))
                pres=[]
                for x in p.get(o-1,[neg]*(k+1)):
                    pres.append(max(x,pres[-1] if pres else neg))
                for t in range(2,min(k,h//2)+1):
                    if base>neg:
                        row[t]=t+base
                    if h-2*t+1>=2:
                        v=pres[min(k,h-2*t+1)]
                        if v>neg:
                            row[t]=max(row[t],t+v)
                if max(row)>neg:
                    q[o]=row
            p=q
        for row in p.values():
            v=max(row)
            if v>neg:
                best=max(best,2*v+3*k-2-2*b)
    return best

def greedy_positions(word, allowed):
    ranks = {v:i for i,v in enumerate(sorted(set(allowed)))}
    selected = []
    ascents = 0
    last = None
    for i, v in enumerate(word):
        if v not in ranks:
            continue
        x = ranks[v]
        new_ascents = ascents + int(last is not None and last < x)
        if x <= new_ascents:
            selected.append(i)
            last, ascents = x, new_ascents
    return selected

def nonminimal_rank_witness(word, k):
    """Complete for unique final occurrence, saturated tail and ascent-essential prefix."""
    tail = set(word[-k:])
    opt = sorted(set(word)-tail)
    tail_positions = set(range(len(word)-k,len(word)))
    for mask in range((1<<len(opt))-1):
        allowed = tail | {v for i,v in enumerate(opt) if mask>>i&1}
        selected = greedy_positions(word, allowed)
        if tail_positions.issubset(selected):
            return selected
    return None

if __name__ == '__main__':
    for k in range(3,61):
        a,b=canonical_bound(k),independent_suffix_dp(k)
        assert a==b,(k,a,b)
    print('All relaxed-profile optimizations k=3..60 agree with linear-time formula.')
    for k in range(3,13):
        print(k,canonical_bound(k))
