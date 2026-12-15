"""Exact finite audits for the all-order rank-compression proof (not its assumptions)."""
from itertools import product, combinations
from functools import lru_cache
from math import gcd
import random

def bits(m):
    while m:
        b = m & -m
        yield b.bit_length()-1
        m ^= b

def adjacency(cells):
    return [sum(1 << j for j,y in enumerate(cells)
                if all(a != b for a,b in zip(x,y))) for x in cells]

def rank(cells, d):
    # Rational rank by integer fraction-free elimination and primitive row reduction.
    pivots = {}
    for x in cells:
        v = [1]
        for a in x:
            v += [a*y for y in v]
        for k in sorted(pivots):
            if v[k]:
                p = pivots[k]
                u = v[k]
                v = [p[k]*a-u*b for a,b in zip(v,p)]
                g = 0
                for a in v:
                    g = gcd(g,a)
                if g:
                    v = [a//g for a in v]
        k = next((i for i,a in enumerate(v) if a), None)
        if k is not None:
            pivots[k] = v
    return len(pivots)

def independent(cells):
    return all(any(a==b for a,b in zip(x,y))
               for x,y in combinations(cells,2))

def weight(cells, sizes):
    def w(x):
        z=1
        for i,j in enumerate(x):
            z*=sizes[i][j]
        return z
    return sum(map(w,cells))

def compress(A, i):
    fibers={}
    for x in A:
        fibers.setdefault(x[:i]+x[i+1:],[]).append(x[i])
    return {y[:i]+(j,)+y[i:] for y,t in fibers.items() for j in range(len(t))}

def complete_supports(A, d):
    F={sum(1<<i for i,a in enumerate(x) if a) for x in A}
    n=(1<<d)-1
    assert 0 in F
    assert all((u|v)!=n for u in F for v in F)
    assert all(all((u&~(1<<i)) in F for i in bits(u)) for u in F)
    old=F.copy()
    # Choose the larger member of any missing pair to test the strict-gap refinement.
    while len(F)<(1<<(d-1)):
        s=max((u for u in range(n+1) if u not in F and (u^n) not in F),
              key=int.bit_count)
        F.update(t for t in range(n+1) if (t&s)==t)
        assert all((u|v)!=n for u in F for v in F)
    assert len(F)==1<<(d-1)
    return old,F

def check_compression(A, sizes):
    d=len(sizes)
    assert A and independent(A)
    initial=A.copy()
    initial_rank=rank(A,d)
    while True:
        old=A
        for i in range(d):
            C=compress(A,i)
            assert independent(C)
            assert weight(C,sizes)>=weight(A,sizes)
            assert rank(C,d)<=rank(A,d)
            A=C
        if A==old:
            break
    F,Fstar=complete_supports(A,d)
    assert len(F)==rank(A,d)<=initial_rank
    I={x for x in product(*(range(len(s)) for s in sizes))
       if sum(1<<i for i,a in enumerate(x) if a) in Fstar}
    assert independent(I)
    assert weight(I,sizes)>=weight(initial,sizes)+(1<<d)-2*initial_rank
    if d>=3 and initial_rank<(1<<(d-1)):
        assert weight(I,sizes)>=weight(initial,sizes)+(1<<d)-2*initial_rank+(1<<((d+1)//2))-2

def irredundant(S, adj, universe):
    social=sum(1<<v for v in bits(S) if adj[v]&S)
    if not social:
        return True
    private=0
    for p in bits(universe&~S):
        h=adj[p]&S
        if h and not h&(h-1):
            private|=h
    return social&~private==0

def all_irredundant(adj, universe):
    # Irredundance is hereditary, so a failed partial set has no valid superset.
    def rec(S, avail):
        yield S
        while avail:
            b=avail&-avail
            avail^=b
            T=S|b
            if irredundant(T,adj,universe):
                yield from rec(T,avail)
    yield from rec(0,universe)

def all_independent(adj, universe):
    def rec(S, avail):
        yield S
        while avail:
            b=avail&-avail
            avail^=b
            v=b.bit_length()-1
            yield from rec(S|b,avail&~adj[v])
    yield from rec(0,universe)

def audit_grid(sizes, rank_checks=True):
    # Clone cells explicitly; unequal part sizes included.
    labels=[[j for j,a in enumerate(s) for _ in range(a)] for s in sizes]
    cells=list(product(*labels))
    adj=adjacency(cells)
    universe=(1<<len(cells))-1
    d=len(sizes)
    alpha=max(S.bit_count() for S in all_independent(adj,universe))
    ir=0; count=0; social_count=0; best_social=0
    ranks={}
    for S in all_irredundant(adj,universe):
        count+=1
        ir=max(ir,S.bit_count())
        lonely=sum(1<<v for v in bits(S) if not adj[v]&S)
        b=(S^lonely).bit_count()
        if b:
            social_count+=1
            best_social=max(best_social,S.bit_count())
        if rank_checks:
            if lonely not in ranks:
                ranks[lonely]=rank({cells[i] for i in bits(lonely)},d)
            assert b <= (1<<d)-2*ranks[lonely]
        if all(len(s)>=3 for s in sizes) and d>=3 and b:
            assert S.bit_count()<alpha
    assert alpha==ir
    print("literal IR audit",sizes,"vertices",len(cells),"IR sets",count,
          "social sets",social_count,"alpha=IR",alpha,"best social",best_social,flush=True)

def audit_families(t):
    cells=list(product(*(range(k) for k in t)))
    adj=adjacency(cells)
    U=(1<<len(cells))-1
    cnt=0
    for S in all_independent(adj,U):
        if not S:
            continue
        A={cells[i] for i in bits(S)}
        check_compression(A, [[k-j for j in range(k)] for k in t])
        cnt+=1
    print("all weighted independent-cell families",t,cnt,flush=True)

def random_families():
    rng=random.Random(301215)
    for k in range(600):
        d=rng.choice([3,4,5])
        t=[rng.choice([3,4]) for _ in range(d)]
        sizes=[sorted((rng.randint(1,8) for _ in range(n)),reverse=True) for n in t]
        cells=list(product(*(range(n) for n in t)))
        rng.shuffle(cells)
        A=set()
        # random independent family, with varying sparsity.
        prob=rng.choice([.08,.25,.6,1.0])
        for x in cells:
            if rng.random()<prob and all(any(a==b for a,b in zip(x,y)) for y in A):
                A.add(x)
        if not A:
            A={cells[0]}
        check_compression(A,sizes)
    print("600 random weighted d=3..5 exact rational-rank compressions",flush=True)

if __name__=="__main__":
    audit_grid([[1,1,1],[1,1,1]])
    audit_grid([[2,1,1],[1,1,1]])
    audit_grid([[2,1],[2,1,1]])
    audit_grid([[1,1,1],[1,1,1],[1,1,1]])
    audit_grid([[2,1,1],[1,1,1],[1,1,1]])
    audit_families([3,3])
    audit_families([3,3,3])
    random_families()
    print("ALL EXACT FINITE AUDITS PASSED",flush=True)
