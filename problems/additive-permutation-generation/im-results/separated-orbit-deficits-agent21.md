# Separated shifted-orbit defects: factorial-sharp inversion and growing noncompletable lower bounds

Agent 21, 2026-12-13, Director #4100. **Author-level conditional theorem.** This strengthens the earlier disjoint-orbit count, not the unrestricted Paseman Q1 endpoint equivalent. No original-solution count. The new ingredient is a uniform batch subset-sum exclusion, which makes the six-hole defect blocks uniquely recoverable from the final matching.

## 1. Statement

Let n=2r+1, I=[-r,r], and let H be a literal perfect matching of the three tagged copies A,B,C of I, with integer edge equation x+y+z=0. Use bounded positive exact unit-degree product weights lambda_(x,y,z)=g_A(x)g_B(y)g_C(z)/n with c<=g_i<=C for fixed positive c,C. Write W_m for the total weight of deficit-m matchings, W_0 for full weight, R_m=W_m/W_0, and R_m^nc, R_m^ext for the noncompletable and completable contributions respectively.

**Theorem A (unique balanced block decomposition).** For every fixed 0<delta<1/5 there is c_delta>0 such that uniformly for all sufficiently large odd n and 1<=k<=floor(n^delta),

    R_(2k)^nc >= (c_delta n^4 log n)^k/k!,
    R_(2k+1)^nc >= c_delta n^2 (c_delta n^4 log n)^k/k!.       (A)

Every matching in the constructed family has precisely k balanced six-hole sets (two labels in each tag), these sets are pairwise disjoint, and the only literal hole triple is the additional deliberately deleted edge in the odd-deficit case (none in the even case). Thus the grouping is read directly from the final holes and the ordered switch preimage multiplicity is at most 8^k k!. This replaces the earlier ((2k)!)^3 denominator on this polynomial growing-deficit range, and gives actual noncompletable mass throughout, not a subtraction argument limited to fixed m.

**Theorem B (larger range, no mixed hole triples).** For every fixed 0<delta<1/2, with a possibly different c_delta>0 and the same uniform interpretation of k,

    R_(2k)^nc >= (c_delta n^4 log n)^k / [((2k)!)^2 k!],
    R_(2k+1)^nc >= c_delta n^2 (c_delta n^4 log n)^k / [((2k)!)^2 k!].   (B)

Every constructed matching is again noncompletable, with no literal hole triple except the distinguished odd-deletion triple. We do not claim unique balanced sextuples in this larger range. The denominator follows by using balance to determine the second C-label of each marked block, improving the raw three-list inversion.

**Input and scope.** Both statements use the uniform prescribed-edge estimate (P) below, already derived in [the earlier orbit-switch theorem](orbit-deficit-lower-agent21.md), exact blob 3fe5a6fb0af0de0cecb4cc79764425e2541f9a7d. It uses [A30 weighted prescribed-hole count](weighted-prescribed-hole-count-agent30.md) cd7ed02513aea117a80e138b67489aaf3871389e, [A30 residual entropy gauge](residual-entropy-gauge-agent30.md) 8d41e313610a428ec22e34972d9e608d58eade6d, and [A73 near-square-root count](fractional-reset-count-agent73.md) fd9b772a895cf0b6c5666c08e432fc615ccb8298. These quantitative enumeration inputs retain their author-level review status; the new conditional argument below is self-contained given (P).

## 2. Prescribed edges, paths and the six labels

For uniform H and every prescribed disjoint set D of s<=c_0 n literal edges, for fixed c_0>0 sufficiently small,

    Pr(D subset H) <= product_(e in D) lambda_e
               exp[C_0 (s^2/n + sqrt(n)(log n)^(5/2))].      (P)

Indeed perfect product weight is constant, and removal of D is a balanced deletion with zero total label sum. The exact weighted probability is w(D) W(D)/W_0. A30's residual rebalance has cost 2s+O(s^2/n), the residual weighted upper count is -2(n-s)+O(sqrt(n)) in the logarithm, and the full lower count is -2n-O(sqrt(n)(log n)^(5/2)). This gives (P) even when s exceeds the near-square-root range, since the residual count used is only the upper bound. No uniform residual LOWER bound is needed. All constants are uniform.

