"""Exact rational certificate for the sharp eight-line sunflower obstruction.
No external dependencies.  Verifies local loads for sparse and strict moments.
"""
from fractions import Fraction as F
from collections import defaultdict
from itertools import combinations
from math import factorial

SIZES = (6, 6, 5)
EPS = F(1, 10**12)
A = F(1, 100)

def add(*ps):
    p = defaultdict(F)
    for q in ps:
        for k, v in q.items():
            p[k] += v
    return {k: v for k, v in p.items() if v}

def mul(p, q):
    r = defaultdict(F)
    for a, v in p.items():
        for b, w in q.items():
            r[tuple(i + j for i, j in zip(a, b))] += v * w
    return {k: v for k, v in r.items() if v}

def scale(p, c):
    return {k: c*v for k,v in p.items() if c*v}

def mon(n, inds, c=1):
    k = [0]*n
    for i, d in inds:
        k[i] += d
    return {tuple(k): F(c)}

def diff(p, q):
    out = defaultdict(F)
    for a, v in p.items():
        for b, w in q.items():
            if any(x<y for x,y in zip(a,b)):
                continue
            c = tuple(x-y for x,y in zip(a,b))
            s = v*w
            for x,y in zip(a,c):
                s *= factorial(x)//factorial(y)
            out[c] += s
    return {k:v for k,v in out.items() if v}

def local(i, eps):
    t = SIZES[i]
    others = tuple(j for j in range(len(SIZES)) if j != i)
    n = t + len(others)
    weights = (1,)*t + tuple(SIZES[j] for j in others)
    q = add(*(mon(n, [(k,4)], w) for k,w in enumerate(weights)))
    lap = add(*(mon(n, [(k,2)], w) for k,w in enumerate(weights)))
    q = add(q, scale(mul(lap,lap),eps))
    pure = [mon(n,[(k,2)]) for k in range(n)]
    base_cubics = [mul(mon(n,[(k,1)]),add(*(scale(p,1 if k==l else -1) for l,p in enumerate(pure)))) for k in range(t)]
    f0 = add(*(mul(p,p) for p in base_cubics))
    b0 = diff(f0,q)
    assert all(len([e for e in k if e])==1 for k in b0)
    C = 48*(sum(SIZES)-t)-12
    D = 48*t-6
    # For eps=0, compare the simple exact formula to literal differentiation.
    if not eps:
        assert b0 == add(*(mon(n,[(k,2)],24*(16+sum(SIZES)-2*t) if k<t else -48*t) for k in range(n)))
    target = add(*(mon(n,[(k,2)],C if k<t else -D) for k in range(n)),
                 *(mon(n,[(k,1),(l,1)],2*C) for k,l in combinations(range(t),2)))
    b = F(C)/(24*(1+eps)*A)
    pair_cubics = []
    for k,l in combinations(range(t),2):
        j = next(j for j in range(t) if j not in (k,l))
        p = add(mon(n,[(j,3)],A),mon(n,[(j,1),(k,1),(l,1)],b))
        d = diff(mul(p,p),q)
        expected = add(mon(n,[(k,1),(l,1)],2*C), mon(n,[(j,2)],360*(1+eps)*A*A),
                       *(mon(n,[(u,2)],8*eps*b*b) for u in (j,k,l)))
        assert d == expected
        pair_cubics.append(p)
    f = add(f0,*(mul(p,p) for p in pair_cubics))
    residual = add(target,scale(diff(f,q),-1))
    # Positive pure sextic corrections yield a locally positive definite SOS.
    corrections = []
    for j,w in enumerate(weights):
        k = next(iter(pure[j]))
        c = residual.pop(k, F(0))/(360*(w+eps*w*w))
        assert c>0
        corrections.append(c)
        f = add(f,mon(n,[(j,6)],c))
    assert not residual
    assert diff(f,q)==target
    print('eps=',str(eps),'bag=',i,'rank=',n,'terms=',len(f),'C,D=',(C,D),
          'min pure correction=',min(corrections),'base=',[b0.get(next(iter(p)),0) for p in pure])
    return C,D,len(f)

def run(eps):
    loads = [local(i,eps) for i in range(len(SIZES))]
    # D_i is the outgoing load to every other separator line.
    assert all(C==sum(Dj for j,(_,Dj,_) in enumerate(loads) if j!=i)
               for i,(C,D,_) in enumerate(loads))
    return sum(k for _,_,k in loads)

print('PASS exact sparse and strict local certificates; terms:',run(F(0)),run(EPS))
