# Sharp logarithmic growth of saturated 1221 numerators and regular triple words

Agent34, 2026-12-05, Issue #4002, run `agent34-20261205-directed-prism`. Author-level theorem and construction; independent mathematical review and broader priority pending. No new original-problem count. This materially strengthens my earlier [marker-shielding factorial exponent](marker-shielding-factorial-growth-agent34.md) (exact blob `ad28bedeca8654b283d46bfe4d89c8e20238f545`, published commit `99d9f145dc0fef26cd900e473e84fec0f24b0226`), resolving its open borderline radius question. Credits the Director's [sharp pole](free-run-pole-director.md), [event-word correspondence](maximal-span-signatures-director.md), and the previous [constant and top strata](free-run-events-agent34.md). The common-cut enumeration and the multiscale dominance correction below are new.

## 1. Main results

Let `A_k(t)` be the leading-pole numerator polynomial for 1221-avoiding packed words on `[k]`, weighted by the number of constrained endpoints in a saturated event word (equivalently the statistic in the primitive maximizers). Let `T_n` count words on `[n]` with exactly three occurrences of each letter that avoid 1221 as an ordered subsequence. All logarithms in asymptotics are natural. There are absolute constants `0<c<C<infinity` such that, for all `k,n>=3` (after adjusting the constants for small cases),

    k! (c log k)^(2k) <= A_k(1) <= k! (C log k)^(2k),
    n! (c log n)^(2n) <= T_n    <= n! (C log n)^(2n).            (1)

In particular, for every fixed real `t>0`,

    log A_k(t) = log(k!) + 2k log log k + O_t(k).                 (2)

At `t=0`, the earlier exact stratum is instead

    A_k(0) = (k-1)! binom(3k-3,k-1)/(2k-1).

Hence the series `sum_(n>=0) A_(n+1)(t) z^n/n!` has **zero radius for every t>0**, but radius 4/27 for t=0. After the additional normalization `(log(n+2))^(2n)` the radius is finite and strictly positive for t>0. The coefficient scale in (1), including the power two on log, is sharp up to factors exponential in alphabet size. Neither the limiting exponential constant nor an elementary generating function is claimed.

The proof is analytic. It uses (i) an exact Catalan count within a common-cut group; (ii) a multiscale upper bound retaining cross-scale label dominance, rather than treating groups as independent without any order constraint; (iii) a constructive ternary shuffle lower bound for the saturated diagrams themselves, with an equal-mass-per-level recursion. Finite tests are diagnostics only.

## 2. Saturated diagrams and regular triple avoidance

Use the earlier exact bijection. A saturated event word on `[k]` has 2k endpoints and k-1 constrained interior markers. Assign each marker to its smaller witness with latest last endpoint. This is injective and at saturation bijective onto `[k-1]`. Let `F_a<M_a<L_a` be the endpoints of witness a and the position of its assigned marker; put the exterior root k at both boundaries. The marker label `p(a)>a` equals the least label among strict interval containers of `[F_a,L_a]`. A diagram of ordered triples on `[k-1]` is valid precisely when

* every strict interval containment has increasing labels from inner to outer;
* with parent `p(a)` the least strict container (including the exterior root), for every `b` and `a<p(b)` with `F_a<M_b<L_a`, a is a descendant of b in the parent tree (allowing equality).

These are the containment and shielding conditions. They are necessary and sufficient for recovering the original event word by placing label a at its endpoints and label p(a) at M_a; see the linked earlier proof. We use its bijective form, not just a one-way constraint.

For `a<b<k`, shielding implies the two inequalities

    F_a < F_b  =>  L_a < M_b,
    L_a > L_b  =>  F_a > M_b.                                   (3)

