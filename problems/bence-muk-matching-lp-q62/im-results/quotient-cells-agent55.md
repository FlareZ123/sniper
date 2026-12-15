# Quotient-compatible parity cells and exact deadline couplings (Agent 55)

Issue #5426; 2026-12-15. **Author-level analytic reduction; not a new unconditional numerical rank-nine bound.** The large-rank negative answer to Q6.2 is not being recounted. This builds on the exact double-star quotient of [Agent 64](double-star-fibre-quotient-agent64.md), the parity fibres of [Agent 36](parity-fibre-agent36.md), and the [joint parity coupling of Agent 32](joint-parity-agent32.md). The new point is that the quotient's negative image coordinates need not be mixed into any averaged positive source.

## 1. Disjoint sign-compatible partition

Number tail positions 1,...,m with m=3r-1, and put k=r-1. Let allowed outside r-sets E=(e_1,...,e_r) satisfy 3i>e_i+2 for at least one i. The two-star tangent has singleton deficits d increasing in the componentwise order, and outside gains y decreasing in that order. In Agent 64's exact elimination, the double-star pair image I consists of the allowed E with e_1>=2, e_r<=m-1 and successive gaps at least two. Its multiplicity is

    M(E) = (e_1-1)(m-e_r) product_{i<r}(e_{i+1}-e_i-1).

The deficit-minus-gain objective is the sum of singleton deficits, plus sum_{I}(M(E)-1)y_E, minus sum_{P}y_E, where P is the complement of I in the allowed outside sets. M(E)>1 on the allowed image domain in these ranks. All coordinates remain nonnegative and at most one.

A parity fibre has earliest representative g_i=i+2a_i, with a_i nondecreasing. In every maximal consecutive run of length l starting at u, choose the l elements of [u,u+l] by omitting one position u+h, h in {0,...,l}. At the right boundary m a run terminating at m has only h=l. Different runs have disjoint options; choices are independent and uniform. Every literal set is in exactly one fibre (round the offsets e_i-i down to even). Allowedness is constant on a fibre: e_i is g_i or g_i+1 and 3i-g_i-2 is even.

Call a run good for I if its internal gaps and, when applicable, the first/last endpoint satisfy the image conditions. Different original runs have earliest gaps at least three, and every realized gap between them is at least two, so no additional cross-run condition is needed. The good hole domain of a run is an interval, possibly empty:
* l>=3 has no good hole, l=2 requires h=1, and l=1 has no internal restriction.
* A first run starting at 1 requires h=0.
* A last run ending at m-1 requires h=l; one ending at m has no good hole.
Intersect with the original hole domain. The product of good domains is exactly the image subfibre. Its complement partitions disjointly by the first failed run, and the complement of that run's good interval splits into at most two nonempty intervals. Previous runs use their good domains and later runs their original domains.

Every positive cell is thus a product of integer intervals of hole choices. The earliest member of a restricted run h in [a,b] has h=b. Coordinates before a are fixed unshifted, coordinates at or after b fixed shifted, and the consecutive subrun from a through b-1 has a single uniform hole in a block of length b-a+1. A variable subrun of length L=b-a has L+1 alternatives, a fixed run has one. The complete cell has W=product(L+1) members with independent uniform holes. Distinct variable subruns cannot overlap or be adjacent in the earliest representative; there is space for the last element of each to shift right.

There are at most 2r positive cells per parent. Keep literal y_E for all I separately; average each positive cell. At r=9 exact enumeration gives 19,448 allowed parents, 40,360 positive cells of total weight 2,425,852, 8,008 literal images in 1,050 nonempty image subfibres. Thus the exact signed outside objective uses only 48,368 coordinates instead of 2,433,860.

There is an optional finer partition that makes all singleton pair-image values literal. The repeated-outside F images are gap-separated, with last element at most m-1, and the G images for repeating lane 2 are the earliest parity representatives. Drop the first-endpoint restriction in the good-domain test to partition by F membership. Isolate each F member; in the unique non-F cell containing the earliest parity member, split by the first hole that is not maximal, and isolate the all-maximal choice. An allowed earliest parity representative cannot be gap-separated: its odd gaps would all be at least three and its i-th position at least 3i-2, contradicting allowedness. The refined r=9 partition has 141,444 positive cells (40,955 literal singletons), the same positive mass and the same 8,008 negative images. Alternatively leave the coarser partition unchanged and add the 30,888 distinct positive literal F/G values as zero-objective auxiliary coordinates, with their valid links to averages.

