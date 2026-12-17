"""Finite diagnostics, not the proof. All arithmetic is exact."""
from itertools import product
import random


def connected(n, edges, mask):
    if not mask:
        return False
    seen = mask & -mask
    while True:
        old = seen
        for i,j in edges:
            if seen >> i & 1 and mask >> j & 1:
                seen |= 1 << j
            if seen >> j & 1 and mask >> i & 1:
                seen |= 1 << i
        if old == seen:
            return seen == mask


def graphs(degrees):
    """All labelled loopless multigraphs of this degree vector."""
    n = len(degrees)
    def go(res, E):
        i = next((i for i in range(n) if res[i]), n)
        if i == n:
            yield tuple(E)
            return
        def distribute(j, left, extras):
            if j == n:
                if left == 0:
                    rr = res[:]
                    rr[i] = 0
                    for t in extras:
                        rr[t] -= 1
                    yield from go(rr, E+[(i,t) for t in extras])
                return
            for k in range(min(left,res[j])+1):
                yield from distribute(j+1,left-k,extras+[j]*k)
        yield from distribute(i+1,res[i],[])
    yield from go(list(degrees), [])


def regular_check(max_n=5):
    checked = noncollapse = 0
    for n in range(2,max_n+1):
        coeffs = [x for x in product((-1,0,1),repeat=n) if any(x)]
        for p in range(1,n+1):
            if (3*n-p)%2: continue
            # Permute rows to put all private vertices first.
            for edges in graphs([2]*p+[3]*(n-p)):
                if not connected(n,edges,(1<<n)-1): continue
                for signs in product((-1,1),repeat=len(edges)):
                    checked += 1
                    good = []
                    for x in coeffs:
                        r = x[:p]+tuple(x[i]+s*x[j] for (i,j),s in zip(edges,signs))
                        L = sum(map(abs,r))
                        # Anchored graph: integer rows have integer coefficients;
                        # the coarea argument reduces minimum norm to ternary vectors.
                        if L<3: break
                        if L==3 and sum(x)==1: good.append(r)
                    else:
                        noncollapse += 1
                        m=p+len(edges)
                        assert not all(any(r[j]<0 for r in good) and any(r[j]>0 for r in good) for j in range(m)), (n,p,edges,signs)
    return checked,noncollapse


def access_check(trials=4000):
    rng=random.Random(106)
    checks=0
    peak=0
    for _ in range(trials):
        n=rng.randrange(1,11)
        edges=[(j,rng.randrange(j)) for j in range(1,n)]
        edges += [(i,j) for i in range(n) for j in range(i) if rng.random()<0.17]
        P=rng.randrange(1,1<<n)
        # Arbitrary connected multigraph; no degree assumption for this lemma.
        union=[0]*n
        for S in range(1,1<<n):
            if (S&P).bit_count()+sum(((S>>i)^(S>>j))&1 for i,j in edges)>3: continue
            if not connected(n,edges,S): continue
            for q in range(n):
                if S>>q&1: union[q]|=S
        for q in range(n):
            z=(union[q]&P).bit_count()
            assert z<=4,(n,edges,P,q,z)
            peak=max(peak,z); checks+=1
    return checks,peak


if __name__=='__main__':
    print('regular signed graphs, noncollapse survivors:',regular_check())
    print('rooted accessible unions, maximum private count:',access_check())
