#!/usr/bin/env python3
"""Literal adaptive hub order for bipartite graphs with bounded column degree.
Finite diagnostics, not premises of the unbounded theorem.
"""
from collections import Counter, defaultdict
import random


def play(neighborhoods, orient):
    N=len(neighborhoods); ns=[set(row) for row in neighborhoods]
    cn=defaultdict(set)
    for u,row in enumerate(ns):
        for v in row: cn[v].add(u)
    r=max(map(len,cn.values())); n=max(map(len,ns))
    assert N>=2 and r>=2 and n>=48*r+6*(r-1)*(N-1).bit_length()
    cap=r*n; dlimit=3*(r-1)*(N-1).bit_length()
    S={v:0 for v in cn}; H={}; remaining=set(range(N)); danger=set()
    stats=Counter()
    while remaining:
        loads={u:len(ns[u]&danger) for u in remaining}
        u=max(remaining,key=lambda a:(loads[a],-a)); load=loads[u]
        assert load<=dlimit
        stats['max_danger_load']=max(stats['max_danger_load'],load)
        stats['dangerous_zero_columns']+=load
        remaining.remove(u); j=len(H); B=0
        todo=ns[u].copy(); P=Counter(); positive={v for v in todo if S[v]>0}; p=len(positive)
        dangerous=todo&danger
        assert all(S[v]==0 for v in dangerous)

        def prior(v): return {H[a] for a in cn[v] if a in H}

        def forbidden(v):
            s=S[v]
            return ({a-s for a in prior(v) if a>s} |
                    ({abs(B-s)} if B!=s else set()) |
                    {x-B for x in P if x>B})

        def move(v,b):
            nonlocal B
            assert v in todo and 1<=b<=n and b not in forbidden(v), (j,u,B,v,b)
            inward=bool(orient(j,u,v,b,B,S[v],len(todo)))
            if inward: B+=b; stats['inward']+=1
            else: S[v]+=b; danger.discard(v)
            todo.remove(v); P[S[v]]+=1; stats['moves']+=1
            assert B not in P and all(S[v]!=a for a in prior(v))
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
                    if move(v,b): stats['first_dangerous_inward']+=1; break
            if B==0:
                free=sorted(v for v in todo if S[v]==0)
                avail=[b for b in range(1,n+1) if b not in P]
                assert len(avail)>=len(free)
                for v,b in zip(free,avail):
                    assert v not in dangerous
                    if move(v,b): stats['first_free_inward']+=1; break
            if B>0:
                q0=sum(x>B for x in P); palette=None; hi=0
                for v in sorted(v for v in todo if S[v]==0):
                    if palette is None:
                        q=sum(x>B for x in P)
                        assert q<=q0+3*r and q+1+3*r<=n-n//3
                        f={B}|{x-B for x in P if x>B}
                        avail={b for b in range(n//3+1,n+1) if b not in f}
                        palette=[]
                        for _ in range(r):
                            assert avail
                            b=max(avail); palette.append(b)
                            avail.difference_update((b,b+B,b-B))
                        assert len(set(palette))==r and all(B+a!=b for a in palette for b in palette)
                        stats['palette_episodes']+=1
                    f=prior(v)
                    b=next((x for x in palette if x not in f),0)
                    assert b>n//3
                    if b!=palette[0]: stats['alternate_palette_tags']+=1
                    if move(v,b):
                        palette=None; hi+=1
                        if hi>=3: assert B>n
                assert all(S[v]>0 for v in todo)
                assert sum(x>B for x in P)<=q0+3*r

        if p>=21*r:
            stats['large_phase']+=1
            w=n//14; bins=defaultdict(list)
            for v in sorted(positive): bins[(S[v]-1)//w].append(v)
            assert len(bins)<=15*r
            pairs=[]
            for bucket in bins.values(): pairs.extend(zip(bucket[::2],bucket[1::2]))
            pairs=pairs[:3*r]; assert len(pairs)==3*r
            D={S[v] for a,v in pairs}; wins=0
            for a,v in pairs:
                if wins>=r or B>cap: break
                s,t=S[a],S[v]
                assert B!=t and sum(x>B for x in P)<=5*r-1
                fa,fv=forbidden(a),forbidden(v)
                lo=max(s,t)+(n+1)//2; hi=min(s,t)+n
                T=next((x for x in range(lo,hi+1) if x-s not in fa and x-t not in fv
                        and B+x-s not in D and B+x-t not in D),None)
                assert T is not None
                stats['pair_attempts']+=1
                if move(a,T-s): continue
                if not move(v,T-t): wins+=1; stats['duplicate_pairs']+=1
            assert wins>=r or B>cap
            stats['large_saved' if wins>=r else 'large_jumped']+=1
            if B<=cap: zeros()
            greedy()
        else:
            stats['small_phase']+=1
            for v in sorted(positive):
                f=forbidden(v); b=next((x for x in range(n,0,-1) if x not in f),0)
                assert b and B==0
                if move(v,b): stats['first_positive_inward']+=1; break
            zeros()
            if todo: assert sum(x>B for x in P)+len(todo)+r<=n
            greedy()
        assert not todo and all(B!=S[v] for v in ns[u])
        assert all(a!=S[v] for i,a in H.items() for v in ns[i])
        # Verify the bounded total load increment; decreases allowed.
        if 1<=B<=n:
            z={v for v in ns[u] if S[v]==0}; assert len(z)<=3
            danger.update(z); stats['low_hubs']+=1
        H[u]=B
        assert sum(max(0,len(ns[a]&danger)-loads[a]) for a in remaining)<=3*(r-1)
    assert all(H[u]!=S[v] for u in H for v in ns[u])
    return stats


def graphs(N,r,n,rng):
    # Shared neighborhoods in groups, hypergraph-style overlaps, and
    # a star-shaped hub interaction graph with many private columns.
    for mode in ('groups','random','star'):
        ns=[[] for _ in range(N)]; col=0
        def add(group):
            nonlocal col
            for u in group: ns[u].append(col)
            col+=1
        if mode=='groups':
            for i in range(0,N,r):
                group=list(range(i,min(N,i+r)))
                for _ in range(3*n//4): add(group)
        elif mode=='random':
            for _ in range(N*n//(2*r)):
                pool=[u for u in range(N) if len(ns[u])<n]
                if len(pool)<r:break
                add(rng.sample(pool,r))
        else:
            # Keep full column degree r and many hub overlap neighbors.
            for i in range(1,N,r-1):
                group=[0]+list(range(i,min(N,i+r-1)))
                if len(group)<r: continue
                for _ in range(max(1,n//(2*N))): add(group)
        for u in range(N):
            while len(ns[u])<n: add([u])
        if max(Counter(v for row in ns for v in row).values())==r:
            yield ns


def main():
    rng=random.Random(840413604); totals=Counter(); maxload=0; games=0
    for N,r in ((4,2),(8,2),(12,3),(16,4),(24,2)):
        n=48*r+6*(r-1)*(N-1).bit_length()
        for g in graphs(N,r,n,rng):
            modes=[lambda *a:True,lambda *a:False,
                   lambda j,u,v,b,B,s,l:B<n*r and s>0,
                   lambda j,u,v,b,B,s,l:B+b<=n and s==0,
                   lambda j,u,v,b,B,s,l:B==0 and l<=n//2,
                   lambda *a:rng.random()<.3,lambda *a:rng.random()<.8]
            for mode in modes:
                z=play(g,mode); maxload=max(maxload,z.pop('max_danger_load',0)); totals.update(z);games+=1
    assert all(totals[k] for k in ('large_saved','large_jumped','low_hubs','dangerous_zero_columns','palette_episodes'))
    print('PASS',games,'full games; maximum danger load',maxload,dict(sorted(totals.items())))

if __name__=='__main__':
    main()