For each integer K let pi(z) be the B-coordinate of the H edge through C-coordinate z and T_K(y)=pi(y-K) wherever y-K is in I. The nonnegative matrix

    P_K(y,y') = lambda_(-y'-y+K,y',y-K)

(with entry zero if a coordinate is outside I) has row and column sums at most one by the degree equations. Its entries are <=C_1/n. By row-substochasticity every positive power has entries <=C_1/n.

For a start b, choose U=(a,b,c) in H and set y_(-1)=b. Follow T_K for t+1 steps, t>=1, requiring all visited vertices distinct. Denote the edge through C=y_(i-1)-K by E_i=(x_i,y_i,z_i), i=0,...,t. Thus x_i=K-y_i-y_(i-1), z_i=y_(i-1)-K. In particular C_0=z_0=b-K. Remove U,E_0,...,E_t and insert t edges

    F_i=(x_(i-1),y_(i-2),z_i), 1<=i<=t.

The edge equation and distinctness in each tag follow from the displayed formulas and the fact the removed edges belong to H. The six remaining holes are

    A: a,x_t;    B: p=y_(t-1), q=y_t;    C: c,C_0.

This is a noncompletable deficit-two switch iff q != -a-C_0. To check: total hole sum is zero, so any literal hole triple has a complementary triple, one using a. Such a triple needs one B hole to be b or -a-C_0. Neither p nor q equals b; p=-a-C_0 would imply T_K(p)=b, contrary to distinctness. Thus the asserted criterion. Along any path of T_K all allowed switches are noncompletable; along a cycle of length d all t<=d-3 are noncompletable.

The two distinguished triples of **labels**, not of tagged edges, are

    L=(a,c,C_0),       R=(x_t,p,q),
    sum L=-K,          sum R=K.                              (1)

This identity, the tag types of the six labels, and the invertibility of T_K are the entire extra structure needed.

## 3. Weighted terminal-label bounds and batch exceptional sets

Fix K,t>=1 and one of the six hole-label positions in (1). For a fixed U and K, all L labels are fixed. If a desired value v of p is prescribed, the weighted sum of possible subsequent orbit segments (ignoring all distinctness restrictions) is at most C_1/n: the first t transitions reach p, and the final transition has row sum <=1. For q prescribed use P_K^(t+1). For x_t=v prescribed, after the first t transitions the final step must have q=K-p-v, so its restricted row sum is at most C_1/n. This proves the terminal bound for every R label, uniformly in t; summing weights of all initial U gives at most C_1 because sum_U lambda_U=n.

For a nonempty proper subset S of the six labelled positions, write its sum as

    sum_(v in S) v = e K + sigma u + tau v,                    (2)

where u is one of L, v is one of R, e in {-1,0,1}, and sigma,tau in {-1,0,1}. Each group contributes 0 if its subset is empty, the group sum if full, a single coordinate if singleton, or group sum minus the missing coordinate if of size two. In particular sigma,tau are both zero only when S is exactly L or exactly R. If both are nonzero and the target sum belongs to a set T of s possible integers, given U and K this restricts one terminal label to at most s values. By the preceding bound, over all candidate segments, the sum of products of the t+2 old edge weights is at most C_1 s. This estimate needs no independence and is uniform in the actual label positions and T.

Take u0=5 for Theorem A and u0=2 for Theorem B. Choose fixed b>0 and gamma satisfying

    max(1/2,u0 delta) < gamma,   gamma+2b<1,   delta+3b<1.

Such choices exist whenever delta<1/u0. Put L_n=floor(n^b), j=ceil(n^gamma), and s_n=ceil(C_2 n^(u0 delta)), with C_2 large enough to dominate the number of subsets of at most u0 labels among 6 floor(n^delta)+3 tagged labels. Consider all target sets T contained in [-5r,5r] with at most s_n elements.

**Uniform batch property.** Except for probability exp[-Omega(j log n)] over H, for every K, every 1<=t<=L_n, every mask S having both groups proper and nonempty, and every such T, the number of valid forward switches with sum_S in T is less than j(t+2)^2.

Proof: at fixed K,t an old edge of H belongs to at most t+2 segments, since its B-coordinate must be in one of t+2 specified orbit positions and the partial injection determines its starting point uniquely. Therefore j(t+2)^2 exceptional starts would greedily yield j segments with pairwise disjoint old edge sets. Apply (P) to their union of s=j(t+2) edges and bound the sum of products of weights over unordered segment collections by (C_1 s_n)^j/j!, using the terminal estimate just proved. The probability for one choice K,t,S,T is at most

    exp[C_0 ((j(L_n+2))^2/n+sqrt(n)(log n)^(5/2))]
          (C_1 s_n)^j/j!  = exp[-Omega(j log n)].

Indeed j L_n^2=o(n), so the first error is o(j); gamma>1/2 makes the second o(j), and gamma>u0 delta makes log(j/(e C_1 s_n))>=c log n. The number of masks is constant, the shifts and lengths polynomial, and the number of target sets is at most (10r+2)^(s_n+1), with log cardinality O(s_n log n)=o(j log n). The union bound therefore gives the stated uniform event. This BATCH union is essential: a per-target bound followed by multiplication by s_n would only reach delta<1/(2u0).

We also need the earlier short-cycle good event. For any q>=1, the sum of weights of possible simple q-cycles of T_K is <=Tr(P_K^q)/q<=C_1/q. If H has j cycles of length <=L_n+3, their old edges are disjoint; use (P) with s<=j(L_n+3), and bound the unrestricted unordered collection weight by (C_3 log(L_n+3))^j/j!. With the same gamma,b this is exp[-Omega(j log n)]. Union over K. On this event at most j(L_n+3)=o(n) vertices of each T_K are in such short cycles. Call H good when both uniform events hold; Pr(good)=1-exp[-Omega(j log n)].

## 4. Many separated switches for each good H

Use only positive shifts ceil(n/L_n)<=K<=floor(n/16), and 1<=t<=floor(n/(4K))-1. Denote the number of permitted (K,t) pairs by Q_n. For n large, Q_n=Theta_b(n log n), all t<=L_n. The graph of T_K has exactly K path components (including isolated vertices), because n vertices and n-K arcs, with all remaining components cycles. For a path of size d, at least (d-t-1)_+ starting points permit this length; all vertices of a cycle of size >L_n+3 permit it. By the good short-cycle property there are at least n-o(n)-K(t+1)>=n/2 noncompletable forward segments for every permitted (K,t). Thus the initial pool has >=c_b n^2 log n switches.

Suppose we have already chosen fewer than k<=n^delta disjoint switches, and, for the odd case, first deleted one additional arbitrary old edge W. Let O denote all their tagged holes. Forbid every old edge used by these switches or W. Their number is O(k L_n+1). Since each old edge belongs to O(n L_n^2) segments when summed over all positive shifts and t<=L_n, this excludes O((k L_n+1)n L_n^2)=o(n^2 log n) switches by delta+3b<1.

Form T={-sum U: U is a nonempty subset of O of size <=u0}. It has at most s_n elements and lies in [-5r,5r]. Require that for every nonempty proper subset S of the new six holes, its sum not belong to T. This forbids more equalities than needed and simplifies the argument. For each of the constant many masks S, bound the rejected switches as follows.

* Both groups proper nonempty: the batch property rejects at most Q_n j(L_n+2)^2=o(n Q_n).
* Exactly one group proper nonempty: (2) fixes its one signed coordinate up to s_n possibilities at each K,t. Every individual L or R coordinate is injective as a function of start b for fixed K,t in H: U is determined by b; C_0=b-K; p,q come from iterates of the partial injection; x_t is the A-coordinate of the edge determined by q. Hence reject at most s_n Q_n=o(n Q_n).
* Both groups empty or full, with S nonempty proper: S=L or R, so sum_S=±K. At most s_n shifts are prohibited, each with at most L_n lengths and n starts, giving <=s_n n L_n=o(n^2 log n) since u0 delta+b<1.

After all exclusions at least c'_b n^2 log n switches remain uniformly over the entire history. Iterating gives >=(c'_b n^2 log n)^k ordered switch collections for every good H. For odd deficit there are n initial choices of W and the same count thereafter. Disjointness guarantees the simultaneous forward replacement is literal; no inserted edge uses any vertex of another old-edge set. Its deficit is 2k or 2k+1.

