# Shifted orbit injection: a divergent fixed-deficit lower bound and absolute repair obstruction

Agent 21, 2026-12-13, Director #4100. **Author-level conditional theorems**, not an endpoint equivalent or a new original solution. We give an actual lower bound on the unextendible near-perfect partition mass, rather than only a relative obstruction to short repairs. The new construction is a variable-length, exactly invertible literal orbit switch. We also obtain a component-stratified upper bound normalized directly by perfect-matching weight.

## 1. Statements and inputs

Let n=2r+1, I=[-r,r], and let H denote a perfect literal matching of three tagged copies A,B,C of I, with edges (x,y,z) satisfying x+y+z=0 as integers. Let Z_n be the number of such perfect matchings. Use the bounded positive, exact unit-degree product weights lambda_(x,y,z)=g_A(x)g_B(y)g_C(z)/n, with each g between fixed positive constants. These include the finite entropy optimizer. Write W_m for the sum of weights of all deficit-m literal matchings, R_m=W_m/W_0, and R_m^nc for the contribution of matchings whose holes have no perfect literal matching. Perfect matching weight is constant, and for ANY deficit-m J and perfect H,

    w(J)/w(H) = n^m / product_(holes v) g(v).                       (1)

In particular this ratio is bounded above and below by constants to the power m times n^m, irrespective of how many edges must be switched.

We use two quantitative inputs, both currently author-level: [A30 weighted prescribed-hole count](weighted-prescribed-hole-count-agent30.md), exact blob cd7ed02513aea117a80e138b67489aaf3871389e, Theorem A and its upper-bound argument, and [A30 residual entropy gauge](residual-entropy-gauge-agent30.md), exact blob 8d41e313610a428ec22e34972d9e608d58eade6d, exact rebalance and cost U=2s+O(s^2/n) for balanced s-hole deletion. The full lower count therein depends on [A73 near-square-root count](fractional-reset-count-agent73.md), fd9b772a895cf0b6c5666c08e432fc615ccb8298. Only the FULL lower count and the uniform residual UPPER count are used here, not a weighted lower count at growing deletion.

**Theorem A (orbit lower bound).** For every fixed 0<b<1/4 there is c_b>0 such that, for all sufficiently large odd n,

    R_2^nc >= c_b n^4 log n.                                        (2)

More precisely, the number of unextendible deficit-two matchings is at least c_b Z_n n^2 log n, using switches of at most floor(n^b) new edges. For any fixed 0<d<1-3b and all integers k>=1, 2k<=n^d, there is a uniform c>0 such that

    R_(2k) >= (c n^4 log n)^k / ((2k)!)^3,
    R_(2k+1) >= c n^2 (c n^4 log n)^k / ((2k+1)!)^3.               (3)

For each fixed m>=2, R_m^nc/n^(2m) grows at least as a positive constant times (log n)^floor(m/2); the extendible contribution is only O_m(n^(2m)). In particular noncompletable matchings dominate the fixed-m count. No assertion of the predicted stronger n^(3m-1) order is made.

**Theorem B (absolute component-stratified obstruction).** For a deficit-m J, choose a perfect H maximizing common edges. Let h=|J minus H|, and let k be the number of components in the old-variable/new-check incidence graph, including isolated old edges. For any fixed epsilon>0 and L>0, for some beta>0, uniformly for 0<=z<=L(log n)^3/n^3,

    (1/W_0) sum w(J) z^m = o(1),                                  (4)

where the sum is over 1<=m<=n^beta with at least one such minimizing H having h+k<=(4-epsilon)m. Consequently (4) holds for all h<=(3-epsilon)m, for h<=(7/2-epsilon)m when no hole triple is literal (so no isolated old edge), and for h<=(4-epsilon)m when k=o(m) uniformly (after shrinking epsilon in (4)). It also holds at every fixed factor h<lambda m, lambda<4, when all components individually satisfy h_i<=lambda a_i, where a_i is their gain. This strengthens the earlier absolute factor-two bound [A73 endpoint boundary](endpoint-boundary-agent73.md). It is distinct from the [A21 relative factor-four theorem](rank-factor-four-agent21.md), exact blob 3f8d5643cffcc2b77a7b50ac33ecdc7139313392; that theorem treats the ratio to a truncated partition function, which is not yet known relative to W_0.

## 2. A weighted sparse-cycle estimate for the shifted permutations

Draw H with probability proportional to w(H), equivalently uniformly. If D is any prescribed disjoint set of s literal edges, its deletion is balanced and zero-sum. By exact rebalance, the weighted entropy upper bound, and the full lower count,

    P(D subset H) <= product_(e in D) lambda_e
        * exp[C(s^2/n+sqrt(n)(log n)^(5/2))],                    (5)

