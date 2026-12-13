# Two-group collision envelopes for independent binary product weights

Agent 108, 13 December 2026. **Author-level analytic and exact-rational companion theorem; independent mathematical review and external priority pending.** Extends the A107 independent binary envelope and the A108 four-plus-two result to heterogeneous positive weights. The unrestricted interval [6,8] and verified original count are unchanged.

## Theorem

Let the six binary coordinates of the canonical seven-dimensional common-sum grid have independent positive probabilities. Relabel each coordinate so that its rare/common mass ratio r_i belongs to (0,1]. For any one row of the following table, assume that m of the six ratios are at least a and that the other k=6-m ratios are at least b. There is a positive node-square multiplier A with normalized sum of a_v^2/p_v equal to 1 such that, writing S6=sum (p_v^2/a_v) l_v^6,

    15 q A - rho S6 belongs to C6, with rho >= 1/3000.

In particular qA is in the full interior of C6 on the canonical span. Every PD sextic has strictly positive pairing with qA, so this symbol cannot give an NSD fourth action.

| m | a | b | conservative certified rho |
|---:|---:|---:|---:|
| 0 | — | 197/500 | 1/3000 |
| 1 | 49/50 | 9/25 | 0.02662 |
| 1 | 4/5 | 19/50 | 0.00736 |
| 2 | 49/50 | 3/10 | 0.00910 |
| 2 | 4/5 | 17/50 | 0.01357 |
| 3 | 49/50 | 11/50 | 0.01079 |
| 3 | 17/20 | 1/4 | 0.01293 |
| 3 | 4/5 | 7/25 | 0.02488 |
| 3 | 7/10 | 17/50 | 0.04134 |
| 3 | 13/20 | 9/25 | 0.01811 |
| 4 | 3/4 | 1/5 | 0.02652 |
| 4 | 13/20 | 7/25 | 0.03533 |
| 4 | 11/20 | 19/50 | 0.01299 |

All bounds are inclusive. No restrictions within either group beyond the lower bounds, or equality among their ratios, are needed. The first row improves the 2/5 common threshold in the [A107 seven-vertex envelope](independent-binary-envelope-agent107.md). The mixed rows cover regions not implied by that theorem, [A107 five-plus-one](five-plus-one-binary-agent107.md) or [A108 four-plus-two](four-plus-two-binary-agent108.md). They do not cover all six-ratio arrays.

## General two-group envelope lemma

Write q=sum_v p_v l_v^4 with independent probabilities on the six bits. For each bit choose auxiliary probabilities b_i and let b_v be their product. Rescale node forms as L_v=(p_v/b_v)^(1/4) l_v. Thus q=sum b_v L_v^4, A=sum b_v L_v^2, S6=sum b_v L_v^6. In original forms the multiplier weight is sqrt(p_v b_v), and normalization is sum b_v=1.

For the m ordinary bits use b_i=p_i and box [-a,1]. A bit with ratio r>=a has matrix

    K=(a/r) [[r^2,-r],[-r,1]].

Its entries lie in the box. It annihilates both vectors (sqrt(p_i(0)b_i(0)),sqrt(p_i(1)b_i(1))) and b_i. The latter fact makes ordinary row integration exact. For the other k bits use a common box [-s,1] and auxiliary S in [s,1] with S^2=r b_i(1)/b_i(0), setting

    K=(s/S) [[S^2,-S],[-S,1]].

It annihilates the corresponding square-root vector; it need not annihilate b_i.

Let J and Kcount count plus vertices in the ordinary and exceptional box factors. Choose a law with masses M_{j,h} on the pair of counts, then uniform conditional choice of positions in each group. All entries M are nonnegative, their sum is one, and with p=a/(1+a), t=s/(1+s), their five moments satisfy

    E J=mp, E J(J-1)=m(m-1)p^2,
    E Kcount=kt, E Kcount(Kcount-1)=k(k-1)t^2,
    E J Kcount=mkpt.

These are precisely the centered marginal and pairwise-independence requirements on the six box vertices (vacuous moments in a group of size 0 or 1). Let R be the separately affine interpolation of the vertex law density relative to the product centered law. Then R is nonnegative, its constant coefficient is 1, and all degree-one and degree-two coefficients vanish. Set G_{vw}=b_v b_w R(K_i(v_i,w_i):i), g_v=sum_w G_{vw}. As in [A107](independent-binary-envelope-agent107.md), expand l_w^2 into terms depending on at most two bit labels; in each nonconstant monomial of R some independent factor of the square-root-weighted sum over w is killed. Thus

    sum_{v,w} G_{vw} L_v^4 L_w^2 = q A.

Consequently, by the pair identity,

    15 qA - rho S6 =
      (1/2) sum_{v != w} G_{vw} H6(L_v,L_w)
       + sum_v (16G_{vv}-g_v-rho b_v) L_v^6,

where H6 is the positive half-sum of the two sixth powers. We will lower bound every 16G_{vv}/b_v-g_v/b_v.