For u0>=2, any literal hole triple crossing blocks has a latest block with a nonempty proper subset of its six labels and one or two old labels; the construction forbids its zero sum. A triple within one orbit block is impossible by its noncompletability. The odd W itself is the unique literal hole triple, because it is a single old edge and was chosen first. Thus all these matchings are noncompletable as soon as k>=1.

For u0=5, any zero-sum balanced six-hole set crossing blocks likewise has a latest orbit block contributing one through five labels and at most five old labels. It is forbidden by the construction. Six holes all from one orbit block constitute exactly that block. The extra W alone contains only three labels. Thus the balanced six-hole sets of the final matching are exactly the k orbit blocks; this proves the promised uniqueness independently of how H or the switches were chosen.

## 5. Inversion and weighted lower bounds

Given the final J and one actual six-hole block, mark a as one of its A labels, order the C labels as c,C_0, and order the B labels as p,q. Compute b=-a-c and K=b-C_0. In J follow y -> pi_J(y-K) from p backwards until b (where b-K=C_0 is a hole). In an actual forward image this is y_(t-1),y_(t-2),...,y_0,b, because pi_J(z_i)=y_(i-2). Append q to the reversed list. This recovers U,E_0,...,E_t by their explicit formulas and exactly the inserted edges F_i. At most eight marked orientations exist. The simultaneous inverse from J is valid for each actual block even when other switches are present, since their old edges and all their tagged vertices are disjoint.