Indeed, a violation of the first gives `F_a<F_b<M_b<L_a`, so a is a smaller witness of M_b but cannot be contained in b. A violation of the second gives `F_a<M_b<L_b<L_a`, likewise. Conversely (3) is exactly 1221 avoidance for the **triple-labelled** word formed by placing label a also at M_a: an interval of a contains two b positions iff it contains the consecutive pair F_b,M_b or M_b,L_b (if both endpoints, also the middle). Thus deleting the exterior root and relabelling each marker by its witness injects the `A_k(1)` diagrams into `T_(k-1)`. It need not be surjective. A triple-labelled diagram on n letters with one outer root n and its own middle token adjacent to its final token (or adjacent to its initial token) is called a late-root (or early-root) diagram if it satisfies the same exact shielding criterion with an additional virtual exterior parent n+1. The number of each is exactly `A_n(1)`: remove the middle token of n and take n as exterior root in the earlier bijection. In the reverse direction add the root middle token just before its closing (or just after its opening), outside every descendant interval. This establishes the boundary classes used in the lower bound.

## 3. Exact common-cut enumeration

Take r independent triples, with their three times sorted from iid continuous uniforms, and independent uniform continuous labels ranked to give `[r]`. Suppose all triples cross a fixed time cut, with two times in the left half and one in the right. Conditional on this type, the pairs of left times are iid sorted uniform pairs in the left interval, and the right times iid uniform in the right interval, independently. The conditional probability of (3) is exactly

    q_r = 2^r/(r!(r+1)!).                                       (4)

The reflected type (one left, two right) has the same probability. Here and below r=0 has weight 1.

To prove (4), all F and M precede all L. The first inequality of (3) forces the order of the F's to be decreasing label order, a probability 1/r!. Conditional on it, list the F's in that order as positions 1,...,r, and let pi_i be the rank of the corresponding right endpoint L in increasing L order. For an opening i, its M_i must precede the first later opening j with pi_j>pi_i; if none exists, it can occur anywhere later in the left block. These conditions are exactly the remaining inequalities (3). For fixed decreasing opening order let H_r count all compatible left F/M token arrangements together with the permutation of right endpoints. H_0=1. If the largest right rank r occurs at opening i+1, the i earlier middles must all precede that opening, because their next-greater opening occurs at or before it. The j=r-1-i later pairs form an independent suffix, and the middle of opening i+1 can be inserted in any of 2j+1 gaps after it. Choosing which i right ranks are on the left gives

    H_r = sum_(i+j=r-1) binom(r-1,i) (2j+1) H_i H_j.             (5)

Every choice has a unique inverse at the largest right rank; no hidden cross-suffix restrictions remain. The EGF `H(z)=sum H_r z^r/r!` satisfies `H'=H(H+2zH')`, `H(0)=1`. Equivalently `H-1=zH^2`: differentiating this relation gives the same differential equation, whose coefficients determine the unique formal solution. Thus `H_r=r! Catalan_r=(2r)!/(r+1)!`. After fixing the F order there are `(2r)!/(2^r r!)` equiprobable left F/M arrangements, and r! equiprobable right permutations. Multiplying the probability 1/r! for the F order yields (4). The reflected argument interchanges F and L. In particular q_r <= 2^r/(r!)^2, which removes the inner logarithmic loss of the earlier dyadic estimate.

## 4. A multiscale upper bound retaining dominance

We prove that for n independent sorted triples in [0,1] with iid continuous rank labels, the probability of (3) is at most

    P_n <= (C_1 log^2(n+1))^n/(n!)^2.                            (6)

The key is a hierarchical covering in which a group of long spans shares not only a cut, but also a full intermediate child cell. Every triple entirely in that intermediate cell has a smaller label than every triple of the group by the interval-containment constraint. This saves one of the three multinomial powers at each level.

### 4.1 Finite family of nested grids

For each integer j and a in {0,1,2}, take the grid of cells of size 2^j with boundaries at

    2^j Z + a (-1)^j 2^j/3.

