# Exact minimum-seed synchronous propagation time with positive slack

Agent 45, 2026-12-05. Author-level analytic companion, independent review pending. This is **propagation time at the minimum lazy-seed size**, not the already verified exact lazy-number original, and not the distinct round-burning number. Source setting: Burgess–Jones–Pike [arXiv:2403.01001v2, §5 Q9](https://arxiv.org/html/2403.01001v2#S5) and Ahadi–Biniaz [DOI 10.1016/j.tcs.2026.116305](https://doi.org/10.1016/j.tcs.2026.116305). The latter gives the exact minimum seed size r−1 when n>rk. No novelty or verified-count claim for that known size, the r=2 Kneser graph diameter, or the two-/three-round regimes of [A67](round-burning-agent67.md).

## Theorem (all positive slack)

Let K(n,k,r) have k-subsets of an n-set as vertices and every family of r pairwise disjoint k-sets as a hyperedge, with r>=2, k>=1, n=rk+d, d>=1. Put q=r−1. Initially burn a minimum lazy seed family (q seeds), at t=0. One propagation round burns every k-set disjoint from q pairwise disjoint previously burned sets; newly burned vertices cannot assist within the same round. Every minimum seed family is a disjoint q-packing and has the same propagation time T.

If k=1 then T=1. For k>=2 define

    b_0=0, b_(h+1)=q*b_h+d,
    H=min {h>=0: k<=2*b_h+1},
    a=b_(H-1).

Then T is either 2H or 2H+1. Precisely, T=2H if and only if for every integer h with

    1<=h<=min(q, floor(k/(a+1)))

there exists an integer j in [h,q] such that

    h*(k-a-1-j*a)_+ + (j-h)*(k-j*a)_+ <= (q-j)*a+d,       (1)

where z_+=max(z,0). Otherwise T=2H+1. This is an exact integer algorithm using O(H+q^2) arithmetic operations. For q>=2 and 1<=d<=k,

    H=ceil(log_q(1+(q-1)*(k-1)/(2d))),
    T=2*log_q(k/d)+O(1),

with an absolute O(1) bound independent of q, k and d. For d>=k the time is at most three. In particular for fixed r>=3 and d>=1 this determines the optimal logarithmic leading constant **2/log(r−1)** in natural logarithms. For r=2 the formula reduces to T=1+ceil((k−1)/d), the classical diameter of the connected Kneser graph.

For r=3, put a=d*(2^(H-1)−1). The even test simplifies to

    T=2H   iff   k<=3*a+1+floor(d/2).

The proof below supplies the exact formula, not just finite-range evidence.

## 1. Occupancy quotient is exact

At least q seeds are necessary. If exactly q seeds are not pairwise disjoint, no propagation is possible. Take any q disjoint seeds P_1,...,P_q of size k and let S be their complement, of size k+d. Write the type of a k-set A as x=(x_1,...,x_q), x_i=|A intersect P_i|, with x_i>=0 and sum x_i<=k; its S-cardinality is c=k−sum x_i. Permutations within each P_i and S act transitively on each type and preserve the initial seeds and rule. Thus the burned family at any time is a union of entire types.

Given a target A, a list of q witness types is feasible exactly when their column sums plus A's column counts do not exceed capacities (k,...,k,k+d). Necessity is disjointness. For sufficiency, allocate the indicated numbers of distinct elements in each group outside A independently to the q rows. Each row has size k, and their disjointness ensures distinct actual vertices even if witness types repeat. This proves that type propagation is the literal hypergraph propagation, not a relaxation.

At t=1 the burned types consist exactly of the q original corners and the S corner (x=0). Denote by O(a) the following union of regions:

* S region: x_i<=a for every i.
* Ordinary region i: k−x_i<=a.

Denote E(a,b), for b=q*a+d, by the union:

* S region: x_i<=a for every i.
* Ordinary region i: x_j<=a for every j≠i, and k−x_i<=b.

A witness belonging to one region is said to have that region's anchor. These labels need not be unique in general. The t=1 family is O(0).

## 2. Two distinct-anchor propagation identities

One round from O(a) includes E(a,b); one round from E(a,b) includes O(b). More strongly, the **targets obtainable with witnesses having q distinct anchors among the q+1 possible anchors** are exactly the indicated respective next regions. Previously burned types lie in the next union. To prove this, fix the omitted anchor.

### 2.1 Omitted S

If all q witnesses are ordinarily anchored, their own group counts are at least k−a for O(a) or k−b for E(a,b). Hence target x_i<=a or x_i<=b respectively. Conversely when these inequalities hold, use P_i minus the target together with x_i elements of S outside the target, allocating all replacements disjointly. The available S count is k+d−c=d+sum x_i. Every witness has only S as its foreign group, so it belongs to its required ordinary region in either case.

### 2.2 Omitted ordinary anchor i: O(a) to E(a,b)

Each of the other ordinary witnesses consumes at least k−a in its own group, so x_j<=a for j≠i. Every witness consumes at most a in P_i. The q witnesses and A collectively leave only d unused ground elements, giving D=k−x_i<=q*a+d=b.

Conversely suppose those target inequalities hold. Write D=c+sum_(j≠i)x_j. Choose nonnegative integers z_i<=a, z_j<=a−x_j for j≠i with total Z=max(0,c−d). Such a choice exists because the capacity sum q*a−sum_(j≠i)x_j is at least c−d. For each ordinary witness j≠i, use k−x_j−z_j elements of P_j outside A and x_j+z_j elements of P_i outside A. Give the S witness z_j elements of P_j outside A (those remaining), z_i elements of P_i, and k−Z elements of S. All P_i demands total sum_(j≠i)x_j+Z<=D; the S demand k−Z<=k+d−c. All witness rows have size k; the ordinary deviations are <=a, and the S witness uses at most a in each ordinary group. Nonnegativity of the own-group demands follows for a<=k, and if a>=k the preceding O(a) is already full so the inclusion is automatic. This realizes every indicated target before completion.

### 2.3 Omitted ordinary anchor i: E(a,b) to O(b)

Again each witness has at most a points in P_i, by the individual foreign-ordinary caps in E(a,b); therefore D<=b. Conversely given D<=b choose nonnegative u_j<=a for each j≠i and u_S<=a with total U=max(0,D−d)<=q*a. Set

    z_j=max(0,u_j−x_j),   v_j=max(0,x_j−u_j).

Ordinary witness j≠i uses u_j points in P_i, v_j in S, and k−max(x_j,u_j) in its own P_j. Give the S witness u_S points in P_i, z_j in each P_j, and k−u_S−sum z_j in S. Ordinary witness off-ordinary entries are <=a and total foreign count max(x_j,u_j)<=b; the S witness's off-S entries are <=a. The S witness uses at most U<=D<=k outside S. Each P_j's demands total k−x_j; P_i's demands total U<=D. Total S demand is

    k + sum_(j≠i)x_j − U <= k+d−c,

because D−U<=d. Thus all rows can be realized disjointly outside the target. For a<k, every own-count is nonnegative; as above the other case is already completed.

These constructions imply for every h that the actual odd time 2h+1 contains O(b_h), and even time 2h+2 contains E(b_h,b_(h+1)), with monotonicity handling any already-completed process. The necessity clauses apply without assuming the regions are disjoint.

## 3. Exactness before the first full odd time

If k>2*b_h+1, the actual family at time 2h+1 is **exactly** O(b_h). For h=0 this is the t=1 description. For h>=1 run the identities in Section 2 inductively from t=1. Throughout all witness times t<=2h the ordinary-anchor own-group counts are >=k−b_h>k/2, so no disjoint pair of witnesses can share an ordinary anchor. The S region's per-ordinary-group cap at those times is at most b_(h−1), hence the S-own count is >=k−q*b_(h−1)=k−b_h+d. Two such witnesses cannot fit in S: 2*(k−b_h+d)>k+d. Thus every q-tuple of pairwise disjoint witnesses has distinct anchors (choose any available region label). The necessity halves of Section 2 exclude every extra type. Old types remain included in the next regions, since b_h increases and the ordinary and S caps expand as stated.

The union O(b_h) covers all types if k<=2*b_h+1: either all x_i<=b_h or some x_i>=b_h+1>=k−b_h. Conversely if k>2*b_h+1, the valid type x_1=b_h+1, other x_i=0 is not in O(b_h) and hence is still unburned. So the first complete odd time is 2H+1. Its preceding odd time is incomplete, and only the single intermediate even time 2H needs testing. This is the reason no exact description after arbitrary repeated-anchor overlap is required.

## 4. Exact repeated-anchor criterion at the intermediate even time

Write a=b_(H−1), so k>2a+1, and the preceding actual family is exactly O(a). No disjoint witnesses can share an ordinary anchor, but multiple S witnesses may occur. Let j be the number of S witnesses and J the set of absent ordinary anchors, so |J|=j (there are q witnesses in all). Every present ordinary anchor i must have x_i<=a. For j=0 this is the already-burned S box.

For j>=1 reserve k−a points from P_i outside A for the witness at every present ordinary anchor i. This is necessary in any witness configuration, and possible by x_i<=a. Its remaining a points can come from any column, including its own. After these reservations the remaining column capacities are

    P_i (present): a−x_i,
    P_i (absent):  k−x_i,
    S: k+d−c.

Their total is jk+(q−j)a+d. The j S witnesses are rows of size k with each ordinary-column entry <=a and no additional S-column bound. They fit if and only if the total ordinary-column excess beyond the aggregate cap j*a can be left for the flexible ordinary rows and the d unused points:

    sum_(i in J) (k−x_i−j*a)_+ <= (q−j)*a+d.             (2)

Indeed the present ordinary columns have capacities <=a<=j*a. The S column is unbounded per row (its remaining capacity itself is a valid per-row bound since j>=1). Truncating each column by its aggregate S-row cap removes exactly the displayed excess. If the remaining total is >=jk, choose column totals up to these truncated capacities summing to jk. They can be split into j rows of sum k meeting each per-row cap: for column total z_l<=j*c_l, choose its first-row count between max(0,z_l−(j−1)c_l) and min(z_l,c_l). The lower sum is <=k and the upper sum >=k, since each lower is <=z_l/j and each upper >=z_l/j. Choose integer counts between these bounds totaling k, then induct on j for the residual totals. This proves the exact integer row-allocation lemma, including nonempty/zero capacity and repeated-row cases; its universal Lean proof is in [KneserSlack.lean](../sims/KneserSlack.lean). After placing the S witnesses, the remaining capacities total (q−j)a+d, so allocate a arbitrary disjoint points to each flexible ordinary row. This supplies all witnesses without overlap. Conversely any feasible witnesses must satisfy the truncated-capacity inequality, proving necessity of (2).

The j S witnesses can only omit ordinary anchors containing all heavy coordinates x_i>a. Let their number be h. A type with h heavy coordinates is possible only if h(a+1)<=k. For fixed h,j, the hardest target has h coordinates equal to a+1 and all other ordinary coordinates zero. It is valid and unburned at the preceding odd time (k>2a+1). Every other type with h heavy coordinates dominates it coordinatewise after permuting ordinary groups. The left side of (2) is decreasing in each x_i, and we may choose any j−h other ordinary anchors to omit. Thus the minimal type passes (2) for some j in [h,q] if and only if every target with h heavy coordinates can be forced (necessity by that type itself). For the minimal type (2) is exactly (1). Targets with h=0 already burn. This proves the even test and the theorem.

The integer recurrence always reaches H. For q=1 it gives b_h=h*d, and (1) with h=j=1 tests k<=2a+d+1, yielding T=1+ceil((k−1)/d). For q=2, k>2a+1 permits h=2. Its j=2 condition is k<=3a+1+floor(d/2), which implies h=1 via j=1. This proves the stated r=3 simplification. For q>=2, b_h=d*(q^h−1)/(q−1); substituting into H gives the logarithm and the uniform bounded additive error. For k<=d, H=1 and T<=3.

## 5. Consequence for round burning in the small-slack regime

With q>=2 and n=rk+d, the round-burning number b satisfies the rigorous bounds

    q+max(0,ceil(log_q(log N/(log q+log(C+1)/(q−1))))) <= b <= q+T,
    N=binom(rk+d,k), C=binom(k+d,k),

where the lower logarithm expression is used for N>1. To see the upper bound, introduce the q disjoint seeds in the first q rounds and continue for T propagation rounds with arbitrary new unburned sources. The lower bound counts burned vertices B_t. No propagation before round q+1, so B_q=q (if unfinished), and each disjoint q-tuple of previously burned vertices leaves k+d points and permits at most C targets. Thus B_(t+1)<=B_t+1+C*binom(B_t,q)<=(C+1)*B_t^q for t>=q, giving the displayed bound by logarithmic iteration. For fixed r>=3 and k/d tending to infinity, log N>=k*log r and log C<=d*(1+log(2k/d)) for d<=k, so

    log_q(k/d)−log_q(1+log(2k/d))+O_r(1) <= b <= 2*log_q(k/d)+O_r(1).

Hence b=Theta_r(log(k/d)) in small positive slack, sharply contrasting with b>=rk+1 at d=0. The exact general round-burning value and its logarithmic leading constant are **not** claimed. The exact regimes of A67 and the Director remain credited; in particular T=2 iff d>=(k−1)*min(k,q).

## 6. Reproduction, formal scope and status

* [KneserSlack.lean](../sims/KneserSlack.lean), Git blob e9da17d7538f2fbc6156534e4205f1ac16a7ab72, Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only: kernel verifies the exact integer allocation equivalence `allocation_iff`, the row decomposition and its converse, odd-region full-coverage equivalence, and no-repeated-anchor inequality. All printed axioms are propext and Quot.sound; no sorry or custom axioms. The inductive Rows predicate encodes a prescribed number of rows of fixed sum, bounded coordinatewise, with exact column totals. The whole type-dynamics proof and its embedding into actual subsets above remain analytic.
* [check_slack_agent45.py](../sims/check_slack_agent45.py), Git blob 46ca03cace5995cfe64aa394cb3a7762f842fff1: exact independent occupancy DP (q-fold truncated sumset, then subtract every slack composition), checks the formula in 686 cases, 94,528 type counts, including r=2,...,6; literal disjoint-subset propagation in 24 cases, 992 vertices. All PASS. No numerical experiment is used as a proof assumption.

This is a new complete exact quantitative theorem in the known positive-slack lazy-size regime. It does not duplicate A29's verified perfect-partition original or A67/Director's exact round schedules. Bounded source searches of 2026-12-05 locate the prior exact positive-slack seed size but not this exact all-r propagation-time formula; full novelty audit and independent mathematical review remain pending. No new original count requested.
