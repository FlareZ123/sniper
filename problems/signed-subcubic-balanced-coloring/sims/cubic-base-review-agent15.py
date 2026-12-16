#!/usr/bin/env python3
"""Independent exact cubic base for balanced (8,5) signed subcubic theorem.
Standard library only. Generate labelled degree-3 graphs by row exhaustion,
quotient by every vertex permutation, fix tree-edge signs, then test negative
cycles by vertex omission colouring; use four-plus-four exact sums only for
non-(3,2) residual classes. No numerical solver or external graph catalogue.
"""
from itertools import combinations, combinations_with_replacement, permutations, product


def cubic_graphs(n):
    pairs = list(combinations(range(n), 2))
    index = {e:i for i,e in enumerate(pairs)}
    deg = [3]*n
    def generate(v, mask):
        if v == n:
            if not any(deg): yield mask
            return
        k = deg[v]
        if k < 0: return
        cand = [w for w in range(v+1,n) if deg[w] > 0]
        for ws in combinations(cand,k):
            deg[v] = 0
            for w in ws: deg[w] -= 1
            # Each later vertex can use at most n-v-2 further neighbours.
            if all(0 <= deg[w] <= n-v-2 for w in range(v+1,n)):
                yield from generate(v+1, mask | sum(1<<index[v,w] for w in ws))
            for w in ws: deg[w] += 1
            deg[v] = k
    remaining = set(generate(0,0))
    labelled = len(remaining)
    reps = []
    while remaining:
        m = min(remaining)
        edges = [e for i,e in enumerate(pairs) if m>>i&1]
        orbit = set()
        for perm in permutations(range(n)):
            orbit.add(sum(1<<index[tuple(sorted((perm[u],perm[v])))] for u,v in edges))
        assert orbit <= remaining, (n,m)
        remaining -= orbit
        seen={0}
        while True:
            expanded=seen|{v for u,v in edges if u in seen}|{u for u,v in edges if v in seen}
            if expanded==seen: break
            seen=expanded
        if len(seen)==n: reps.append(edges)
    return labelled,reps


def cycle_data(n,edges):
    adj=[[] for _ in range(n)]
    for i,(u,v) in enumerate(edges):
        adj[u].append((v,i)); adj[v].append((u,i))
    # Tree gauge: choose a BFS spanning tree. Every signing switches uniquely
    # to one with zero negative tree edges, up to simultaneous global switch.
    todo=[0]; seen={0}; tree=set()
    for u in todo:
        for v,e in adj[u]:
            if v not in seen:
                seen.add(v); todo.append(v); tree.add(e)
    assert len(seen)==n and len(tree)==n-1
    chords=[e for e in range(len(edges)) if e not in tree]
    cyc=set()
    def dfs(root,u,vm,em,depth):
        for v,e in adj[u]:
            if v==root and depth>=3:
                cyc.add((vm,em|(1<<e)))
            elif v>root and not (vm>>v&1):
                dfs(root,v,vm|(1<<v),em|(1<<e),depth+1)
    for r in range(n): dfs(r,r,1<<r,0,1)
    return chords,cyc


def omission3(n,negative):
    # Exactly two memberships among 3 iff every negative cycle meets all
    # three omission colour classes. Fix colour at vertex 0 by symmetry.
    for colours in product(range(3),repeat=n-1):
        a=[1,0,0]
        for i,c in enumerate(colours,1): a[c]|=1<<i
        if all(all(c & z for z in a) for c in negative):
            full=(1<<n)-1
            # Repeat 3-class solution twice, add complementary partition.
            return [full^z for z in a]*2 + [a[0],full^a[0]]
    return None


def exact_eight(n,negative):
    # For residual order-8 classes we establish alpha=5 explicitly. Since
    # 8*5=n*5, every class in an exact cover has size five.
    full=1<<n
    balanced=[m for m in range(full) if all(m&c!=c for c in negative)]
    assert n==8 and max(m.bit_count() for m in balanced)==5
    sets=[m for m in balanced if m.bit_count()==5]
    # Encode componentwise multiplicities in 4-bit digits, avoiding carries.
    enc={m:sum(1<<(4*i) for i in range(n) if m>>i&1) for m in sets}
    target=5*sum(1<<(4*i) for i in range(n))
    halves={}
    for a in combinations_with_replacement(sets,4):
        s=sum(enc[m] for m in a)
        halves.setdefault(s,a)
    for s,a in halves.items():
        # Each digit of s is <=4, so subtraction has no borrow.
        if target-s in halves:
            return list(a+halves[target-s])
    raise AssertionError(('no 8-cover',negative))


def verify(n,edges,sign,cover):
    # Check every supplied set by independent switching-potential enumeration,
    # not by trusting the cycle enumeration used for the search.
    assert len(cover)==8
    for s in cover:
        assert any(all(((t>>u)^(t>>v))&1 == (sign>>e&1)
                       for e,(u,v) in enumerate(edges) if (s>>u&1) and (s>>v&1))
                   for t in range(1<<n))
    assert all(sum(s>>v&1 for s in cover)>=5 for v in range(n))


def main():
    for n in (4,6,8):
        labelled,reps=cubic_graphs(n)
        gauge=rainbow=direct=excluded=0
        for edges in reps:
            chords,cycles=cycle_data(n,edges)
            for k in range(1<<len(chords)):
                sign=sum(1<<e for i,e in enumerate(chords) if k>>i&1)
                neg={v for v,e in cycles if (e&sign).bit_count()%2}
                gauge+=1
                if n==4 and all(sum(1<<v for v in a) in neg for a in combinations(range(n),3)):
                    excluded+=1
                    continue
                cover=omission3(n,neg)
                if cover is None:
                    cover=exact_eight(n,neg); direct+=1
                    print('critical residual',n,edges,'negative mask',sign,'8-cover',cover)
                else: rainbow+=1
                verify(n,edges,sign,cover)
        print(n,'labelled',labelled,'connected reps',len(reps),'gauge',gauge,'rainbow',rainbow,'direct',direct,'excluded',excluded)
        assert (gauge,rainbow,direct,excluded)=={4:(8,7,0,1),6:(32,32,0,0),8:(160,157,3,0)}[n]


if __name__=='__main__': main()
