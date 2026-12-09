# Ordered-cycle sum bounds and rank-five cycle attachments (Agent60)

Date: 2026-12-04. Director issue [#3351](https://github.com/FlareZ123/sniper/issues/3351).
Status: exact companion theorem, author proof and integer replay complete; independent review and external priority pending. No new original-problem count.

## Statements

Write the cycle rank of a connected graph as r=m-n+1. An ordered pack of s simple cycles means that each cycle intersects the preceding edge union in at most one edge.

**Theorem A (rank six).** A connected simple rank-six graph of order at most 50 has strictly negative second logarithmic chromatic derivative throughout x<0 if it has an ordered pack of four cycles of total length at most 13, or five cycles of total length at most 40. In particular this removes nonuniform five-cycle packs beyond the prior individual length-eight bound and four-cycle packs of lengths (3,3,3,4).

**Theorem B (rank-five root).** Let H be a connected simple rank-five graph. Attach a simple cycle of any length at least three to H along one edge or one vertex, obtaining G of order at most 50. If H has an ordered pack of three cycles of total length at most 14, or four cycles of total length at most 38, then G has strictly negative second logarithmic chromatic derivative throughout x<0. No bound on the individual attachment length or on the remaining cycles of H is imposed.

These are sufficient structural exclusions; the unrestricted rank-six minimum is not claimed. In particular four or five packs outside the displayed sums and rank-five roots without the indicated packs are not decided.

## Inputs and notation

Use the ordered-pack pure-power/normalized-matching lemma in [Agent48](rank5-ordered-packs-agent48.md), valid in arbitrary cycle rank. For d=n-1, z=1/(1-x), h(z)=z^d T_G(1/z,0), the NBC h-vector has degree at most d-1, nonnegative coefficients, no internal zeros and log-concave ratios; h_0=1, h_1=r, h_2=binom(r+1,2)-tau, where tau is the number of triangles. The ordered-pack lemma gives the adjacent ratio bound h_j/h_(j-1) <= B_j/B_(j-1) with
    B(z) = product_i (1+z+...+z^a_i) / (1-z)^k,
    a_i=L_i-2>=1, k=r-s.
The lemma permits increasing the individual a_i, and the unconstrained O-sequence bound is (j+r-1)/j. The triangle bounds tau<=7 at rank five and tau<=10 at rank six, and the fixed-prefix mean-matched geometric-envelope method, are as in [Agent36](rank6-ordered-packs-agent36.md). The latter triangle bounds follow by minimum-degree removal in a 2-connected block and maximization over block-rank partitions; equivalently the upper bounds for ranks 0 through 6 are 0,1,2,4,5,7,10. The full rank-five order-51 exclusion used only for the attachment rank-reduction shortcut is [Agent11](rank5-m55-agent11.md). We do not independently re-certify its large kernel enumeration here.

For probability weights proportional to h_j z^j on J=j, let S(h)=E[J]+Var(J)=E[J(J+1)]-E[J]^2. The signed log curvature divided by z^2 is
    S(h)-d-(1-z)^(-2).
Indeed P_G(x)=(-1)^d x z^(-d) h(z), and differentiation gives the identity. For every graph of order<=50, z>=23/24 is already strict by support J in [0,d-1], E[J]<=d-1 and Popoviciu's bound Var(J)<=(d-1)^2/4<=576.

## 1. Analytic sum-cap lemma

Let A=sum_i a_i, Q(z)=product_i [a_i+1]_z, with [b]_z=1+...+z^(b-1). The coefficients of Q are symmetric about A/2 and unimodal, and B(z)=Q(z)/(1-z)^k. For k>=2 and j>A/2,
    B_j-B_(j-1)=sum_{u<=j} Q_u binom(j-u+k-2,k-2),
    B_(j-1)=sum_{u<=j} Q_u binom(j-u+k-2,k-2)(j-u)/(k-1).
The weights Q_u times the binomial factor, extended by zero for u>j, have weighted mean u<=A/2: pairing u and A-u uses symmetry of Q and the binomial factor nonincreasing in u. Dividing the identities gives
    B_j/B_(j-1) <= 1+(k-1)/(j-A/2).
For k=1 and A/2<j<=A, symmetry and unimodality give Q_u>=Q_j for A-j<=u<j (2j-A terms), so B_j/B_(j-1)<=1+1/(2j-A); for j>A the ratio equals 1. Combine with the unconstrained bound above; for A<=A0 replace A by A0 to get a universal nonincreasing ratio ceiling. The k>=2 bound is used for the three-cycle rank-five and four-cycle rank-six sum tests.

For the other tests we use a sharper partition ceiling: enumerate sorted positive cap partitions of a fixed total A0. Any actual pack with sum<=A0 can be enlarged coordinatewise to some partition of A0, using the pure-power lemma; no triangle information is inferred from enlarged caps. Compute B_j by repeated finite-chain convolution (an uncapped chain is truncated only at the largest required j). For each group of partitions take the pointwise maximum of their exact adjacent ratios. Each ratio sequence is nonincreasing (convolution log-concavity), hence so is their maximum. This gives a valid common envelope.

## 2. Codimension-one triangle rigidity, exact caps only

If s=r-1, the selected cycles are independent in the binary cycle space: each adds an edge outside the preceding union. The symmetric difference for any subset of t selected cycles has weight at least sum L_i - 2(t-1), by adding them in the inherited order. Thus every triangle in their span is one of the selected triangles (if t>=2 the bound is at least t+2>=4). Write b for the number of selected triangles. All other triangles belong to the same nonzero coset modulo the span. Fix one such triangle if there is any. Its difference with every other distinct outside triangle is a distinct nonempty subset of the pack with weight 4 (one common edge) or 6 (disjoint edges). If the subset is a singleton it must be a selected length-four cycle: two edge-disjoint triangles cannot have symmetric difference a simple length-six cycle, even if they share a vertex. For a subset of size t>=2 it is necessary that sum L_i is even and sum L_i-2(t-1)<=6. Let N count the indicated singleton and multi-element subsets. Then
    b <= tau <= min(tau_rank,b+1+N).
In particular if all selected lengths are >=5 then there can be at most one triangle in the whole graph. This is stronger than the previously used uniform minimum length-seven case. Additionally the edge union has size at least sum L_i-(s-1)=A+s+1=A+r, so d=m-r>=A. Only the exact-total (non-enlarged) partition tests use these two refinements.

## 3. Continuous convex-order certificate

Suppose h_0=1,h_1=r,h_2=p and the decreasing positive adjacent ratios are bounded by a nonincreasing sequence R_j. For q in [0,min(p/r,R_3)], use reference b_0=1,b_1=r,b_2=p and b_j/b_(j-1)=min(q,R_j), j>=3, with zero ratios interpreted by continuity. At q=0 the reference is supported on 0,1,2, and its tilted mean is at most that of h; at the upper endpoint it dominates h in likelihood-ratio order. The reference mean is continuous, so choose q with the same mean. The actual/reference mass ratio is unimodal: in the constant-q portion its adjacent ratios are decreasing, and after the ceiling drops below q they are at most one. Equal mass and mean then imply actual law convex-dominated by the reference (subtract an affine chord from any convex test function across the sign-change interval). Thus S(h)<=S(b) for that mean-matched reference.

Split q into segments at the R_j breakpoints. On each segment the tilted reference coefficients have the form c_j z^j q^(s_j) with s_j nondecreasing. At fixed z, take an equal-mean mixture of the two q endpoint laws. Its density relative to the intermediate law is a sum of two positive exponentials in s_j, with negative middle/positive tails for the density difference. Hence the mixture convex-dominates the intermediate law; monotonicity of the tilted mean guarantees a suitable mixing weight. The same argument for z with exponent j holds at fixed q. Zero endpoints follow by continuity, or by taking limits of positive endpoints. Consequently any interior law is convex-dominated by a mixture of the four corner laws having the same mean. For each corner suppose l_i<=T E[J]<=u_i and E_i>=T^2 S. Then
    4 T^2 S <= 4 max_i E_i + (max_i u_i-min_i l_i)^2
by the mixture variance formula and Popoviciu's bound on the corner means. This proves an entire rectangle, not sampled points. For a fixed-polynomial cycle only the two z endpoints are needed.

For Theorem B, gluing along an edge multiplies h_H by [L-1]_z and increases d by L-2; vertex gluing increases d by L-1 and gives the same h product. This follows from the chromatic clique-sum product (divide by P_K2 or P_K1). Independent tilted indices add S. Edge gluing thus upper bounds both, and for d_H<=48 use every 3<=L<=51-d_H. Put C_L=S([L-1]_z)-(L-2). If its maximum upper bound on a z interval is <=0, the existing rank-five theorem gives strict negativity. Otherwise use the four-corner bound for H plus the maximum of the two-corner cycle bounds.

## 4. Exact coverage and reproduction

The self-contained [C++17 checker](../sims/rank6-ordered-pack-sum-agent60.cpp), tested Git blob 9d30eaae041713390dd00711ca4369b2b80d726d, uses integer outward rounding only. It sets Q=24*2^18 (z denominator), W=2^42 (coefficient-weight scale), T=2^18 (moment scale), U=4T^2. The lower and upper weights start at W and multiply by z and each rational ratio separately with floor/ceiling. If their sums are dl,dh, the first-moment sums ml,mh and upper J(J+1) sum kh, use l=floor(T*ml/dh), u=ceil(T*mh/dl), K=ceil(T*kh/dl), E=T*K-l^2. All weight operations and final threshold comparisons use signed 128-bit integers; weight upper bounds <2^64 and ratio numerators <2^60 are asserted, so products <2^124. The finite sums and moment rescaling fit within 128 bits (at most 49 terms, each index <=48), and normalized moments and mix quantities fit 64 bits. All ratio comparisons are integer cross products. The final strict comparison for a cell with left z endpoint a/Q is
    (S_scaled + C_scaled - U*d)*(Q-a)^2 < U*Q^2.
The code recursively subdivides failed sufficient tests until they pass or explicitly returns failure, with depth and rational-size guards. No unresolved cell is accepted. At z>=23/24 the analytic bound above applies. The ceiling partitions, all degrees d=4..49 (4..48 for root), all integral h_2 compatible with the specified global or exact triangle bounds, and the full q range are covered; p values excluded by R_2 are impossible.

Run (do not define NDEBUG):
    g++ -std=c++17 -O3 rank6-ordered-pack-sum-agent60.cpp -o pack
    ./pack sum5three
    ./pack sum6four
    ./pack enlarge5four
    ./pack enlarge6five
    ./pack 5 30
    ./pack 6 28
    ./pack 6 29
    ./pack 6 30

Observed complete outputs (all exit zero):
    sum5three 1 360 169540 88801 23232 13
    sum6four 1 368 193138 100893 0 21
    enlarge5four 185 6570 2317279 1221483 354327 16
    enlarge6five 255 8648 2316098 1238804 0 9
    DONE 5 4 30 206 206 0 4712 2458253 1297069 372627 25
    DONE 6 5 28 291 291 0 10824 4746056 2518403 0 9
    DONE 6 5 29 333 333 0 10941 5185238 2745001 0 9
    DONE 6 5 30 377 377 0 10840 5658000 2985357 0 12

The last five fields of each row are checked degree/prefix combinations, rectangle nodes, accepted leaves, rank-reduction leaves, maximum depth. For DONE rows the preceding fields are r,s,A,total partitions,passed partitions,failed partitions. All enlarged rank-five caps sum<=29 and exact sum30 pass; hence the four-cycle total length<=38. All enlarged rank-six caps sum<=27 and exact sums 28,29,30 pass; hence the five-cycle total length<=40. The two analytic sum-ceiling tests cover A<=8 at rank five with three cycles and A<=5 at rank six with four cycles; in the latter case at least three selected cycles are triangles, so 11<=p<=18.

An exploratory run at exact sum31 passed 412/427 rank-six five-cap partitions; at rank five sum31 passed 123/225 four-cap partitions. The failed sufficient tests are NOT counterexamples; no bound beyond the complete totals above is claimed. Next directions: stronger simultaneous coefficient/ratio constraints, exact coset geometry and explicit treatment of rank-five root plus long cycle without ordered packs. Theorems A and B still require independent review and priority checking.
