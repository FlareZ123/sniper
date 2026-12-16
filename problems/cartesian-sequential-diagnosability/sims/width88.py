"""Exact precise sequential PMC diagnosis by bounded-width message search.

Each arc (u,v) is a test of v by u. A 1 test says faulty. Each
fault bit is 1 iff the vertex is faulty. Positive integer vertex weights.
The decomposition's edges are between bag indices. Its rooted tree must
have at most two children per bag; duplicate bags may be used to achieve
this with no increase of width. No numerical optimization is used.
"""
from itertools import product
import random


def fail_at(n, arcs, weights, bags, edges, t):
    """Return whether some syndrome fails precise diagnosis at budget t."""
    assert n > 0 and len(weights) == n and all(w > 0 for w in weights)
    assert len(set(arcs)) == len(arcs) and all(0 <= u < n and 0 <= v < n and u != v for u,v in arcs)
    bags = [tuple(sorted(set(b))) for b in bags]
    nb = len(bags)
    assert nb and all(0 <= v < n for b in bags for v in b)
    assert set().union(*map(set,bags)) == set(range(n))
    adj = [[] for _ in bags]
    for i,j in edges:
        adj[i].append(j); adj[j].append(i)
    assert len(edges) == nb-1
    par = [-2]*nb; par[0] = -1; order = [0]; children = [[] for _ in bags]
    for i in order:
        for j in adj[i]:
            if j == par[i]: continue
            assert par[j] == -2
            par[j] = i; order.append(j); children[i].append(j)
        assert len(children[i]) <= 2
    assert len(order) == nb
    for v in range(n):
        places = [i for i in order if v in bags[i]]
        assert sum(par[i] not in places for i in places) == 1
    owner = [next(i for i in order if v in bags[i]) for v in range(n)]
    owned = [[] for _ in bags]; tests = [[] for _ in bags]
    for v,i in enumerate(owner): owned[i].append(bags[i].index(v))
    for u,v in arcs:
        i = next(i for i in order if u in bags[i] and v in bags[i])
        tests[i].append((bags[i].index(u),bags[i].index(v)))
    sep = {(i,j):tuple(sorted(set(bags[i])&set(bags[j]))) for i in order for j in adj[i]}
    proj = {}
    for (i,j),s in sep.items():
        inds=[bags[i].index(v) for v in s]
        proj[i,j]=[sum(((x>>a)&1)<<b for b,a in enumerate(inds)) for x in range(1<<len(bags[i]))]
    B = t+1
    tables = [None]*nb
    for i in reversed(order):
        p = par[i]; ch=children[i]; nei=([p] if p>=0 else [])+ch
        q=1<<len(bags[i]); states=range(q)
        unary=[sum(weights[bags[i][a]] for a in owned[i] if x>>a&1) for x in states]
        masks = range(1<<len(tests[i]))
        # Distinct local cost vectors suffice; a witness could retain one
        # generating syndrome for each vector.
        costs=set()
        for mask in masks:
            costs.add(tuple(min(B,unary[x]) if all(x>>u&1 or (x>>v&1)==(mask>>j&1) for j,(u,v) in enumerate(tests[i])) else B for x in states))
        options = [tables[j] for j in ch]
        # For each outgoing-to-parent vector, map incoming-from-parent
        # vector to the largest attainable OR of nonempty witness flags.
        tab = {}
        for child_up in product(*(a.keys() for a in options)):
            for parent_down in product(range(B+1),repeat=1<<len(sep[i,p])) if p>=0 else [()]:
                incoming=(([parent_down] if p>=0 else [])+list(child_up))
                data=[[m[z] for z in proj[i,j]] for j,m in zip(nei,incoming)]
                sums=[sum(a[x] for a in data) for x in states]
                for c in costs:
                    raw=[c[x]+sums[x] for x in states]
                    if any(not any(raw[x]<=t and not(x>>a&1) for x in states) for a in owned[i]): continue
                    flag=any(raw[x]<=t and any(x>>a&1 for a in owned[i]) for x in states)
                    # Remove one neighbor before clipping. Subtracting
                    # from a clipped sum would be incorrect.
                    def out(h):
                        j=nei[h]; d=[B]*(1<<len(sep[i,j]))
                        for x,z in enumerate(proj[i,j]):
                            d[z]=min(d[z],raw[x]-data[h][x])
                        return tuple(d)
                    ok=True
                    for h,(j,up) in enumerate(zip(ch,child_up),start=(p>=0)):
                        down=out(h)
                        f=tables[j][up].get(down)
                        if f is None: ok=False; break
                        flag=flag or f
                    if not ok: continue
                    if p<0:
                        if flag:return True
                    else:
                        d=tab.setdefault(out(0),{})
                        d[parent_down]=d.get(parent_down,False) or flag
        if p<0:return False
        if not tab:return False
        tables[i]=tab
    assert False


def brute(n, arcs, weights, t):
    """Literal enumeration of all directed syndromes and bounded fault sets."""
    valid=[f for f in range(1<<n) if sum(weights[v] for v in range(n) if f>>v&1)<=t]
    allv=(1<<n)-1
    for s in range(1<<len(arcs)):
        inter=allv; count=0
        for f in valid:
            if all(f>>u&1 or (s>>j&1)==(f>>v&1) for j,(u,v) in enumerate(arcs)):
                count+=1; inter &= f
                if count>=2 and inter==0:return True
    return False


def check():
    rng=random.Random(881203); c=0
    # Includes empty separators, repeated bags, directed arcs, asymmetric
    # and bidirectional tests, branching, cycles, nonunit weights.
    decs=[(1,[(0,)],[]),
          (3,[(0,),(1,),(2,)],[(0,1),(0,2)]),
          (4,[(0,1),(1,2),(1,3)],[(0,1),(0,2)]),
          (5,[(0,1),(1,2),(2,3),(3,4)],[(0,1),(1,2),(2,3)]),
          (4,[(0,1,2),(0,2,3)],[(0,1)]),
          (5,[(0,1,2),(0,1,3),(0,1,4)],[(0,1),(0,2)]),
          (4,[(0,1),(0,1),(1,2),(1,3)],[(0,1),(1,2),(1,3)]),
          (4,[(0,1,2,3)],[])]
    for n,bags,edges in decs:
        pairs=sorted({(u,v) for b in bags for u in b for v in b if u!=v})
        for rep in range(12):
            arcs=[e for e in pairs if rng.random()<0.45]
            weights=[rng.randint(1,2) if rep%3==0 else 1 for _ in range(n)]
            for t in range(0,min(sum(weights),3)+1):
                got=fail_at(n,arcs,weights,bags,edges,t)
                want=brute(n,arcs,weights,t)
                assert got==want,(n,arcs,weights,bags,t,got,want)
                c+=1
    # All directed digraphs on three vertices, at all budgets.
    pairs=[(u,v) for u in range(3) for v in range(3) if u!=v]
    for mask in range(1<<len(pairs)):
        arcs=[p for j,p in enumerate(pairs) if mask>>j&1]
        for t in range(4):
            got=fail_at(3,arcs,[1]*3,[(0,1,2)],[],t)
            assert got==brute(3,arcs,[1]*3,t),(mask,t)
            c+=1
    print('PASS',c,'exact comparisons against literal directed PMC')

if __name__=='__main__':check()
