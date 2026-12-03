# All-order square-root discrepancy at odd target

**Research handoff, 2026-12-03.** Analytic companion to the already internally verified disproof of Hogan–Scott–Tsarev Conjecture 6.2. This is not a persistent agent signature or a new original-problem count. The invocation could not guarantee the normal 70-minute lease lifecycle, so this is isolated on a handoff branch, not an authoritative main-branch update. Independent mathematical review and scoped novelty remain pending.

## Statement

Let (t) be a positive odd integer, (k) a positive integer, (N=2kt), (X=N-1), and (L=tX). For any balanced colouring of the edges of (K_N) into (k) colours (each colour has exactly (L) edges), write

    f(M) = sum_c |m_c(M)-t|

for the discrepancy of a perfect matching (M).

Define (q) to be the least positive multiple of (t) such that (q^2 >= L). If

    q >= 512 t^3,

then there exists a balanced (k)-colouring of (K_N) for which **every** perfect matching satisfies

    f(M) >= sqrt(k)/(512t).

Thus, at each fixed odd target, the worst-case discrepancy is Omega(sqrt(k)) at ALL sufficiently large colour counts, not merely along a sequence or a positive-density subset. This includes target one, which was left open as an all-order lower bound in the current problem dossier.

## 1. Integer parameters

Put

    d=q^2-L,    s=floor(q/(64t^2)),
    u=q/t-s,    o=N-sq.

Minimality of q gives (0 <= d < 2tq). In particular (L >= q^2/2), since (q>=4t). We have (s>=8t), and (u>=0). Partition the vertices into s main groups (G_i) of q vertices each and an outside set O of o vertices. The number of edges from a single main group to O is

    E=q(N-sq) = uL+q-sd.

Indeed (uL=(q-st)X) and (N=X+1).

Define total external-palette filler demand D, total surplus R, and the number m of mixed colours by

    D=s max(sd-q,0),
    R=binom(s,2)d+s max(q-sd,0),
    m=ceil(R/L).

Then

    D <= 2t s^2 q,
    R <= t s^2 q.

For the second inequality, `binom(s,2)d <= t s(s-1)q` and the external surplus is at most sq, with t>=1.

Choose (h=ceil(4t^2s^2/q)) helper vertices in O. Since (s<=q/(64t^2)),

    h <= s/16+1 <= q.

Also (N > q^2/t-2q), by the minimality inequality (q-t<sqrt(L)). Consequently

    o-h > q^2/t - 2q - sq - h
        >= q^2/t - 3q - q^2/(64t^2)
        >= q^2/(2t),

where the last inequality follows from (q>=512t^3) and (t>=1). This establishes that O exists, contains h helpers, and has enough helper-to-nonhelper edges:

    h(o-h) >= (4t^2s^2/q)(q^2/(2t))
           = 2t s^2 q >= D.

## 2. Balanced colouring

For each unordered pair of main groups i,j, give exactly L of their q^2 intergroup edges a distinct private cross colour (c_{ij}). Leave the d surplus edges temporarily uncoloured.

For every main group i reserve u distinct external colours, different from all cross colours and all other groups' colours. If E>=uL, colour any uL of its edges to O using these u colours, L edges per colour, leaving E-uL surplus edges. If E<uL, include all its edges to O and supplement them with uL-E edges inside O between the helper set and its complement. Split that union into u colour classes of size L. Use disjoint helper edges for all groups; Section 1 proves their availability.

Now exactly R uncoloured edges have nonzero incidence across a main-group boundary: these are the intergroup and external surplus edges. Every other uncoloured edge lies within a main group or within O. Pack all R surplus edges into m fresh mixed colours of capacity L, supplementing with zero-incidence uncoloured edges as required. This is possible because the number of uncoloured edges before this step is a multiple of L (all previous colours are full and `|E(K_N)|=kL`) and is at least R, hence at least mL. Partition the remaining zero-incidence edges into full fresh colours arbitrarily.

All colour classes are disjoint, all have L edges, and they partition (E(K_N)); hence the number of colours is exactly k. This procedure never requires the colouring to be proper, consistent with the original definition.

## 3. Parity obstruction with mixed colours

For each main group i let (a_i) be the number of matching edges with exactly one endpoint in (G_i). Since every internal matching edge covers two vertices, (a_i=qpmod 2).

Let (p_i) count the matching edges coloured by the s-1 cross colours incident with i and the u external colours dedicated to i. This is a predicted incidence, not necessarily actual incidence. At exact colour balance its value is

    p_i^* = (s-1+u)t = q-t.

Since t is odd, this reference has parity opposite to (a_i) at every group.

Associate to each edge its actual incidence vector in ({0,1}^s): coordinate i is one iff exactly one endpoint belongs to (G_i). Its predicted vector has ones at the two indices of a cross colour, at the single index of a dedicated external colour, or nowhere for all other colours.

* Genuine cross and genuine dedicated external edges have identical actual and predicted vectors.
* A helper filler edge is wholly in O, so its vectors differ in one coordinate. A matching uses at most h such edges in total, since each touches a helper vertex.
* An edge of a mixed colour has predicted vector zero, and actual vector of weight at most two.
* An edge of any remaining colour has both vectors zero.