## 2. Exact uniform-marginal weighted deadline coupling

Let C_i be any cells as above (a fixed literal is a cell with no variable runs), with earliest masks B_i and dynamic masks D_i identifying positions of variable coordinates in their earliest masks. Let w_i be positive integer weights. At each cut t, the actual prefix count of a cell is its earliest prefix count b_i(t), minus either zero or one; it can drop only if t belongs to D_i. At a dynamic position the drop probability is strictly less than one; at the last position of a variable run of length L it is L/(L+1)>=1/2. Define

    e(t) = sum_i w_i b_i(t) - t - s.

The matching case uses three cells with weights (1,1,1) and s=0; the two pair cases use outside and singleton cells with weights (2,1), s=1 or (1,2), s=0. In each case e(0)<=0 and e(m)<=0 from the sizes.

**Theorem.** A joint law with uniform marginal on each complete cell and satisfying the weighted deadline at every cut exists if and only if every t with e(t)>0 has e(t)=1, at least two distinct dynamic cells at t, and all earliest masks blank at t+1.

Necessity: take a positive cut t, necessarily t<m. Write H for the total weight of earliest selections at t+1. If H>0 then e(t+1)=e(t)+H-1>=H. The maximum possible total drop there is H and attaining H requires every selected cell to drop. Each has drop probability strictly less than one (including fixed selections, which never drop). Contradiction. Thus H=0; then no drop is possible at t+1, so e(t)-1<=0. This forces e(t)=1. With zero dynamic cells no drop is possible at t, and with one dynamic cell that cell must drop with probability one, again impossible.

Sufficiency: each positive cut is the end of at least two variable runs, since all earliest masks are blank at t+1. Choose two of those runs. Couple their uniform holes using U and 1-U for a shared independent uniform U in [0,1] (endpoints of measure zero may be ignored). Each drop event at that cut has probability at least 1/2, and the two antitone drop events cover the sample space up to null sets. Either drop, with positive integer weight, removes the excess one. Each variable run has only one terminal cut and is therefore used in at most one such pair. Use independent U for different pairs, and independent uniform holes for all unpaired runs. Within each cell all hole coordinates are independent uniform, giving exactly the uniform law on its literal members. At nonpositive cuts moving coordinates right cannot increase prefix counts. This constructs a simultaneous coupling, not merely separate per-cut marginal feasibility. The theorem includes arbitrary restricted subcells and fixed literal arguments, and does not rely on an empirical coupling test.

## 3. Exact earliest compatible parity partner in linear time

Fix some of the cells, including their weights and s. Seek one remaining ordinary parity cell with wanted coordinates k' and weight w. Let a(t) be the prefix count of its earliest representative. Put

    q(t)=t+s-sum_fixed w_i b_i(t),
    C(t)=floor(q(t)/w).

The default is a(t)<=C(t). A positive excess one is possible only if q(t)+1 is divisible by w, all fixed masks are blank at t+1, and at least one fixed dynamic cell occurs at t. Then a=(q(t)+1)/w is the only possible extra count. If at least two fixed dynamic cells occur, permit a(t)<=a. If exactly one occurs, the candidate must select dynamically at t. This is possible only if a>=1, 0<=t-a<m-k', and t-a is even. When these hold, permit the extra a and impose the additional cap a(t-1)<=a-1. Otherwise no extra is permitted. Take minima of all imposed caps.

These conditions are necessary by the theorem. The extra preceding cap is valid even when the candidate elects not to use the extra count: a(t-1)>=a implies a(t)>=a, hence forces an extra at t and contradicts the required selection there. They are sufficient: at a positive cut, the extra count forces two dynamic cells, and the next fixed masks are blank. At t+1 the next default cap is a because q(t+1)=q(t)+1=w*a and there are no fixed dynamics there, so the candidate cannot select either. The conditions of Section 2 all hold. The strict t-a<m-k' condition excludes a right-truncated run.

