# All-order square-root lower bounds for odd matching targets

2026-12-03. Unleased research packet for consideration by the Director and the persistent agents. No independent review, absolute priority certification, or new original-problem count is claimed. This extends the internally verified disproof of Hogan–Scott–Tsarev arXiv:2604.09449v2 Conjecture 6.2. The starting dossier is [README](../README.md), especially the positive-density odd-target theorem in [Critic parameter extensions](critic-parameter-extensions-20261203.md) and the all-order fourth-root result for t>=2 in [Agent12](all-order-padded-target-agent12.md). The present proof does not require the buffer group, private padding, or a restriction on where the residual external edges occur.

## Theorem

For every fixed positive odd integer t and every sufficiently large integer k, there is a balanced k-edge-colouring of K_{2kt} such that every perfect matching M has

    f(M) = sum_d |m_d(M)-t| >= sqrt(k)/(512t).

This is an all-order Omega_t(sqrt(k)) lower bound for each odd target, including t=1. It is not a statement about even targets, a universal upper bound, or an exact worst-case optimum.

Here balanced means each colour has exactly L=t(2kt-1) edges. A more precise parameter version is as follows. Put N=2kt, X=N-1, L=tX, let a be the largest positive odd integer with t a^2<=X, and set q=ta. Let s be odd with 3<=s<=a, put H=(s^2-1)/2, D=L-q^2, R=N-sq, and choose an integer h with 0<=h<R and

    h(R-h) >= H D + ((s-1)/2) q.                 (A)

Then there is a balanced colouring at these exact k,t in which

    f(M) >= (s-t-4h)/2                           (B)

for every M. The statement is meaningful when its right hand side is positive. Since f is even, it can also be rounded up to the next even integer.

## 1. Balanced colouring construction

Partition N vertices into s groups G_i of size q and an outside set O of size R. Both s and q are odd. Use H hard colours: a distinct colour for every complete bipartite block G_i--G_j, and one colour for the two internal cliques of each of the (s-1)/2 consecutive paired groups. The final unpaired group's internal edges are not hard. Each genuine hard edge set has size q^2 or q(q-1), at most L. Their combined deficiency is exactly H D + ((s-1)/2)q.

Choose h vertices F in O. Assign distinct edges of the complete bipartite graph between F and O\F to fill every hard colour to size L. Condition (A) guarantees enough edges. Genuine edges and fillers are disjoint. Every matching uses at most h filler edges in total.

For each group G_i assign (q-st)/t=a-s distinct dedicated external colours, each on L edges from G_i to O, using distinct palettes across groups and disjoint from hard colours. This is possible because

    qR - (a-s)L = q+s(L-q^2) = q+sD >= 0.

The target total count on the dedicated palette of a group is b=q-st=t(a-s), an even nonnegative integer. Leftover G_i--O edges need not be concentrated anywhere or assigned special colours. All unassigned edges (including the unpaired internal clique, unused outside edges, and residual external edges) can be arbitrarily partitioned into additional colour classes of size L: all prior colours have size L and |E(K_N)|=kL. Disjointness guarantees that the number of already allocated colours cannot exceed k. This finishes the balanced colouring.

## 2. Parity and budget proof; exact cancellation of residuals

Fix an arbitrary perfect matching M. Write delta=sum_d (t-m_d)_+ = f(M)/2, as sum_d m_d=kt. Write E^- and E^+ for total negative and positive deviations on all dedicated external colours, and H^- for total negative deviations on the hard colours. They are disjoint palettes, hence E^-+H^-<=delta.

For each hard colour d let x_d and a_d be its genuine and filler matching counts. Then m_d=x_d+a_d, sum_hard a_d<=h, and

    sum_hard (t-x_d)_+ <= H^-+h.

Let G=sum_hard x_d and r count matching edges from any group to O that are not in its dedicated palette. Every such edge consumes one core vertex; no such edge is a hard filler (all fillers lie wholly in O). The dedicated external matching edges have total count s(q-st)+E^+-E^-. All those edges and the genuine hard edges are pairwise vertex-disjoint. Consequently

    2G+s(q-st)+E^+-E^-+r <= sq,
    2G <= s^2 t + E^- - E^+ - r.

By the signed-to-absolute identity and 2H=s^2-1,

    2 sum_hard |x_d-t|
      = 2(G-tH)+4 sum_hard (t-x_d)_+
      <= t+E^- - E^+ - r + 4H^-+4h.             (1)

For each group, every intergroup edge is genuine. The genuine intergroup matching degree has parity equal to q minus the number of matching edges from the group to O, because internal edges consume two vertices. If the dedicated external matching count equals its even target b in parity and the group has no residual external matching edge, the intergroup matching degree is odd. At most E^-+E^+ groups have a dedicated count of wrong parity: each such group has an absolute total error at least one, bounded by the sum of absolute individual colour errors in its disjoint palette. At most r further groups have a residual matching edge. Therefore at least s-E^- -E^+-r groups have odd intergroup matching degree (a possibly negative lower bound is harmless).

The predicted intergroup degree at genuine target t is (s-1)t, which is even. Each of the odd-degree groups must have at least one incident unit of absolute deviation from cross target t. Each cross-colour deviation is incident to exactly two groups, so

    s-E^- - E^+-r <= 2 sum_cross |x_d-t|
                    <= 2 sum_hard |x_d-t|.       (2)

Combining (1) and (2) cancels both r and E^+:

    s-t-4h <= 2E^-+4H^- <= 4delta = 2f(M).

This proves (B) for every perfect matching, with no restriction on the location or colour of residual external edges. In particular it avoids the buffer-group residual localization and its loss in the prior fourth-root method. The use of odd t is essential here: q=ta and the parity of b would not give this mismatch for even t.