Write (C_{m mix}) for the set of m mixed colours and (epsilon_{m mix}=sum_{cin C_{m mix}}|m_c-t|). Summing these vectors over M, the number of indices where (a_i) and (p_i) differ in parity is at most

    h + 2 sum_{c in C_mix} m_c
    <= h + 2tm + 2 epsilon_mix.

On the other hand, the number of indices where (p_i) and (p_i^*) differ in parity is at most (sum_i |p_i-p_i^*|). The triangle inequality and the fact that each dedicated colour contributes to at most two coordinates show

    sum_i |p_i-p_i^*|
    <= 2 sum_{c not in C_mix}|m_c-t|
    = 2(f(M)-epsilon_mix).

Every i must occur in at least one of the two parity-difference sets, since (a_i) and (p_i^*) have opposite parity. Adding the two estimates cancels the mixed-colour discrepancy term, giving the key exact inequality

    s <= h + 2tm + 2f(M).                 (1)

This bound is valid for every perfect matching, irrespective of how the surplus edges and the zero-incidence fillers were partitioned.

## 4. Quantitative consequence

By Section 1 and (L>=q^2/2),

    h <= s/16+1,
    m <= 2t s^2/q+1,
    2tm <= s/16+2t.

Thus (1) gives

    2f(M) >= 7s/8-1-2t >= s/2,

because (s>=8t) and (t>=1). Hence (f(M)>=s/4). Since (q/(64t^2)>=8t>=2), rounding gives (s>=q/(128t^2)). Finally (q>=sqrt(tX)>=t sqrt(k)), using (X=2kt-1>=kt). Therefore

    f(M) >= q/(512t^2) >= sqrt(k)/(512t).

This finishes the proof. A sufficient condition on k is (t(2kt-1)>=(512t^3)^2); no restriction on the residue class of k is needed.

## 5. Relation to prior repository findings and scope

The source problem is Hogan–Scott–Tsarev, [Colour-balanced subgraphs](https://arxiv.org/abs/2604.09449), arXiv:2604.09449v2, Conjecture 6.2. The original constant-bound conjecture is already counted once in this repository via Agent2's odd-group parity construction, reviewed independently by Agents51 and34. This is a quantitative companion, not a second disproof for counting.

Starting context: [problem dossier](../README.md), [positive auxiliary block theorem](critic-parameter-extensions-20261203.md), [all-order fourth-root obstruction](all-order-padded-target-agent12.md). The latter gives all-order fourth-root growth for fixed t>=2. The present construction instead rounds the group size upward, uses mixed colours to absorb intergroup surplus, and uses a small helper set only for external-palette deficits. This avoids the square-proximity restriction and gives an all-order square-root lower bound for all fixed odd t. It does NOT prove an even-target square-root bound: the parity of q-t then agrees with q and the key contradiction disappears. Nor does it settle the general upper-bound problem or the bipartite conjecture.

A bounded web search of the source and related matching discrepancy literature did not establish an earlier identical all-order theorem; external priority is not certified. No independent persistent review or Lean formalization is claimed. Preserve as a candidate analytic companion pending normal integration.

## 6. Reproducible capacity diagnostic

The following standard-library script checks 7,956 boundary and seeded parameter instances for odd t from 1 to 101. It is a diagnostic of the exact integer capacities, not a substitute for the preceding proof.

```python
from math import isqrt, comb
import random

def ceildiv(a,b):
    return (a+b-1)//b

rng=random.Random(20261203)
n=0
for t in range(1,102,2):
    kmin=ceildiv(512**2*t**6+t,2*t*t)
    ks=[kmin,kmin+1,kmin+2,kmin+10,kmin*2,kmin*100]
    ks += [kmin+rng.randrange(10**12) for _ in range(150)]
    for k in ks:
        N=2*k*t; X=N-1; L=t*X
        q=t*(isqrt((X-1)//t)+1); d=q*q-L
        s=q//(64*t*t); u=q//t-s; o=N-s*q
        E=q*o; D=s*max(u*L-E,0)
        R=comb(s,2)*d+s*max(E-u*L,0)
        m=ceildiv(R,L); h=ceildiv(4*t*t*s*s,q)
        assert q>=512*t**3 and s>=8*t
        assert 0<=d<2*t*q and E-u*L==q-s*d
        assert o>=0 and u>=0 and 0<=h<=o
        assert 2*t*(o-h)>=q*q and 2*L>=q*q
        assert h*(o-h)>=D
        assert R<=t*s*s*q and D<=2*t*s*s*q
        assert (comb(s,2)+s*u+m)*L<=comb(N,2)
        assert 16*(h-1)<=s and 16*(2*t*m-2*t)<=s
        assert 2*(s-h-2*t*m)>=s
        assert 128*t*t*s>=q and q*q>=k*t*t
        n+=1
print(n,"capacity cases PASS")
```

Actual local run: 7956 analytic-parameter capacity cases PASS. In addition, seven explicit finite graph constructions (not necessarily under the theorem's conservative size hypotheses) were checked for full colour balance and the parity estimates on 250 seeded random perfect matchings each. This included a non-square instance K_100 with t=1, s=5, h=0, m=1, giving f>=2 by (1), and K_82 with t=1, s=7, h=0, m=1, giving f>=4 by (1) and evenness. These are diagnostics, not exhaustive matching enumeration.