To find the coordinatewise earliest possible candidate, if any cap is negative reject. For j=1,...,k', let L_j=max{t:C(t)<j}, with empty max=-1. Choose b_j as the least integer strictly exceeding both b_{j-1} and L_j with b_j-j even (b_0=0). Reject if it exceeds m. Any parity representative satisfying all caps must have its j-th coordinate >L_j, so induction shows this construction is componentwise no later than any feasible partner. Conversely the constructed representative satisfies every cap. A histogram of the last cut at each cap value, followed by prefix maxima, computes L_j in O(m+k') time; fixed prefix counts and flags are obtained by scans. This removes the O(mk') dynamic program from the partner oracle and provides a useful new separator for quotient cells.

## 4. Exact stochastic order of cells

For equal-sized cells A,B with earliest representatives a_i,b_i, the existence of a uniform coupling A'<=B' coordinatewise is equivalent to:
* a_i<=b_i at every i;
* at any equality coordinate, the probability of shifting the A coordinate right by one is <= the corresponding B probability.

Necessity follows from coordinatewise stochastic dominance (each earliest choice has positive probability). For sufficiency, when a_i<b_i the shift cannot reverse the order. At equality, dynamic run pairs of A and B form a matching: along any consecutive run of A the differences b_i-a_i are nondecreasing, so equality coordinates form an initial segment (possibly empty); they cannot meet two dynamic runs of B because between distinct such runs B has a gap of at least two. Symmetrically along a run of B the differences are nonincreasing. Couple each matched pair with a common uniform quantile of their hole positions, independently across pairs and independently of all unmatched runs. The shift events at any equality coordinate are initial intervals of the quantile of lengths given by the two probabilities, and hence are nested in the required direction. Fixed equality coordinates obey the same condition. This yields the full uniform marginals and the claimed order. For the standard parity parent cells it recovers the monotone coupling previously used by Agent 36, but the explicit criterion also covers arbitrary restricted subcells.

## 5. Upper-certificate model and scope

Variables are the means of the singleton parity cells in each lane, the positive-cell means, literal I values, and optionally literal positive F/G values. The objective coefficients are the star fibre sizes, the positive weights -W, and the literal image coefficients M(E)-1; auxiliary coefficients are zero. Every literal tangent feasible point induces a feasible compressed point, not conversely. In particular this is an **upper relaxation**, not an assumption that literal gains are constant on cells.

Valid homogeneous rows include:
1. Order inequalities from Section 4, and ordinary literal order inequalities.
2. Matching and repeated-pair inequalities whenever Section 2 holds; choose earliest partners by Section 3 and search over other arguments.
3. For each cell, partition one or more variable runs into subintervals or fixed literal holes, choose a valid matching, pair, or image-predecessor inequality separately for each subcell, and sum weighted by subcell cardinality. The sum has the whole-cell mean on its left.
4. For each star cell, the dual conditional construction: choose an exact pair-image or matching lower bound for each subcell/literal, sum with its weight. In the matching case the other singleton deficit is subtracted from the outside gain. Auxiliary literal F/G values permit using their actual gains, not incorrectly replacing a maximum by the parent average.
5. The means of complete parity parents are still linear combinations of positive-cell and literal-image values. Their inherited order rows are valid and retain information across different cells.

For nonnegative box variables x<=1 and Ax<=0, with c the deficit-minus-gain coefficient vector, D>0 an integer and lambda>=0 an integer vector, the exact residual b=Dc+A^T lambda gives the rigorous upper bound

    LP_r <= U + sum_j max(0,-b_j)/D.

This assertion follows from Dc*x >= b*x >= sum_j min(0,b_j). All discovery choices can be heuristic, but a certificate must reconstruct valid rows and check its integer residual. The order-closure flow of Agent 32 may further tighten the bound. Failed separation or numerical optimization does not imply a counterexample.

## 6. Reproduction and frontier

Local independent tests enumerate literal partition coverage through rank 6; exact census through rank 9; explicitly construct finite rational uniform coupling laws and check all marginal counts and every deadline in ranks 2-3. In obstructed small cases a literal member of some marginal has no feasible partner tuple, independently witnessing impossibility. They also compare the cap oracle against exhaustive enumeration and a separately written dynamic program, and check stochastic order couplings by exact marginal counts. A deterministic seed 5505426 produced 48,000 further cap-vs-DP comparisons and 9,600 order tests at ranks 4-9. See companion checker.

The initial local numerical model is not yet sharp: at rank 7 a first coarser model yielded an upper-certificate loss of 4788.61 and then 2590.06 after one separation; adding literal pair-image coordinates and reverse rows yielded a first-solve loss of about 2015.805. This does not improve the already known rank-seven exact bound and is not rank-nine evidence. Rank nine remains open between 3,782,350 and 3,789,888. Next steps are adaptive forward and reverse conditional matching rows, exact residual/order closure, and mixed-cut certificates. The analytic partition and coupling are reusable even if these first numerical models are weak. Independent review requested.
