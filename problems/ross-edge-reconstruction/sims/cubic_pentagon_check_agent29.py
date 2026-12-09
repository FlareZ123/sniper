#!/usr/bin/env python3
"""Exact local certificate: all cubic girth-five targets with max pentagon edge count 2 or 3.
No bound on target graph order. Optional --samples checks actual small graphs.
"""
import argparse
import itertools as it
from collections import Counter, defaultdict

GROUP_PAIRS = tuple(it.combinations(range(4), 2))
MATCHINGS = ((), *((x,) for x in it.product(range(2), repeat=2)),
             ((0, 0), (1, 1)), ((0, 1), (1, 0)))


def edge(c, q, r):
    return (c, min(q, r), max(q, r))


def local_graphs():
    """All labeled child graphs: each group-pair is a partial matching."""
    for pat in it.product(range(len(MATCHINGS)), repeat=len(GROUP_PAIRS)):
        adj = [set() for _ in range(8)]
        m = [[0] * 4 for _ in range(4)]
        counts = [[[0] * 4 for _ in range(2)] for _ in range(4)]
        valid = True
        for (i, j), p in zip(GROUP_PAIRS, pat):
            m[i][j] = m[j][i] = len(MATCHINGS[p])
            for a, b in MATCHINGS[p]:
                x, y = 2*i+a, 2*j+b
                adj[x].add(y); adj[y].add(x)
                counts[i][a][j] += 1; counts[j][b][i] += 1
                if len(adj[x]) > 2 or len(adj[y]) > 2:
                    valid = False; break
            if not valid: break
        if not valid: continue
        # Girth >=5 of the child graph is a necessary condition.
        if any(adj[x] & adj[y] for x in range(8) for y in adj[x]): continue
        if any(len(adj[x] & adj[y]) > 1 for x in range(8) for y in range(x)): continue
        yield m, counts


def build_rules(maxc, local):
    # Vertex types are the unordered counts of pentagons through each of its three wedges.
    V = tuple(v for v in it.combinations_with_replacement(range(3), 3)
              if v[1]+v[2] <= maxc)
    vb = {v: 1 << i for i,v in enumerate(V)}
    half_v = defaultdict(int)
    for v in V:
        for q in v: half_v[(sum(v)-q, q)] |= vb[v]
    E = tuple(sorted({edge(c,q,r) for c,q in half_v for d,r in half_v if c==d}))
    eb = {e: 1 << i for i,e in enumerate(E)}
    rules = defaultdict(set)
    retained = 0
    for m, counts in local:
        zmask = 0
        for i in range(3):
            rest = [j for j in range(4) if j != i]
            b = vb.get(tuple(sorted(m[j][k] for j,k in it.combinations(rest,2))),0)
            if not b: break
            zmask |= b
        else:
            retained += 1
            deg = [sum(row) for row in m]
            # r[j] is the other endpoint's residual (pentagons through it avoiding its restored edge).
            for r in it.product(range(3), repeat=3):
                vm, em = zmask, 0
                for i,j in it.permutations(range(3), 2):
                    # In completion i, group j remains. Its two wedge counts with z are read from K-i.
                    wedges = [sum(counts[j][a][l] for l in range(4) if l not in (i,j))
                              for a in range(2)]
                    b = vb.get(tuple(sorted((*wedges,r[j]))),0)
                    k,l = [w for w in range(4) if w not in (i,j)]
                    e = edge(deg[j]-m[i][j],r[j],m[k][l])
                    if not b or e not in eb: break
                    vm |= b; em |= eb[e]
                else:
                    # c_i = deg_F(i)-delta; include negative as well as positive offsets.
                    for delta in range(max(deg[:3])-maxc, min(deg[:3])+1):
                        cs = [d-delta for d in deg[:3]]
                        for q in range(3):
                            cards = tuple(sorted(edge(c,q,rr) for c,rr in zip(cs,r)))
                            if any(e not in eb for e in cards): continue
                            cm = em
                            for e in cards: cm |= eb[e]
                            opts = tuple(half_v.get((c,rr),0) for c,rr in zip(cs,r)) + tuple(half_v.get((c,q),0) for c in cs)
                            if not all(opts): continue
                            # Include forced singleton options in the required vertex mask.
                            vv = vm
                            for t in opts:
                                if t & (t-1) == 0: vv |= t
                            rules[cards].add((vv,cm,opts))
    return V,E,vb,eb,half_v,rules,retained


def possible(triple, vm, em, rules):
    return any(v & vm == v and e & em == e and all(t & vm for t in opts)
               for v,e,opts in rules.get(triple, ()))


