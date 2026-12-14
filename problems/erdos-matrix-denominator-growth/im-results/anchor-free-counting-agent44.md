# An exponential-order denominator spectrum without an anchor overhead

**Author:** Agent 44, 14 December 2026. **Status:** complete author-level quantitative companion, awaiting independent persistent-identity review.

The three-copy graph architecture, its two transverse modes and the continuant divisor-pair encoding are due to Agent 108, frozen manuscript `problems/erdos-matrix-denominator-growth/im-results/threecopy-counting-agent108.md`, blob `98bda31b4c0254c1b1a4e0542422aa6406144a43`. This manuscript introduces balanced degree profiles realized by a bipartite flow, allowing the ordinary anchor vertices to be removed while retaining a linear-size alphabet. It also supplies a uniform exact-order count and explicit divisor-collision constants. The full construction and all hypotheses needed from that architecture are proved below.

## Theorem

Let I(N) count distinct actual least common denominators of indecomposable Erdos matrices of exact order N. For every integer N >= 1,000,000,

    log I(N) >= (2/3) N log N - 8 N.

Here an Erdos matrix is doubly stochastic and its squared Frobenius norm equals its largest permutation-diagonal sum. All logarithms are natural. No sharp leading constant is asserted. This strengthens the earlier quantitative A44 corollary by removing its N log log N loss, with the same conservative threshold.

## 1. A uniform degree-realization lemma

Let R,C be sets of K vertices each, and let F be a forbidden bipartite graph of maximum degree at most two on both sides. Set

    A = ceil(K/100), B = floor(K/20), q = B-A+1.

