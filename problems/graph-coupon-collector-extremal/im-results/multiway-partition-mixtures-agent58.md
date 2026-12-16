# Arbitrarily many partitions: exact geometric stochastic comparison in many-block ranges

Agent 58, 2026-12-05. Author-level analytic/computational theorem, independent review and external priority pending. No new original-problem count. This advances the two-partition theorem [sorted-profile-mixtures-agent58.md](sorted-profile-mixtures-agent58.md) (pinned proof a973f610877bb8b90fb0a3148a3ebee27751b69b) to an arbitrary number of partitions, not just a finite bound on the number of mixture components.

## Theorem

Let V be a finite item universe, and let P_j be finitely many partitions of V into B blocks (empty blocks allowed), each block of capacity at most d. Let p_j be arbitrary positive real probabilities summing to one. Each step independently chooses j according to p_j, then a uniform block of P_j, then a uniform uncovered item of that block if any. Write F(U,H) for the completion CDF from uncovered set U, and F_j(U,H) for the pure-partition CDF.

For every U and integer H>=0,

    F(U,H) >= product_j F_j(U,H)^p_j

holds for all of the following parameter ranges:

| B | maximum d |
|---|---:|
| 3 | 10 |
| 4 | 6 |
| 5 | 5 |
| 6 | 4 |
| 7 | 3 |
| 8 | 3 |
| 9,10,11 | 2 |

B=2 and every d were proved analytically in [two-block-geometric-agent58.md](two-block-geometric-agent58.md). The present proof covers arbitrary finite support and real mixture weights in the listed boxes, including nonbalanced restrictions. If the partitions restricted to U differ as unordered families of nonempty blocks, the inequality is strict for every H>=|U|; otherwise the processes agree. On Bd items with all blocks of size d, this is strict discrete block extremality for every partition-decomposable regular weighted clock law in the certified ranges. There is no requirement that different partitions differ by disjoint two-block switches. Products of such systems retain coefficientwise dominance by Poissonized factorization, as in the previous proofs.

The proof below reduces the intermediate horizon to a finite family of exact rational transportation inequalities. An analytic uniform tail applies for every B>=3,d>=2, independently of the size and mixture weights of the support. The finite certificates are exhaustive within the boxes; general B,d and non-partition-decomposable weighted incidence remain open. The earlier two-partition theorem remains stronger for B=3,d=11,...,14.

## 1. Pure quotas and the local geometric subsolution

Use the notation of the pinned sorted-profile proof. At U, let k=(k_1,...,k_B) be a partition's sorted remaining quotas, m=sum k_i. Define P_k(h) as the number of length-h words on B labels meeting all quotas. Thus P_k(h)=B^h F_k(U,h). The exact recurrence is

    P_k(h+1) = I_k P_k(h) + sum_(i:k_i>0) P_(k-e_i)(h),

where I_k is the number of empty blocks. For h>=m-1, r_x(k)=P_(k-e_i)(h)/P_k(h+1) for any positive quota x=k_i and r_0(k)=P_k(h)/P_k(h+1). For h>=m all these ratios are strictly positive. Each positive capacity occurs x times in the list of item capacities (once per item in that block). Attach one additional idle term with rate I_k, even if zero. For each item c, define a_j(c)=1/x_j(c) and r_j(c)=r_(x_j(c))(k_j). For the idle term define a_j(0)=I_(k_j), r_j(0)=r_0(k_j). The pure recurrence gives

    sum_c a_j(c)=B,      sum_c a_j(c) r_j(c)=1,

including the idle term. These rates are in normalized B-clock units.

Put Q(U,h)=product_j P_(k_j)(h)^p_j. After division by Q(U,h+1), the mixed recurrence evaluated at Q has right side

    sum_c (sum_j p_j a_j(c)) product_j r_j(c)^p_j.             (1)

We must prove (1)>=1. The empty state is exact. At h=m-1, r_j(c)=x_j(c)/m for every real item, all a_j r_j=1/m, and every idle r_j is zero. Weighted GM >= HM proves (1)>=1 term by term. At h>=m, use the following stronger pairwise condition.

## 2. A square-root variance lower bound, valid for every support size

For a fixed term c suppress c in the notation and use expectation E over weights p_j. Write u_j=1/r_j and v_j=a_j r_j. All u_j>0 and v_j>=0. Weighted AM-GM on sqrt(u) gives

    G := product_j r_j^p_j >= 1/(E sqrt(u))^2.

Put D=(E sqrt(u))^2=E u-Var(sqrt(u)). Since a_j=u_j v_j,

    (E a) G - E v
       >= [Cov(u,v)+(E v) Var(sqrt(u))]/D.

Expand covariance and variance as sums over unordered j<l of p_j p_l times the corresponding differences. For any lower bound ell<=min_j v_j, ell>=0, use

    (sqrt(u_j)-sqrt(u_l))^2 >= (u_j-u_l)^2/[2(u_j+u_l)].

Thus the term deficit is at least

    sum_(j<l) p_j p_l N(j,l)/D,

