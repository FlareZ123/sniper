#!/usr/bin/env python3
"""One-apex circular-convex Lavrov--Vandenbussche bound.
The prescribed target x has arbitrary incidence; deleting x gives cyclic
interval neighborhoods. Given K >= max_W (|W|-|Lambda(W)|), construct
K Berge paths with x an endpoint or singleton. Only tests enumerate subsets.
"""
from rooted_circular_lv_agent64 import (bm, slots, adjacency, max_match,
    closure, cert, replace_block, verify, deficiency)
from itertools import combinations_with_replacement
import argparse, random


def crossing_labels(adj, cuts):
    return {a for j in cuts for a in adj[j]}


def blocks(order, cuts, circular):
    if circular:
        start = (min(cuts)+1) % len(order)
        idx = [(start+j) % len(order) for j in range(len(order))]
    else:
        idx = list(range(len(order)))
    b = []
    curr = []
    for i in idx:
        curr.append(order[i])
        if i in cuts:
            b.append(curr)
            curr = []
    if curr:
        b.append(curr)
    return b


def inside_labels(block, labels, crossing, masks, apex):
    bit = bm(block)
    return [a for a in labels if a not in crossing and masks[a] & bit
            and masks[a] & ~(bit | (1 << apex)) == 0]


def tight_min(adj, matching, universal):
    """Minimum nonempty tight set when universal is adjacent to all slots."""
    back = {a: j for j, a in matching.items()}
    return closure(adj, matching, [back[universal]]) if universal in back else None


def path_from_apex(order, labels, masks, apex):
    """Find apex-to-extreme Hamilton Berge path; guaranteed if local k=1.
    Return None on a failed certificate search. Test disjoint blocks,
    without computing LV deficiency.
    """
    m = len(order)
    if not m:
        return [], apex
    incident = [a for a in labels if masks[a] >> apex & 1 and masks[a] & bm(order)]
    if not incident:
        return None
    if m == 1:
        return [(incident[0], apex, order[0])], order[0]
    e = slots(order)
    adj = adjacency(labels, masks, e)
    full = max_match(adj + [incident])
    if len(full) != m:
        return None
    b = full[m-1]
    matched = {j:a for j,a in full.items() if j < m-1}
    for v, other in [(order[0], order[-1]), (order[-1], order[0])]:
        if masks[b] >> v & 1:
            return cert(matched,e) + [(b,apex,v)], other
    ub = bm(order)
    universal = next((a for a in labels if masks[a] & ub == ub), None)
    if universal is None:
        return None
    assert universal != b
    tight = tight_min(adj, matched, universal)
    if tight is None:
        # Every tight set after reserving b must have lost b; its minimum
        # contains a b-slot. If none, choose any gap adjacent to b.
        adj_b = [[a for a in row if a != b] for row in adj]
        tb = tight_min(adj_b, matched, universal)
        if tb is None:
            gap = next(j for j,(u,v) in enumerate(e)
                       if masks[b] & ((1<<u)|(1<<v)))
        else:
            gap = next(j for j in tb if b in adj[j])
        u,v = e[gap]
        ee = [p for j,p in enumerate(e) if j != gap]
        mm = max_match(adjacency([a for a in labels if a not in (b,universal)],masks,ee))
        assert len(mm) == m-2
        ans = cert(mm,ee)
        if masks[b] >> v & 1:
            ans += [(b,apex,v),(universal,order[-1],u)]
            other = order[0]
        else:
            ans += [(b,apex,u),(universal,order[0],v)]
            other = order[-1]
        verify(order+[apex],labels,masks,ans,apex,m)
        return ans,other
    crossing = crossing_labels(adj,tight)
    for block in blocks(order,tight,False):
        inside = inside_labels(block,labels,crossing,masks,apex)
        res = path_from_apex(block,inside,masks,apex)
        if res is None:
            continue
        new,y = res
        l = order.index(block[0]); r = order.index(block[-1])
        right = y == block[-1]
        gap = l-1 if right else r
        if gap < 0 or gap >= m-1:
            ans = cert(matched,e)
            other = order[-1] if right else order[0]
        else:
            assert gap in tight
            ee = [p for j,p in enumerate(e) if j != gap]
            mm = max_match(adjacency([a for a in labels if a != universal],masks,ee))
            assert len(mm) == m-2
            ans = cert(mm,ee)
            if right:
                ans.append((universal,order[-1],order[l-1])); other=order[0]
            else:
                ans.append((universal,order[0],order[r+1])); other=order[-1]
        ans = replace_block(ans,inside,new)
        verify(order+[apex],labels,masks,ans,apex,m)
        assert sum(other in (u,v) for _,u,v in ans) == 1
        return ans,other
    return None