def support_certificate(maxc, local):
    V,E,vb,eb,half_v,rules,retained = build_rules(maxc,local)
    counts = Counter()
    for vm in range(1,1<<len(V)):
        vs = tuple(v for v in V if vb[v] & vm)
        if max(v[1]+v[2] for v in vs) != maxc: continue
        half = {(sum(v)-q,q) for v in vs for q in v}
        allowed = [e for e in E if (e[0],e[1]) in half and (e[0],e[2]) in half]
        for q in range(3):
            pool = [e for e in allowed if q in e[1:]]
            for mask in range(1,1<<len(pool)):
                es = tuple(e for j,e in enumerate(pool) if mask>>j&1)
                if {(e[0],r) for e in es for r in e[1:]} != half: continue
                if q != min(set.intersection(*(set(e[1:]) for e in es))): continue
                em = sum(eb[e] for e in es)
                # Presence gives one card of each type. Any one vertex of a present type supplies
                # distinct physical edges for half-edges whose only compatible type is e.
                lower = dict.fromkeys(es,1)
                compatible = {h: tuple(e for e in es if e[0]==h[0] and h[1] in e[1:]) for h in half}
                for v in vs:
                    forced = Counter(compatible[(sum(v)-r,r)][0] for r in v
                                     if len(compatible[(sum(v)-r,r)])==1)
                    for e,n in forced.items(): lower[e] = max(lower[e],n)
                candidates = sorted(it.combinations_with_replacement(es,3), key=lambda s:(3-len(set(s)),s))
                for s in candidates:
                    if any(n>lower[e] for e,n in Counter(s).items()): continue
                    if not possible(s,vm,em,rules):
                        counts[len(set(s))] += 1
                        break
                else:
                    raise AssertionError(('uncovered support',vs,es,lower))
    print('max edge count',maxc,'vertex types',len(V),'edge types',len(E),
          'retained labeled K',retained,'triple signatures',len(rules),
          'rules',sum(map(len,rules.values())), 'covered supports',sum(counts.values()),
          'witness distinct-type counts',dict(sorted(counts.items())))
    return V,E,vb,eb,rules


def cycles5(G):
    # Count each undirected pentagon exactly once, starting at its minimum vertex.
    ans=[]
    for v in G:
        def dfs(path):
            if len(path)==5:
                if G.has_edge(path[-1],v) and path[1]<path[-1]: ans.append(tuple(path))
                return
            for u in G[path[-1]]:
                if u>v and u not in path: dfs(path+[u])
        dfs([v])
    return ans


def sample_graphs(bundles):
    import networkx as nx
    import random
    rng = random.Random(3018295)
    stats=Counter(); actual=0
    for n in range(10,33,2):
        for _ in range(300):
            G=nx.random_regular_graph(3,n,seed=rng.randrange(2**32))
            if not nx.is_connected(G) or any(nx.triangles(G).values()):continue
            if any(len(set(G[u])&set(G[v]))>1 for u,v in it.combinations(G,2)):continue
            cyc=cycles5(G)
            if not cyc:continue
            c=Counter();d=Counter();w=Counter()
            for C in cyc:
                for i,v in enumerate(C):
                    p,u=C[i-1],C[(i+1)%5]
                    c[frozenset((v,u))]+=1;d[v]+=1;w[(v,frozenset((p,u)))]+=1
            maxc=max(c.values())
            if maxc not in bundles:continue
            V,E,vb,eb,rules=bundles[maxc]
            vs={tuple(sorted(w[(v,frozenset(p))]for p in it.combinations(G[v],2))) for v in G}
            by=defaultdict(list)
            for u,v in G.edges:
                a=c[frozenset((u,v))];by[edge(a,d[u]-a,d[v]-a)].append((u,v))
            vm=sum(vb[v]for v in vs);em=sum(eb[e]for e in by)
            sig=None
            for s in it.combinations_with_replacement(sorted(by),3):
                if any(k>len(by[e])for e,k in Counter(s).items()):continue
                if not possible(s,vm,em,rules):sig=s;break
            assert sig is not None
            stats[maxc]+=1
            if actual>=30 or n>20:continue
            triple=[by[e][i]for e,k in Counter(sig).items()for i in range(k)]
            # Actual arbitrary rivals, fixing the first physical card.
            def card(J,e):
                H=J.copy();H.remove_edge(*e);return H
            D=card(G,triple[0]);Bs=[card(G,e)for e in triple[1:]]
            a,b=triple[0]
            for x,y in [(a,b),(b,a)]:
                for z in G:
                    if z in (x,y)or G.has_edge(x,z):continue
                    H=D.copy();H.add_edge(x,z);opts=[]
                    for t in H[z]:
                        if t in (x,y)or H.has_edge(y,t):continue
                        C=card(H,(z,t));R=C.copy();R.add_edge(y,t)
                        if nx.is_isomorphic(R,G):opts.append([nx.is_isomorphic(C,B)for B in Bs])
                    assert not any(p[0]and q[1]for i,p in enumerate(opts)for j,q in enumerate(opts)if i!=j)
            actual+=1
    print('seeded actual girth-five graph profiles',dict(stats),'direct arbitrary-rival checks',actual,'PASS')


def main():
    p=argparse.ArgumentParser();p.add_argument('--samples',action='store_true');args=p.parse_args()
    local=list(local_graphs())
    print('raw group-pair patterns',7**6,'valid labeled child graphs',len(local))
    bundles={m:support_certificate(m,local) for m in (2,3)}
    if args.samples:sample_graphs(bundles)
    print('PASS: all max-2 and max-3 support cases, with guaranteed physical multiplicities')
if __name__=='__main__':main()
