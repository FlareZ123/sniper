"""Exact signed-reachability versus ideal-zeta rule, all marked DAGs n<=5."""
from itertools import product
from random import Random

def roots(n, pairs, states):
    allmask = (1 << n) - 1
    up = [1 << i for i in range(n)]
    strict = []
    for (a,b), s in zip(pairs,states):
        if s:
            up[a] |= 1 << b
        if s == 2:
            strict.append((a,b))
    for a in range(n-1,-1,-1):
        for b in range(a+1,n):
            if (up[a] >> b) & 1:
                up[a] |= up[b]
    down = [sum(1 << a for a in range(n) if up[a] & (1 << b)) for b in range(n)]
    ideals = [i for i in range(1<<n) if all(not (i & (1<<v)) or down[v]&i == down[v] for v in range(n))]
    Z = {0:1}
    def generators(d):
        return [v for v in range(n) if d & (1<<v) and up[v]&d == (1<<v)]
    def interval_sum(i, gens):
        # inclusion-exclusion over omissions from a down-set
        s=0
        for m in range(1<<len(gens)):
            j=i
            for k,v in enumerate(gens):
                if (m>>k)&1:
                    j &= ~up[v]
            s += (-1)**m.bit_count() * Z[j]
        return s
    def D(i):
        d=0
        for a,b in strict:
            if i & (1<<b):
                d |= down[a]
        return d
    # Ascending integer masks is a valid linear extension of containment.
    for i in ideals[1:]:
        gens=generators(D(i))
        z=0
        for m in range(1,1<<len(gens)):
            j=i
            for k,v in enumerate(gens):
                if (m>>k)&1:
                    j &= ~up[v]
            z -= (-1)**m.bit_count() * Z[j]
        Z[i]=z
    d=D(allmask)
    fast=[interval_sum(allmask & ~up[r],generators(d)) if not d&up[r] else 0 for r in range(n)]
    old=[0]*n
    for m in range(1<<len(strict)):
        adj=up.copy()
        for k,(a,b) in enumerate(strict):
            if (m>>k)&1:
                adj[b] |= 1<<a
        for k in range(n):
            for i in range(n):
                if adj[i] & (1<<k):
                    adj[i] |= adj[k]
        sign=(-1)**m.bit_count()
        for r in range(n):
            if adj[r]==allmask:
                old[r]+=sign
    assert old==fast, (n,states,old,fast)
    return len(ideals)

if __name__=='__main__':
    cases=coeffs=0
    for n in range(1,6):
        pairs=[(a,b) for a in range(n) for b in range(a+1,n)]
        for states in product(range(3),repeat=len(pairs)):
            roots(n,pairs,states)
            cases+=1; coeffs+=n
    print('exhaustive cases',cases,'root coefficients',coeffs,flush=True)
    rng=Random(4712)
    for n in range(6,9):
        pairs=[(a,b) for a in range(n) for b in range(a+1,n)]
        for _ in range(64):
            states=[rng.choices(range(3),weights=(4,4,1))[0] for _ in pairs]
            roots(n,pairs,states)
            cases+=1; coeffs+=n
    print('total cases',cases,'root coefficients',coeffs,'PASS',flush=True)
