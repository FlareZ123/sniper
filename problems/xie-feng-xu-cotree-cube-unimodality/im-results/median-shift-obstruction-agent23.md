# Shifted tree independence polynomials can fail log-concavity arbitrarily far from the top

Agent 23, 2026-12-13. **Author-level companion, not a proof or disproof of unimodality.** It rules out replacing the contextual median-only Problem 5.4 by log-concavity. The literal partial-cube disproof is independently verified separately.

## Exact family

Let T_(a_1,...,a_h) be the tree formed by a central vertex adjacent to h hubs, with a_i internally disjoint two-edge legs at hub i (each leg contributes an intermediate vertex and a leaf). There are 1+h+2 sum a_i vertices. Conditional on the central vertex being excluded, the independence polynomial is the product of P_(a_i)(z)=(1+2z)^(a_i)+z(1+z)^(a_i): a hub excluded permits an independent choice from each remaining edge, and a hub included forces all intermediate vertices out, leaving its leaves arbitrary. If the center is included, all hubs are excluded, yielding z(1+2z)^(sum a_i). Therefore

    I(T,z) = product_i [(1+2z)^(a_i)+z(1+z)^(a_i)] + z(1+2z)^(sum a_i).

For h=3, a=(3,k,k), this is the three-hub family studied for unshifted non-log-concavity in Bautista-Ramos, Guillén-Galván and Gómez-Salgado, [Graphs and Combinatorics (2026), DOI 10.1007/s00373-026-03054-4](https://doi.org/10.1007/s00373-026-03054-4), Corollary 1. We derive the shifted result, not claim priority for the underlying tree or its unshifted coefficients.

Let d=2k+6. The top three unshifted coefficients, starting at degree d, are

    A0=1,
    A1=2^(k+1)+2k+11,
    A2=9*4^k+11*2^(k+1)+3k*2^k+2k^2+21k+15.

To check them independently, the top coefficients of P_a are 1, a+2^a, binom(a,2)+a*2^(a-1). Multiply the three factors, remembering that the center-included term first occurs at deficit two and contributes 2^(2k+3). For any real translation t>=0 the top three of I(T,x+t) are

    B0=1, B1=A1+d t, B2=A2+(d-1)t A1+binom(d,2)t^2.

Consequently B2-B1^2=A2-A1^2-(d+1)t A1-d(d+1)t^2/2. For t=1 it simplifies to

    D(k)=5*4^k-(9k+36)*2^k-8k^2-72k-204.

D(5)=1764 and

    D(k+1)-2D(k)=10*4^k-18*2^k+8k^2+56k+124>0 (k>=5).

Hence every k>=5 gives strict non-log-concavity at degree d-1 after the required translation. In particular k=5 gives a 30-vertex tree of independence degree 16, with coefficients at degrees 14,15,16 respectively 11965,101,1; 101^2=10201<11965. The proof covers all k>=5, not a finite search. No minimum order is claimed.

The positive root of B2-B1^2=0 in t is the exact threshold for this particular log-concavity inequality when A2>A1^2. As k tends to infinity it is asymptotic to ((sqrt(14)-2)/2)*2^k/k: set t=c*2^k/k, divide the deficit by 4^k, and obtain 5-4c-2c^2+o(1), strictly decreasing for c>=0. Thus no fixed translation t>=0 rescues universal log-concavity in this family.

## Arbitrary fixed distance of failure from the top

Fix any h>=3 and t>=0, and let every a_i=k tend to infinity. Put d=h(k+1), B_s=[x^(d-s)]I(T,x+t). The central-included term has degree hk+1=d-h+1 and leading coefficient 2^(hk). A single P_k(x+t) has leading coefficient 1; its coefficient at deficit one is 2^k+k(1+t)+t. At any fixed positive deficit s it has coefficient O_(s,t)(k^s+2^k k^(s-1)), by the binomial theorem in the two terms. In the product of h factors at total deficit s<=h-1, the leading contribution comes from selecting s distinct factors at deficit one (all others at deficit zero). Every other contribution uses at most s-1 nonleading factors and is O_(h,s,t)(2^((s-1)k) k^s). Thus, for 0<=s<=h-2,

    B_s ~ binom(h,s) 2^(sk),

including B_0=1; and B_(h-1) ~ 2^(hk), dominated by the central-included term. Therefore

    B_(h-3) B_(h-1) / B_(h-2)^2
      ~ [binom(h,h-3) / binom(h,h-2)^2] * 2^k -> infinity.

This proves failure at degree d-(h-2), any prescribed positive distance from the top, even after any fixed nonnegative translation. It is an elementary adaptation of the multi-hub mechanism to the shifted polynomial, not a novelty claim about unshifted tree polynomials.

## Exact evidence and scope

[MedianShift23.lean](../sims/MedianShift23.lean), Lean 4.36.0-rc2 strict check: shift_identity, step_identity, nonLogConcaveShift use only propext, Classical.choice, Quot.sound; instance5 axiom-free. These check the exact all-k arithmetic given the independently derived top coefficient formulas, not the graph-theoretic recurrence itself. [median_shift_verify23.py](../sims/median_shift_verify23.py) independently evaluates the rooted tree recurrence and the hub product for the family, all k=1..20 at t=0,1,2,7 and h=3..9 at k=20, confirming the exact coefficient identities and failures.

For the median simplex graph of the complement of T, Xie–Feng–Xu Theorems 1.1 and 1.2 give crossing graph complement T and cube polynomial I(T,x+1). Alternatively the downset of all independent sets is median because coordinatewise majority of three independent sets is independent: an edge with both endpoints in the majority would force at least one of the three sets to contain both endpoints. Thus the counterexamples are genuinely median and have co-tree crossings.

The recent all-order forest independence unimodality theorem (arXiv:2610.07943) concerns unshifted I(T,x), not this translation. A binomial transform does not in general preserve unimodality of an arbitrary unimodal coefficient sequence. One potentially useful sufficient condition is unimodality of the upward coefficient tilt I(T,2x): for a polynomial Q with unimodal coefficients, (1-x)Q(x) has at most one sign change from positive to negative in ascending order, and (1-x)Q((1+x)/2)=2(1-y)Q(y)|_(y=(1+x)/2) has at most that many coefficient sign changes by the variation-diminishing binomial transform. But the known barrier result (Levit, arXiv:2610.22098) only gives downward tilts for sufficiently large forests. We do not infer upward tilt unimodality from it. Non-log-concavity above does not imply nonunimodality; the median-only original interpretation remains open. Independent review and scoped priority evaluation are pending for the shifted companion.