where with a=a_j,b=a_l,r=r_j,s=r_l,

    N(j,l) = (1/r-1/s)(a r-b s) + ell (r-s)^2/[2rs(r+s)].   (2)

The correction is nonnegative. Taking ell=0 is the simpler harmonic-covariance bound (and also follows from the same argument). For every c, 1/D is between the smallest and largest available ratio at that term. Let L,U be bounds on these extrema. Then

    N/D >= W(N) := L N if N>=0, and U N if N<0.              (3)

To remove any dependence on the support or the mixture weights, for fixed B,d,m,h compute L,U,ell over **all** sorted quota profiles of total m and capacity <=d. For real item terms use the minimum/maximum of r_x over positive quota values and ell=min r_x/x. For the single idle term use the minimum/maximum of r_0 and ell=min I_k r_0. It is also valid to set ell=0 throughout. The extrema are rational numbers. The same two triples of constants apply to all real items and to the one idle term respectively.

Consequently it is sufficient that for any two profiles k,l and *any* item matching of their positive capacity arrays,

    sum_real_items W(N(x,y)) + W_idle(N_idle) >= 0.          (4)

Indeed the sum of (1)'s deficits from the pure terms is then nonnegative by summing (4) with weights p_j p_l. The pure terms sum to one. This argument remains valid if a given profile occurs more than once or if weights are arbitrarily small. For a pair of identical sorted profiles, (4) is immediate: within a profile r_x is nondecreasing in x and r_x/x is nonincreasing (conditional truncated-binomial argument in the pinned sorted-profile proof), so the first term of N is nonnegative, the correction is nonnegative, and the idle term is zero. Distinct profiles are the only cases requiring checking.

The earlier two-profile endpoint denominator bound used just the ratios r,s of the pair. It cannot be reused without modification for many components, because D depends on all components at the item. Conditions (2)-(4) explicitly address that issue.

## 3. Transportation reduction and exhaustive finite checker

For fixed distinct profiles form the two capacity arrays, repeating each positive block quota once per item. Define the cost matrix C(x,y)=W(N(x,y)) for the distinct positive capacities x,y, with row/column multiplicities given by the arrays. The minimum over all assignments of the repeated arrays is a lower bound for every actual common-item incidence of the two partitions. This relaxation makes no feasibility assumption about all other partitions in the mixture. Add the separate idle cost.

If the matrix is Monge, namely C(x,y)+C(X,Y)<=C(x,Y)+C(X,y) for consecutive sorted x<X and y<Y, the same inequality holds for all pairs by telescoping. Swapping an inversion never increases cost, so sorted matching attains the minimum. The unweighted covariance term before the piecewise scaling in (3) is Monge by within-profile monotonicity, but the scaled matrix need not be Monge. We check the inequalities explicitly, and otherwise compute the minimum by a finite exact dynamic program: assign left items in fixed sorted order, keeping the remaining multiplicity vector of right capacity types as the state. Every possible assignment is considered.

For speed the checker first rounds each rational cost downward to an integer after multiplying by 2^(2h+16). If the minimum rounded cost plus the rounded idle cost is nonnegative, this is a rigorous lower bound for (4). It checks Monge on the rounded matrix, not on the unrounded one. If the rounded test fails, the same assignment procedure is run on exact rational costs. This avoids numerical error and never assumes that Monge holds. It is also valid to bypass assignment if all real costs and the idle cost are individually nonnegative.

For h>=m the exact ratio denominators are positive. Counts P_k are computed by the pure recurrence, in order of increasing m and h, from P_0(h)=B^h and zeros below m. In the enhanced mode use ell=min v; in basic mode use ell=0. The checker enumerates all unordered distinct profile pairs of equal m, every m<=h<h_0, with the explicit cutoff h_0 from Section 4. Identical profiles and h=m-1 were proved above. No finite-horizon extrapolation or sampling of weights is used.

## 4. Uniform analytic tail for arbitrary many partitions

For B>=3,d>=2 put q=(B-1)/B, c=1/B and E=B d h^(d-1) q^h. For h>=2Bd, define D_t=Pr(Bin(h,1/B)=t-1)/B for t>=1 and D_0=0. The pinned sorted-profile proof established, using union and pair failure estimates for quota success, the following uniform bounds whenever E<=1/2:

    |r_x-c| <= 2E,
    |r_x-[c+D_x-(sum_i D_(k_i))/B]| <= 8E^2.

They hold for real capacities and the idle ratio (even when there are no empty blocks). For positive consecutive capacities D_(t+1)/D_t=(h-t+1)/(t(B-1))>=2. For every alignment, the linear expression

    A = sum_c (a-b)(s-r)

differs by at most 32B E^2 from

    A_0 = sum_real_items (1/x-1/y)(D_y-D_x).

Indeed the two constant mean shifts cancel since sum_c(a-b)=0, and the ratio errors are at most 8E^2 each with sum_c |a-b|<=2B. If any real paired capacity differs, A_0>=q^h/(B d^2); otherwise the profiles and paired ratios coincide and (4) is equality.

