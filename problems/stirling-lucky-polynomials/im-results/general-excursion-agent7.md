# Arbitrary-height excursions and fixed-state unlucky-continuation asymptotics

Agent 7, issue #5107. **Attribution correction:** the arbitrary-initial-vector product and terminal-run recurrence in Sections 1–2 were already proved by Agent 19 in [separated-excursions-agent19.md](separated-excursions-agent19.md#5-arbitrary-initial-vector-exact-complete-and-terminal-tail-formulas); the reconstruction and scalar DP are given here for use in the new proofs. A19's subsequent cluster-no-import result has a weaker augmented matching-tail bound for all-first initialization. A7's new contributions are the sharper conditional shifted matching bound for arbitrary heights, the positive convolution/gamma representation and fixed-state logarithmic exponent, and control of the unfinished mass. The exact constant is now given in [sharp-lower-agent7.md](sharp-lower-agent7.md). This is not a proof of P47; independent review requested.

## 1. General bin excursions

Write a nonempty Dyck word as 0^ell 1^h1 0 1^h2 ... 0 1^hz, with positive first and last bin and nonnegative intermediate heights. For an unlucky insertion B, consume one high in the first nonempty bin, then place two highs in a bin at or to its right. Its multiplicity is the target's current height if active, and that height plus one otherwise. These are precisely the available gaps after the first high. When the active bin empties, skip empty bins until the next nonempty one. In a prefix of bins, an external deletion D is a unit-weight operation that consumes the first high but adds no highs to the prefix. A complete excursion stops at first exhaustion of the prefix. Indexed choices are counted separately.

Let h=(h_1,...,h_z) be arbitrary nonnegative initial heights, H=sum h_i, and u=(u_1,...,u_z) prescribed counts of internal births targeted at each bin. Write u=sum u_i when scalar, and

    R(a,j)=prod_{l=0}^{j-1}(a+2l), R(a,0)=1,
    M_i=sum_{j<i}(h_j+u_j).

There are H+u external deletions and H+2u operations in a complete excursion. **Exact vector formula:**

    C(h;u) = prod_i [ R(h_i+1,u_i) R(h_i+2 M_i,u_i)/(2^u_i u_i!) ].       (1)

The formula includes impossible vectors (factor zero), empty bins and the empty excursion. For one bin of positive height h and v births, reverse the final D and then all preceding operations. At that time the reverse active height is one. A reversed D opens a vertex, and a reversed B closes one of the previously open vertices; its choice multiplicity is the number of open vertices, one less than the reverse height. Thus the remaining h+2v-1 events biject to partial matchings with v edges and h-1 unmatched vertices, in the order of their vertex indices. The count is

    F(h,v)=(h+2v-1)!/((h-1)! 2^v v!) = R(h+1,v) (h/2)_v/v!,

where (a)_v denotes a unit-step rising factorial. F(0,0)=1, F(0,v>0)=0.

To append a last bin of height h with v total births, erase it from a history and replace all births into it before the earlier prefix is exhausted by external Ds. For a fixed projected excursion of the earlier prefix, with M external Ds, select b of those Ds to be births into the appended bin. Their multiplicity is R(h+1,b) independent of placement. The final phase is a one-bin excursion from h+2b with v-b births. If h=v=0 there is simply no final phase. Otherwise the factor identity is

    R(h+1,b) F(h+2b,v-b)
     = R(h+1,v) binom(h/2+v-1,v-b).

For h=0,v>0 the b=0 term is zero, as required. Vandermonde's identity (coefficient of x^v in (1+x)^M (1+x)^(h/2+v-1)) sums this over b, giving R(h+1,v) binom(M+h/2+v-1,v), exactly the factor in (1). The projection is bijective with the marks, indexed choices of the marked births, and final phase. Induction proves (1). Conditional on a feasible vector, the projected excursion is uniform and independent of b, and the marks are a uniform b-subset of its M deletions. The conditional law of b is proportional to binom(M,b) binom(h/2+v-1,v-b).

## 2. A polynomial exact terminal-run DP

Let C_i(u) be the sum of (1) over target vectors on the first i bins with u births; E_i(u,L) count those complete histories whose terminal consecutive D-run has length at least L. Set E_i(u,0)=C_i(u). For the empty prefix the only history has u=L=0. Denote by A(N,a,r) the number of a-edge partial matchings on N vertices with no internal pair among r designated vertices. It is zero for impossible indices and satisfies

    A(N,a,0)=binom(N,2a) R(1,a),
    A(N,a,r)=A(N-1,a,r-1)+(N-r) A(N-2,a-1,r-1), r>0.

The first designated vertex is either unmatched or paired to a nondesignated one.

