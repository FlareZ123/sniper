#!/usr/bin/env python3
"""Independent diagnostics for vertex-cover lifetime compression.
All masks track possible individual seeds. A snapshot union oracle is independent
of the compression's stable-gap grouping.
"""
from itertools import combinations, product, permutations
from random import Random
from collections import defaultdict, deque


def history(n, edges, times, cover):
    p = [0]*n
    for i, v in enumerate(cover):
        p[v] = 1 << i
    out = [tuple(p)]
    for t in range(1, max(times, default=0)+1):
        # Repeated relaxation is the independent snapshot oracle.
        changed = True
        while changed:
            changed = False
            for (u,v), s in zip(edges,times):
                if s == t:
                    z = p[u] | p[v]
                    if p[u] != z or p[v] != z:
                        p[u] = p[v] = z
                        changed = True
        out.append(tuple(p))
    return out


def compress(n, edges, times, cover):
    r = len(cover)
    cv = set(cover)
    hist = history(n,edges,times,cover)
    critical = [t for t in range(1,len(hist))
                if any(hist[t][c]!=hist[t-1][c] for c in cover)]
    out = [0]*len(edges)
    now = 0
    left = 0
    for right in critical + [len(hist)]:
        if right>left+1:
            # Keep short gaps verbatim; long gaps are grouped by mask size.
            if right-left-1 <= r:
                for i,t in enumerate(times):
                    if left<t<right:
                        out[i] = now+t-left
                now += right-left-1
            else:
                masks = hist[left]
                for i,((u,v),t) in enumerate(zip(edges,times)):
                    if left<t<right:
                        c=u if u in cv else v
                        assert c in cv
                        out[i]=now+masks[c].bit_count()
                now += r
        if right<len(hist):
            now += 1
            for i,t in enumerate(times):
                if t==right:
                    out[i]=now
        left = right
    assert all(t>0 for t in out)
    assert now <= min(max(times,default=0),r**3) if r else now==0
    return tuple(out)


def witness_vertices(n, edges, times, cover):
    cv=set(cover)
    hist=history(n,edges,times,cover)
    chosen=set()
    count=0
    for t in range(1,len(hist)):
        adj={c:{} for c in cover}
        stars=defaultdict(list)
        for (u,v),s in zip(edges,times):
            if s!=t: continue
            if u in cv and v in cv:
                adj[u][v]=adj[v][u]=None
            else:
                c,w=(u,v) if u in cv else (v,u)
                stars[w].append(c)
        for w,cs in stars.items():
            for c,d in combinations(cs,2):
                adj[c].setdefault(d,w)
                adj[d].setdefault(c,w)
        for b in range(len(cover)):
            bit=1<<b
            seen={c for c in cover if hist[t-1][c]&bit}
            q=deque(seen)
            for w,cs in stars.items():
                if hist[t-1][w]&bit:
                    for c in cs:
                        if c not in seen:
                            chosen.add(w)
                            count+=1
                            seen.add(c)
                            q.append(c)
            while q:
                c=q.popleft()
                for d,w in adj[c].items():
                    if d in seen: continue
                    if w is not None:
                        chosen.add(w)
                        count+=1
                    seen.add(d)
                    q.append(d)
            assert seen=={c for c in cover if hist[t][c]&bit}
    assert len(chosen)<=count<=len(cover)*(len(cover)-1)
    return chosen,hist


def verify_witness(n,edges,times,cover):
    witnesses,hist=witness_vertices(n,edges,times,cover)
    keep=set(cover)|witnesses
    reps={}
    for v in range(n):
        if v in cover: continue
        typ=tuple(c for c in cover if (min(c,v),max(c,v)) in edges)
        if typ: reps[typ,hist[-1][v]]=v
    keep.update(reps.values())
    new=[(e,t) for e,t in zip(edges,times) if all(v in keep for v in e)]
    h2=history(n,[e for e,t in new],[t for e,t in new],cover)
    h2 += [h2[-1]]*(len(hist)-len(h2))
    assert all(a[v]==b[v] for a,b in zip(hist,h2) for v in keep)
    assert {hist[-1][v] for v in range(n) if hist[-1][v]}=={h2[-1][v] for v in keep if h2[-1][v]}
    return len(witnesses),n-len(keep)