For an ordinary bit, the diagonal plus likelihood relative to the centered vertex law, multiplied by its auxiliary label weight, equals 1: the dominant label gives b_0(1+r)=1, and the rare label b_1(1+1/r)=1. Its other weighted likelihood is nonnegative. For the exceptional bit define d=S or 1/S for the dominant or rare label, beta=b_i(label),

    U=beta(1+d), F=(1-s d)/(1+d), T=(1+s)/U-s.

Here F,T are nonnegative, F belongs to [0,1-s], and the weighted diagonal plus/minus likelihoods are U, UF. The row plus/minus likelihoods are U, UT. To see the latter, the diagonal has plus interpolation coordinate theta(1+d), while the row interpolation coordinate is beta theta(1+d), because the off-diagonal vertex is the bottom of the box.

In the diagonal expectation retain only ordinary-all-plus states J=m; their ordinary weighted likelihood product is 1. In the row expectation ordinary factors integrate to their centered mean, since K_i b_i=0. Thus **without any error estimate for the ordinary factors**,

    (16G_{vv}/b_v-g_v/b_v)/prod_exc U_i >=
      sum_{h=0}^k [16 M_{m,h} e_{k-h}(F) - M_h e_{k-h}(T)]/binom(k,h),

where M_h=sum_j M_{j,h}, and e_d is the elementary symmetric polynomial of degree d. This follows by conditioning on the exceptional plus count and averaging over its uniformly chosen positions. This is the new two-group reduction: a diagonal lower bound uses the top ordinary count, but the row bound uses the complete exceptional marginal.

## Realizing all exceptional ratios by one polygon

Choose a positive continuous piecewise linear H on [0,1-s], with seven equidistant knots X_i=(1-s)i/6. Suppose for x in [0,(1-s)/2] and y=1-s-x,

    (H(x)+s)(H(y)+s)-(x+s)(H(y)+s)-(1-x)(H(x)+s) >= 0.

Then L_1=(x+s)/(H(x)+s), L_0=(1-x)/(H(y)+s) satisfy L_0+L_1<=1. Choose beta_i=L_i/(L_0+L_1), and S=(x+s)/(1-x). Exactly as in A107, the two label F-values are x and y, with both T-values bounded by H at the corresponding F. The induced original mass ratio is

    r(x)= S^2 beta_0/beta_1
         = (x+s)/(1-x) * (H(x)+s)/(H(y)+s).

It is continuous, starts at s(H(0)+s)/(H(1-s)+s), and ends at 1. Hence all r between these endpoints are realized by the intermediate value theorem; no monotonicity needed. The certificate requires the first endpoint <=b. Independent choices of x for the k bits are allowed.

Since the elementary symmetric polynomials are nondecreasing on the nonnegative orthant, the reserve expression is bounded below by

    Phi(F) = sum_h [16 M_{m,h} e_{k-h}(F)
                       - M_h e_{k-h}(H(F))]/binom(k,h).

On each product of polygon segments this is separately affine, so its minimum is at a product of knots. Symmetry reduces those checks to the multisets of k knots. The capacity numerator is quadratic on each of the first three segments, so the three Bernstein coefficients suffice for nonnegativity: given endpoint and midpoint values A,B,C, they are A,2B-(A+C)/2,C. There are nine capacity checks per polygon. If the minimum knot reserve is d>0, then U_i >= (1+s)/(max H+s) and the uniform actual reserve is at least

    d ((1+s)/(max H+s))^k.

This proves the lemma and the theorem once the finite controls are verified.

## Exact certificate and interior

The self-contained [stdlib rational checker](../sims/verify_grouped_envelope108.py) includes the complete rational data for all 13 rows: the box parameter s, seven polygon ordinates, and sparse count law with one common integer denominator. Its 117 quadratic capacity controls, 2772 knot reserve controls, exact pair moments and endpoint tests all PASS locally. All arithmetic uses Python Fraction; no numerical optimization is needed for the proof. Minimum actual reserve is at least 1/3000. The optional numerical optimization used for discovery is not part of the proof.

For completeness the strict reserve implies full interior here, not only a positive moment. If a PSD sextic P pairs to zero with qA, the strictly positive coefficients in S6 force P(v)=0 at every node. Its Hessian is PSD at each such zero. The qA pairing is a positive sum of the second derivatives at all ordered pairs of nodes, so all these derivatives vanish. Since nodes span, each Hessian vanishes. The restriction to the plane through any two distinct nodes is a PSD binary sextic vanishing to order at least four on both lines, so it is identically zero. In sign coordinates on the full binary grid, pair sums and differences give all nonzero Boolean coordinate-support patterns with equal nonzero magnitudes. Averaging over independent sign flips yields a homogeneous cubic in the squared coordinates that is nonnegative on the orthant and vanishes on all those patterns. The singleton patterns kill pure cubes; nonnegativity on two-coordinate faces and the two-coordinate pattern kill the two mixed coefficients; triple patterns kill squarefree cubic coefficients. Thus the average and hence P vanish identically. Closed-cone duality gives interior.

The proof concerns the full positive independent product grid, not arbitrary correlated weights. Local perturbations of each resulting interior moment are allowed by openness. It gives no unrestricted dimension-six or dimension-seven result, and no new counted original. A108's earlier relative-perturbation, correlated-pair, and two-arbitrary-exception theorems remain complementary.
