#!/usr/bin/env python3
"""Exact feasibility for two literal tags per distinct original core."""


def choose(options, fixed=()):
    """Return 0/1 choices or None; tags may be strings or tuples of tokens.

    One option per core can be None (forbidden). Fixed tags must already
    form a prefix code. A choice is valid iff all selected tags and fixed
    tags are pairwise prefix-incomparable.
    """
    n = len(options)
    adj = [[] for _ in range(2*n)]
    rev = [[] for _ in range(2*n)]
    def arc(x,y):
        adj[x].append(y); rev[y].append(x)
    def comp(x,y):
        return x[:len(y)] == y or y[:len(x)] == x
    def conflict(x,y):
        arc(x,y^1); arc(y,x^1)
    if any(comp(x,y) for i,x in enumerate(fixed) for y in fixed[i+1:]):
        return None
    for i, pair in enumerate(options):
        for c,x in enumerate(pair):
            v=2*i+c
            if x is None or any(comp(x,y) for y in fixed):
                arc(v,v^1)
            elif x is not None:
                for j in range(i):
                    for d,y in enumerate(options[j]):
                        if y is not None and comp(x,y):
                            conflict(v,2*j+d)
    # Iterative Kosaraju: one node per literal (core, chosen option).
    seen=set(); order=[]
    for v in range(2*n):
        if v in seen: continue
        seen.add(v); stack=[(v,0)]
        while stack:
            x,k=stack[-1]
            if k==len(adj[x]):
                order.append(x); stack.pop(); continue
            y=adj[x][k]; stack[-1]=(x,k+1)
            if y not in seen:
                seen.add(y); stack.append((y,0))
    cid=[-1]*(2*n); num=0
    for v in reversed(order):
        if cid[v]>=0: continue
        cid[v]=num; stack=[v]
        while stack:
            x=stack.pop()
            for y in rev[x]:
                if cid[y]<0:
                    cid[y]=num; stack.append(y)
        num+=1
    if any(cid[2*i]==cid[2*i+1] for i in range(n)):
        return None
    ans=[int(cid[2*i+1]>cid[2*i]) for i in range(n)]
    words=list(fixed)+[options[i][c] for i,c in enumerate(ans)]
    assert all(w is not None for w in words)
    assert not any(comp(x,y) for i,x in enumerate(words) for y in words[i+1:])
    return ans


if __name__ == '__main__':
    import itertools,random
    rng=random.Random(23)
    pool=[''.join(w) for k in range(1,5) for w in itertools.product('ab',repeat=k)]+[None]
    for _ in range(4000):
        opts=[(rng.choice(pool),rng.choice(pool)) for _ in range(rng.randrange(1,8))]
        def valid(cs):
            ws=[p[c] for p,c in zip(opts,cs)]
            return all(w is not None for w in ws) and not any(x.startswith(y) or y.startswith(x) for i,x in enumerate(ws) for y in ws[i+1:])
        assert (choose(opts) is not None)==any(valid(cs) for cs in itertools.product((0,1),repeat=len(opts)))
    print('PASS: 4000 seeded two-choice instances versus exhaustive truth tables')