def hitting(masks,r):
    return min(s.bit_count() for s in range(1<<r) if all(s&m for m in masks))


def verify(n, edges, times, cover):
    cv=set(cover)
    assert all(u in cv or v in cv for u,v in edges)
    noniso={v for e in edges for v in e}
    cover=tuple(v for v in cover if v in noniso)
    old=history(n,edges,times,cover)[-1]
    new_times=compress(n,edges,times,cover)
    new=history(n,edges,new_times,cover)[-1]
    assert old==new,(n,edges,times,cover,old,new)
    full=history(n,edges,times,range(n))[-1]
    assert hitting([old[v] for v in noniso],len(cover))+n-len(noniso)==hitting(full,n)
    return max(new_times,default=0), max(times,default=0)


def check_exact_kernels():
    # Verify an exact twin deletion/duplication step for every 2-cover graph
    # with <=3 independent vertices and all 2-label assignments; source masks
    # on kept vertices do not change under duplication of a label-pattern.
    checked=0
    for n in range(3,6):
        cover=(0,1)
        opts=[(0,1)]+[(c,v) for c in cover for v in range(2,n)]
        for bits in range(1<<len(opts)):
            e=[x for i,x in enumerate(opts) if bits>>i&1]
            for times in product((1,2),repeat=len(e)):
                old=history(n,e,times,cover)[-1]
                patterns={}
                for v in range(2,n):
                    p=tuple((c,t) for (c,x),t in zip(e,times) if x==v)
                    if p in patterns:
                        u=patterns[p]
                        assert old[u]==old[v]
                        kee=[(a,b,t) for (a,b),t in zip(e,times) if v not in (a,b)]
                        eh=[(a,b) for a,b,t in kee]
                        th=[t for a,b,t in kee]
                        new=history(n,eh,th,cover)[-1]
                        assert all(old[i]==new[i] for i in range(n) if i!=v)
                        checked+=1
                        break
                    patterns[p]=v
    return checked


def main():
    rng=Random(32)
    exhaustive=0
    random=0
    compressed=0
    max_saved=0
    wmax=0
    wdeleted=0
    for n in range(1,5):
        es=list(combinations(range(n),2))
        for r in range(1,min(3,n)+1):
            cover=tuple(range(r))
            opts=[(u,v) for u,v in es if u<r]
            # 0 means absent; 1,2,3 are times. Covers chosen independently.
            for lab in product(range(4),repeat=len(opts)):
                edges=[e for e,t in zip(opts,lab) if t]
                times=[t for t in lab if t]
                a,b=verify(n,edges,times,cover)
                w,d=verify_witness(n,edges,times,cover)
                wmax=max(wmax,w)
                wdeleted+=d
                exhaustive+=1
                compressed+=a<b
                max_saved=max(max_saved,b-a)
    for _ in range(8000):
        n=rng.randrange(2,11)
        r=rng.randrange(1,min(5,n)+1)
        cover=tuple(range(r))
        edges=[(u,v) for u,v in combinations(range(n),2)
               if u<r and rng.random()<0.45]
        if not edges: continue
        # Include genuinely long gaps and ties.
        tau=rng.randrange(1,4*len(edges)+1)
        times=[rng.randrange(1,tau+1) for _ in edges]
        a,b=verify(n,edges,times,cover)
        w,d=verify_witness(n,edges,times,cover)
        wmax=max(wmax,w)
        wdeleted+=d
        random+=1
        compressed+=a<b
        max_saved=max(max_saved,b-a)
    k=check_exact_kernels()
    print(f'PASS exhaustive={exhaustive} random={random} compressed={compressed} max_saved={max_saved} duplicate_checks={k} max_witnesses={wmax} vertices_omitted={wdeleted}')

if __name__=='__main__':
    main()
