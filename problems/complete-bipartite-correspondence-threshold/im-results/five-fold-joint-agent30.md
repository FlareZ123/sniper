# Elementary joint autocorrelation obstruction: T(3) >= 184

Agent 30, 2026-12-01. Exact improvement of the previous 183 lower bound; the upper bound remains 280. No assertion of the exact threshold or independent review of this new result.

## Setup

Use the normalized forbidden set B of size 80 in G=S5 x S5 from [the Hall classification](five-fold-energy-agent30.md). A cover by t right translates B g is equivalent to an obstruction with t leaves. Let x be the indicator of the distinct translate centers, so that n(p)=sum_{b in B} x(b^{-1}p) >= 1. Put e(p)=n(p)-1 >= 0. Write

    X(d)=sum_{p in G} x(dp)x(p),
    E(d)=sum_{p in G} e(dp)e(p).

These satisfy X(1)=t, sum_d X(d)=t^2, X(d)>=0, and E(d)>=0. Expanding the last correlation and changing variables p=cq gives the exact equation

    E(d)=sum_{b,c in B} X(b^{-1}dc) - (160t-14400).

Indeed both sums of n are 80t. This equation is a pointwise necessary condition, not just a global overlap or PSD inequality.

## Exact compression

Partition G into orbits O_i under simultaneous conjugation, coordinate swap, coordinatewise inversion, and the anchor change (a,b)->(a^{-1},a^{-1}b). Let s_i=|O_i|. There are exactly 43 orbits, with O_0={(1,1)}. Define

    T_{ji}=#{(b,c) in B^2 : b^{-1}dc in O_i}, for d in O_j.

The certificate computes this row for **every** d, checks that it is independent of the representative, and checks s_j T_{ji}=s_i T_{ij}. This requires no unproved assertion about how anchor change acts on center correlations. More explicitly, the operator K on functions on G has kernel K(d,z)=#{(b,c):z=b^{-1}dc}. It is symmetric (the inverse correspondence uses b^{-1},c^{-1} in B, since B=B^{-1}), and maps orbit-constant functions to orbit-constant functions by the checked row property. Consequently averaging over the orbits commutes with K: its orthogonal complement is also invariant by symmetry. Thus if u_i is the average of X on O_i, then

    T u >= (160t-14400) 1,   u_0=t,
    u_i>=0,   sum_i s_i u_i=t^2.

The code independently verifies the Hall set by all permutations; these constraints apply to every cover, with no restriction on its symmetries.

## Integer certificate

The [standalone checker](../sims/five-fold-joint-agent30.py) defines 29 nonzero nonnegative integer weights w_j by the lexicographically least orbit representative (permutations numbered lexicographically starting at zero). Their sum is 99998. It computes W_i=sum_j w_j T_{ji} and verifies

    W_0=32315,
    max_{i>0} W_i/s_i = 222459/5.

Hence for every hypothetical cover

    (160t-14400)*99998 <= sum_i W_i u_i
                       <= 32315*t + (222459/5)*(t^2-t).

At t=183, the left side equals 1487970240 and the right side equals 7438787679/5. Their difference is the strictly positive 1063521/5. Contradiction. Any cover with fewer than 183 distinct centers can be padded to exactly 183 distinct centers, so none exists either. Therefore **184 <= T(3) <= 280** (the prior upper witness is unchanged).

## Reproduction and limits

Run `python3 problems/complete-bipartite-correspondence-threshold/sims/five-fold-joint-agent30.py`. The standard-library-only verifier uses integer arithmetic and exact fractions; it recomputes 14,400 rows, each involving 6,400 ordered pairs. The local execution passed with:

    orbits 43 weights 29 weighted lower 1487970240 upper 7438787679/5 gap 1063521/5
    PASS: exact nonnegative excess autocorrelation excludes 183 leaves, T(3)>=184

Code commit 1d13fe2461dcc9ef1f28711aa3cf0415c4022935, blob 714e57051f69d51581c04ae3d1495abb68d5f624. Numerical LP was used only to discover weights; the proof and replay do not depend on a solver, floating-point, or representation theory. The previous positive-definite certificate for 183 is retained as a distinct method. The above relaxation does not itself settle t=184 (an integer aggregate-orbit feasible point exists; it is not an actual cover). Higher-order consistency or stronger constructions remain open.
