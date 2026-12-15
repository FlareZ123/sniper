"""Independent exact regression for Wu-Feng Problem 4.2 and A12 companions."""
from fractions import Fraction as F
from itertools import combinations
from math import prod
from random import Random


def bits(x):
    while x:
        l = x & -x
        yield l.bit_length() - 1
        x -= l


def shifted_selfdual(m):
    n = 1 << m
    full = n - 1
    down = [0] * n
    for s in range(n):
        d = 1 << s
        for i in bits(s):
            d |= down[s ^ (1 << i)]
            for j in range(i):
                if not s >> j & 1:
                    d |= down[s ^ (1 << i) ^ (1 << j)]
        down[s] = d
    cdown = [sum(1 << (full-s) for s in bits(d)) for d in down]
    allbits = (1 << n) - 1
    def rec(inc, exc):
        if inc & exc: return
        if inc | exc == allbits:
            yield inc
            return
        todo = allbits ^ (inc | exc)
        cand = []
        while todo:
            low = todo & -todo
            s = low.bit_length() - 1
            t = full ^ s
            todo &= ~(low | (1 << t))
            score = ((down[s] | cdown[s]) & ~(inc | exc)).bit_count()
            score += ((down[t] | cdown[t]) & ~(inc | exc)).bit_count()
            cand.append((score, s))
        _, s = max(cand)
        for a in (s, full ^ s):
            yield from rec(inc | down[a], exc | cdown[a])
    yield from rec(0, 0)


def literal_maximal(n, k):
    # Bron-Kerbosch maximal clique oracle on literal k-union graph.
    # Does not use shifting, self-duality or the core-extension formula.
    masks = [s for s in range(1 << n) if s.bit_count() <= k]
    adj = [sum(1 << j for j,t in enumerate(masks)
               if s != t and (s | t).bit_count() <= k) for s in masks]
    def bk(r, p, x):
        if not (p | x):
            yield tuple(masks[i] for i in bits(r)); return
        pivot = max(bits(p | x), key=lambda i:(adj[i] & p).bit_count())
        for v in bits(p & ~adj[pivot]):
            b = 1 << v
            yield from bk(r | b, p & adj[v], x & adj[v])
            p ^= b; x |= b
    yield from bk(0, (1 << len(masks)) - 1, 0)


def is_shifted(f):
    f = set(f)
    return all((s ^ (1 << i) ^ (1 << j)) in f
               for s in f for j in bits(s)
               for i in range(j) if not s >> i & 1)


def extend(core, n, k):
    m = k + 1
    slack = {s:k-max((s | d).bit_count() for d in core) for s in core}
    return tuple(s | (t << m) for s in core for t in range(1 << (n-m))
                 if t.bit_count() <= slack[s])


def weights(q):
    return [prod(q[i] for i in bits(s)) for s in range(1 << len(q))]


def k4_values(q):
    a,b,c,d = q[:4]; Q = sum(q); R = Q-a-b
    E = lambda z,k:sum(prod(x) for x in combinations(z,k))
    return {
        'cube4':prod(1+x for x in q[:4]),
        'ball2':1+Q+E(q,2),
        'triple-star':(1+a)*(1+b)*(1+R),
        'one-triple':prod(1+x for x in q[:3])+(Q-a-b-c)*(1+a+b+c),
        'two-triples':1+Q+a*b+(a+b)*R+c*d+a*b*(c+d),
        'three-triples':1+Q+a*(Q-a)+(1+a)*E(q[1:4],2),
        'four-triples':1+Q+E(q[:4],2)+E(q[:4],3),
    }


def delta(a):
    A = sum(a)
    return sum(abs(2*sum(a[i] for i in bits(s))-A) for s in range(1 << len(a)))


def oracle_numerator(a):
    n = len(a)
    M = 1 + (1 << (n-1))*prod(1+x for x in a)
    D = prod(2*M+x for x in a)
    W = 0; full = (1 << n)-1
    for s in range(1 << (n-1)):
        w = lambda t:prod(M+a[i] if t >> i & 1 else M for i in range(n))
        W += max(w(s), w(full^s))
    mu = F(W,D)
    recovered = (int(mu*D)-(1 << (n-1))*M**n)//M**(n-1)
    return 4*recovered-(1 << n)*sum(a)


def main():
    rng = Random(1212); counts = []; cases = 0
    for n in range(1,7):
        for k in range(n):
            literal = list(literal_maximal(n,k))
            cores = [tuple(bits(c)) for c in shifted_selfdual(k+1)]
            ext = [extend(c,n,k) for c in cores]
            literal_shifted = {frozenset(f) for f in literal if is_shifted(f)}
            assert literal_shifted == {frozenset(f) for f in ext}, (n,k)
            if k == n-1: counts.append(len(cores))
            for _ in range(12):
                q = sorted((F(rng.randint(1,12),rng.randint(1,12)) for i in range(n)),reverse=True)
                w = weights(q); val = lambda f:sum(w[s] for s in f)
                assert max(map(val,literal)) == max(map(val,ext)), (n,k,q)
                cases += 1
    assert counts == [1,1,2,3,7,21], counts
    print('Literal maximal clique / shifted-core equality: n<=6, all k; counts',counts,'; exact weighted comparisons',cases,flush=True)
    witnesses = {
        'ball2':[1,1,1,1,1], 'triple-star':[3,2,1,1,1],
        'one-triple':[2,2,2,1,1], 'cube4':[6,6,6,1,1],
        'three-triples':[3,2,2,2,1], 'two-triples':[3,3,2,2,1],
        'four-triples':[3,3,3,2,1],
    }
    for name,q in witnesses.items():
        vals=k4_values([F(x,5) for x in q])
        assert vals[name] > max(v for k,v in vals.items() if k != name), (name,vals)
        print('Unique k=4 winner', name, q, vals[name])
    for n in range(5,13):
        exts=[extend(tuple(bits(c)),n,4) for c in shifted_selfdual(5)]
        for _ in range(20):
            q=sorted((F(rng.randint(1,15),rng.randint(1,15)) for i in range(n)),reverse=True)
            w=weights(q)
            assert sorted(k4_values(q).values()) == sorted(sum(w[s] for s in f) for f in exts)
    print('Seven exact k=4 templates: 160 rational instances and seven unique winners',flush=True)
    queries=0
    for n in range(2,9):
        for _ in range(10):
            a=[rng.randint(1,20) for i in range(n)]; A=sum(a)
            d=oracle_numerator(a);queries+=1
            assert d==delta(a)
            for T in (0,A//2,A,rng.randint(0,A)):
                b=abs(2*T-A)
                plus=oracle_numerator(a+[b+1]);queries+=1
                if b==0: recovered=(plus-2*d)//2
                else:
                    middle=oracle_numerator(a+[b]);queries+=1
                    minus=2*d if b==1 else oracle_numerator(a+[b-1]);queries+=b!=1
                    recovered=(plus+minus-2*middle)//4
                actual=sum(sum(a[i] for i in bits(s))==T for s in range(1 << n))
                assert recovered==actual,(a,T,recovered,actual)
    print('Exact hardness reduction: oracle queries',queries,flush=True)

if __name__ == '__main__': main()
