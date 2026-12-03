#!/usr/bin/env python3
"""Exact anchored scramble test on uniform matching-width theta of clique bags.

The full graph has robust clique bags: each internal clique edge may be assigned
capacity r; all interbag links are matchings of width d_i on branch i.
The program compares a compressed implication grid with the complete implication
grid and, on small instances, all deletions of h-1 vertices.
"""
import argparse
import itertools as it
import random
from collections import deque

INF = 10**8


def subsets(a):
    a = tuple(a)
    for mask in range(1 << len(a)):
        yield frozenset(a[i] for i in range(len(a)) if mask >> i & 1)


def prod(xs):
    return it.product(*xs)


def solve_implication(shape, down, pos, neg):
    """Upward monotonicity plus equalities on selected adjacent grid edges."""
    if pos & neg:
        return False
    seen = set(pos)
    todo = deque(pos)
    while todo:
        x = todo.popleft()
        for i, size in enumerate(shape):
            if x[i] + 1 < size:
                y = x[:i] + (x[i]+1,) + x[i+1:]
                if y not in seen:
                    if y in neg: return False
                    seen.add(y); todo.append(y)
            if x[i] and (x[:i]+(x[i]-1,)+x[i+1:], i) in down:
                y = x[:i] + (x[i]-1,) + x[i+1:]
                if y not in seen:
                    if y in neg: return False
                    seen.add(y); todo.append(y)
    return True


def mincover(edges, D, anchors):
    """Minimum residual cover with vertices in anchors forbidden; <=2 links.
    For two consecutive matchings the graph is a union of paths of length <=2.
    For nonconsecutive links the interior vertices are disjoint. After forbidding
    anchor vertices, their surviving incident edges force their interior ends.
    General bipartite matching handles all remaining residual edges.
    """
    es = {(u,v) for u,v in edges if u not in D and v not in D}
    if any(u in anchors and v in anchors for u,v in es):
        return INF
    forced = {v if u in anchors else u for u,v in es if u in anchors or v in anchors}
    es = {(u,v) for u,v in es if u not in forced and v not in forced}
    adj = {}
    for u,v in es:
        adj.setdefault(u,set()).add(v); adj.setdefault(v,set()).add(u)
    color = {}
    for u in adj:
        if u in color: continue
        color[u] = 0
        stack = [u]
        while stack:
            v=stack.pop()
            for w in adj[v]:
                if w not in color:
                    color[w]=1-color[v]; stack.append(w)
                else: assert color[w] != color[v]
    mate = {}
    def aug(v,seen):
        for w in adj[v]:
            if w in seen: continue
            seen.add(w)
            if w not in mate or aug(mate[w],seen):
                mate[w]=v; return True
        return False
    for v in adj:
        if color[v]==0: aug(v,set())
    return len(forced)+len(mate)


def local(branch,D,R):
    n=len(branch)
    cost=[mincover(e,D,R) for e in branch]
    pair=[[mincover(branch[a]+branch[b],D,R) for b in range(n)] for a in range(n)]
    station=[min(pair[a][b] for a in range(u+1) for b in range(u,n)) for u in range(n)]
    cross=[min(pair[a][b] for a in range(u+1) for b in range(u+1,n)) for u in range(n-1)]
    aunit=[min(cost[:u+1]) for u in range(n)]
    bunit=[min(cost[u:]) for u in range(n)]
    if n>=3:
        assert len(set(station[1:-1])) == 1, (branch,D,station)
    return station,cross,aunit,bunit


def reps(branch):
    n=len(branch)
    if n<=4: return list(range(n)), list(range(max(0,n-1)))
    # Representatives of compressed vertices: first and last interior; middle
    # compressed edge represents a hardest full interior edge.
    share=lambda i: len({v for _,v in branch[i]} & {u for u,_ in branch[i+1]})
    hard=min(range(1,n-2),key=share)
    return [0,1,n-2,n-1],[0,hard,n-2]


