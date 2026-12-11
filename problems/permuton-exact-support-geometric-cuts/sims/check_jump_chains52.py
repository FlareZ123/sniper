#!/usr/bin/env python3
"""Exact finite diagnostics for weighted chain completion and digital cuts.

No numerical tolerance, no solver dependencies. Analytic recurrence and
countable-measure convergence are in the accompanying manuscript, not inferred
from these finite tests.
"""
from collections import defaultdict, deque
from fractions import Fraction as Q
from itertools import product
import random


def digit_value(digits, base):
    return sum(d * base**i for i, d in enumerate(digits))


def allowed_residue(r, base, a, n):
    """Existence of a length-n low-digit word for r modulo base**n."""
    r %= base**n
    for _ in range(n):
        d = r % base
        if d > a:
            if d < base - a:
                return False
            d -= base
        r = (r - d) // base
    return True


def maxflow(cap, adj, source, sink):
    ans = 0
    while True:
        prev = {source: None}
        todo = deque([source])
        while todo and sink not in prev:
            x = todo.popleft()
            for y in adj[x]:
                if y not in prev and cap[x, y] > 0:
                    prev[y] = x
                    todo.append(y)
        if sink not in prev:
            return ans
        path = []
        y = sink
        while y != source:
            x = prev[y]
            path.append((x, y))
            y = x
        c = min(cap[e] for e in path)
        for x, y in path:
            cap[x, y] -= c
            cap[y, x] += c
        ans += c


def feasible_cut(base, a, k, m, numerator, denominator):
    # m/(m+1) is the conjectured/exact threshold. There are L+1 cells.
    L = m + 1
    n = 1
    while base**n <= L*k:
        n += 1
    cells = [i*k for i in range(L+1)]
    R = len(cells)
    cap = defaultdict(int)
    adj = defaultdict(set)
    source, sink = 2*R, 2*R+1
    def edge(x, y, w):
        cap[x,y] += w
        adj[x].add(y); adj[y].add(x)
    rows = [denominator - (numerator if i < L else 0) for i in range(R)]
    cols = [denominator - (numerator if i > 0 else 0) for i in range(R)]
    for i, x in enumerate(cells):
        edge(source, i, rows[i]); edge(R+i, sink, cols[i])
        for j, y in enumerate(cells):
            if allowed_residue(y-x, base, a, n):
                edge(i, R+j, sum(rows))
    assert not allowed_residue(-L*k, base, a, n)
    return maxflow(cap, adj, source, sink) == sum(rows)


def check_cuts():
    cases = 0
    for a in range(1, 7):
        for base in (3*a+1, 3*a+2, 4*a+3):
            for length in (1, 2, 3):
                for ds in product(range(-a,a+1), repeat=length):
                    if ds[-1] <= 0:
                        continue
                    k = digit_value(ds,base)
                    assert k > 0
                    b = max(map(abs,ds)); m = a//b
                    assert feasible_cut(base,a,k,m,m,m+1)
                    assert not feasible_cut(base,a,k,m,2*m+1,2*(m+1))
                    cases += 1
    return cases


def advance(f, x, k):
    # Generic finite deterministic map; works also for transient states.
    seen = {}
    path = []
    while k and x not in seen:
        seen[x] = len(path); path.append(x)
        x = f[x]; k -= 1
    if k:
        cycle = path[seen[x]:]
        x = cycle[k % len(cycle)]
    return x


def push(f, k, w):
    out = defaultdict(Q)
    for x, c in w.items():
        out[advance(f,x,k)] += c
    return {x:c for x,c in out.items() if c}


def add(a,b,scale=Q(1)):
    for x,c in b.items():
        a[x] += c*scale
        if not a[x]:
            del a[x]
        else:
            assert a[x] >= 0


def sumvec(vs):
    out = defaultdict(Q)
    for v in vs:
        add(out,v)
    return out


def total(w):
    return sum(w.values(),Q(0))


def ledger(f, chains):
    vertices = defaultdict(Q); src = defaultdict(Q); tgt = defaultdict(Q)
    heads = defaultdict(Q); tails = defaultdict(Q); edges = defaultdict(lambda: defaultdict(Q))
    for ts,w in chains.items():
        assert ts[0] == 0 and all(x<y for x,y in zip(ts,ts[1:]))
        add(heads,w); add(tails,push(f,ts[-1],w))
        for t in ts:
            add(vertices,push(f,t,w))
        for u,v in zip(ts,ts[1:]):
            add(edges[v-u],push(f,u,w))
    for k,w in edges.items():
        add(src,w); add(tgt,push(f,k,w))
    assert sumvec([src,tails]) == vertices
    assert sumvec([tgt,heads]) == vertices
    assert total(heads) == total(tails)
    return vertices, heads, tails, edges


def layer_decompose(f, mu, prescribed, m):
    a0=sumvec(prescribed.values())
    b0=sumvec(push(f,k,w) for k,w in prescribed.items())
    leftover=defaultdict(Q,mu); add(leftover,a0,-1)
    births=defaultdict(Q,mu); add(births,b0,-1)
    active = {(0,):defaultdict(Q,mu)}
    done=defaultdict(lambda:defaultdict(Q))
    for i in range(m):
        assert sumvec(push(f,ts[-1],w) for ts,w in active.items()) == mu
        nxt=defaultdict(lambda:defaultdict(Q))
        for ts,w in active.items():
            for x,c in w.items():
                y=advance(f,x,ts[-1]); den=mu[y]
                for k,s in prescribed.items():
                    if s.get(y,0):
                        nxt[ts+(ts[-1]+k,)][x] += c*s[y]/den
                if leftover.get(y,0):
                    done[ts][x] += c*leftover[y]/den
        add(nxt[(0,)],births)
        active={ts:w for ts,w in nxt.items() if w}
    for ts,w in active.items():
        add(done[ts],w)
    return {ts:defaultdict(Q,{x:c/Q(m+1) for x,c in w.items()}) for ts,w in done.items() if w}