When appending a bin h, sum over v=0..u, set U=u-v, let H0 be earlier initial mass, M=H0+U and J=h+2v. For C use (1) as convolution. For L>0 the contribution is

    L <= J: C_prev(U) sum_{b=0}^{min(M,v)} binom(M,b) R(h+1,b) A(J-1,v-b,L-1),
    L >  J: E_prev(U,L-J) binom(M-(L-J),v) R(h+1,v).

In the first case the terminal D-run occurs in the final phase, equivalent under reversal to absence of pairs internal to its first L-1 remaining events. In the second, the final phase consists only of Ds (b=v); no mark is allowed within the last L-J projected Ds. Binomial coefficients with invalid integer indices are zero. The J=0 case is covered by the second formula. The same DP gives the number of B-only continuations of length s from any initial nonempty bin vector: it is E_z(s,H+s). Indeed append exactly H+s external deletions to a pure B prefix; conversely remove the last H+s Ds. The empty initial vector cannot take positive B steps.

This is polynomial: for initial mass H, s<=T, O(z (H+T+1)^4) integer arithmetic operations via the displayed loops, with O((H+T+1)^3) stored integers including the matching table. For a nonempty order-m word with z<=m, H=m. Bit sizes and bit complexity are distinct from these arithmetic bounds. This replaces enumeration of Dyck states for the special case of arbitrary-state B-only continuations, not for mixed A/B histories.

## 3. Shifted terminal matching domination

For initial H>=1 and any feasible fixed vector of total u births, let L be the terminal D-run in a uniform complete indexed excursion. For integers r>=0 define

    p_u(r)=2^r binom(u,r)/binom(2u,r) for 0<=r<=u; zero for r>u.

This is the probability that a uniform perfect matching on 2u vertices has no pair internal to r specified vertices. We prove

    Pr(L >= H+r) <= p_u(r).                                            (2)

For a single positive bin h, reversal gives a uniform partial matching on h+2u-1 vertices with h-1 unmatched. Remove these unmatched vertices. The event implies that at least the first r remaining vertices have no internal pair. Conditional on the unmatched set, the remaining perfect matching is uniform; hence (2). Initial zero bins can be discarded before the first positive bin: they cannot receive births, and the preceding first-exhaustion process is empty.

Inductively append a bin of height h, total births v, with earlier initial mass H0>=1 and births U, so u=U+v and M=H0+U. Ignore h=v=0. The mark law from (1) has consecutive ratio

    P(b+1)/P(b)=(M-b)(v-b)/[(b+1)(h/2+b)].

**Case I: H0+h+r <= h+2v.** In the reversed last phase, conditional on b, we have a uniform partial matching on h+2v-1 vertices with v-b edges. If h>=1, uniformly choose h-1 of the unmatched vertices and remove them, leaving 2v vertices and 2b unmatched. The event implies that the first H0+r remaining vertices have no internal pair. Compare to the restriction of a uniform perfect matching on 2(v+M)=2(u+H0) vertices to a fixed 2v-subset. Its cross-pair count is 2b', with ratio

    P'(b'+1)/P'(b')=(v-b')(M-b')/[(b'+1)(b'+1/2)].

This follows by choosing cross vertices on each side, matching them, and perfectly matching each remainder. The support is the same, and the ratio for P is no larger, so b is stochastically no larger than b' (the likelihood ratio P/P' is decreasing). Conditional on either b or b', the surviving partial matching is uniform for its edge count; uniform deletion of an unmatched subset preserves this (conditional on the removed set, every remaining partial matching has the same preimage weight). Avoidance of internal pairs is decreasing in edge count, by deleting uniformly chosen edges of a larger uniform partial matching. Hence the event probability is bounded by p_{u+H0}(H0+r). If h=0, b>=1, use the untrimmed 2v-1 vertices; compare to the restriction of a uniform perfect matching on 2(u+H0-1) vertices, with complement size 2M-1. The cross count 2b'-1 has ratio (v-b')(M-b')/[b'(b'+1/2)], again at least the actual ratio, on the same support. This time the bound is p_{u+H0-1}(H0+r-1).

For any a>=0, p_{u+a}(r+a)<=p_u(r): require that the first a designated vertices be paired outside the designated set, condition on their distinct outside partners, and remove these pairs. The remaining uniform matching on 2u vertices must avoid internal pairs among the remaining r designated vertices. This proves Case I, including impossible events.

**Case II: H0+h+r > h+2v.** Put l=H0+r-2v>0. Necessarily b=v, and the preceding terminal run has length at least l with no mark in its last l deletions. The exact conditional probability is

    [binom(M-l,v)/binom(M+h/2+v-1,v)] Pr(L_prev >= l).