def cost_oracle(A,B,branches,h,compressed):
    R=A|B
    if len(R)<h: return False
    if max(len(A),len(B))>=h: return True
    lists=[reps(b) if compressed else (list(range(len(b))),list(range(len(b)-1))) for b in branches]
    shape=[len(v) for v,_ in lists]
    xs=list(prod([range(n) for n in shape]))
    down=set();pos=set();neg=set()
    for D in subsets(R):
        if len(D)>=h: continue
        if D>=R: return False
        loc=[local(b,D,R) for b in branches]
        budget=h-1-len(D)
        for x in xs:
            u=[lists[i][0][x[i]] for i in range(len(x))]
            if D>=A:
                if sum(loc[i][3][u[i]] for i in range(len(x)))<=budget: neg.add(x)
            elif D>=B:
                if sum(loc[i][2][u[i]] for i in range(len(x)))<=budget: pos.add(x)
            else:
                ss=[loc[i][0][u[i]] for i in range(len(x))]
                for i,n in enumerate(shape):
                    if x[i]+1<n and sum(ss[:i]+ss[i+1:])+loc[i][1][lists[i][1][x[i]]]<=budget:
                        down.add((x,i))
    return solve_implication(shape,down,pos,neg)


def brute_oracle(A,B,branches,bags,h):
    R=A|B
    if len(R)<h: return False
    if max(len(A),len(B))>=h: return True
    V=set().union(*bags)
    if len(V)<h: return False
    shape=[len(b) for b in branches]
    xs=list(prod([range(n) for n in shape]))
    down=set();pos=set();neg=set()
    for H in it.combinations(V,h-1):
        H=set(H)
        a=bool(A-H); b=bool(B-H)
        if not a and not b: return False
        broken=[[i for i,L in enumerate(br) if all(u in H or v in H for u,v in L)] for br in branches]
        # If both anchor bags survive, an unbroken branch joins them.
        if any(not br for br in broken):
            assert a and b
            continue
        lo=tuple(min(br) for br in broken); hi=tuple(max(br) for br in broken)
        if a and not b: pos.add(lo)
        elif b and not a: neg.add(hi)
        else:
            for x in prod([range(u,v+1) for u,v in zip(lo,hi)]):
                for i in range(len(x)):
                    if x[i]<hi[i]: down.add((x,i))
    return solve_implication(shape,down,pos,neg)


def gen(rng,widths,lengths,sa,sb,overlap=True):
    counter=0
    def bag(n):
        nonlocal counter
        S=tuple(range(counter,counter+n)); counter+=n; return S
    A=bag(sa); B=bag(sb); bags=[A,B]; branches=[]
    for d,l in zip(widths,lengths):
        path=[A]
        for _ in range(l-1):
            z=bag(rng.randint(d,2*d) if overlap else 2*d);path.append(z);bags.append(z)
        path.append(B)
        br=[]
        prev=None
        for i in range(l):
            avail=path[i]
            if not overlap and prev is not None: avail=tuple(set(avail)-set(prev))
            U=rng.sample(avail,d); V=rng.sample(path[i+1],d)
            br.append(tuple(zip(U,V)));prev=V
        branches.append(br)
    return frozenset(A),frozenset(B),branches,bags


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--seed',type=int,default=50154);parser.add_argument('--trials',type=int,default=100);args=parser.parse_args()
    rng=random.Random(args.seed);yes=0;brute=0;compressed=0
    for k in range(args.trials):
        b=rng.choice([2,3,4]);widths=[rng.choice([1,1,1,2]) for _ in range(b)]
        lengths=[rng.randint(2,7) for _ in range(b)]
        if k%4==0: lengths[rng.randrange(b)]=1
        h=sum(widths)+rng.choice([1,1,2]);maxd=max(widths)
        sa=rng.randint(maxd,min(h-1,maxd+2));sb=rng.randint(maxd,min(h-1,maxd+2))
        A,B,branches,bags=gen(rng,widths,lengths,sa,sb)
        p=cost_oracle(A,B,branches,h,True);q=cost_oracle(A,B,branches,h,False)
        assert p==q,(k,widths,lengths,h,A,B,branches,p,q)
        if sum(map(len,bags))<=20 and h<=5:
            z=brute_oracle(A,B,branches,bags,h);assert z==p,(k,widths,lengths,h,z,p);brute+=1
        yes+=p;compressed+=any(l>4 for l in lengths)
    print(dict(seed=args.seed,trials=args.trials,YES=yes,NO=args.trials-yes,brute_deletion=brute,nontrivial_compression=compressed))

if __name__=='__main__':main()