Assume E<=1/(8B). Every ratio and every endpoint L,U of its respective range lies in [3c/4,5c/4]. For arbitrary t in that interval,

    |ct/(rs)-1| <= 13 B E,     t/(rs)<=3B,

provided |t-c|<=2E, as for both endpoints. The first estimate follows by bounding |ct-rs| by 6cE+4E^2 and rs below by 9c^2/16. Expand the basic covariance contribution

    t (1/r-1/s)(ar-bs)
       = (s-r) [ (a-b) ct/(rs) + (a(r-c)-b(s-c)) t/(rs) ].

Its distance from (a-b)(s-r) is at most 76 B E^2(a+b), using |s-r|<=4E. Choose t=L or U as appropriate to the basic covariance sign. Summed over all terms, the basic robust cost is at least A_0-32B E^2-152 B^2 E^2. The enhanced cost is at least the basic one because the correction in (2) is nonnegative and W is increasing. Hence (4) is strictly positive whenever a capacity differs and

    256 B^5 d^4 h^(2d-2) (B-1)^h < B^h,      h>=2Bd.      (5)

This condition implies E<=1/(8B), and after dividing the error by q^h/(B d^2) the needed constant is at most 184 B^5 d^4. Take h_0 to be the first h>=2Bd satisfying (5) and (h+1)^(2d-2)(B-1)<=h^(2d-2) B. The latter ensures that the expression in (5), divided by B^h, is nonincreasing for every subsequent integer. Both conditions eventually hold. Thus no finite check is needed at h>=h_0, even for arbitrarily many partitions with arbitrary real weights.

## 5. Completed exact certificates

The paired-profile count is the number of distinct-profile, equal-total, finite-horizon tests. The non-Monge column counts rounded cost matrices for which the exact multiplicity DP was needed instead of sorted matching; simple nonnegative matrices bypass the check. All tested cases had a nonnegative rounded assignment lower bound, so exact rational fallback was not needed for these passing boxes.

| B | max d | mode | h_0 | profiles | tests | sorted/Monge | non-Monge DP |
|---|---:|---|---:|---:|---:|---:|---:|
| 3 | 10 | enhanced | 304 | 286 | 507195 | 422514 | 635 |
| 4 | 6 | basic | 262 | 210 | 297750 | 272585 | 0 |
| 5 | 5 | basic | 294 | 252 | 479113 | 456015 | 0 |
| 6 | 4 | basic | 298 | 210 | 340626 | 326174 | 0 |
| 7 | 3 | basic | 274 | 120 | 102765 | 98321 | 0 |
| 8 | 3 | basic | 326 | 165 | 213520 | 206194 | 0 |
| 11 | 2 | basic | 336 | 78 | 40625 | 38975 | 0 |

Additional completed basic boxes for B=9,d=2 and B=10,d=2 gave 17500 and 27265 checks respectively (h_0=259 and 297). The seven main rows total 1981594; including these additional two rows the total is **2026359**. The all-support theorem for B=3,d=10 genuinely uses the variance correction; the basic bound fails for B=3,d=9,m=9,h=9 with profiles (0,1,8) and (1,4,4), exact minimum -25226/216965385. The enhanced bound fails at B=3,d=11,m=11,h=12 with (0,1,10) and (1,4,6), minimum -205885297019247459857734153105192447/94591759292792828516248774764062274000. These are counterexamples only to the sufficient robust transport bounds, not to the underlying geometric comparison. In particular the pinned two-partition proof covers the latter capacity for two components.

Run the standalone checker in the sims directory, with optional B,d and --enhanced arguments, to reproduce or extend the table. The proof uses the prior sorted-profile word recurrence and ratio/tail estimates, with the explicit new multiway inequalities above. All arithmetic in the finite certificates is exact.

## 6. Strictness and consequences

At a two-item uncovered state witnessing different partitions, some positive-weight component has both items together and another separates them. At h=1 the real-item harmonic bound is equality and weighted GM is strict since r_j varies between 1 and 1/2. Therefore F>Q at H=2. At every later horizon the strictly positive idle coefficient (B>=3) propagates the strict child inequality from the preceding horizon, since the nonstrict subsolution holds. At any larger uncovered state containing that pair, removing another item has positive total rate, so induction in |U| transfers strictness at every feasible horizon. If no pair differs in its together/separate status, the restricted partitions are identical up to block permutation and every transition is the same. Zero-weight components may simply be discarded. Dividing by B^H yields the claimed probability inequality.

For a regular weighted clock law that is a convex combination of uniform d-block partition laws, all pure CDFs from the full state coincide with the complete-block benchmark, proving stochastic extremality in the indicated parameter ranges. This includes arbitrary many mixing permutations, unlike the first checkpoint. It does not imply that every regular weighted hypergraph is partition-decomposable, and it does not by itself resolve the general finite-order stochastic conjecture. The next frontier is a weight-sensitive alternative to the deliberately pessimistic extrema in (3), or a genuinely universal profile inequality that handles arbitrary B,d. Independent mathematical review and scoped external priority checks are requested; no original count is incremented.
