#!/usr/bin/env python3
"""Literal adaptive strategy: bipartite graph with m hubs, max degree n>=40m.
No external libraries. Finite tests are diagnostics, not premises of the theorem.
"""
from collections import Counter, defaultdict
import random


def play(neighborhoods, orient):
    m = len(neighborhoods)
    n = max(map(len, neighborhoods))
    assert m >= 2 and n >= 40*m
    ns = [set(row) for row in neighborhoods]
    assert all(len(a)==len(b) for a,b in zip(ns,neighborhoods))
    columns = set().union(*ns)
    S = {v:0 for v in columns}
    hubs = []
    low_zero = []
    stats = Counter()
    cap = m*n
    for j in range(m):
        B=0
        todo=ns[j].copy()
        counts=Counter()
        start_positive={v for v in todo if S[v]>0}
        p=len(start_positive)
        L={a for a in hubs if 1<=a<=n}
        dangerous={v for v in todo-start_positive if any(
            1<=a<=n and v in ns[i] for i,a in enumerate(hubs))}
        assert len(dangerous)<=3*j
        stats['dangerous_zero_columns']+=len(dangerous)

        def forbidden(v, all_hubs=True):
            s=S[v]
            return ({a-s for i,a in enumerate(hubs) if a>s and (all_hubs or v in ns[i])} |
                    ({abs(B-s)} if B!=s else set()) |
                    {x-B for x in counts if x>B})

        def move(v,b):
            nonlocal B
            assert v in todo and 1<=b<=n and b not in forbidden(v,False), (j,B,v,b)
            inward=bool(orient(j,v,b,B,S[v],len(todo)))
            if inward:
                B+=b
                stats['inward']+=1
            else:
                S[v]+=b
            todo.remove(v)
            counts[S[v]]+=1
            stats['moves']+=1
            assert B not in counts
            assert all(S[v]!=a for i,a in enumerate(hubs) if v in ns[i])
            return inward

        def greedy():
            while todo:
                v=min(todo)
                f=forbidden(v)
                b=next((x for x in range(n,0,-1) if x not in f),0)
                assert b
                move(v,b)

        def zeros():
            nonlocal B
            if B==0:
                for v in sorted(dangerous & todo):
                    f=forbidden(v)
                    b=next((x for x in range(n,0,-1) if x not in f),0)
                    assert b
                    if move(v,b):
                        stats['first_dangerous_inward']+=1
                        break
            if B==0:
                free=sorted(v for v in todo if S[v]==0)
                avail=[b for b in range(1,n+1) if b not in counts]
                assert len(avail)>=len(free)
                for v,b in zip(free,avail):
                    assert v not in dangerous
                    if move(v,b):
                        stats['first_free_inward']+=1
                        break
            if B>0:
                zero_list=sorted(v for v in todo if S[v]==0)
                q0=sum(x>B for x in counts)
                initial_q=q0
                b=None
                high_inward=0
                for v in zero_list:
                    if b is None:
                        q=sum(x>B for x in counts)
                        assert q<=q0+3
                        assert (len(L)+q+1)<n-n//3, (n,m,j,p,q0,q,len(L),B)
                        f=forbidden(v)
                        b=next((x for x in range(n,n//3,-1) if x not in f),0)
                        assert b>n//3
                        stats['high_zero_episodes']+=1
                    assert b>n//3
                    if move(v,b):
                        b=None
                        high_inward+=1
                        if high_inward>=3:
                            assert B>n
                assert all(S[v]>0 for v in todo)
                assert sum(x>B for x in counts)<=initial_q+3

        if p>=21*m:
            stats['large_phase']+=1
            w=n//14
            bins=defaultdict(list)
            for v in sorted(start_positive): bins[(S[v]-1)//w].append(v)
            assert len(bins)<=15*m
            pairs=[]
            for bucket in bins.values(): pairs.extend(zip(bucket[::2],bucket[1::2]))
            pairs=pairs[:3*m]
            assert len(pairs)==3*m
            D={S[v] for u,v in pairs}
            wins=0
            for u,v in pairs:
                if wins>=m or B>cap: break
                s,t=S[u],S[v]
                assert B!=t
                assert sum(x>B for x in counts)<=5*m-1
                fu,fv=forbidden(u),forbidden(v)
                lo=max(s,t)+(n+1)//2
                hi=min(s,t)+n
                T=next((x for x in range(lo,hi+1) if x-s not in fu and x-t not in fv
                        and B+x-s not in D and B+x-t not in D),None)
                assert T is not None
                stats['pair_attempts']+=1
                if move(u,T-s): continue
                if not move(v,T-t):
                    wins+=1
                    stats['duplicate_pairs']+=1
            assert wins>=m or B>cap
            stats['large_saved' if wins>=m else 'large_jumped']+=1
            if B<=cap:
                zeros()
            greedy()
        else:
            stats['small_phase']+=1
            for v in sorted(start_positive):
                f=forbidden(v)
                b=next((x for x in range(n,0,-1) if x not in f),0)
                assert b and B==0
                if move(v,b):
                    stats['first_positive_inward']+=1
                    break
            zeros()
            if todo:
                assert sum(x>B for x in counts)+len(todo)+j+1<=n
            greedy()
        assert not todo and all(B!=S[v] for v in ns[j])
        assert all(a!=S[v] for i,a in enumerate(hubs) for v in ns[i])
        if 1<=B<=n:
            z=sum(S[v]==0 for v in ns[j])
            assert z<=3
            stats['low_hubs']+=1
            stats['low_hub_zero_neighbors']+=z
            low_zero.append(z)
        hubs.append(B)
    assert all(a!=S[v] for i,a in enumerate(hubs) for v in ns[i])
    return stats


def graphs(m,n,rng):
    # Full, disjoint, nested, a large overlap, a small overlap, and
    # independently sampled rows with variable degrees and universe sizes.
    yield [list(range(n)) for i in range(m)]
    yield [list(range(i*n,(i+1)*n)) for i in range(m)]
    yield [list(range(n))]+[list(range(max(1,n-i*n//m))) for i in range(1,m)]
    yield [list(range(n))]+[list(range(i*n//(2*m),i*n//(2*m)+n)) for i in range(1,m)]
    yield [list(range(i*(n-3),(i+1)*(n-3)+3)) for i in range(m)]
    for u in (n+1, 2*n, 4*n):
        yield [rng.sample(range(u),n)]+[rng.sample(range(u),rng.randrange(n+1)) for i in range(1,m)]


def main():
    rng=random.Random(840413602)
    total=Counter()
    games=0
    for m in (2,3,4,8):
        for n in (40*m,40*m+1):
            for g in graphs(m,n,rng):
                modes=[lambda *a:True,lambda *a:False,
                       lambda j,v,b,B,s,r: B<m*n and s>0,
                       lambda j,v,b,B,s,r: j==0 and v==min(g[0]),
                       lambda j,v,b,B,s,r: j==0 and v!=min(g[0]),
                       lambda j,v,b,B,s,r: j%2==0 and r%3==0,
                       lambda j,v,b,B,s,r: B+b<=n and (s==0 or j%2==0),
                       lambda j,v,b,B,s,r: B==0 and r<=n//2,
                       lambda j,v,b,B,s,r: B==0 and r>n//2]
                modes.extend((lambda *a,prob=q:rng.random()<prob)
                             for q in (0.2,0.8))
                for mode in modes:
                    total.update(play(g,mode)); games+=1
    assert all(total[k] for k in ('large_saved','large_jumped','low_hubs','dangerous_zero_columns',
                                  'first_dangerous_inward','first_positive_inward','first_free_inward',
                                  'high_zero_episodes'))
    print('PASS',games,'full games;',dict(sorted(total.items())))

if __name__=='__main__':
    main()