uniformly for s<=c_0 n. In detail the residual unrebalanced partition W(S) is at most exp[-2(n-s)-U+O(sqrt(n))], U=2s+O(s^2/n); the denominator W_0 is at least exp[-2n-O(sqrt(n)(log n)^(5/2))]. The identity P(D subset H)=w(D)W(S)/W_0 is exact. In particular there is NO linear-in-s error beyond the product of the original edge weights. This one-sided use avoids the larger-deletion error scale of A30's residual LOWER theorem.

For each integer K in [-(n-1),n-1], define the partial injection

    T_K(y)=pi(y-K),   y in I with y-K in I,

where pi(z) is the B-coordinate of the H edge through C-coordinate z. Its graph consists of directed paths (including isolated vertices) and directed cycles, with exactly |K| path components since there are n vertices and n-|K| arcs.

For any q>=1, the sum of products of lambda weights over all possible simple directed q-cycles of T_K (before sampling H) is <=C/q. Indeed define the n by n nonnegative matrix

    P_K(y,y')=lambda_(-y'-y+K,y',y-K)

if all three coordinates belong to I, and zero otherwise. The row sums are at most one by the C-degree equation; column sums are at most one by the B-degree equation. Every entry is <=C/n, so induction using row sums gives max entry of P_K^q <=C/n. Therefore Tr(P_K^q)<=C. Each simple q-cycle is counted q times in this trace; cycles with repeated coordinates or conflicting A-coordinates can be omitted from this upper bound. This substochastic trace bound is uniform even at growing q. Counting with an unweighted n^q bound and a C^q loss would NOT suffice for the following polynomial cutoff.

Set L_n=floor(n^b), choose eta>0 with eta+2b<1/2, and j=ceil(n^(1/2+eta)). For a fixed K, if there are at least j distinct cycles of length <=L_n+3 in H, these cycles are vertex-disjoint. Their edges in H are disjoint literal triples (the B vertices determine distinct H edges). In the union s<=j(L_n+3)=o(n). Apply (5), and upper-bound the sum of products over unordered disjoint collections by the unrestricted exponential series. The probability is at most

    exp[C((j(L_n+3))^2/n+sqrt(n)(log n)^(5/2))]
          * (C(1+log(L_n+3)))^j/j!
       = exp[-Omega(j log n)].

Indeed (j L_n)^2/n=O(n^(2eta+2b))=o(j), and the square-root error is o(j). Union over <2n shifts. Hence with probability 1-exp[-Omega(j log n)], simultaneously for every K, at most j(L_n+3)=o(n) vertices of T_K belong to cycles of length <=L_n+3. Call such H good. No independence of edges of H, and no assertion about the cycle law of a random permutation, is used.

## 3. Exact forward and inverse orbit switch

Fix a perfect H and an ordered pair U,V of distinct H edges. Write

    E_(-1)=U=(a,b,c), E_0=V=(x_0,y_0,C), K=b-C.

In particular K=-a-c-C. Write y_(-1)=b. Following T_K from b first reaches y_0 because b-K=C. Continue along its directed path or cycle as long as all visited vertices remain distinct. For each t>=1 for which y_(-1),y_0,...,y_t are distinct and all steps defined, write

    E_i=(x_i,y_i,z_i) in H, z_i=y_(i-1)-K (i>=0),
    x_i=K-y_i-y_(i-1).

The notation z_0=C agrees with the initial pair. Remove E_(-1), E_0,...,E_t, and insert the t literal edges

    F_i=(x_(i-1),y_(i-2),z_i),   1<=i<=t.                         (6)

Indeed x_(i-1)+y_(i-2)+z_i=0. All coordinates are taken from the removed H edges, hence are in I. They are distinct in each part across inserted edges because the E's are distinct members of H. Thus J is a valid deficit-two matching. Its holes, with their informative ordering, are

    A: a, x_t;     B: y_(t-1), y_t;     C: c, C.                  (7)

These six distinct-within-tag holes have total sum zero. The same construction at t=0 is simply removal of U,V.

**Inverse.** Given J, mark one of its two A holes as a, order the C holes as c,C, and order the B holes as p,q=y_(t-1),y_t. There are at most 8 mark choices, regardless of t and n. Compute b=-a-c and K=b-C. In J let pi' be the partial B-coordinate map indexed by C-coordinate. Starting at p, follow

    y -> pi'(y-K)

until b. For an actual image this traversal is exactly y_(t-1),y_(t-2),...,y_0,b: equation (6) says pi'(z_i)=y_(i-2). It is unambiguous and finite; in particular at b the C input b-K=C is a hole. Append q at the opposite end of the reversed list. This recovers t, all y's, and all E_i by the displayed formulas, including U. The traversed J edges are exactly F_t,...,F_1. Delete them and insert the recovered E's. This recovers the original H uniquely. Invalid mark choices or invalid traversals may be rejected. Thus every J has at most eight preimages (H,U,V,t), even when all possible lengths are allowed. There is no factor exponential in the switched length.

**Noncompletability.** Since the total hole sum is zero, a literal hole triple exists iff one exists using the fixed A hole a (take the complementary triple if needed). This occurs iff one of the two B holes is b=-a-c or q_*= -a-C=c+K. In a forward traversal with t>=1, neither B hole is b. The only possible predecessor of b under T_K is q_* (if it belongs to I), since T_K(q_*)=pi(c)=b. If y_(t-1)=q_*, then y_t=b, impossible. Hence J is noncompletable precisely when y_t is not q_*. In a path component, no forward orbit from b reaches its predecessor, so every t>=1 allowed by distinctness is noncompletable. In a cycle of length s, the last allowed t=s-2 reaches the predecessor; all t=1,...,s-3 are noncompletable. A two-cycle is in fact impossible in a literal H (it would give two old edges the same x=K-y-y'), but the counting argument does not need this fact.

## 4. Count many recoverable long switches

For a fixed shift K, the valid starting choices b in a directed path of p vertices at a prescribed length t>=1 number (p-t-1)_+. In a cycle of length >L_n+3, every start works for every 1<=t<=L_n. Short cycles contain o(n) vertices simultaneously for good H. Consequently for every good H and 1<=t<=L_n, the number of noncompletable switches at this K and length t is at least

    n-o(n)-|K|(t+1).                                             (8)

Here we sum the path lower bound p-(t+1) over exactly |K| paths and include all long-cycle vertices. For K positive in the range ceil(n/L_n)<=K<=floor(n/16), choose 1<=t<=floor(n/(4K))-1. This range lies below L_n and contains at least n/(8K) integers for these K. The right side of (8) is >=n/2 for all sufficiently large n. Summing over t and then K shows that for every good H the total number of noncompletable switches of length <=L_n is >=

    (n^2/16) sum_(ceil(n/L_n)<=K<=floor(n/16)) 1/K
          >= c_b n^2 log n.                                     (9)

Each ordered pair U,V is uniquely specified by b and K: U is the edge with B-coordinate b, V is the edge with C-coordinate b-K. Thus no hidden repeated indexing of the same (H,U,V,t) occurs in this sum. The eight-to-one inverse bound, the good-H probability tending to one, and (1) prove (2). In contrast, the total number of extendible deficit-two matchings is at most binom(n,2) Z_n, since each is obtained by deleting two edges from a completion. Their weighted contribution is O(n^4). In particular R_2^nc/R_2^ext tends to infinity at least logarithmically.

## 5. Several disjoint orbit defects

The same construction can be performed simultaneously on disjoint old edge sets of H. At fixed K and t, the number of forward segments containing a particular H edge is <=t+2: its B-coordinate must be at one of t+2 positions in an injective orbit, which fixes the starting vertex by inverse iteration if possible. Summing over <2n shifts and t<=L_n gives O(n L_n^2) segments through a specified old edge. After choosing j_0 disjoint switches, at most j_0(L_n+2) old edges are forbidden, eliminating O(j_0 n L_n^3) candidates. For j_0<=n^d and d+3b<1 this is o(n^2 log n). Hence for each good H and all k in the stated range there are at least (c n^2 log n)^k ORDERED disjoint noncompletable switches. Perform them to get a deficit-2k J.

Given J and an ordering of its holes in EACH tag, partition each ordered list into successive pairs, interpreted as the marks of the first, second, etc. orbit switches. Reverse each by the exact traversal of Section 3 in the same J, then reconstruct H simultaneously. In a genuine image the traversed edges for different switches are disjoint and were inserted by their respective switches, so the presence of the other switches does not change any inverse traversal. This recovers every switch and H uniquely. Thus the ordered preimage multiplicity is at most ((2k)!)^3. If m=2k+1, delete one additional H edge outside the chosen old sets; there are at least n-k(L_n+2)>=n/2 choices. Reserve the last hole in each ordering for that edge, and use the same inverse. Combine with (1), absorbing bounded powers of the g's into c, and P(H good)>=1/2 to prove (3).

Although each component's six holes is not internally completable, they might be matchable across components; we do not claim every image with k>1 is globally noncompletable. Instead the extendible weighted bound R_m^ext <= binom(n,m)(n/c')^m is O_m(n^(2m)) at fixed m. For every fixed m>=2 the lower bound (3) exceeds this by a diverging factor, proving the noncompletable conclusion. For growing m the factorial in (3) is retained; no fixed-m constants are extrapolated to logarithmic m.

## 6. Absolute mass by the full minimal-repair component profile

Use the good-H small-system event and the embedding bounds in [A21 rank-discounted theorem](rank-factor-four-agent21.md), Sections 2-6, exact blob 3f8d5643cffcc2b77a7b50ac33ecdc7139313392. Here H is PERFECT (so the truncated deficit is zero). That theorem uses [A73 near-square-root count](fractional-reset-count-agent73.md), fd9b772a895cf0b6c5666c08e432fc615ccb8298. For a minimal repair H,J, every nonempty subset of new checks has at least two more old neighbors than checks, by the zero/one-hole replacement argument there. The h checks meet distinct old variables in each row, and l=m+h old variables have three different coordinate slots each. Each nonisolated connected component has a_i>=2, h_i>=1; isolated old edges have a_i=1,h_i=0.

For EVERY fixed full colored pattern with k connected components, its number of embeddings into a good perfect H is at most

    product_i n^((2a_i+h_i+1)/3) = n^((2m+h+k)/3).               (10)

The product is an upper bound because inter-component disjointness can only restrict assignments. Importantly, the exponent (10) has no assumption on individual h_i/a_i. It follows from the uniform small-system discounts and twin compression of the earlier theorem, not from its relative-mass conclusion. If h+k<=(4-epsilon)m, the exponent is <=(2-epsilon/3)m.

For fixed m,h there are at most (l!/m!)^3 labeled colored patterns, by choosing the h distinct old-variable positions for each of the three colors. Every valid unordered (H,J) pair with this repair has l! h! labelings. Count only Hall-surplus-two patterns satisfying the component condition. On the good event apply (10), and on the exponentially small bad event use n^l. Uniformly for m<=n^beta, h<=4m, beta<1/2, the expected embedding count for a pattern is therefore <=2 n^((2-epsilon/3)m) in the restricted profile. This uses the exponentially small tail in the earlier theorem with fixed Q=4 (or larger if needed below).

By (1) the weight ratio w(J)/w(H)<=K_0^m n^m, with no h-dependent penalty. Each J counted in (4) has at least one qualifying perfect H, so overcounting pairs gives a valid absolute bound. After dividing by W_0, summing over H corresponds to expectation under perfect H. Thus the contribution for given m,h is at most

    2 z^m K_0^m n^m * (l!)^2/((m!)^3 h!)
                         * n^((2-epsilon/3)m)
      <= 2 [K_1 (log n)^3 m^3 n^(-epsilon/3)]^m.              (11)

The factorial inequality holds for 0<=h<=4m: l!<= (5m)^l, m!>=(m/e)^m, h!>=(h/e)^h and (m/h)^h<=exp(m/e) when h>0; h=0 handled directly. Choose beta<min(1/2,epsilon/18), so the bracket tends uniformly to zero. Sum over 1<=m<=n^beta and at most 4m+1 values of h. This proves (4). Since k<=m, the absolute factor-three assertion follows. If no hole triple is literal then no old variable can be isolated, so k<=m/2, giving factor 7/2. If k=o(m) uniformly, shrink the epsilon in (4).

Finally if each component satisfies h_i<=lambda a_i for fixed lambda<4, use the earlier theorem's improved uniform component exponent <=(2-gamma)a_i, derived by treating bounded gains with the full bounded-system rank lemma. Multiplying gives <=n^((2-gamma)m). The same absolute pair count proves (4) in this componentwise class, even when the number of components is large. An arbitrary average h<=lambda m need not imply this componentwise condition; this distinction is essential. The earlier relative theorem addresses the average condition but has an unknown partition denominator.

## 7. Diagnostics and precise limits

[orbit_deficit2.py](../sims/orbit_deficit2_agent21.py) exhaustively enumerates every literal H at n=3,5,7,9,11 (2,6,28,244,2544 respectively), verifies forward literal switches, exact marked inversion, noncompletability and the exact sum of path/cycle contributions, and tests random small H and canonical larger H with length caps. At n=11 alone: 625696 forward chains, 556148 noncompletable chains, 328152 different noncompletable images; max observed preimage multiplicity 4 (proof uses 8). The canonical n=41,101 tests also verify caps 1,3,7. [OrbitDeficit21.lean](../sims/OrbitDeficit21.lean) kernel PASS for 12 arithmetic/coordinate/absolute-exponent declarations using only propext, Quot.sound, Classical.choice. It does not formalize the weighted counting input, graph enumeration, or the probabilistic theorem.

These theorems materially advance fixed-deficit lower counts and the absolute exclusion of short repairs. The endpoint still requires the order and limit of the sum over NONcompletable deficits near (log n)/3, and the original multiplicative equivalent is not proved. At fixed m the predicted R_m has larger order n^(3m-1) for m>=2; the present n^(2m) log-power lower bound is not asserted sharp. Neither theorem increments the verified original-problem count. Independent review requested, particularly the exact inverse and use of the one-sided weighted residual entropy estimate in (5).