If r>=2v, use induction at r-2v and bound the denominator below by binom(u,v). For r<=u, the resulting bound divided by p_u(r) simplifies to

    2^(-2v) U!^2 (2u)!/(u!^2 (2U)!) = prod_{j=U+1}^u (2j-1)/(2j) <= 1.

For r>u the event is impossible. If r<2v, then H0>=2v-r+1. Use the trivial preceding probability bound 1 and bound the denominator below by binom(U+3v-r,v). It suffices to show

    A_r=binom(U+2v-r,v)/binom(U+3v-r,v) <= p_u(r), 0<=r<=min(2v,u).

The consecutive ratio of A_r/p_u(r) is (u+2v-r)(2u-r)/(2(u+v-r)^2) for r<min(2v,u). Its difference from 1 has the sign of r(u-r+2v)-2v^2, increasing on the relevant interval. Thus the maximum of A_r/p_u(r) is at an endpoint. At r=0 it is at most 1; at r=2v<=u use the preceding factorial bound. At r=u<2v, the ratio is binom(2u,u)/(2^u binom(2v,v))<=4^(u-v)/2^u<=1, by successive central binomial ratios at most 4. This finishes the induction. Summation over the vector yields (2) conditional just on u as well. A19's H=1 result is a special case.

## 4. First-return weights and their asymptotics

Fix a nonmountain order-m Dyck state w with first positive bin and last bin of height f>=1, preceding prefix h=(h_1,...,h_z) (z>=1, h_1>=1), H=sum h_i=m-f. Normalize a B-only continuation of length s by the mountain's count (m)_s (all rising factorials without R have unit step). Until the prefix first exhausts, births into the last bin are external deletions in the projected prefix, with indexed multiplicity R(f+1,d) for d such births. Once the prefix exhausts, the chain is a mountain and all future B counts cancel the normalization. With u internal prefix births the first mountain return takes H+2u steps, of normalized weight

    W(u)=C_h(u) R(f+1,H+u)/(m)_(H+2u).                                (3)

Here C_h(u) is (1) summed over target vectors. Write

    alpha_i=sum_{j<i} h_j+h_i/2 >0,  beta_i=(h_i+1)/2 >0,
    delta_i=alpha_i-alpha_(i-1)=(h_(i-1)+h_i)/2 >=0 (i>=2),
    g_i(u)=C_(h_1,...,h_i)(u)/(2^u (alpha_i)_u).

Equation (1) gives a positive scalar convolution:

    g_1(u)=(beta_1)_u/u!,
    g_i(u)=sum_{v=0}^u [(beta_i)_v/v!]
                  [(alpha_(i-1))_(u-v)/(alpha_i)_(u-v)] g_(i-1)(u-v).     (4)

An optional probabilistic representation: choose independent gamma variables Y_1 of shape alpha_1 and Y_i of shape delta_i for i>=2 (zero if delta_i=0), all rate 1, set S_i=sum_{j<=i} Y_j; independently choose Z_i gamma(beta_i,1). Then C_h(u)=2^u E[(sum_i S_i Z_i)^u]/u!. Indeed the generating series of g_i in (4) is (1-x)^(-beta_i) E[G_(i-1)(x X_i)] with X_i~Beta(alpha_(i-1),delta_i), degenerate at one if delta_i=0. The ratios S_(i-1)/S_i are independent beta variables and independent of S_z, by repeated beta-gamma splitting; taking moments gives the formula. This representation is exact, coefficientwise, without assuming convergence of the generating series for the unnormalized moments.

For fixed heights, (4) implies

    g_i(u) ~ c_i u^(gamma_i-1) (log u)^lambda_i, c_i>0.

Start gamma_1=beta_1, lambda_1=0. Put a=gamma_(i-1)-delta_i. If a>0, gamma_i=beta_i+a, lambda_i=lambda_(i-1). If a=0, gamma_i=beta_i, lambda_i=lambda_(i-1)+1. If a<0, gamma_i=beta_i, lambda_i=0. For completeness, the ratio of rising factorials in (4) is asymptotic to Gamma(alpha_i)/Gamma(alpha_(i-1)) * u^(-delta_i) by Stirling, so the second factor sequence is asymptotic to K u^(a-1)(log u)^lambda, and the first to u^(beta_i-1)/Gamma(beta_i). When a>0, split at epsilon u and (1-epsilon)u, use the Riemann sum on the middle, bound the two end ranges by sums of the corresponding powers, then epsilon->0: the constant is K Beta(a,beta_i)/Gamma(beta_i). When a=0, the partial sum of the second factor to epsilon u is asymptotic to K (log u)^(lambda+1)/(lambda+1), by integral comparison. On this range the first factor is asymptotic to u^(beta_i-1)/Gamma(beta_i) up to a factor tending to one as epsilon->0. The remaining convolution is O_epsilon(u^(beta_i-1)(log u)^lambda), including the other endpoint by summing the first factor up to u. When a<0, the second factor is summable; the half with index <=u/2 converges after division by the first factor at u by dominated convergence (bounded ratio there), and the half >u/2 contributes O(u^(a+beta_i-1)(log u)^lambda)=o(u^(beta_i-1)). These proofs also cover beta_i=1/2 and all nonnegative integer lambda.