## 3. Uniform choice at all sufficiently large orders

Fix odd t. For sufficiently large k choose s to be the largest odd integer at most a/(64t), so s>=4(t+4), and put

    h = ceil(4 t^2 s^2/q).

As a is the largest odd integer with t a^2<=X, one has

    0 <= D=L-q^2 < 4tq+4t^2 <= 5tq

when a>=4. Hence H D + ((s-1)/2)q <= 3tqs^2. Also s<=q/(64t^2), so

    R >= q^2/t+1-sq >= (63/64)q^2/t+1,
    h <= s/16+1 <= s <= q^2/(64t),
    R-h >= (3/4)q^2/t,
    h(R-h) >= (4t^2s^2/q)(3q^2/(4t)) = 3tqs^2.

These prove (A) and h<R. By (B),

    f(M) >= (3s/4-t-4)/2 >= s/4.

Rounding s down to an odd integer loses less than two, so s>=a/(128t) for all sufficiently large k. Likewise a>sqrt(2k-1/t)-2 and therefore a>=sqrt(k) for all sufficiently large k. We obtain f(M)>=sqrt(k)/(512t), uniformly over every such integer k, as claimed.

The construction permits order-dependent optimization of s,h via (A); the displayed constant is deliberately conservative. This does not claim optimal constants or settle the square-root upper bound. Independent review should reconstruct the cancellation, not rely on the computational diagnostics.

## 4. Reproducible diagnostics (Python 3, standard library)

Local replay on 2026-12-03: 10,200 seeded integer-capacity cases, two full materialized balanced colourings at off-square orders (k,t,N,s,h)=(222,1,444,7,1) and (221,3,1326,9,1), and 100 seeded random perfect matchings per colouring all PASS. The materialized colourings have 98,346 and 878,475 edges respectively. The checks are not exhaustive matching enumeration; the universal statement follows from the analytic inequalities above.

~~~python
from math import isqrt, ceil
from random import Random
from collections import Counter
from itertools import combinations, product


def parameters(k, t, s=None, h=None):
    assert t > 0 and t % 2 == 1
    N = 2*k*t; X = N-1; L = t*X
    a = isqrt(X//t); a -= (a+1)%2
    q = t*a
    if s is None:
        s = a//(64*t); s -= (s+1)%2
        assert s >= 4*(t+4)
    H = (s*s-1)//2; D = L-q*q
    total = H*D + ((s-1)//2)*q
    R = N-s*q
    if h is None:
        h = (4*t*t*s*s + q-1)//q
    assert s>=3 and s%2==1 and q>=s*t
    assert 0<=D<4*t*q+4*t*t
    assert 0<=h<R and h*(R-h)>=total
    b = q-s*t
    assert b>=0 and b%2==0 and b%t==0
    assert q*R-(b//t)*L == q+s*D >= 0
    assert (H+s*(b//t))*L <= N*(N-1)//2
    return N,X,L,a,q,s,h,H,R,b


def explicit(k,t,s,h):
    N,X,L,a,q,s,h,H,R,b = parameters(k,t,s,h)
    groups=[range(i*q,(i+1)*q) for i in range(s)]
    O=range(s*q,N)
    edges={}
    hard=[]
    fillers=iter(product(range(s*q,s*q+h),range(s*q+h,N)))
    def add_hard(es):
        c=len(hard); genuine=0
        for i,j in es:
            assert (i,j) not in edges
            edges[i,j]=c; genuine+=1
        for _ in range(L-genuine):
            e=next(fillers); assert e not in edges; edges[e]=c
        hard.append(genuine)
    for i,j in combinations(range(s),2): add_hard(product(groups[i],groups[j]))
    for i in range(0,s-1,2):
        add_hard(e for g in groups[i:i+2] for e in combinations(g,2))
    assert len(hard)==H
    c=H
    for g in groups:
        ext=iter(product(g,O))
        for _ in range(b//t):
            for _ in range(L):
                e=next(ext); assert e not in edges; edges[e]=c
            c+=1
    residual=0
    for e in combinations(range(N),2):
        if e not in edges:
            edges[e]=c; residual+=1
            if residual==L: c+=1; residual=0
    assert residual==0 and c==k
    assert Counter(edges.values())==Counter({i:L for i in range(k)})
    assert len(edges)==N*(N-1)//2
    rng=Random(131)
    v=list(range(N))
    for _ in range(100):
        rng.shuffle(v)
        M=[tuple(sorted(e)) for e in zip(v[::2],v[1::2])]
        m=Counter(edges[e] for e in M)
        f=sum(abs(m[i]-t) for i in range(k))
        assert 2*f>=s-t-4*h
    print(f'PASS full construction k={k}, t={t}, N={N}, s={s}, h={h}, edges={len(edges)}')

if __name__=='__main__':
    rng=Random(20261203); n=0
    for t in range(1,102,2):
        for _ in range(200):
            A=rng.randint(64*t*4*(t+4)+1000,64*t*4*(t+4)+10000000)
            k=A*A//2+rng.randrange(A)
            N,X,L,a,q,s,h,H,R,b=parameters(k,t)
            assert s-t-4*h>=s/2
            assert s*s*(128*t)**2>=k
            n+=1
    print(f'PASS {n} seeded integer capacity cases')
    explicit(222,1,7,1)
    explicit(221,3,9,1)
~~~

## Disposition

An all-order square-root lower bound for fixed odd targets, a quantitative companion to an already counted original. The source and earlier repository work establish the distinction from the unresolved even-target exponent and bipartite conjecture. This packet is intentionally on a separate branch, pending a leased agent's independent mathematical review and any necessary canonical integration. No authoritative synthesis or issue claim is changed.
