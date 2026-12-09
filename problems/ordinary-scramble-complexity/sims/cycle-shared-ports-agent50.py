#!/usr/bin/env python3
"""Independent exact orientation regression for shared-port matching cycles.
Standard library only. The graph is a cycle of internally saturated cliques;
all links are matchings of t edges. The exact oracle builds all interval-cut
orientation constraints and all vertex-cover-feasible broken-link partitions.
"""
import argparse
import itertools as it
import json
import random


def instance(n, t, shares, rng):
    left, right, links = [], [], []
    for i, s in enumerate(shares):
        l = [(i, j) for j in range(t)]
        r = rng.sample(l, s) + [(i, t+j) for j in range(t-s)]
        rng.shuffle(r)
        left.append(l); right.append(r)
    for i in range(n):
        r = list(left[(i+1) % n]); rng.shuffle(r)
        links.append(tuple(zip(right[i], r)))
    return left, right, links


def cover_cost(edges):
    """Minimum vertex cover for the union of link matchings (max degree 2)."""
    adj = {}
    for u,v in edges:
        adj.setdefault(u, set()).add(v)
        adj.setdefault(v, set()).add(u)
    total = 0
    seen = set()
    for u in adj:
        if u in seen: continue
        todo=[u]; seen.add(u); comp=[]
        while todo:
            x=todo.pop(); comp.append(x)
            for y in adj[x]:
                if y not in seen: seen.add(y); todo.append(y)
        assert all(len(adj[x]) <= 2 for x in comp)
        if all(len(adj[x]) == 2 for x in comp):
            total += (len(comp)+1)//2 # cycle
        else:
            total += len(comp)//2 # path
    return total


def predicted(n, t, left, right, links):
    full = [set(left[i]) == set(right[i]) for i in range(n)]
    active = {i for i in range(n) if not full[i]}
    if len(active) <= 2: return False
    if len(active) >= 5: return True
    forced = []
    for i in range(n):
        j=(i+1)%n
        if full[i] or full[j]: continue
        shared_i = set(left[i]) & set(right[i])
        shared_j = set(left[j]) & set(right[j])
        if all(u in shared_i or v in shared_j for u,v in links[i]):
            forced.append({i,j})
    if len(active) == 3: return not forced
    assert len(active) == 4
    return not any(x|y == active for x,y in it.combinations(forced,2))


def dpll(clauses):
    # Independent complete SAT test, no assumption of the classification.
    def rec(cs):
        while cs:
            if any(not c for c in cs): return False
            unit=next((c[0] for c in cs if len(c)==1),None)
            if unit is None: break
            cs=[tuple(x for x in c if x != -unit) for c in cs if unit not in c]
        if not cs: return True
        c=min(cs,key=len)
        x=c[0]
        return rec(cs+[(x,)]) or rec(cs+[(-x,)])
    return rec(list(clauses))


def exact(n, t, links):
    mask=(1<<n)-1
    arc_lit={}; intervals=[]
    for idx,(i,j) in enumerate(it.combinations(range(n),2),1):
        m=sum(1<<b for b in range(i+1,j+1))
        arc_lit[m]=idx; arc_lit[mask^m]=-idx
        intervals += [(m,idx),(mask^m,-idx)]
    clauses=[]
    for i in range(n): clauses.append((-arc_lit[1<<i],))
    for (m,x),(k,y) in it.combinations(intervals,2):
        if not m&k: clauses.append((-x,-y))
    feasible={3:0,4:0}; total=0
    for z in range(2,min(n,4)+1):
        for F in it.combinations(range(n),z):
            total+=1
            if cover_cost(e for i in F for e in links[i]) > 2*t: continue
            if z>=3: feasible[z]+=1
            pieces=[]
            for a,b in zip(F,F[1:]+F[:1]):
                m=0; j=(a+1)%n
                while True:
                    m |= 1<<j
                    if j==b: break
                    j=(j+1)%n
                pieces.append(arc_lit[m])
            clauses.append(tuple(pieces))
    return dpll(clauses), total, feasible


def brute_cover(edges):
    edges=list(edges); V=list(set(it.chain.from_iterable(edges)))
    for h in range(len(V)+1):
        for H in it.combinations(V,h):
            H=set(H)
            if all(u in H or v in H for u,v in edges): return h
    assert False


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--seed',type=int,default=500154)
    ap.add_argument('--trials',type=int,default=3000); args=ap.parse_args()
    rng=random.Random(args.seed)
    counts={'seed':args.seed,'instances':0,'yes':0,'no':0,'partition_tests':0,'feasible_3':0,'feasible_4':0,'brute_cover_checks':0,'active_counts':{}}
    cases=[]
    for n in range(5,10):
        for shares in it.product(range(2),repeat=n): cases.append((n,1,shares))
    for _ in range(args.trials):
        n=rng.randrange(5,12); t=rng.randrange(1,8)
        if rng.randrange(2):
            shares=[t]*n
            for i in rng.sample(range(n),rng.randrange(n+1)): shares[i]=rng.randrange(t)
        else: shares=[rng.randrange(t+1) for _ in range(n)]
        cases.append((n,t,shares))
    for n,t,shares in cases:
        l,r,links=instance(n,t,shares,rng)
        p=predicted(n,t,l,r,links); e,total,feas=exact(n,t,links)
        assert p==e,(n,t,shares,links,p,e)
        counts['instances']+=1;counts['yes' if p else 'no']+=1
        counts['partition_tests']+=total; counts['feasible_3']+=feas[3];counts['feasible_4']+=feas[4]
        m=sum(s<t for s in shares); counts['active_counts'][m]=counts['active_counts'].get(m,0)+1
        if t<=2 and rng.randrange(4)==0:
            F=rng.sample(range(n),rng.randrange(2,5)); ed=[e for i in F for e in links[i]]
            assert cover_cost(ed)==brute_cover(ed)
            counts['brute_cover_checks']+=1
    print(json.dumps(counts,sort_keys=True));print('PASS')


if __name__=='__main__': main()