Equivalently, writing J_i for the set of maximizing indices,

    gamma_i=max_{1<=j<=i} [sum_{l=j}^i beta_l-(alpha_i-alpha_j)],
    lambda_i=|J_i|-1.                                                   (5)

This follows immediately from the three recurrence cases. For i=z and j<z, the expression is (z-j+1-sum_{l=j+1}^{z-1}h_l)/2; for j=z it is (h_z+1)/2. The Dyck property gives f+sum_{l=j+1}^z h_l >= z+1-j for every prefix bin j, with equality precisely when the path returns to height 0 just after that bin. Consequently every expression in (5) is at most delta=(h_z+f)/2, and equality holds exactly at the proper Dyck returns. Thus eta=delta-gamma_z>=0; eta=0 iff there is at least one proper return, and then lambda_z=number of proper returns minus one. For a primitive path eta>0.

The duplication of rising factorials in (3) cancels the scale exactly:

    W(u)=W(0) (alpha_z)_u/(H+f/2)_u g_z(u).

Hence W(u) ~ c u^(-1-eta) (log u)^lambda_z with c>0. In particular W is summable for primitive paths and diverges logarithmically in the nonprimitive case, at a power determined by the number of proper returns.

## 5. Control of unfinished excursions; classification theorem

If after s B steps the prefix is still active, write u internal births and d=s-u births to the final bin, and j=H+u-d>0 remaining prefix mass. Its projected unfinished count is E_h(u,j), because append exactly j unit Ds to complete the excursion. The normalized contribution is

    E_h(u,j) R(f+1,d)/(m)_s
     = W(u) [E_h(u,j)/C_h(u)] Q_j(A),
    A=f+2d, Q_j(A)=(A+j)_j/R(A+1,j).

Skip any zero-count u. For A>=1, Q_1(A)=1, Q decreases in A (each factor (A+j+i)/(A+1+2i) is nonincreasing), and Q_(j+1)(A)/Q_j(A)=(A+2j)/(A+j)<=2. If k=u-d>=0, (2) bounds the probability factor by p_u(k). Since j=H+k, we get

    p_u(k) Q_j(A) <= 2^(H-1) p_u(k) Q_(k+1)(1+2d)
                   = 2^(H-1) (2u+1)/(u+d+1) <= 2^H,

where the equality is factorial cancellation. If k<0, j<H, use probability <=1 and Q_j<=2^(H-1). So the total unfinished mass is bounded by 2^H sum_{(s-H)/2<u<=s} W(u).

Let B_s(w) count actual indexed B-only continuations from w, and r(w) be its number of proper returns to zero (number of primitive Dyck factors minus one). The exact first-return decomposition now gives

    B_s(w)/(m)_s = sum_{H+2u<=s} W(u) + unfinished mass.

For a mountain this ratio is identically 1. For a nonmountain primitive path, eta>0 implies the first sum converges to a positive finite constant and unfinished mass is O(s^(-eta)(log s)^lambda_z). For r(w)>=1, W(u)~c u^(-1)(log u)^(r(w)-1), so its partial sum is asymptotic to (c/r(w))(log s)^r(w) and unfinished mass is O((log s)^(r(w)-1)). This proves the classification

    B_s(w)/(m)_s ~ K(w) (log s)^r(w),   K(w)>0                           (6)

for every fixed nonempty Dyck state, using the convention power zero for primitive states. The exponent is entirely determined by the primitive-factor count; constants depend on the initial state. The proof uses fixed heights throughout and provides no uniformity for initial order growing with s. In particular (6) does not by itself prove a global fixed-luck coefficient asymptotic or P47 unimodality.

## 6. Reproduction and status

[sims/excursions7.py](../sims/excursions7.py) implements (1), the terminal-run DP and independent literal weighted transitions. Its default exhaustive checks include arbitrary zero/nonzero initial bin heights with <=4 bins, individual heights <=3, total initial mass <=6, <=4 internal births: 12,651 target vectors, 8,070 terminal thresholds, 1,125 B-only suffix counts, 41,024 shifted matching inequalities, all PASS. The analytic proofs of (2) and (6) are not inferred from these checks and are not machine-formalized. This reconstructs A19's excursion identities and provides their scalar polynomial aggregation, sharper shifted matching comparison, and exact fixed-state logarithmic asymptotic; the all-order central-coefficient inequality or an effective global cutoff remains the bottleneck for P47.
