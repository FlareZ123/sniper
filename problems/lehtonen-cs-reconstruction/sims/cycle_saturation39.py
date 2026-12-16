#!/usr/bin/env python3
"""Exact binomial completion for eventual weighted-deck pairing alignment.

Python 3 standard library. All rules are monomial-to-monomial relations;
no floating point, heuristic cutoffs, or external algebra solver.
"""
from collections import defaultdict, deque
from itertools import product, permutations
from math import lcm


def plus(x, y):
    return tuple(a+b for a,b in zip(x,y))


def minus(x, y):
    return tuple(a-b for a,b in zip(x,y))


def shift(t, q):
    return t[0], t[1], plus(t[2], q)


def key(t):
    return sum(t[2]), t[2], t[0], t[1]


def term(side, x, P):
    return side, tuple(a%P for a in x), tuple(a//P for a in x)


class Completion:
    def __init__(self):
        self.rules = []
        self.groups = defaultdict(list)
        self.pending = deque()
        self.ncritical = 0

    def normal(self, t):
        cost = 0
        while True:
            for i in self.groups[t[:2]]:
                lead, tail, c = self.rules[i]
                q = minus(t[2], lead[2])
                if min(q, default=0) >= 0:
                    t = shift(tail, q)
                    cost = max(cost, c+sum(q))
                    break
            else:
                return t, cost

    def add(self, a, b, cost):
        a, c = self.normal(a)
        b, d = self.normal(b)
        cost = max(cost, c, d)
        if a == b:
            return
        if key(a) < key(b):
            a, b = b, a
        i = len(self.rules)
        for j in self.groups[a[:2]]:
            self.pending.append((j,i))
        self.groups[a[:2]].append(i)
        self.rules.append((a,b,cost))

    def finish(self):
        while self.pending:
            i,j = self.pending.popleft()
            self.ncritical += 1
            a,b,c = self.rules[i]
            x,y,z = self.rules[j]
            assert a[:2] == x[:2]
            u = tuple(max(s,t) for s,t in zip(a[2],x[2]))
            q,r = minus(u,a[2]),minus(u,x[2])
            self.add(shift(b,q),shift(y,r),max(c+sum(q),z+sum(r)))


def fixed_assignments(pairs, d):
    zero = (0,)*d
    out = {(zero,zero)}
    for u,v in pairs:
        new = set(out)
        for x,y in out:
            for j in range(d):
                xx,yy = list(x),list(y)
                xx[j]+=u; yy[j]+=v
                new.add((tuple(xx),tuple(yy)))
        out = new
    return out


def base_edges(cycles, fixed, d, P):
    arcs = [e for C in cycles for e in C]
    scalar = {(0,0)}
    for u,v in arcs:
        scalar = {(x+j*u,y+j*v) for x,y in scalar for j in range(P)}
    fix = fixed_assignments(fixed,d)
    basic = set()
    for v in product(scalar, repeat=d):
        x,y = tuple(e[0] for e in v),tuple(e[1] for e in v)
        for a,b in fix:
            basic.add((plus(x,a),plus(y,b)))
    out = set(basic)
    for x,y in basic:
        for u,v in set(arcs):
            for j in range(d):
                xx,yy = list(x),list(y)
                xx[j]+=P*u; yy[j]+=P*v
                out.add((tuple(xx),tuple(yy)))
    return out


def cycle(weights):
    return tuple(zip(weights,weights[1:]+weights[:1]))


def balanced(pairs):
    return sorted(u for u,v in pairs)==sorted(v for u,v in pairs)


def ceildiv(a,b):
    return -(-a//b)


def stable(k, cycles, fixed=(), return_completion=False):
    """Truth and certified threshold for all high cycle multiplicities >=S.

    cycles: nonempty list of balanced positive pair tuples, treated as
      separately repeated stocks; fixed: finite balanced pair tuple.
    """
    assert k>=2 and cycles and all(C and balanced(C) for C in cycles)
    assert balanced(fixed)
    assert all(u>0 and v>0 for C in cycles for u,v in C)
    assert all(u>0 and v>0 for u,v in fixed)
    d = k-1
    masses = [sum(u for u,v in C) for C in cycles]
    A = sum(masses); h=len(cycles); N0=sum(u for u,v in fixed)
    P=min(masses); L=lcm(*masses)
    edges=base_edges(cycles,fixed,d,P)
    C=Completion()
    # Deterministic order, smaller source/target exponents first.
    E=sorted((term(0,x,P),term(1,y,P)) for x,y in edges)
    E.sort(key=lambda e:(max(key(e[0]),key(e[1])),key(e[0]),key(e[1])))
    R0=d*(P-1)+P
    # For simple cycles one occurrence of each arc per copy. The count
    # bound also works for repeated pair types because each occurrence
    # in the base pattern has its own independent count.
    for a,b in E:
        C.add(a,b,R0)
    C.finish()
    R=0; bad=None
    for r in product(range(P), repeat=d):
        a,c=C.normal(term(0,r,P)); b,e=C.normal(term(1,r,P))
        if a!=b:
            bad=r
            break
        R=max(R,c,e)
    if bad is None:
        R+=d*(L//P-1)
        buffer=N0+R*A+h*L-A
        S=max(R,ceildiv(k*buffer-N0,A),0)
        ok=True
    else:
        S=max(0,ceildiv(sum(bad)-N0,A))
        ok=False
    result=dict(ok=ok,S=S,P=P,L=L,R=R,bad=bad,edges=len(E),
                rules=len(C.rules),critical=C.ncritical)
    if return_completion:
        return result,C
    return result


def literal_binary(pairs):
    """Independent exact subset graph, including invisible vertices."""
    assert balanced(pairs)
    n=sum(u for u,v in pairs)
    rows=[0]*(n+1); rows[0]=1; last=0
    for u,v in pairs:
        for x in range(last,-1,-1):
            rows[x+u] |= rows[x]<<v
        last+=u
    parent=list(range(2*n+2))
    def root(x):
        while parent[x]!=x:
            parent[x]=parent[parent[x]]; x=parent[x]
        return x
    for x,row in enumerate(rows):
        while row:
            bit=row&-row; y=bit.bit_length()-1
            parent[root(x)]=root(n+1+y)
            row-=bit
    return all(root(x)==root(n+1+x) for x in range(n+1))


def literal(k,pairs):
    if k==2:
        return literal_binary(pairs)
    assert balanced(pairs)
    d=k-1; n=sum(u for u,v in pairs)
    edges=fixed_assignments(pairs,d)
    parent={}
    def root(x):
        parent.setdefault(x,x)
        while parent[x]!=x:
            parent[x]=parent[parent[x]]; x=parent[x]
        return x
    for x,y in edges:
        parent[root((0,x))]=root((1,y))
    return all(root((0,x))==root((1,x)) for x in product(range(n+1),repeat=d) if sum(x)<=n)


def pairs_at(cycles,fixed,stocks):
    return tuple(fixed)+tuple(e for C,s in zip(cycles,stocks) for e in C*s)


def all_cycles(B):
    """All directed simple cycles, each up to cyclic rotation (loops too)."""
    return [cycle(w) for j in range(1,B+1)
            for w in permutations(range(1,B+1),j) if w[0]==min(w)]


def saturation_cells(k,B):
    """Finite overlapping cover of all cycle-stock vectors by exact cells.

    Return cycles, cells. A cell is (fixed_items, high_indices, threshold,
    alignment). Unfixed entries are >=threshold. Termination follows by
    strictly decreasing number of unfixed indices, not a heuristic cutoff.
    For B>2 the complete cover can be prohibitively expensive.
    """
    cycles=all_cycles(B)
    cells=[]; seen=set()
    def visit(fixed):
        if fixed in seen:
            return
        seen.add(fixed)
        H=tuple(i for i in range(len(cycles)) if i not in dict(fixed))
        F=tuple(e for i,n in fixed for e in cycles[i]*n)
        if not H:
            cells.append((fixed,H,0,literal(k,F)))
            return
        a=stable(k,[cycles[i] for i in H],F)
        S=a['S']; cells.append((fixed,H,S,a['ok']))
        for i in H:
            for n in range(S):
                visit(tuple(sorted(fixed+((i,n),))))
    visit(())
    return cycles,cells


def truncation_bound(cells):
    return max([0]+[max([S]+[n+1 for i,n in f]) for f,H,S,ok in cells])


def cell_decision(stocks,cells):
    answers={ok for f,H,S,ok in cells
             if all(stocks[i]==n for i,n in f) and all(stocks[i]>=S for i in H)}
    assert len(answers)==1
    return answers.pop()


def failure_monoids(cycles,cells,B):
    """Explicit linear sets (base vector, generators) for failed shapes.

    Projection of each bad cell is enough; no enumeration of the whole
    truncated box is necessary. A generator adds one copy of a high cycle.
    """
    incidence=[tuple(sum(u==w for u,v in C) for w in range(1,B+1)) for C in cycles]
    for f,H,S,ok in cells:
        if ok:
            continue
        counts=dict(f)
        base=tuple(sum(counts.get(i,S)*v[j] for i,v in enumerate(incidence))
                   for j in range(B))
        yield base,tuple(incidence[i] for i in H)


def test():
    from random import Random
    rng=Random(391505)
    cycles=[cycle((1,)),cycle((2,)),cycle((3,)),cycle((4,)),cycle((1,2)),
            cycle((1,3)),cycle((2,3)),cycle((2,4)),cycle((1,2,3)),
            cycle((1,3,2)),cycle((2,3,4)),cycle((2,4,3))]
    cases=[]
    # Fixed common units and a single exchange: includes nontrivial
    # below-visibility eventual decisions and invisible residues.
    for w in [(2,3),(2,4),(2,5),(3,4),(3,6),(4,6),(1,4),(1,2,3)]:
        for m in range(5):
            cases.append((2,[cycle(w)],((1,1),)*m))
    for _ in range(42):
        H=rng.sample(cycles,rng.randint(1,3))
        fixed=tuple(e for C in rng.sample(cycles,rng.randrange(3)) for e in C)
        cases.append((2,H,fixed))
    # Small ternary cases, tested by literal assignments only when
    # certified stocks are small enough for the independent sparse DP.
    cases += [(3,[cycle((1,))],())]
    cases += [(3,[cycle((2,))],((1,1),)*m) for m in range(3)]
    cases += [(3,[cycle((1,2))],((1,1),)*m) for m in range(2)]
    decisions=checked=positive=negative=maxrules=maxS=0
    for k,H,F in cases:
        a=stable(k,H,F)
        decisions+=1; maxrules=max(maxrules,a['rules']); maxS=max(maxS,a['S'])
        if a['ok']: positive+=1
        else: negative+=1
        # All checked points are at or above the proven threshold.
        for extra in range(3):
            counts=[a['S']+rng.randrange(extra+1) for C in H]
            pairs=pairs_at(H,F,counts)
            n=sum(u for u,v in pairs)
            if (k==2 and n<=3000) or (k==3 and n<=25):
                b=literal(k,pairs)
                assert b==a['ok'],(k,H,F,counts,a,b)
                checked+=1
    print(f'{decisions} exact stable decisions ({positive} align, {negative} fail); '
          f'{checked} independent finite literal graphs; max rules {maxrules}; max threshold {maxS}: PASS')

if __name__=='__main__':
    import sys
    test()
    if '--cover' in sys.argv:
        for B in (1,2):
            cycles,cells=saturation_cells(2,B)
            T=truncation_bound(cells)
            tested=0
            for stocks in product(range(7),repeat=len(cycles)):
                ok=cell_decision(stocks,cells)
                assert ok==cell_decision(tuple(min(n,T) for n in stocks),cells)
                assert ok==literal(2,pairs_at(cycles,(),stocks))
                tested+=1
            print(f'B={B}: {len(cycles)} cycles, {len(cells)} cells, T={T}; '
                  f'{len(list(failure_monoids(cycles,cells,B)))} failure linear sets; '
                  f'{tested} literal decisions PASS')