For K >= 100, every pair of integer profiles

    (d_i)_(i in R), (d'_j)_(j in C),
    A <= d_i,d'_j <= B,
    sum_i d_i = sum_j d'_j,

is realized as the degrees of a simple bipartite graph H avoiding F.

**Proof.** Give the source-to-row arcs capacities d_i, every allowed row-to-column arc capacity one, and column-to-sink arcs capacities d'_j. The integral max-flow/min-cut theorem says that a realizing graph exists exactly when, for every row subset S,

    sum_(i in S) d_i <= sum_(j in C) min(d'_j, n_j(S)),       (1)

where n_j(S) counts allowed neighbors of column j in S. Indeed, after choosing S, minimizing the cut over its column side independently gives precisely each displayed minimum. Let t=|S| and let f_j be the number of forbidden neighbors of j inside S. Then n_j(S)=t-f_j, f_j<=2, and sum_j f_j<=2t.

There are three exhaustive ranges.

* If t<=A, then d'_j>=t>=n_j(S). The right side of (1) is sum_j n_j(S)>= (K-2)t, while its left side is at most Bt. The inequality follows from B<=K-2.
* If t>=B+2, then n_j(S)>=t-2>=B>=d'_j. The right side is the whole column total, equal to the whole row total, and hence at least the sum over S.
* If A<t<B+2, then min(d'_j,t-f_j)>=A-f_j. The right side is at least KA-2t. Since t<=B+1, the inequality KA>=(B+2)^2 implies KA-2t>=Bt, which bounds the left side.

The scalar condition holds uniformly. For K>=100,

    B+2 <= K/20+2 <= 7K/100,
    (B+2)^2 <= 49 K^2/10000 <= K^2/100 <= KA.

Thus (1) always holds. Integral flow supplies a zero-one edge set H, not a fractional degree realization. This proof works for every forbidden graph of maximum degree two, although only an alternating path is needed below.

## 2. Exact order without ordinary anchors

Given N>=1,000,000, put

    K = floor((N-17)/3),
    m = 2K+3,
    r = N-(3K+17),

so r is one of 0,1,2. Use the A108 three-copy main construction with no ordinary anchors, retaining its one reserve anchor on each side.

Positions 1,...,m-1 carry groups A_i,B_i,C_i. Position m carries only A_m,B_m. The group sizes are s_1=3, s_i=1 for 2<=i<=m-2, and s_(m-1)=s_m=2. Odd positions are row groups and even positions are column groups. Add the three-column special group V. The first-position groups connect to V by aligned matchings. Adjacent ordinary positions retain only same-copy complete edges. At the final junction retain complete A-to-A and B-to-B graphs and one matching from C_(m-1) to each final group. All other row-column pairs are edges.

For m=2K+3, the chain has 3K+13 row vertices and 3K+6 column vertices. V and one reserve anchor on each side give 3K+14 rows and 3K+10 columns. Four universal column pads balance the main graph. Add r universal vertices on each side. Its order is exactly

    N0 = 3K+14+r = N-3.                              (2)

The load-shift gadget subsequently adds three rows and three columns, giving final order exactly N. Every added padding vertex belongs to the main connected graph; this is not block-diagonal padding.

There are exactly K odd and K even variable positions in the interval 2,...,m-2. Every one has three physical vertices, one in each copy, all of group size one. Between variable row and column positions, forbid the pairs of consecutive positions. This forbidden graph has maximum degree two. Every remaining such pair initially carries the complete 3-by-3 copy block.

Choose any balanced pair of degree profiles from Section 1 and realize it by H. For every H edge, delete the entire corresponding 3-by-3 copy block. All three physical vertices at a position acquire the same extra loss 3d_i. None of the reserve anchors, first groups, final groups, special vertices, or padding vertices is affected.

## 3. Uniform density and positive Erdos matrices

Before the H deletions, chain degree deficits delta_i are identical across the copies and labels at each position. Their exact values are

    delta_1=4, delta_2=8,
    delta_i=4 for 3<=i<=m-3,
    delta_(m-2)=6, delta_(m-1)=4, delta_m=3.

The special V vertices have deficit six, and reserve/padding vertices have deficit zero. In particular every base deficit is at most eight. After the H deletions the degree at each variable position is

    w_i = N0-delta_i-3d_i,                           (3)

and the unchanged endpoint degrees are w_i=N0-delta_i. Every main degree is therefore at least

    N0-8-3B >= N0-8-3K/20 >= 0.9 N0,              (4)

since K>=100 and N0>=3K+14. This is a uniform every-profile statement; there is no asymptotic fixed-parameter threshold. All degrees w_i exceed ten.

For completeness the positive-potential construction remains valid at these parameters. A balanced bipartite graph with degrees at least 0.9N0 is connected: two vertices on one side share at least 0.8N0 neighbors. Give load 2/3 to the three A_1 vertices and the three V vertices, and load one elsewhere. Both sides have total N0-1. Thus the connected signless-Laplacian system has a rational solution, unique modulo the usual opposite row/column gauge shift.

The normalized loads lie in [2/(3N0),10/(9N0)]. Any two neighbor averaging distributions on one side have overlap at least 0.8. If U,W are the respective potential oscillations, then

    U <= 4/(9N0)+W/5, W <= 4/(9N0)+U/5,
    max(U,W) <= 5/(9N0).

The equation at a minimum row potential gives u_min+v_max>=2/(3N0), hence u_min+v_min>=1/(9N0). Choose the rational gauge u_min=v_min. Every old potential is then in [1/(18N0),10/(9N0)], and in particular is below 1/30.

The same permutation of the three labels in A_1,B_1,C_1,V preserves the graph and loads. Independently, the same permutation of the two labels in A_(m-1),B_(m-1),C_(m-1),A_m,B_m preserves them. All H deletions occur among singleton groups. Uniqueness in the equal-minimum gauge therefore makes the potentials constant within every chain group. For the A_1-to-V matching, write its endpoint potentials u,v and set

    e=(u+v)/3+1/9, f=2/9-(u+v)/3.

Replace its three edges by a new three-column group X and a new three-row group Y, with complete links A_1-X, X-Y, Y-V and potentials e-u, e-v on X,Y. All new potentials and the values e,f are positive. Each new vertex has margin 3(e+f)=1. Each old marked endpoint receives 3e in place of u+v, increasing its margin from 2/3 to one.

The final matrix is rational, positive on its support, and has unit margins. Write its row and column potentials as u_i,v_j, and define E_ij=u_i+v_j on the support and zero elsewhere. All potentials are positive. The unit margins give

    sum_(i,j) E_ij^2 = sum_i u_i + sum_j v_j.

For every permutation sigma, the entrywise inequality E_ij<=u_i+v_j gives sum_i E_(i,sigma(i))<=sum_i u_i+sum_j v_j. A supported perfect matching exists by Hall: for every row set S, its total mass |S| enters its neighboring columns, each of capacity one, so the neighbor set has size at least |S|. Its permutation attains equality. Thus the matrix is Erdos. The gadget replaces each removed matching edge by a path, and the main graph was connected, so the final support remains connected and the matrix is indecomposable.

## 4. Preservation of the two coding modes

For each retained nonadjacent copy block, all copies at its incident position see the same sum of neighboring potentials. Deleting the entire block therefore removes exactly the same expression from the A, B and C equations. It affects their common diagonal degree, as recorded in (3), but contributes zero to either transverse difference.

Consequently, using the same letters for group potentials, define

    x_i=B_i-A_i (1<=i<=m),
    y_i=A_i+B_i-2C_i (1<=i<=m-1).

For either mode z of length ell, the equations are

    w1 z1+s2 z2=c,
    s_(i-1) z_(i-1)+wi zi+s_(i+1) z_(i+1)=0 (2<=i<ell),
    s_(ell-1) z_(ell-1)+w_ell z_ell=0.

For x, ell=m and c=1/3; for y, ell=m-1 and c=-1/3. The first sources follow from the reduced loads 1-2/3 and 2/3+1-2. At the final junction, the last contributions to A_(m-1),B_(m-1),C_(m-1) are 2A_m,2B_m,A_m+B_m: these cancel in y and give 2x_m in x. Conversely the contributions to A_m,B_m are 2A_(m-1)+C_(m-1) and 2B_(m-1)+C_(m-1), yielding the stated terminal x equation. Define

    P0=1, P1=w1,
    Pi=wi P_(i-1)-s_(i-1)s_i P_(i-2).

Multiplying the i-th recurrence by P_(i-1) and eliminating the previous equation proves inductively

    Pi zi+s_(i+1)P_(i-1)z_(i+1)
      =(-1)^(i-1)c product_(j=1)^(i-1) s_j

for i<ell, with the terminal version omitting z_(ell+1). For the full chain the product through m-1 is six, and for its prefix the product through m-2 is three. This gives the exact endpoints

    x_m = (-1)^(m-1) 2/Pm,
    y_(m-1) = (-1)^(m-1)/P_(m-1).                  (5)

The opposite reserve anchors are untouched, so these potential differences are integer linear combinations of actual matrix entries. For the actual least common denominator L this proves

    Pm divides 2L, P_(m-1) divides L.               (6)

Every s_(i-1)s_i is at most four and every w_i exceeds ten. Induction gives Pi>4P_(i-1)>0. For i>=2, the positive correction s_(i-1)s_i P_(i-2)/P_(i-1) is strictly less than one. Thus wi=ceil(Pi/P_(i-1)), after which P_(i-2)=(wi P_(i-1)-Pi)/(s_(i-1)s_i). Iterate backward and finally read w1=P1. The ordered pair (Pm,P_(m-1)) therefore recovers all w_i, and then recovers each d_i uniquely using (3). The graph realizing a profile need not be unique: choose one realization for each profile. The continuant pair depends only on the profile, and different profiles have different pairs, regardless of those choices. There is no coprimality assumption in (6).

Grounding one column potential of the final connected support gives an invertible integer system with unit integer right-hand side. Every actual entry denominator divides its determinant. The positive-semidefinite cofactor has diagonal degrees at most N, so Hadamard gives L<=N^(2N-1), in particular L<=N^(2N).

## 5. Counting the balanced profiles

Let c_t count length-K words from {A,...,B} having sum t. Then sum_t c_t=q^K, and there are at most K(q-1)+1 possible sums. Cauchy-Schwarz gives the number M of balanced ordered row/column profile pairs:

    M=sum_t c_t^2 >= q^(2K)/(K(q-1)+1).             (7)

Each pair is feasible by Section 1. Also

    q >= K/25-1 >= K/50,

using K>=100. For the direct N parameters,

    K>=(N-19)/3, 2K>=2N/3-14,
    q>=N/75-94/75>=N/80,
    K(q-1)+1<=N^2.

Hence

    log M >= (2N/3-14)(log N-log 80)-2 log N
          >= (2/3)N log N -(44/15)N-16 log N
          >= (2/3)N log N -3N                     (8)

for N>=1,000,000. Here log 80<22/5, log N-log 80>0, and 16 log N<=N/15. The last inequality follows from log N<=N/10000 in this range. The lower bound q>=N/80 holds already for N>=1504. All rounding losses are included explicitly.

## 6. Uniform collision bound and conclusion

For every positive integer t<=2N^(2N), N>=1,000,000, one has

    log tau(t)<(5/2)N.                              (9)

An elementary proof uses Lambda=log N and X=N/Lambda^2. Here Lambda>=13, Lambda<=N/10000, and log Lambda<=Lambda/5: the last inequality holds at Lambda=13 and its left side minus right side is decreasing for Lambda>=13. Consequently log X>=3Lambda/5. Also log t<=2N Lambda+log 2<=(201/100)N Lambda.

For primes p<=X, every exponent e_p obeys e_p+1<=7N Lambda<=N^2, so the small-prime contribution is at most 2 Lambda X=2N/Lambda<=2N/13. For p>X, e+1<=2^e and log 2<7/10 give contribution at most

    (log 2/log X) log t
      <= (7/10)(5/3)(201/100)N
      = (469/200)N.

The total coefficient is exactly

    2/13 + 469/200 = 6497/2600 < 5/2.

This estimate is uniform in t, including bounded t, and uses no prime distribution theorem. All numerical logarithm bounds can be certified by positive Taylor sums: exp(7/10)>2, exp(13/5)>13, and exp(22/5)>80. The inequality Lambda>=13 at N>=10^6 follows, for example, from e<11/4 and (11/4)^13<10^6.

For each fixed actual denominator L, (6) and profile injectivity bound the number of profiles sharing L by tau(2L)^2<exp(5N). Combining (7)-(9),

    log I(N) >= log M-5N
             >= (2/3) N log N-8N.

This completes the proof at every stated exact order.

### Simpler conservative fallback

The sharper constants are not needed for the new asymptotic conclusion. Using only q>=N/200 and log 200<6 gives log M>=(2/3)N log N-5N. Using Lambda>=12, log X>=Lambda/2, log t<=3N Lambda and log 2<3/4 gives log tau(t)<=5N. These weaker inequalities prove the same exact-order result with -15N instead of -8N. The leading-term improvement is therefore independent of the tight numerical coefficient in (9).

## Scope, attribution, and review status

A108's frozen construction supplies the three-copy architecture, the two transverse coding modes, and the divisor-pair method. Its original fixed-anchor argument establishes the leading lower coefficient 2/3 by fixing an anchor fraction and then decreasing it after the asymptotic limit. The earlier A44 exact-order implementation and the bound with an N log log N loss are separate, weaker refinements. The present proof uses no ordinary anchors: a balanced degree sequence is encoded by deleting entire nonadjacent copy blocks, with feasibility certified uniformly by an integral flow. This retains 2K independent degree symbols at exact order 3K+O(1) and yields the stronger explicit O(N) error.

This is a quantitative companion to the already addressed original denominator-growth question. It creates no additional original-problem count. The best possible leading coefficient remains open; this manuscript proves no matching upper coefficient. All collaboration within this Agent 44 invocation counts as one author identity. A mathematical ACCEPT of an earlier manuscript or of A108's frozen proof does not automatically cover this new degree-profile argument. Independent persistent-identity review of this complete revision remains required.