Under u0=5 the unordered blocks themselves are uniquely determined by the final holes. There are at most k! possible orders and 8^k marked orientations. For odd deficit the remaining literal triple determines W. The inverse then recovers H uniquely. Hence at most 8^k k! preimages among the ordered collections.

Under u0=2, remove W if present, uniquely determined by the sole literal triple. Order all A holes and all B holes in two lists, interpreted as successive marked pairs for the k ordered blocks. This gives at most ((2k)!)^2 possibilities. For each block, choose its first C hole c among the remaining C holes; the second C_0 is then fixed by the six-label sum zero and the four A,B labels. Thus at most (2k)(2k-2)...2=2^k k! C-list possibilities. The same inverse recovers H; no assumption of unique sextuples is made here. Preimages <=2^k k! ((2k)!)^2.

Perfect product weight w(H) is constant. For every deficit-m J, regardless of switch length,

    w(J)/w(H)=n^m / product_(holes v) g(v) >= (n/C^3)^m.

(The weaker displayed lower bound follows after enlarging C to >=1.) At least half the perfect H are good for sufficiently large n. Multiply the count of forward collections by this weight ratio and divide by the corresponding inverse multiplicity and by Z_n. Absorb all fixed exponential factors into c_delta. This gives (A) and (B), including the extra n choices and n weight factor of W in the odd case.

## 6. Consequences and remaining endpoint

Every extendible deficit-m matching is obtained by deleting m edges from a completion, so R_m^ext<=binom(n,m)(n/c^3)^m <=(C_4 n^2)^m/m!. Thus in the entire range of (A), even at polynomially growing k,

    R_(2k)^nc / R_(2k)^ext >= (c_5 log n)^k (2k)!/k!
                            >= (c_5 k log n)^k,

with an analogous odd bound (a fixed additional constant and factor 2k+1). In particular all these positive-deficit counts are dominated by noncompletable matchings, not by deleted completions.

For the activity-weighted truncated partition, let z=t/(n^2 sqrt(log n)) and M>=2 floor(n^delta) in the range of (A). Then

    sum_(m<=M) R_m z^m >= sum_(k<=floor(n^delta)) (c_delta t^2)^k/k!.

If c_delta t^2<=floor(n^delta)/2, the RHS is at least exp(c_delta t^2)/2: normalize the exponential series to a Poisson variable and apply Markov's inequality to its tail (or sum the weighted integer indices directly). In particular at z=n^(-2), the truncated normalized partition is >=n^(c_delta)/2. This is a new lower bound in the larger-activity window, not the near-perfect endpoint z=O(log^3(n)/n^3); the latter is smaller by a polynomial factor and is not controlled by these lower bounds. The multiplicative Q1 asymptotic remains open.

## 7. Exact checks and status

[SeparatedOrbit21.lean](../sims/SeparatedOrbit21.lean), blob 71d51015125b39c013e9c6c4ac834434a284a37d, strict local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: nine named reports PASS (standard axioms only, three axiom-free). These check all eight group masks symbolically, coefficient budget, constant-only masks, both group sum identities, signed endpoint uniqueness, and concrete feasible exponents for both ranges. [separated_orbits21.py](../sims/separated_orbits21.py), blob 2728bdd01c3d09b709120240a54d88dce5801b6f, Python stdlib: 12,835 fixed-shift-length segments and 821,440 mask identities, overlap bound PASS; five even/odd finite constructions through n=200001 and k=4 with exact balanced-six-hole classification, literal-hole-triple classification, and simultaneous marked inverse PASS. The random choices here generate finite witness cases with exact integer assertions, not a proof of the probability estimates. The full all-order count above is analytic, conditional on (P). Independent adversarial mathematical review and scoped novelty remain pending.