def merge(f, chains, d, selected=None):
    """One exact half-role merge, including noninjective f."""
    selected=list(chains) if selected is None else list(selected)
    assert d>max(ts[-1] for ts in selected)
    r=sumvec(chains[ts] for ts in selected); ur=push(f,d,r)
    beta=defaultdict(Q,{y:min(c,ur.get(y,0))/2 for y,c in r.items() if ur.get(y,0)})
    alpha={x:c*beta.get(advance(f,x,d),0)/ur[advance(f,x,d)] for x,c in r.items()}
    assert push(f,d,alpha)==beta
    sources={ts:{x:c*alpha[x]/r[x] for x,c in chains[ts].items() if alpha[x]} for ts in selected}
    targets={ts:{x:c*beta[x]/r[x] for x,c in chains[ts].items() if beta.get(x,0)} for ts in selected}
    new=defaultdict(lambda:defaultdict(Q),{ts:defaultdict(Q,w) for ts,w in chains.items()})
    for ts in selected:
        add(new[ts],sources[ts],-1); add(new[ts],targets[ts],-1)
    for s,src in sources.items():
        for t,tgt in targets.items():
            w={x:c*tgt[advance(f,x,d)]/beta[advance(f,x,d)] for x,c in src.items() if tgt.get(advance(f,x,d),0)}
            if w:
                add(new[s+tuple(d+h for h in t)],w)
    return {ts:w for ts,w in new.items() if w},total(beta)


def random_case(rng, invertible):
    n=rng.randrange(2,9); a=rng.randrange(1,5); b=rng.randrange(1,a+1); m=a//b
    base=3*a+1
    f=list(range(n)); rng.shuffle(f)
    if not invertible:
        f=[rng.randrange(n) for _ in range(n)]
    mu={x:Q(rng.randrange(1,6)) for x in range(n)}
    rs=dict(mu); cs=dict(mu)
    prescribed=defaultdict(lambda:defaultdict(Q))
    labels={digit_value(ds,base) for ds in product(range(-b,b+1),repeat=2) if ds[-1]>=0 and digit_value(ds,base)>0}
    labels=sorted(labels)
    for _ in range(15):
        x=rng.randrange(n); k=rng.choice(labels); y=advance(f,x,k)
        z=min(rs[x],cs[y],Q(rng.randrange(1,5),2))
        if z:
            prescribed[k][x]+=z; rs[x]-=z;cs[y]-=z
    chains=layer_decompose(f,mu,prescribed,m)
    v,r,t,edges=ledger(f,chains); assert v==mu
    for k,w in prescribed.items():
        assert edges[k]=={x:c*Q(m,m+1) for x,c in w.items()}
    for j in range(2):
        types=sorted(chains,key=lambda ts:(-total(chains[ts]),ts))[:min(4,len(chains))]
        d=base**(3+j*3)
        while d<=max(ts[-1] for ts in types):
            d*=base
        new,merged=merge(f,chains,d,types)
        v1,r1,t1,e1=ledger(f,new)
        assert v1==mu and total(r1)==total(r)-merged and total(t1)==total(t)-merged
        for k,w in edges.items():
            assert all(e1[k][x]>=c for x,c in w.items())
        chains,r,t,edges=new,r1,t1,e1
    if invertible:
        # Exact periodic closure: choose d as a sum of fresh powers divisible
        # by a common period (factorial n). Consecutive partial sums pigeonhole.
        from math import factorial
        period=factorial(n)
        power=base
        while power<=max(ts[-1] for ts in chains):
            power*=base
        seen={0:0}; s=0
        for _ in range(period):
            s+=power; power*=base
            residue=s%period
            if residue in seen:
                d=s-seen[residue];break
            seen[residue]=s
        else:
            raise AssertionError('pigeonhole')
        assert d%period==0
        # Add each closing edge from tail to its own anchor, preserving all cap.
        full=defaultdict(lambda:defaultdict(Q),{k:defaultdict(Q,w) for k,w in edges.items()})
        for ts,w in chains.items():
            add(full[d-ts[-1]],push(f,ts[-1],w))
        assert sumvec(full.values())==mu
        assert sumvec(push(f,k,w) for k,w in full.items())==mu
    # Every old/new edge is in the sparse signed-digit set. Digit test on
    # sufficiently many low digits is exact for these finite positive labels.
    for k in (full if invertible else edges):
        nbits=1
        while base**nbits<=2*k:
            nbits+=1
        assert allowed_residue(k,base,a,nbits)


def main():
    cuts=check_cuts()
    rng=random.Random(521211)
    for invertible in (True,False):
        for _ in range(120):
            random_case(rng,invertible)
    print(f'PASS {cuts} sharp residue/flow cases; 240 exact layered and merge cases, including 120 noninjective-map inputs')

if __name__=='__main__':
    main()
