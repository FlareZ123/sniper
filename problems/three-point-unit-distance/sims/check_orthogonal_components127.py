"""Exact finite regression for Agent 127's orthogonal-component reduction."""
from collections import defaultdict, Counter
from itertools import product, combinations
from math import isqrt
from random import Random


def lines(x):
    return [(i, x[:i] + x[i+1:]) for i in range(len(x))]


def orient(X):
    X = set(X)
    cells = defaultdict(set)
    for x in X:
        for k in lines(x):
            cells[k].add(x)
    original = {k: set(v) for k,v in cells.items()}
    heavy = {}
    while X:
        x = min(X, key=lambda x: (sum(len(cells[k]) > 1 for k in lines(x)), x))
        for k in lines(x):
            cells[k].remove(x)
            if not cells[k]:
                heavy[k] = x
        X.remove(x)
    D = defaultdict(set)
    for k, members in original.items():
        for x in members:
            if x != heavy[k]:
                D[x].add(heavy[k])
    return heavy, D


def check_orientation(X, rng):
    X = sorted(X)
    L = len(X).bit_length()
    H, D = orient(X)
    assert all(len(D[x]) <= L-1 for x in X)
    assert all(len(D[x] & D[y]) <= 2 for x,y in combinations(X,2))
    # Weighted moment after deleting cells heavier than row mass/L.
    for _ in range(3):
        w = {x:rng.randrange(1,100) for x in X}
        R = sum(w.values())
        w = {x: (v if L*v <= R else 0) for x,v in w.items()}
        A = Counter()
        for x in X:
            for b in D[x]:
                A[b] += w[x]
        assert sum(v*v for v in A.values()) <= 3*R*R


def check_axes(P, Q):
    # Physical points with integer coordinates; unit squared distance is Q.
    # Projections here are scalar alphabets (one label in each block).
    P = sorted(set(P)); n=len(P); L=n.bit_length()
    X = [set((p[i],) for p in P) for i in range(3)]
    O = [orient(x) for x in X]
    h = [o[0][(0,())][0] for o in O]
    light = lambda p,i: p[i] != h[i]
    groups = {c:defaultdict(set) for c in 'R TCL'.replace(' ','')}
    counts = Counter()
    for p,q in combinations(P,2):
        if sum((a-b)**2 for a,b in zip(p,q)) != Q:
            continue
        J = tuple(i for i in range(3) if p[i]!=q[i])
        hp = [i for i in J if not light(p,i)]
        hq = [i for i in J if not light(q,i)]
        assert not set(hp)&set(hq)
        if hp and hq:
            c='R'
            for i in hp:
                for j in hq:
                    groups[c][i,j,p[i],q[j]].add((p,q))
        elif len(hp)+len(hq)>=2:
            c='T'; p0,q0,hs=(p,q,hp) if hp else (q,p,hq)
            for i,j in combinations(hs,2):
                groups[c][q0,i,j].add((p0,q0))
        elif hp or hq:
            c='C'; p0,q0,hs=(p,q,hp) if hp else (q,p,hq)
            i=hs[0]; others=tuple(j for j in J if j!=i)
            fixed=tuple((j,p0[j]) for j in range(3) if j not in J)
            groups[c][i,p0[i],others,fixed].add((p0,q0))
        else:
            c='L'; fixed=tuple((j,p[j]) for j in range(3) if j not in J)
            groups[c][J,fixed].add((p,q))
        counts[c]+=1
    assert sum(counts.values())==sum(sum((a-b)**2 for a,b in zip(p,q))==Q for p,q in combinations(P,2))
    for edges in groups['T'].values(): assert len(edges)<=2
    for (i,j,a,b),edges in groups['R'].items():
        bins=Counter((q,p[j]) for p,q in edges)
        assert max(bins.values(),default=0)<=2
    for (i,a,J,fixed),edges in groups['C'].items():
        for p,q in edges:
            N=Q-(a-q[i])**2
            assert 0<=N<=Q and sum((p[j]-q[j])**2 for j in J)==N
    return counts


def main():
    rng=Random(127)
    cases=0
    for grid in (list(product(range(3),repeat=2)),list(product(range(2),repeat=3))):
        for mask in range(1,1<<len(grid)):
            check_orientation([p for i,p in enumerate(grid) if mask>>i&1],rng)
            cases+=1
    for _ in range(200):
        grid=list(product(range(3),repeat=rng.choice([3,4,5])))
        check_orientation(rng.sample(grid,rng.randrange(1,min(100,len(grid))+1)),rng)
        cases+=1
    edge_counts=Counter()
    grid=list(product(range(-2,3),repeat=3))
    for _ in range(100):
        P=rng.sample(grid,rng.randrange(10,100))
        edge_counts.update(check_axes(P,rng.randrange(1,13)))
    assert all(edge_counts[c]>0 for c in 'RTCL')
    # Check binary norm identity over squarefree radical coefficients.
    for a,b in product([1,2,3,5,6,7,10,15],repeat=2):
        for x,y in product(range(-8,9),repeat=2):
            N=a*x*x+b*y*y
            d=a*b
            for s in range(isqrt(d),0,-1):
                if d%(s*s)==0: break
            d//=s*s
            assert (a*x)**2+d*(s*y)**2==a*N
    print('orientation/moment cases:',cases,'edge classes:',dict(edge_counts))
    print('all exact regression assertions passed')

if __name__=='__main__': main()
