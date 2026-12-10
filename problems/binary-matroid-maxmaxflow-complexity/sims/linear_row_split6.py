#!/usr/bin/env python3
"""Finite diagnostics for the linear-size two-layer cubic equality block.
No external dependencies. The general proof uses the MGG spectral theorem.
"""
from collections import Counter, deque
from math import isqrt
from random import Random

D, LAMBDA, GAP = 4096, 2500, 1596


def power_adjacency(n):
    """Four-step MGG walk multiplicities, with loops retained here."""
    N = n * n
    def idx(x, y): return (x % n) * n + y % n
    adj = []
    for i in range(N):
        x, y = divmod(i, n)
        adj.append(Counter((idx(x+2*y,y),idx(x+2*y+1,y),
                            idx(x-2*y,y),idx(x-2*y-1,y),
                            idx(x,y+2*x),idx(x,y+2*x+1),
                            idx(x,y-2*x),idx(x,y-2*x-1))))
    out = []
    for i in range(N):
        a = Counter({i:1})
        for _ in range(4):
            b = Counter()
            for j, v in a.items():
                for k, w in adj[j].items(): b[k] += v*w
            a = b
        out.append(a)
    assert all(sum(a.values()) == D for a in out)
    assert all(out[j][i] == v for i,a in enumerate(out) for j,v in a.items())
    return out


def macro_cut(a, labels):
    return sum(w for i,row in enumerate(a) for j,w in row.items()
               if i < j and labels[i] != labels[j])


def spectral_integer_test(a, labels):
    N = len(a)
    c = Counter(labels)
    C = macro_cut(a, labels)
    assert 2*N*C >= GAP*(N*N - sum(v*v for v in c.values()))
    assert 798*(N-max(c.values())) <= C
    return C


def block(s):
    n = isqrt(s-1)+1
    a = power_adjacency(n)
    N = n*n
    degrees = [D-a[i][i] for i in range(N)]
    assert min(degrees) >= 3
    rings = []
    v = 0
    for d in degrees:
        rings.append(list(range(v,v+d+1))); v += d+1
    base = v
    inside = [(ring[j],ring[(j+1)%len(ring)]) for ring in rings for j in range(len(ring))]
    # Distinct ring vertices for every incident macro-edge occurrence.
    nxt = [0]*N
    outside = []
    for i,row in enumerate(a):
        for j,w in sorted(row.items()):
            if i>=j: continue
            for _ in range(w):
                outside.append((rings[i][nxt[i]], rings[j][nxt[j]]))
                nxt[i]+=1; nxt[j]+=1
    assert nxt == degrees
    anchors = [ring[-1] for ring in rings]
    core = inside+outside+[(x+base,y+base) for x,y in inside+outside]+[(x,x+base) for x in anchors]
    assert len({tuple(sorted(e)) for e in core}) == len(core)
    assert all(x != y for x,y in core)
    g = [[] for _ in range(2*base)]
    for x,y in core: g[x].append(y); g[y].append(x)
    assert all(len(row)==3 for row in g)
    assert len(core) == 3*base
    assert 2*base+s <= (8*(D+1)+1)*s
    return a,rings,inside,outside,anchors,base,g


def connected_after(g, removed):
    removed=set(removed)
    start=next(i for i in range(len(g)) if i not in removed)
    seen=removed|{start}; q=deque([start])
    while q:
        x=q.popleft()
        for y in g[x]:
            if y not in seen: seen.add(y); q.append(y)
    return len(seen)==len(g)


def plurality(xs):
    return min(Counter(xs).items(),key=lambda z:(-z[1],z[0]))[0]


def layer(a,rings,inside,outside,anchors,labels,ports):
    reps = [plurality([labels[i] for i in ring]) for ring in rings]
    I = sum(labels[x]!=labels[y] for x,y in inside)
    X = sum(labels[x]!=labels[y] for x,y in outside)
    S = sum(labels[anchors[i]]!=p for i,p in enumerate(ports))
    B = len(reps)-max(Counter(reps).values())
    C = spectral_integer_test(a,reps)
    M = 0
    for i,ring in enumerate(rings):
        ls=[labels[j] for j in ring]; m=len(ls)-ls.count(reps[i])
        changes=sum(ls[j]!=ls[(j+1)%len(ls)] for j in range(len(ls)))
        assert 4*m <= len(ls)*changes
        M += m  # upper bound on changed macro-edge endpoints
    r=sum(p!=reps[i] for i,p in enumerate(ports))
    Q=len(ports)-max(Counter(ports).values())
    assert C <= X+M
    assert 4*M <= (D+1)*I
    assert 2*r <= 2*S+I
    assert Q <= B+r
    assert Q <= 2*(I+X+S)
    return I+X+S


def label_layer(rng,rings,base,mode,q):
    labels=[0]*base
    for ring in rings:
        if mode==0:
            vals=[rng.randrange(q)]*len(ring)
        elif mode==1:
            # Few ring transitions with long contiguous runs.
            k=rng.randrange(1,min(6,len(ring))+1)
            cuts=sorted(rng.sample(range(1,len(ring)),k-1))
            vals=[]
            for a,b in zip([0]+cuts,cuts+[len(ring)]): vals += [rng.randrange(q)]*(b-a)
            z=rng.randrange(len(vals)); vals=vals[z:]+vals[:z]
        elif mode==2:
            vals=[rng.randrange(q)]*len(ring)
            for j in rng.sample(range(len(ring)), min(10,len(ring))): vals[j]=rng.randrange(q)
        else:
            vals=[rng.randrange(q) for _ in ring]
        for j,x in zip(ring,vals): labels[j]=x
    return labels


def main():
    rng=Random(620261210)
    cut_tests=round_tests=del_tests=0
    for s in (3,4,5,9,10,16):
        a,rings,inside,outside,anchors,base,g=block(s); N=len(a)
        # Exhaustive macro cuts on N<=9, random larger partitions.
        if N<=9:
            for mask in range(1,1<<N):
                spectral_integer_test(a,[(mask>>i)&1 for i in range(N)]); cut_tests+=1
        for _ in range(32):
            spectral_integer_test(a,[rng.randrange(7) for _ in range(N)]); cut_tests+=1
        tests=[[],[0],[anchors[0],anchors[0]+base],
               [rings[0][0],rings[0][1]],[rings[0][0],rings[0][len(rings[0])//2]],
               [outside[0][0],outside[0][1]]]
        tests += [rng.sample(range(len(g)),2) for _ in range(12)]
        for removed in tests:
            assert connected_after(g,removed); del_tests+=1
        for i in range(12):
            q=(2,3,5,17)[i%4]
            ports=[rng.randrange(q) for _ in range(s)]
            lab1=label_layer(rng,rings,base,i%4,q)
            lab2=label_layer(rng,rings,base,(i+1)%4,q)
            e1=layer(a,rings,inside,outside,anchors,lab1,ports)
            e2=layer(a,rings,inside,outside,anchors,lab2,ports)
            assert s-max(Counter(ports).values()) <= e1+e2
            round_tests+=1
        print(f's={s}, N={N}, core vertices={len(g)}, edges={3*base}',flush=True)
    print(f'PASS: {cut_tests} exact macro cut/partition inequalities, {round_tests} literal two-layer rounding checks, {del_tests} deletion-connectivity diagnostics')

if __name__=='__main__': main()
