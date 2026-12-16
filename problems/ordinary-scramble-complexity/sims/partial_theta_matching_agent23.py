#!/usr/bin/env python3
"""Exact regression for partial-grid matching-theta compression (Agent 23).

Only Python's standard library. The direct comparator uses actual vertex
subsets and connected components; the full-grid comparator uses all cheap
one-transition cuts without any compression. Fixed seed by default.
"""
from itertools import combinations, product
from collections import defaultdict, deque
import argparse
import random

INF = 10**8


def subsets(items, bound):
    items = sorted(items)
    for t in range(min(bound, len(items)) + 1):
        for tup in combinations(items, t):
            yield frozenset(tup)


def generate(rng, k, widths, full_overlap=False, roots_all=True):
    # Vertex IDs and bag IDs. Distinct branches have disjoint anchor ports.
    left, right = sum(w[0] for w in widths), sum(w[-1] for w in widths)
    na = max(left, min(k-1, (k+1)//2))
    nb = max(right, k-na)
    assert na < k and nb < k
    bags = [list(range(na)), list(range(na, na+nb))]
    nv = na+nb
    paths, links = [], []
    off_a = off_b = 0
    for w in widths:
        path = [0]
        for a,b in zip(w, w[1:]):
            size = max(a,b) if full_overlap else rng.randint(max(a,b), a+b)
            path.append(len(bags))
            bags.append(list(range(nv,nv+size)))
            nv += size
        path.append(1)
        pa = bags[0][off_a:off_a+w[0]]
        pb = bags[1][off_b:off_b+w[-1]]
        off_a += w[0]; off_b += w[-1]
        branch = []
        for u, d in enumerate(w):
            a = pa if u == 0 else rng.sample(bags[path[u]], d)
            b = pb if u == len(w)-1 else rng.sample(bags[path[u+1]], d)
            if full_overlap:
                a = pa if u == 0 else bags[path[u]][:d]
                b = pb if u == len(w)-1 else bags[path[u+1]][:d]
            rng.shuffle(a); rng.shuffle(b)
            branch.append(list(zip(a,b)))
        paths.append(path); links.append(branch)
    if roots_all:
        roots = set(bags[0]+bags[1])
    else:
        roots = set(rng.sample(bags[0]+bags[1], rng.randint(k,na+nb)))
    return bags, paths, links, roots


def cover_cost(branch, inds, D, anchors):
    # Independent exact cover of one or two matching links; after removing
    # covered edges and forcing interior neighbors of surviving anchors,
    # the remaining graph is bipartite. Use augmenting-path matching.
    edges = [(u,a,b) for u in sorted(set(inds)) for a,b in branch[u]
             if a not in D and b not in D]
    forced = set()
    for _,a,b in edges:
        if a in anchors and b in anchors:
            return INF
        if a in anchors: forced.add(b)
        if b in anchors: forced.add(a)
    adj = defaultdict(list)
    for u,a,b in edges:
        if a in forced or b in forced: continue
        assert a not in anchors and b not in anchors
        if u % 2: a,b = b,a
        adj[a].append(b)
    match = {}
    def augment(a, seen):
        for b in adj[a]:
            if b in seen: continue
            seen.add(b)
            if b not in match or augment(match[b], seen):
                match[b] = a
                return True
        return False
    return len(forced)+sum(augment(a,set()) for a in list(adj))


def costs(branch,D,anchors,check=False):
    n = len(branch)
    c = [cover_cost(branch,[u],D,anchors) for u in range(n)]
    e = [cover_cost(branch,[u,u+1],D,anchors) for u in range(n-1)]
    l = [INF]
    for v in c: l.append(min(l[-1],v))
    r = [INF]*(n+1)
    for u in range(n-1,-1,-1): r[u] = min(r[u+1],c[u])
    # l[t] = min c[0:t], r[t] = min c[t:n].
    C = [[0]*n for _ in range(n)]
    for a in range(n):
        for b in range(n):
            if a <= b:
                z = min(min(c[a:b+1]), l[a]+r[b+1])
            elif a == b+1:
                z = min(e[b],l[b]+r[a],l[b+1]+r[a+1])
            else:
                z = l[b+1]+r[a]
            C[a][b] = min(INF,z)
            if check:
                brute = min(pair(c,e,p,q) for p in range(b+1)
                            for q in range(a,n))
                assert C[a][b] == brute, (c,e,a,b,z,brute)
    return c,e,l,r,C


def pair(c,e,p,q):
    if p == q: return c[p]
    if abs(p-q)==1: return e[min(p,q)]
    return min(INF,c[p]+c[q])


def compress(weights, records):
    """Return reps, monotone map, collapsed reverse pairs, exact plateau keys."""
    n = len(weights)
    reps = {0,n-1}; pi = list(range(n)); reverse = {}
    if n <= 2: return sorted(reps),pi,reverse
    def key(u):
        return tuple(v for _,_,l,r,_ in records
                     for v in (l[u],l[u+1],r[u],r[u+1]))
    # On a plateau all interior c=w and adjacent e is D-independent.
    e = records[0][1]
    def rec(a,b):
        if a>b: return
        m = min(weights[a:b+1]); p = weights.index(m,a,b+1)
        q = max(u for u in range(p,b+1) if weights[u]==m)
        reps.update((p,q))
        if p<q:
            t = max(range(p,q),key=lambda u:e[u])
            reverse[q,p] = t
            for u in range(p,q+1): pi[u] = p if u<=t else q
        rec(a,p-1); rec(q+1,b)
    a = 1
    for b in range(2,n):
        if b == n-1 or key(b) != key(a):
            rec(a,b-1); a=b
    assert all(pi[u] in reps and weights[pi[u]]<=weights[u] for u in range(n))
    assert pi == sorted(pi)
    return sorted(reps),pi,reverse


def reduced(C, rev):
    return {(a,b): C[t+1][t] for (a,b),t in rev.items()}


def reachable(Q, pos, neg, adj):
    todo = deque(pos); seen = set(pos)
    while todo:
        a = todo.popleft()
        if a in neg: return False
        for b in adj[a]-seen:
            seen.add(b); todo.append(b)
    return True


def core(g,k,check=True, direct=False):
    bags,paths,links,R = g
    anchors = set(bags[0]+bags[1]); A=set(bags[0]); B=set(bags[1])
    W = [[len(x) for x in branch] for branch in links]
    assert sum(map(min,W)) < k and len(R)>=k and len(R&A)<k and len(R&B)<k
    ports = [set(v for link in branch for edge in link for v in edge if v in anchors)
             for branch in links]
    assert sum(map(len,ports)) == len(set().union(*ports))
    P = R|set().union(*ports)
    tags=[]
    for D in subsets(P,k-1):
        active = (bool(R&A-D),bool(R&B-D))
        assert any(active)
        records = [costs(branch,D,anchors,check=check and len(branch)<=9)
                   for branch in links]
        tags.append((D,active,k-1-len(D),records))
    Q = [p for p in product(*(range(len(w)) for w in W))
         if sum(w[u] for w,u in zip(W,p))<k]
    reps, maps, reverses = zip(*(compress(w,[t[3][i] for t in tags])
                                for i,w in enumerate(W)))
    qset = set(Q)
    Qr = [p for p in product(*reps) if p in qset]
    qrset = set(Qr)
    for p in Q: assert tuple(m[u] for m,u in zip(maps,p)) in qrset
    stats = defaultdict(int)
    stats['full_states'] = len(Q); stats['compressed_states'] = len(Qr)
    stats['positions'] = sum(map(len,W)); stats['retained'] = sum(map(len,reps))
    stats['partial_grid'] = int(sum(map(max,W))>=k)
    stats['strict_compression'] = int(len(Qr)<len(Q))
    stats['synthetic_pairs'] = sum(sum(a>b+1 for a,b in rev) for rev in reverses)
    # Independent map checks for every local pair, even those not used by an arc.
    for D,active,budget,records in tags:
        for i,(c,e,l,r,C) in enumerate(records):
            pi=maps[i]; rev=reduced(C,reverses[i]); n=len(c)
            if check:
                for a in range(n):
                    assert l[a+1]==l[pi[a]+1] and r[a]==r[pi[a]]
                    for b in range(n):
                        aa,bb=pi[a],pi[b]
                        assert rev.get((aa,bb),C[aa][bb])<=C[a][b], (W[i],a,b,aa,bb,C,rev)
                        stats['lift_pairs']+=1
    def constraints(points,compressed):
        adj={a:set() for a in points}; pos=set(); neg=set()
        for a in points:
            adj[a].update(b for b in points if all(x<=y for x,y in zip(a,b)))
        for D,active,budget,records in tags:
            if active==(True,False):
                pos.update(b for b in points if sum(t[2][u+1] for t,u in zip(records,b))<=budget)
            elif active==(False,True):
                neg.update(a for a in points if sum(t[3][u] for t,u in zip(records,a))<=budget)
            else:
                rev=[reduced(t[4],v) if compressed else {} for t,v in zip(records,reverses)]
                # Restrict candidate pairs quickly by the independent coordinate minima.
                for a in points:
                    for b in points:
                        if b in adj[a]: continue
                        cc=[v.get((x,y),t[4][x][y]) for t,v,x,y in zip(records,rev,a,b)]
                        if sum(cc)>budget: continue
                        adj[a].add(b)
                        if compressed and check:
                            synthetic=[j for j,t in enumerate(records) if cc[j]<t[4][a[j]][b[j]]]
                            if synthetic:
                                stats['strict_synthetic_arcs']+=1
                                # Explicit original path witnessing the compressed implication.
                                current=list(a)
                                for i,(c,e,l,r,C) in enumerate(records):
                                    if i in synthetic:
                                        assert max(W[i][b[i]:a[i]+1])<=cc[i]
                                    else:
                                        p,q=min(((p,q) for p in range(b[i]+1)
                                                 for q in range(a[i],len(c))),
                                                key=lambda pq:pair(c,e,*pq))
                                        assert pair(c,e,p,q)==cc[i]
                                        current[i]=p
                                        assert W[i][p]<=cc[i]+len(D&ports[i])
                                def step(x,y):
                                    assert tuple(x) in qset and tuple(y) in qset
                                    assert sum(t[4][p][q] for t,p,q in zip(records,x,y))<=budget
                                    stats['restriction_steps']+=1
                                step(a,current)
                                for i in synthetic:
                                    while current[i]>b[i]:
                                        nxt=current.copy(); nxt[i]-=1
                                        step(current,nxt); current=nxt
                                step(current,b)
        return pos,neg,adj
    full=constraints(Q,False); small=constraints(Qr,True)
    ans=reachable(Q,*full); reduced_ans=reachable(Qr,*small)
    assert ans==reduced_ans,(W,Q,Qr,ans,reduced_ans)
    if direct:
        brute=direct_constraints(g,k,Q)
        assert full==brute,(W,len(Q),full[:2],brute[:2])
        assert ans==reachable(Q,*brute)
        stats['direct']+=1
    stats['YES']+=int(ans); stats['NO']+=int(not ans)
    return stats


def direct_constraints(g,k,Q):
    """No link-cover formulas: enumerate actual vertex deletions and components."""
    bags,paths,links,R=g
    nv=sum(map(len,bags)); vertices=set(range(nv))
    graph=[set() for _ in vertices]
    for bag in bags:
        for u,v in combinations(bag,2): graph[u].add(v); graph[v].add(u)
    for branch in links:
        for link in branch:
            for u,v in link: graph[u].add(v); graph[v].add(u)
    A=set(bags[0]); B=set(bags[1]); shores={}
    for p in Q:
        left=set(A)
        for path,u in zip(paths,p):
            for j in path[1:u+1]: left.update(bags[j])
        shores[p]=left
    adj={a:{b for b in Q if all(x<=y for x,y in zip(a,b))} for a in Q}
    pos=set(); neg=set()
    for H in subsets(vertices,k-1):
        alive=vertices-H
        def comp(root):
            if not root:return set()
            seen=set(root); todo=list(root)
            while todo:
                u=todo.pop()
                for v in graph[u]&alive-seen: seen.add(v); todo.append(v)
            return seen
        ac=comp(R&A-H); bc=comp(R&B-H)
        assert ac or bc
        if ac&B or bc&A: continue # root component reaches both anchors
        af=[p for p,S in shores.items() if ac and ac<=S]
        bf=[p for p,S in shores.items() if bc and not bc&S]
        if ac and bc:
            for a in bf: adj[a].update(af)
        elif ac: pos.update(af)
        else: neg.update(bf)
    return pos,neg,adj


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--seed',type=int,default=230154)
    ap.add_argument('--cases',type=int,default=100); args=ap.parse_args()
    rng=random.Random(args.seed); total=defaultdict(int)
    # Focused partial grids with variable matching widths and long shared runs.
    fixtures=[(6,[[2,2,3,2,2],[2,2,3,2,2]],True),
              (7,[[2,2,3,2,2],[2,3,2,3,2],[2,2,2]],True),
              (5,[[1,1,2,1,1,2,1],[1,1,2,1,1,2,1]],True),
              (6,[[2,2,2,3,2,2,2],[1,2,1,3,1,2,1]],True),
              (6,[[2,2,2,2,2,2,2,2],[2,2,3,2,2]],True),
              (5,[[1,2,1],[1,2,1],[1,1]],False)]
    for k,W,overlap in fixtures:
        s=core(generate(rng,k,W,overlap),k)
        for a,b in s.items():total[a]+=b
    for case in range(args.cases):
        k=rng.randint(3,6); s=rng.randint(1,min(3,k-1))
        # Reserve one endpoint port per branch; keep anchor root sizes < k.
        left=[1]*s; right=[1]*s
        for side in (left,right):
            for _ in range(rng.randint(0,k-1-s)):side[rng.randrange(s)]+=1
        W=[]
        for i in range(s):
            n=rng.randint(2,7)
            W.append([left[i]]+[rng.randint(1,k-1) for _ in range(n-2)]+[right[i]])
        if sum(map(min,W))>=k: continue
        g=generate(rng,k,W,full_overlap=bool(case%3==0),roots_all=bool(case%2))
        nv=sum(map(len,g[0])); direct=nv<=16 and k<=5
        t=core(g,k,direct=direct)
        for a,b in t.items():total[a]+=b
    # Small exact direct comparators, also vary the root subset.
    for _ in range(45):
        k=rng.choice([3,4]); s=rng.randint(1,min(2,k-1))
        W=[[1]+[rng.randint(1,2) for _ in range(rng.randint(0,2))]+[1] for i in range(s)]
        g=generate(rng,k,W,full_overlap=bool(rng.randrange(2)),roots_all=False)
        t=core(g,k,direct=True)
        for a,b in t.items():total[a]+=b
    print('seed',args.seed,'requested random cases',args.cases)
    for key in sorted(total):print(key,total[key])
    print('PASS')


if __name__=='__main__':main()
