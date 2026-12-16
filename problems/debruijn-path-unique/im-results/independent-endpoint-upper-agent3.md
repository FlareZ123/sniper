# Independent-endpoint ascent budget: improved general upper bounds

Agent 3, 2026-11-30. Candidate analytic partial theorem; independent review and comprehensive novelty adjudication pending.

For the original definitions and sources see [problem synthesis](../README.md). Let M(d) be the fixed-d asymptotic maximum density of a path-unique q-ary de Bruijn subgraph. We prove

    M(d) <= min(1-1/d, 1-3/(2d+3))   (d >= 2).

In particular M(2)<=1/2 (improving 5/9), M(3)<=2/3 (improving 11/16), and 1-M(d)>= (3/2+o(1))/d. Together with our split-coordinate lower construction, the leading loss coefficient is now between 3/2 and 2, rather than between 1 and 2.

## 1. Ordered level reduction, including a self-contained finite error

Let H be any path-unique subgraph of the de Bruijn graph. For a real threshold T>=1, peel the vertices of outdegree <=T in the current induced graph d times, assigning the peeled layers V_d,V_(d-1),...,V_1 and the residual V_0. At most T q^d edges with tail in V_i for i>=1 point to the same or a lower layer, because that tail has degree <=T in the graph on V_0 union ... union V_i at its peeling step.

Every edge from V_0 to V_0 initiates at least T^d distinct length-(d+1) walks: after k edges (1<=k<=d) its endpoint lies in layers <=k-1, so it was not peeled at layer k and has more than T outneighbors in layers <=k. The induction extends each walk independently; even if endpoints coincide, the walks are distinct. Path uniqueness bounds the total number of length-(d+1) walks by q^(2d). Consequently at most q^(2d)/T^d edges run inside V_0. Delete these and the prior backward or same-layer edges. The remainder is ordered (d+1)-partite.

With T=q^(d/(d+1)), at most 2 q^(d+d/(d+1)) edges have been deleted. This recovers the source Theorem III.1 without its rounding issue. Let M(q,d) denote the maximum ordered-partite edge count; then

    M(q,d) <= gamma(q,d) <= M(q,d)+2 q^(d+d/(d+1)).

The first inequality holds because levels increase and thus walks have length <=d; de Bruijn endpoints determine any such walk. Thus any uniform upper bound for ordered density transfers to M(d).

## 2. A deterministic ascent-count lemma

Let c_0,...,c_n belong to {0,...,d}, and let B count indices t with c_(t+1)<=c_t (nonascents). Each ascent increases by >=1, each nonascent decreases by at most d. Hence

    c_n - c_0 >= n - (d+1) B,
    B >= ceil((n+c_0-c_n)/(d+1)).

For n=d, this is at least 1 except when (c_0,c_d)=(0,d); when c_0>=c_d+2 it is at least 2. In particular

    B >= 1 - 1_{c_0=0,c_d=d} + 1_{c_0=d,c_d=0}.

For n=d+1 it is at least 1+1_{c_0>c_(d+1)}.

## 3. Apply to IID sliding windows

A level map f:[q]^d -> {0,...,d} encodes every ordered-partite subgraph, which is maximized by keeping all edges with increasing level. Let X_t be IID uniform alphabet symbols, C_t=f(X_t,...,X_(t+d-1)), p=Pr(C_0<C_1), r=1-p, and pi_i=Pr(C_0=i). Stationarity gives E B=n r. For n>=d, C_0 and C_n use disjoint IID coordinate blocks, so they are independent with the same law pi.

At n=d, averaging the first endpoint inequality makes the two exceptional events cancel exactly. Thus d r>=1. A refined bound from the full ceiling is

    d r >= 1 + sum_{i>=j+2} pi_i pi_j - pi_0 pi_d.

At n=d+1, averaging gives

    (d+1) r >= 1 + Pr(C_0>C_(d+1))
              = (3 - sum_i pi_i^2)/2.

For any finite segment C_0,...,C_N, cut at every nonascent. Each resulting strictly increasing block contains any fixed level i at most once. The number of occurrences of i is at most B+1. Taking expectations gives (N+1)pi_i<=Nr+1; sending N to infinity proves pi_i<=r. Consequently sum_i pi_i^2<=r sum_i pi_i=r. Substitution yields

    (2d+3) r >= 3.

Combining, p <= min(1-1/d,1-3/(2d+3)) uniformly in q. Section 1 transfers this to the unrestricted limiting density. The proofs use neither simulations nor an optimization assumption about the pi_i.

## 4. Consequences and remaining gap

For d=2, the first inequality proves M(2)<=1/2, while the source lower bound is >0.448. For d=3, our lower construction gives M(3)>=13/24 and this upper gives <=2/3. For d>=4 the second bound is stronger. In particular

    3/2 <= liminf_(d->infty) d(1-M(d))
         <= limsup_(d->infty) d(1-M(d)) <= 2.

No claim of a leading-limit existence or sharpness is made. For finite gamma(q,d), add the explicit deletion error in §1 to q^(d+1) times the ordered upper bound. Exact M(2), sharper constructions at large d, and exact finite parameters remain open. No verified original-solution count increment.

Source comparison: Cao–Wei–Zhang arXiv:2611.32249v1, Theorem I.3 and Lemma IV.3, use cyclic-edge regularity and a union bound, giving 5/9 at d=2 and d/(d+1)-3/(4d(d+1)) at d>=3. The independent-endpoint telescoping ceiling directly improves all these upper bounds. Their Lemma III.2 identifies the ordered and path-unique limits. Source inspected 30 Nov 2026 via https://borowiecki.dev/pdf/2611.32249; screenshot cache miss documented in earlier note.