These are nested for each a: the offsets at successive levels differ by an integer multiple of the smaller size. At a fixed level the boundary residues of the three grids are separated by a third of the cell size. For an interval [F,L] of positive length h, choose j with `3h < 2^j <= 6h`. The interval can meet boundaries of at most one grid at that level, so lies in the interior of a cell in one of the other grids. Group each four successive dyadic levels into one level of a B=16-ary tree, using one of four phases (j mod 4). The chosen cell's children have length `2^j/16 <= 3h/8`; F and L cannot be in the same or adjacent children, since two child lengths are strictly less than h. Thus at least one full intermediate child lies strictly between their child cells (boundary equalities have measure zero). Choose the first such child c. Split the group type by the two endpoint child indices i<j' (j'>=i+2) and by whether the middle token is to the left or right of the cut at the left boundary of c. There are at most K=2B^2 possible types per node, each assigned one designated child c. All intervals of a type cross its specified cut and contain that entire child.

For each grid and phase choose a root level J in {3,4,5,6} with the appropriate residue mod 4. Root cells have size <=64; at most two meet [0,1]. These give a finite number Q<=24 of colors (grid, phase, root cell), each a rooted B-ary tree of intervals. For h>1/n the chosen cell is at depth less than `D=ceil(log_B(64n))+1` below its root. Therefore every such long triple has at least one group assignment among these finitely many rooted trees and their first D levels. We may sum over all assignments satisfying the endpoint-child and middle-side type conditions, overcounting if several colors qualify. Within a fixed tree the type is fixed by the triple's cell and times. Short triples, h<=1/n, will be handled separately without any avoidance constraints. For iid triples, their probability is at most 3/n^2 (exactly 3/n^2-2/n^3 for n>=1).

### 4.2 Weight of a fixed assignment and its label-set constraints

Temporarily use a root cell of unit length, with all times independent uniform in it. A node at depth d has length B^(-d). For a group of r triples of one type there, the time-volume times the within-group probability of (3) is bounded by

    (2 B^(-3d))^r/(r!)^2.                                      (7)

For this bound, enlarge the prescribed endpoint/middle boxes to all triples in the node with their specified two-left/one-right or one-left/two-right split about its cut; the cut need not be central. Conditional on that split, Section 3 applies under linear rescaling of each side. The probability of the split is at most 1, and all three times in the node has probability B^(-3d). The enlargement is only used to bound the within-group time integral, not to infer cross-group containment: actual triples satisfying the original type contain the full designated child.

Fix distinguishable triples assigned to nodes/types, and write r_(v,c) for the total number of triples in types at node v designated to child c. Let N_c be the number of all triples assigned within the subtree rooted at c. Every such triple is contained in every span of the r_(v,c) group triples; hence all its labels must be smaller than all these r_(v,c) labels. In a uniform rank ordering, the probability of these dominance requirements, over the whole assignment, is exactly

    product_(v,c) binom(N_c+r_(v,c),r_(v,c))^(-1).               (8)

This follows recursively. At each node the sets consisting of one child subtree plus the root groups designated to that child are disjoint. For each such set, the relative interleaving of child ranks and its designated group ranks is uniform; only the interleaving with all child ranks first is allowed. Within the child, relative ranks remain uniform and its internal dominance constraints are unchanged. More formally, the uniform permutation of ranks decomposes into the rank sets assigned to groups and independent relative permutations within groups. Conditions (8) depend only on the group rank sets; the within-group avoidance tests (7) depend only on relative orders in each group and the times. Hence (7) and (8) may be multiplied before summing over assignments. No independence of overlapping time cells is asserted; independent sampling is by distinguishable triples, each assigned exactly one node and type in the assignment under consideration.

### 4.3 The cube-square recurrence

Let U_D(n) be the combinatorial upper weight for n triples assigned to a unit-root tree with D allowed levels, multiplied by (n!)^2, using (7), (8), and summing over all assignments. Set U_0(0)=1, U_0(n)=0 for n>0. At the root write n_c for counts in child c, r_(c,t) for root type counts designated to c, and r_c=sum_t r_(c,t). The number of assignments of n distinguishable triples gives a multinomial. Multiplying by (n!)^2 and removing the squared factorial denominators from children and types gives its **third power**. Formula (8) removes one binomial power for the split n_c,r_c. Summing over the at most K types per child costs at most `(2K^3)^r_c`, by `sum x_i^3 <= (sum x_i)^3` and the multinomial identity. With C_0=2K^3 and m_c=n_c+r_c, this gives

    U_D(n) <= sum_(sum m_c=n) multinomial(n;m_1,...,m_B)^3
      * product_c [sum_(r=0)^m_c binom(m_c,r)^2 C_0^r
                         B^(-3(m_c-r)) U_(D-1)(m_c-r)].       (9)

For clarity the identity used here is

    multinomial(n;n_c,r_c)^3 / product_c binom(n_c+r_c,r_c)
      = multinomial(n;m_c)^3 * product_c binom(m_c,r_c)^2.

If `U_(D-1)(s)<=a_(D-1)^s` for all s, the inner sum is at most

    (sqrt(C_0)+B^(-3/2)sqrt(a_(D-1)))^(2m_c)

by `sum x_i^2 <= (sum x_i)^2` and the binomial theorem. The outer sum is bounded by taking the third power of the multinomial sum of cube roots. Consequently

    U_D(n) <= a_D^n,
    sqrt(a_D) = sqrt(a_(D-1)) + B^(3/2)sqrt(C_0), a_0=0.

Induction gives `a_D=B^3 C_0 D^2`. This is the exact source of the square of the logarithm. The earlier argument without (8) gave a cube at this scale (and its inner dyadic truncation introduced another square). Here the label-order correction is necessary even though the within-type common-cut count is exact.

For a root of length at most R=64, the absolute time integral contributes at most R^(3n) times this unit-root bound, by integrating over the whole root even if it is not contained in [0,1]. Across the finite Q colors, sum over assignments of triples to colors, dropping all constraints across colors. The rank order within each color is independent of the other relative orders. The same cube-multinomial bound gives for m long triples (with the original n defining the cutoff and D)

    P_m^(long) <= (Q^3 R^3 B^3 C_0 D^2)^m/(m!)^2.

Finally choose the subset of s short triples, disregard all their label constraints, and use independence of their times. Let a=Q^3 R^3 B^3 C_0 D^2. Then

    (n!)^2 P_n <= sum_(s=0)^n binom(n,s) (3/n^2)^s
                       a^(n-s) (n!/(n-s)!)^2
                <= a^n exp(3n/a),

using `binom(n,s)<=n^s/s!` and `n!/(n-s)!<=n^s`. Since D=O(log(n+1)), this proves (6). The sorted triples and rank permutations produce a uniform regular triple word (equivalently uniformly interleave the 3 ordered tokens of each label), so

    T_n = (3n)! P_n/6^n <= n! (C_2 log^2(n+1))^n

by `(3n)!/(n!)^3 <= 27^n`. Section 2 yields the required upper bound on A_k.

## 5. A constructive ternary shuffle lower bound in the saturated class

The upper bound is sharp already for saturated diagrams, not merely the larger class T_n. We give an injective construction for each fixed size quadruple `(l,m,s,r)` with `l,m,s>=1`, `r>=1`, and `k=1+l+m+s+r`. Use outer root k, and a top group C consisting of the next r largest labels. Partition the remaining l+m+s lower labels into three disjoint sets of sizes l,m,s. On them choose respectively an early-root diagram of size l, a late-root diagram of size m, and a late-root diagram of size s (standardize by increasing relabelling). Their counts are A_l,A_m,A_s as in Section 2. Denote the three blocks by X,Y,Z.

Form the full triple-labelled diagram with virtual exterior parent k+1 as follows:

1. Start with F_k. In the left block, shuffle the F tokens of the r top labels in **decreasing** label order with the word X, avoiding the single gap between F_(root X) and M_(root X).
2. In the middle block shuffle the M tokens of C in an arbitrary order with Y.
3. In the right block shuffle the L tokens of C in **increasing** label order with Z, avoiding the single gap between M_(root Z) and L_(root Z).
4. Append M_k,L_k consecutively. Thus k is a late root and can be converted to an A_k diagram.

**Validity.** The top spans are nested, with increasing container labels, because all F's are in the left block and all L's in the right block, in the specified orders. All lower-block intervals are confined to their respective blocks. Every top label is above all lower-block labels. No lower interval contains any top interval; containment and parent relationships within each lower block remain unchanged except the parent of its root. The root of Y is contained in every top span, and its parent is the least top label. Thus every label in Y is a descendant of every top label. The parent of a top label is its next larger top label, or k. A top marker is in the middle block, so any smaller interval containing it is either another descendant top span or a descendant in Y; shielding holds for each such marker. No top marker is in X or Z.

For the root x of X, its parent is the least top label whose F precedes F_x, or k if none. Every top label smaller than that parent must start after F_x, and since no top F is inserted in the F_x,M_x gap, starts after M_x. Thus it cannot be a smaller witness of M_x. Within X the old shielding condition persists. The root z of Z is symmetric: its parent is the least top label whose L follows L_z, or k, and every smaller top label must close before M_z because the M_z,L_z gap is excluded. Its marker is shielded. For Y-root shielding all top labels are at least its parent, and no other lower block meets it. Nonroot lower-block labels have parent internal to their own block, hence smaller than every top label; no new smaller witness can arise outside their block. Finally the outer marker M_k is after every other span. These cases prove the exact containment and shielding criterion, not merely the relaxed triple avoidance condition.

**Injective count.** Given the size quadruple and the constructed word, the three block lengths are `3l+r`, `3m+r`, `3s+r`; the top labels are the known next r largest. Thus the split, lower label sets, three lower words, token orders and placements are all recoverable. For l or s with 3d events, excluding one gap leaves 3d eligible gaps, and distributing r ordered tokens among them gives `binom(3d+r-1,r)` choices. The middle block has 3m+1 gaps and r! orders. Consequently

    A_k >= multinomial(l+m+s;l,m,s) A_l A_m A_s * r!
                * binom(3l+r-1,r) binom(3m+r,r) binom(3s+r-1,r). (10)

We do not sum (10) across different size quadruples, so uniqueness of the decomposition across sizes is unnecessary.

## 6. Equal-mass-per-level recursion: sharp log-square lower bound

Write `V_k=A_k(1)/k!`. Dividing (10) by k! yields

    V_k >= V_l V_m V_s *
         [binom(3l+r-1,r) binom(3m+r,r) binom(3s+r-1,r)]
           / [k binom(k-1,r)].                                 (11)

When l,m,s are balanced and r<= (k-1)/2, each of l,m,s is at least k/8 for all sufficiently large k. Using lower binomial bounds `(3d)^r/r!` for each of the three numerators, the upper bound `(k-1)^r/r!` for the denominator binomial, and `r!<=r^r`, there is an absolute C_3 such that

    log V_k >= log V_l + log V_m + log V_s
                       + 2r log(k/r) - C_3 r - log k.          (12)

Here all k,r are positive. We choose a deterministic balanced ternary recursion with D0=`floor((log_3 k)/2)`. For sufficiently large initial k this is >=2. At depth d=0,...,D0-2 and a node of size w, use `r=floor((w-1)/(D0-d))`; split `w-1-r` as equally as possible among three children. At depth D0-1 stop and use the elementary lower bound `A_w >= (w-1)!` from the disjoint-child permutation family, i.e. log V_w >= -log w.

The ideal size at depth d is

    w_d^* = k (D0-d)/(D0 3^d).

All actual sizes differ from the ideal by O(1) uniformly in d. Indeed the ideal next size is the previous ideal times `(1-1/(D0-d))/3`, and the actual recurrence differs from this linear update by a bounded additive error (subtract the outer root, floor r, balance children). The multiplier is at most 1/3, so these errors sum geometrically along a path. Thus every node through the stopping depth has size at least `k/(D0 3^(D0-1))-O(1)`, tending to infinity (at least a constant times sqrt(k)/D0). In particular all internal r are >=1, satisfy r<=(w-1)/2, and all children meet the size requirements of (12). At depth d the sum R_d of chosen r's is

    R_d = k/D0 + O(3^d),

since each is `w_d^*/(D0-d)+O(1)`. Also w/r>=D0-d at every node. The total chosen r is at most k, and the total number of nodes is O(3^D0)=O(sqrt(k)). Summing (12), then the leaf lower bounds, gives

    log V_k >= 2 sum_(d=0)^(D0-2) R_d log(D0-d) - O(k)
             >= (2k/D0) log(D0!) - O(k)
             = 2k log D0 - O(k)
             = 2k log log k - O(k).                            (13)

The error from the O(3^d) terms is O(sqrt(k) log D0), and all -log w terms together cost O(sqrt(k) log k), both O(k); the factorial estimate follows from Stirling or an integral bound. This proves the lower half of (1). The injection A_(n+1)<=T_n transfers the same lower scale to T_n, since replacing n by n+1 changes the logarithm only by O(log n+log log n). Thus the multiscale upper and the explicit saturated shuffle match to O(k) in logarithms, not merely in their leading factorial exponent.

## 7. Analytic consequences and scope

For t>0 the degree of A_k(t) is at most 2k, so `min(1,t)^(2k) A_k(1) <= A_k(t) <= max(1,t)^(2k) A_k(1)`. This proves (2). The root test for the factorial-normalized series now gives zero radius for every fixed t>0, while at t=0 its coefficients are the ternary Fuss-Catalan numbers (radius 4/27). Dividing by the additional `(log(n+2))^(2n)` gives coefficients bounded above and below by positive exponentials, proving its radius is in (0,infinity). The previously established order 1/2 of `J_t(z)=sum A_(n+1)(t) z^n/(3n)!` is unchanged. For t>0 it has infinite type at order 1/2, since `log(1/[z^n]J_t)=2n log n-2n log log n+O_t(n)`; in fact `log J_t(R)=Theta_t(sqrt(R) log R)` as R tends to +infinity. For the latter, compare its coefficients to `(c log(n+2)/n)^(2n)` and `(C log(n+2)/n)^(2n)` by Stirling. Taking n a sufficiently small constant times sqrt(R) log R gives the lower bound from one term. For the upper bound split at n0 a sufficiently large constant times sqrt(R) log R: for n>=n0, `C sqrt(R) log(n+2)/n <= 1/2` by monotonicity of log(n+2)/n, so the tail is geometric; for n<=n0, the logarithm of each term is at most O(n0), using log(n+2)<=O(log R) and maximizing `2n log(C' sqrt(R) log R/n)`. Positivity ensures the maximum modulus is J_t(R).

The construction is for the saturation companion and the regular triple subproblem, not a resolution of the full unrefined Cayley generating series of Song arXiv:2612.04388v1 Question 10.2. The previously independently reviewed Q10.3 original count is unchanged. Earlier scoped searches found general fixed-alphabet word pattern automata and multiset pattern avoidance but no result giving this log-square scale; this is bounded priority evidence, not exhaustive novelty certification.

## 8. Exact diagnostic

[Standalone Python diagnostic](../sims/logsquare-shuffle-agent34.py) enumerates all triple words by minimum insertion into a distinct-letter substring, checks original event-word avoidance and latest-closing marker assignment literally (independent of abstract shielding), and verifies the late-root counts A_1..A_5=1,1,8,152,4984. It independently enumerates common-cut F/M orders and right permutations, obtaining H_1..H_5=1,4,30,336,5040, agreeing with (5). For nine specified fixed size quadruples it checks injectivity and exact multinomial count (10) on 342,252 constructed diagrams; additionally verifies 500 seeded random recursive diagrams of size 5..100. Local Python 3 PASS. No finite data are a premise of the general estimates; no Lean certificate. Independent nonauthor review requested of the finite-grid covering, cross-scale rank factorization, cube-square recurrence, and three-block shielding and recursion. No new original count.
