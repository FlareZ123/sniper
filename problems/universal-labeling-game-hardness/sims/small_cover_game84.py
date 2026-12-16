#!/usr/bin/env python3
"""Literal adaptive strategy for small vertex covers, plus exact large joins.
The unbounded proof is analytic; these are finite diagnostics.
"""
from collections import Counter, defaultdict
import random


def play(neighborhoods, core_edges, orient, join=False):
    m=len(neighborhoods)
    ns=[set(row) for row in neighborhoods]
    core=[set() for _ in range(m)]
    edges=set()
    for i,j in core_edges:
        assert 0<=i<j<m and (i,j) not in edges
        edges.add((i,j)); core[i].add(j); core[j].add(i)
    columns=set().union(*ns)
    n=len(columns) if join else max(len(ns[i])+len(core[i]) for i in range(m))
    assert m>=2 and n>=52*m and all(len(row)<=n for row in ns)
    if join: assert all(row==columns for row in ns)
    S={v:0 for v in columns}; H=[0]*m
    processed=[set() for _ in range(m)]
    stats=Counter()
    # Preprocess the core with the ordinary two-reply greedy rule.
    for i,j in sorted(edges):
        forbidden=({H[u]-H[i] for u in processed[i] if H[u]>H[i]} |
                   {H[u]-H[j] for u in processed[j] if H[u]>H[j]} |
                   ({abs(H[i]-H[j])} if H[i]!=H[j] else set()))
        b=next(x for x in range(1,n+1) if x not in forbidden)
        if orient(-1,i,b,H[i],H[j],m): H[i]+=b
        else: H[j]+=b
        processed[i].add(j); processed[j].add(i)
        assert all(H[a]!=H[b] for a in range(m) for b in processed[a])
        stats['core_moves']+=1
    initial=H.copy()
    order=sorted(range(m),key=lambda i:(initial[i]==0,i))
    finished=[]
    cap=m*n
    for j,u in enumerate(order):
        B=H[u]
        reserve_I={initial[i] for i in order[j+1:] if initial[i]>0}
        A={H[i] for i in finished}|reserve_I
        assert len(A)<=m-1
        R={H[i] for i in core[u]}
        counts=Counter(); todo=ns[u].copy()
        start_positive={v for v in todo if S[v]>0}; p=len(start_positive)
        dangerous={v for v in todo-start_positive if any(
            1<=H[i]<=n and v in ns[i] for i in finished)}
        assert len(dangerous)<=3*j
        assert B==0 or B not in S.values()
        assert all(a not in S.values() for a in reserve_I)
        stats['dangerous_zero_columns']+=len(dangerous)
        assert not any(S[v]==B for v in start_positive)

        def forbidden(v, reserve=True):
            s=S[v]
            outward=A if reserve else {H[i] for i in finished if v in ns[i]}
            return ({a-s for a in outward if a>s} |
                    ({abs(B-s)} if B!=s else set()) |
                    {x-B for x in counts if x>B} |
                    {a-B for a in R if a>B})

        def move(v,b,reserve=True):
            nonlocal B
            assert v in todo and 1<=b<=n and b not in forbidden(v,reserve), (j,u,B,v,b)
            # Independently check all actual constraints for BOTH replies.
            assert b not in forbidden(v,False)
            inward=bool(orient(j,v,b,B,S[v],len(todo)))
            if inward:
                B+=b; H[u]=B; stats['inward']+=1
            else:
                S[v]+=b
                assert S[v] not in reserve_I
                if reserve_I: stats['reservation_checked']+=1
            todo.remove(v); counts[S[v]]+=1; stats['moves']+=1
            assert B not in counts and B not in R
            assert all(S[v]!=H[i] for i in finished if v in ns[i])
            return inward

        def greedy():
            while todo:
                v=min(todo); f=forbidden(v)
                b=next((x for x in range(n,0,-1) if x not in f),0)
                assert b
                move(v,b)

        def zeros():
            if B==0:
                for v in sorted(dangerous & todo):
                    f=forbidden(v); b=next((x for x in range(n,0,-1) if x not in f),0)
                    assert b
                    if move(v,b):
                        stats['first_dangerous_inward']+=1
                        break
            if B==0:
                free=sorted(v for v in todo if S[v]==0)
                avail=[b for b in range(1,n+1) if b not in counts and b not in R]
                assert len(avail)>=len(free)
                for v,b in zip(free,avail):
                    assert v not in dangerous
                    if move(v,b,False):
                        stats['first_free_inward']+=1
                        break
            if B>0:
                q0=sum(x>B for x in counts); b=None; hi=0
                for v in sorted(v for v in todo if S[v]==0):
                    if b is None:
                        q=sum(x>B for x in counts)
                        assert q<=q0+3
                        assert len(A)+len(R)+q+1<n-n//3
                        f=forbidden(v); b=next((x for x in range(n,n//3,-1) if x not in f),0)
                        assert b>n//3
                        stats['high_zero_episodes']+=1
                    if move(v,b):
                        b=None; hi+=1
                        if hi>=3: assert B>n
                assert all(S[v]>0 for v in todo)
                assert sum(x>B for x in counts)<=q0+3

        if p>=29*m:
            stats['large_phase']+=1
            w=n//18; bins=defaultdict(list)
            for v in sorted(start_positive): bins[(S[v]-1)//w].append(v)
            assert len(bins)<=21*m
            pairs=[]
            for bucket in bins.values(): pairs.extend(zip(bucket[::2],bucket[1::2]))
            pairs=pairs[:4*m]; assert len(pairs)==4*m
            D={S[v] for u,v in pairs}; wins=0
            assert B not in D
            for a,v in pairs:
                if wins>=2*m or B>cap: break
                s,t=S[a],S[v]
                assert B!=t and sum(x>B for x in counts)<=6*m-1
                fu,fv=forbidden(a),forbidden(v)
                lo=max(s,t)+(n+1)//2; hi=min(s,t)+n
                T=next((x for x in range(lo,hi+1) if x-s not in fu and x-t not in fv
                        and B+x-s not in D and B+x-t not in D),None)
                assert T is not None
                stats['pair_attempts']+=1
                if move(a,T-s): continue
                if not move(v,T-t): wins+=1; stats['duplicate_pairs']+=1
            assert wins>=2*m or B>cap
            stats['large_saved' if wins>=2*m else 'large_jumped']+=1
            if B<=cap: zeros()
            greedy()
        else:
            stats['small_phase']+=1
            if B==0:
                for v in sorted(start_positive):
                    f=forbidden(v); b=next((x for x in range(n,0,-1) if x not in f),0)
                    assert b
                    if move(v,b):
                        stats['first_positive_inward']+=1
                        break
            if join and B==0:
                assert all(not 1<=x<=n for x in R)
            zeros()
            if todo: assert sum(x>B for x in counts)+len(todo)+len(A)+len(R)+1<=n
            greedy()
        assert not todo and H[u]==B and all(B!=S[v] for v in ns[u])
        assert all(H[i]!=H[k] for i,k in edges)
        assert all(H[i]!=S[v] for i in finished for v in ns[i])
        if 1<=B<=n:
            z=sum(S[v]==0 for v in ns[u]); assert z<=3
            stats['low_hubs']+=1; stats['low_hub_zero_neighbors']+=z
        finished.append(u)
        assert all(a not in S.values() for a in reserve_I)
    assert all(H[i]!=S[v] for i in range(m) for v in ns[i])
    return stats


def main():
    rng=random.Random(840413603)
    total=Counter(); games=0
    for m in (2,3,4,6):
        for n in (52*m,):
            complete=[(i,j) for i in range(m) for j in range(i+1,m)]
            star=[(0,j) for j in range(1,m)]
            path=[(i,i+1) for i in range(m-1)]
            random_core=[e for e in complete if rng.random()<.5]
            for core in ([],complete,star,path,random_core):
                degree=[sum(i in e for e in core) for i in range(m)]
                cases=[([[v for v in range(n)] for _ in range(m)],True),
                       ([list(range(n-degree[i])) for i in range(m)],False),
                       ([list(range(i*n,i*n+n-degree[i])) for i in range(m)],False),
                       ([list(range(n-degree[0]))]+[rng.sample(range(2*n),rng.randrange(n-degree[i]+1))
                                                    for i in range(1,m)],False)]
                for g,join in cases:
                    modes=[lambda *a:True,lambda *a:False,
                           lambda j,v,b,B,s,r: j>=0 and s>0 and B<m*n,
                           lambda j,v,b,B,s,r: j<0 or (B+b<=n and s==0),
                           lambda j,v,b,B,s,r: j<0 or (B==0 and r<=n//2),
                           lambda *a:rng.random()<.3,
                           lambda *a:rng.random()<.8]
                    for mode in modes:
                        total.update(play(g,core,mode,join)); games+=1
    assert all(total[k] for k in ('core_moves','large_saved','large_jumped','low_hubs',
                                  'reservation_checked','first_free_inward'))
    print('PASS',games,'full games;',dict(sorted(total.items())))

if __name__=='__main__':
    main()