def rooted_apex_cover(order, masks, K, apex):
    m = len(order); n = m+1
    labels = list(range(len(masks)))
    if K == n:
        return []
    if m <= 2:
        if K == 1:
            res = path_from_apex(order,labels,masks,apex)
            assert res is not None
            return res[0]
        a = next(a for a in labels if masks[a].bit_count() >= 2)
        u,v = [i for i in order+[apex] if masks[a] >> i & 1][:2]
        return [(a,u,v)]
    e = slots(order,True)
    adj = adjacency(labels,masks,e)
    matching = max_match(adj)
    assert len(matching) >= m-K
    if len(matching) > m-K:
        if K >= 2:
            return cert(dict(list(matching.items())[:m+1-K]),e)
        assert len(matching) == m
        a = next(a for a in labels if masks[a] >> apex & 1 and masks[a] & bm(order))
        back = {a:j for j,a in matching.items()}
        if a in back:
            gap = back[a]; y=e[gap][0]
        else:
            gap,y = next((j,u) for j,(u,v) in enumerate(e) if masks[a] >> u & 1)
        ans = cert({j:b for j,b in matching.items() if j != gap},e)
        return ans + [(a,apex,y)]
    tight = closure(adj,matching,set(range(m))-set(matching))
    assert tight and len(tight)-len(crossing_labels(adj,tight)) == K
    crossing = crossing_labels(adj,tight)
    for block in blocks(order,tight,True):
        inside = inside_labels(block,labels,crossing,masks,apex)
        res = path_from_apex(block,inside,masks,apex)
        if res is None:
            continue
        new,y = res
        gap = (order.index(block[0])-1) % m if y == block[-1] else order.index(block[-1])
        assert gap in tight
        ee = [p for j,p in enumerate(e) if j != gap]
        mm = max_match(adjacency(labels,masks,ee))
        assert len(mm) == m-K
        ans = replace_block(cert(mm,ee),inside,new)
        verify(order+[apex],labels,masks,ans,apex,n-K)
        return ans
    raise AssertionError(('no apex block',order,masks,K))


def family_masks(m,circular):
    if circular:
        arcs={bm((i+j)%m for j in range(s)) for i in range(m) for s in range(1,m+1)}
    else:
        arcs={bm(range(i,j+1)) for i in range(m) for j in range(i,m)}
    return sorted({a|(x<<m) for a in arcs for x in (0,1) if (a|(x<<m)).bit_count()>=2})


def test(max_m,trials,seed):
    rng=random.Random(seed)
    total=dsat=lin=0
    for m in range(1,max_m+1):
        n=m+1; order=list(range(m)); count=good=lc=0
        for masks in (family_masks(m,True),):
            for a in range(n):
                for f in combinations_with_replacement(masks,a):
                    K=deficiency(n,f); count+=1; good+=(K==n-a)
                    ans=rooted_apex_cover(order,f,K,m)
                    verify(order+[m],list(range(a)),f,ans,m,n-K)
        for f in combinations_with_replacement(family_masks(m,False),m):
            if deficiency(n,f)!=1:
                continue
            res=path_from_apex(order,list(range(m)),f,m)
            assert res is not None
            ans,other=res
            verify(order+[m],list(range(m)),f,ans,m,m)
            assert other in (0,m-1) and sum(other in (u,v) for _,u,v in ans)==1
            lc+=1
        total+=count; dsat+=good; lin+=lc
        print(f'exhaustive m={m}: circular families={count}, D={good}; linear Hamilton={lc}',flush=True)
    rl=0
    for t in range(trials):
        m=rng.randrange(2,12); n=m+1; order=list(range(m))
        a=rng.randrange(0,2*n+1)
        f=[rng.choice(family_masks(m,True)) for _ in range(a)]
        K=deficiency(n,f)
        ans=rooted_apex_cover(order,f,K,m)
        verify(order+[m],list(range(a)),f,ans,m,n-K)
        f=[rng.choice(family_masks(m,False)) for _ in range(a)]
        if deficiency(n,f)==1:
            res=path_from_apex(order,list(range(a)),f,m)
            assert res is not None
            ans,other=res
            verify(order+[m],list(range(a)),f,ans,m,m)
            assert other in (0,m-1) and sum(other in (u,v) for _,u,v in ans)==1
            rl+=1
    print(f'PASS circular exhaustive={total}, D={dsat}; linear Hamilton={lin}; random circular={trials}, random linear Hamilton={rl}',flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('--max-m',type=int,default=4)
    ap.add_argument('--trials',type=int,default=5000); ap.add_argument('--seed',type=int,default=6403)
    args=ap.parse_args(); test(args.max_m,args.trials,args.seed)
