#!/usr/bin/env python3
"""Exact residue-relation closure for the signed two-pin theorem (stdlib only).
The states record capped NONLOOP degrees and whether a free component exists.
No sampling, no graph-generation heuristic. Counts reduced modulo four exactly.
"""
from collections import deque, defaultdict
from itertools import product


def cap(n):
    return n if n <= 2 else 3 if n % 2 else 4


def pairs(mask):
    return tuple(divmod(i, 4) for i in range(16) if mask >> i & 1)


def encode(xs):
    return sum(1 << (4 * a + b) for a, b in set((a % 4, b % 4) for a, b in xs))


def add(m, n):
    return encode((a+c,b+d) for a,b in pairs(m) for c,d in pairs(n))


ZERO = (1,0,0,False)
POS = (encode([(0,0),(1,1)]),1,1,False)
NEG = (encode([(0,1),(1,0)]),1,1,False)


def group(a,b,k):
    return (encode((i,j) for i in range(a+1) for j in range(b+1) if (i+j)%2==k),cap(a),cap(b),True)


ODD22 = group(2,2,1)
OPS = [POS,NEG] + [group(a,b,k) for a,b,k in product(range(5),range(5),range(2)) if a+b>=4 and (a+b)%2==0]


def step(s,t):
    m,a,b,g=s; n,c,d,h=t
    return (add(m,n),cap(a+c),cap(b+d),g or h)


def sectors(m):
    out=defaultdict(set)
    for a,b in pairs(m):
        out[(a%2,b%2)].add((a,b))
    return out


def full(m):
    return all(len(v)==4 for v in sectors(m).values())


def odd_bad(s):
    m,a,b,g=s
    return g and a==b==3 and not full(m)


def even_bad(s):
    m,a,b,g=s
    return g and a==b==4 and not full(m)


def main():
    # Verify count cap over a wide literal range; general proof is algebraic.
    for a,b,k in product(range(21),range(21),range(2)):
        assert group(a,b,k)==group(cap(a),cap(b),k)
        assert cap(a+b)==cap(cap(a)+cap(b))
    states={ZERO}; q=deque([ZERO])
    while q:
        s=q.popleft()
        for t in OPS:
            u=step(s,t)
            if u not in states:
                states.add(u); q.append(u)
    assert len(OPS)==20 and len(states)==44
    bad={s for s in states if odd_bad(s)}
    assert bad=={(9636,3,3,True),(19026,3,3,True)}
    assert {s for s in states if even_bad(s)}=={(42404,4,4,True)}
    pred_count=0
    for s,t in product(states,OPS):
        u=step(s,t)
        assert u in states
        if u in bad:
            pred_count+=1
            assert (s in (POS,NEG) and t==ODD22) or (s==ODD22 and t in (POS,NEG))
        if u in (POS,NEG,ODD22):
            assert s==ZERO and u==t
    assert pred_count==4
    for m,_,_,_ in bad:
        for (pa,pb),allowed in sectors(m).items():
            allpairs={(i,j) for i,j in product(range(4),repeat=2) if i%2==pa and j%2==pb}
            assert len(allowed)==3
            assert all(i in (0,3) and j in (0,3) for i,j in allpairs-allowed)
            # A positive loop on either pin supplies the missing value.
            assert full(add(m,encode([(0,0),(2,0)])))
            assert full(add(m,encode([(0,0),(0,2)])))
    # Pure versus mixed direct pair counts, independent literal assignment.
    checks=0
    for p in range(9):
        for n in range(9):
            if p+n<3 or (p+n)%2!=1: continue
            m=encode((a+b,a+n-b) for a in range(p+1) for b in range(n+1))
            literal=encode((sum(bits),sum(bits[:p])+n-sum(bits[p:])) for bits in product(range(2),repeat=p+n))
            assert m==literal
            for sector in sectors(m).values():
                assert len({a for a,b in sector})==2 and len({b for a,b in sector})==2
            if p and n:
                if p+n>=5: assert full(m)
                else:
                    assert m in (9636,19026)
                    assert all(len(s)==3 for s in sectors(m).values())
            checks+=1
    print(f'PASS: {len(states)} states, {len(OPS)} generators, {len(states)*len(OPS)} transitions, {pred_count} exact odd-failure predecessors, {checks} literal direct-pair profiles')

if __name__=='__main__':
    main()
