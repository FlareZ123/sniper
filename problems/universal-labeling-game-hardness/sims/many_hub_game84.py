#!/usr/bin/env python3
"""Literal adaptive strategy for K_(m,n), n >= 40*m, m >= 2.
The proof is analytic; this replay is a diagnostic, not a premise.
"""
from collections import Counter, defaultdict
import random


def play(m, n, orient):
    assert m >= 2 and n >= 40*m
    p = [0]*n
    hubs = []
    stats = Counter()
    cap = m*n
    threshold = 31*m
    for j in range(m):
        start = p.copy()
        B = 0
        old = []
        todo = set(range(n))
        counts = Counter()

        def forbidden(v):
            s = p[v]
            return ({a-s for a in hubs if a>s} |
                    ({abs(B-s)} if B!=s else set()) |
                    {x-B for x in counts if x>B})

        def move(v, b):
            nonlocal B
            assert v in todo and 1 <= b <= n and b not in forbidden(v), (m,n,j,B,v,b)
            inward = bool(orient(j, v, b, B, p[v], len(todo)))
            if inward:
                B += b
                stats['inward'] += 1
            else:
                p[v] += b
            todo.remove(v)
            old.append(v)
            counts[p[v]] += 1
            stats['moves'] += 1
            # Literal check of every processed edge affected by this move.
            assert all(p[v]!=a for a in hubs)
            assert B not in counts
            return inward

        def greedy():
            while todo:
                v = min(todo)
                f = forbidden(v)
                b = next((b for b in range(n,0,-1) if b not in f), 0)
                assert b
                move(v,b)

        positive = [v for v in range(n) if p[v]>0]
        if len(positive) < threshold:
            stats['small_phase'] += 1
            assert all(a > cap for a in hubs)
            zero = [v for v in range(n) if p[v]==0]
            if len(positive)==1:
                reserve = n-1 if p[positive[0]]==n else n
                tags = [b for b in range(1,n+1) if b!=reserve]
            else:
                tags = list(range(1,len(zero)+1))
            for v,b in zip(zero,tags):
                if move(v,b):
                    stats['zero_first_inward'] += 1
                    break
            if B==0:
                for v in positive:
                    b = n-1 if p[v]==n else n
                    if move(v,b):
                        stats['positive_first_inward'] += 1
                        break
            greedy()
        else:
            stats['large_phase'] += 1
            w=n//20
            bins=defaultdict(list)
            for v in positive:
                bins[(p[v]-1)//w].append(v)
            pairs=[]
            for bucket in bins.values():
                pairs.extend(zip(bucket[::2],bucket[1::2]))
            pairs=pairs[:3*m]
            assert len(pairs)==3*m
            avoid={p[v] for u,v in pairs}
            wins=0
            for u,v in pairs:
                if wins>=m or B>cap:
                    break
                s,t=p[u],p[v]
                assert B!=t
                assert len({x for x in counts if x>B}) <= 5*m-1
                fu,fv=forbidden(u),forbidden(v)
                lo=max(s,t)+(n+1)//2
                hi=min(s,t)+n
                T=next((x for x in range(lo,hi+1)
                        if x-s not in fu and x-t not in fv
                        and B+x-s not in avoid and B+x-t not in avoid),None)
                assert T is not None, (m,n,j,B,s,t,lo,hi)
                stats['pair_attempts'] += 1
                if move(u,T-s):
                    continue
                if not move(v,T-t):
                    wins+=1
                    stats['duplicate_pairs']+=1
            assert wins>=m or B>cap
            stats['large_saved' if wins>=m else 'large_jumped']+=1
            greedy()
        assert not todo and all(B!=x for x in p)
        assert all(a!=x for a in hubs for x in p)
        if sum(x>0 for x in p)<threshold:
            assert B>cap
            stats['small_final_high']+=1
        hubs.append(B)
    return stats


def main():
    rng=random.Random(8404136)
    total=Counter()
    games=0
    for m in (2,3,4,5,8):
        for n in (40*m,40*m+1,64*m):
            modes=[lambda *a: True, lambda *a: False,
                   lambda j,v,b,B,s,r: B< m*n and s>0,
                   lambda j,v,b,B,s,r: j==0 and v<31*m,
                   lambda j,v,b,B,s,r: j==0 and v>=31*m,
                   lambda j,v,b,B,s,r: j==0 and v==n-1,
                   lambda j,v,b,B,s,r: j==0 and v!=n-1]
            modes.extend((lambda *a,prob=q: rng.random()<prob)
                         for q in (0.01,0.1,0.3,0.5,0.7,0.9,0.99))
            modes.extend((lambda j,v,b,B,s,r,k=k: (v>=k if j==0 else s>0))
                         for k in (1,2,31*m-1))
            for mode in modes:
                total.update(play(m,n,mode)); games+=1
    assert all(total[k] for k in ('large_saved','large_jumped','small_final_high','positive_first_inward'))
    print('PASS',games,'full games;',dict(sorted(total.items())))

if __name__=='__main__':
    main()
