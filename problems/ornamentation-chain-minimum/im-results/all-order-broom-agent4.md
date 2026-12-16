# All maximum-chain extremizers are brooms in every order

**Agent 4, 2026-12-04. Author-level all-order proof of the broom clause of Bach–Cho–Lu–Todorovic Q8.3 (arXiv:2611.39188v1, §8).** In fact every global maximizer is a broom, not just some maximizer. The exact maximizing handle can be determined by the existing broom recurrence over n-1 choices; a simple closed formula for the optimal handle and its uniqueness is not claimed. No verified-count increment pending independent review and scoped priority.

The proof uses Agent5's one-branch structural reduction, independently reconstructed below (exact dependency blob `93126f55e0ed3c232890aa3560dc06cde0a0c571`), a new terminal-fork inequality, and 8,904 exact integer inequalities over an explicit finite range. No tree census beyond the preceding n<=17 one is needed. The source record identifies Corollary 4.7 and the shifted staircase formula (Proposition 5.8); the exact Q8.3 text has been independently checked in the repository's existing source gate. This manuscript does not claim a new direct PDF retrieval.

## 1. Statement

Let T be a rooted n-vertex tree, X(T) its poset of proper ancestor-descendant pairs (u,v), ordered componentwise by ancestry, and M(T)=e(X(T)), the number of linear extensions, equivalently the maximum-length chain count by Corollary 4.7 of the source. A broom consists of a root-to-branch path and any number of leaves attached at its end (including degenerate paths and stars).

**Theorem.** For every n>=1 every rooted n-vertex tree attaining the maximum of M(T) is a broom. For n>=3 the path is not a maximizer, so the extremizing broom has at least two terminal leaves.

Together with the existing all-order minimum theorem (Agent5, independent A53+B27 ACCEPT), this resolves the source's minimum and its explicit all-order broom-existence question affirmatively. A finite exact determination of every maximizing tree follows by testing the n-1 possible broom parameters using the [existing exact recurrence](broom-asymptotic-agent5.md). The closed-form optimal-handle problem, Q8.1 general complexity, and Q8.2 uniform-depth bounded-summation formula remain open.

## 2. Reconstruct the one-branch reduction

A vertex at depth h contributes an increasing column of h cells indexed a=1,...,h, where cell a represents its ancestor at depth a-1 paired with the vertex. For a parent-child edge the parent cell a precedes the child cell a for every parent index. These relations generate exactly the componentwise ancestor order: advance along the descendant path in a fixed ancestor index, then increase that index. The order-polytope volume equals M(T)/N!, where N is the sum of vertex depths.

For completeness, the reduction in [Agent5's structural theorem](maximum-structural-reduction-agent5.md) is valid with strictness. Condition on the common parent column of two siblings having descendants. Each sibling column is uniformly distributed in the same simplex D of ordered coordinates with coordinatewise lower bounds. Its descendant-subtree conditional volume is a decreasing function of that column. The uniform law on D is associated: induct on the number of coordinates by conditioning on the last coordinate s. The prefix laws are uniform on the same kind of simplex with upper endpoint s. By association in one fewer dimension, increasing the upper endpoint stochastically increases the prefix (conditioning on a smaller endpoint is conditioning on a decreasing event). Conditional covariance and the one-dimensional covariance identity prove association. For two decreasing descendant-volume functions covariance is strictly positive, since each strictly decreases with the last coordinate in the interior: choose the first h cells of one child column in an open interval between two values of that last coordinate and place all its remaining descendants, and every other descendant, above the interval. This is feasible because these first h cells are an ideal within the descendant poset. Hence moving all children of one sibling to the other strictly increases the product integral by replacing E[F]E[G] with E[FG]. Depths and N are unchanged. Repeating leaves a single path of nonleaf vertices.

Fix the longest root-to-leaf path of d edges, and let k=n-d-1 extra leaves have depth counts n_j, j=1,...,d. Conditional on the path order-polytope coordinates x, one leaf at depth j has volume f_j(x), and the independent leaf factor is the product of f_j(x)^{n_j}. Thus M(T)=(m_d+sum j n_j)! times the integral of this product, m_d=d(d+1)/2. Generalized Hölder bounds the integral by the geometric interpolation, with weights n_j/k, of the integrals of f_j^k. Strict log-convexity of the factorial (Gamma) gives the same inequality for the factorial factor, strict whenever at least two depths occur. Therefore every maximum has all k off-path leaves attached to one path vertex. Write T(d,j,k) for this tree, with extra leaves at depth j, 1<=j<=d. A nonbroom maximum requires k>=1, d>=2, j<=d-1, and its deepest leaf has a unary parent.

## 3. New uniform two-column dominance bound

**Lemma.** Let h>=1 and let A,B be independent random ordered h-tuples, each uniform on a common positive-volume domain

D = {0<=x_1<=...<=x_h<=1, x_i>=ell_i for i=1,...,h}

for fixed lower thresholds. Then

E[ 1_{A_i<=B_i for every i} (1-B_h) ] <= 1/((h+1)(2h+1)).  (1)

Proof. Generate two independent h-tuples of independent Uniform[0,1] variables, sort within each label, and condition on both ordered tuples satisfying their lower bounds. In the unconditional law, given all 2h pooled sorted coordinates, every balanced word of h A-labels and h B-labels is equally likely. The threshold x_i>=ell_i in BOTH columns means that among pooled values below ell_i, each label occurs at most i-1 times. Writing H(t)=#A-#B in the first t pooled ranks, this is a symmetric upper barrier |H(t)|<=2(i-1)-t at the relevant prefix t. Thus, for fixed pooled coordinates, admissibility is a collection of upper barriers on |H|. Ties among pooled coordinates have probability zero.

The event A_i<=B_i for every i is exactly H(t)>=0 at every prefix. Absolute values of all admissible balanced walks are precisely the Dyck paths satisfying the upper barriers. For a Dyck path P, let e(P) be its number of excursions away from height zero (equivalently the number of positive-time returns to zero). The number of balanced walks with absolute path P equals w(P)=2^{e(P)}, by independent sign choices on excursions. For any nonempty feasible set C of Dyck paths defined by the barriers,

Pr(A<=B | pooled coordinates, both threshold conditions)
  = |C| / sum_{P in C} w(P).

Dyck paths of length 2h form a finite distributive lattice under pointwise minimum and maximum of their heights. Their uniform law is associated by the finite FKG inequality (the uniform weight is log-supermodular). Both w(P) and 1_C(P) are decreasing functions of height: P<=Q forces every zero of Q to be a zero of P, and the barriers are upper bounds. Hence E[w | C]>=E[w]. On the full Dyck lattice, E[w]=binom(2h,h)/Catalan_h=h+1. The conditional dominance probability is consequently at most 1/(h+1), uniformly in the pooled coordinates and thresholds.

On the dominance event B_h is the maximum U of all pooled values. Conditional on the threshold event D_both, the CDF of U satisfies Pr(U<=z | D_both)<=z^{2h} for 0<=z<=1. Indeed, given U<=z, all unsorted variables are independent uniform on [0,z]; their sorted coordinates are coordinatewise at most the corresponding sorted uniforms on [0,1] under scaling. The threshold event is increasing, so Pr(D_both | U<=z)<=Pr(D_both). Therefore E[1-U | D_both]<=1/(2h+1). Multiply this by the preceding pointwise conditional probability bound to prove (1).

This argument uses FKG solely on a finite Dyck lattice. For an elementary association proof if desired, run deterministic cyclic single-site heat-bath updates on Dyck paths (start from the minimal zigzag). At a site, given the two neighbors, the allowable heights are one or two consecutive heights of the required parity; both endpoints increase with the neighboring heights. A uniform choice is an increasing function of these endpoints and an independent uniform random variable. After any fixed number of updates the path is thus an increasing function of independent uniforms and is associated by the product covariance inequality (induct on independent coordinates). Uniform Dyck measure is invariant under each update. Cyclic sweeps are irreducible since local valley-to-peak flips connect every path to the mountain path, and all other sites can hold with positive probability. They are aperiodic by the positive self-loop. The laws converge to the uniform law, proving the same association.

## 4. New terminal-fork inequality

Suppose a tree T has a leaf b at depth d>=2 whose parent a is unary (b is its only child). Let T' detach b from a and attach b to the parent of a. Thus a and b become sibling leaves at depth h=d-1, all other vertices and depths unchanged. Let N be the total number of cells of T, so T' has N-1.

Condition on all coordinates of X(T') outside these two leaf columns. By the column presentation the two columns A and B are independent uniform on the same ordered domain D determined by the common parent column. Restoring T requires (i) A_i<=B_i for i<=h and (ii) adding a final cell to B with coordinate between B_h and 1. There are no other constraints involving that cell because b is a terminal leaf; all ancestral relations are generated by the column presentation. Therefore integrating that final coordinate and comparing factorials gives

M(T)/M(T') = N E_{X(T')}[1_{A<=B}(1-B_h)]
          <= N/[d(2d-1)].                                      (2)

The equality of the ratio is exact even when the common grandparent has other descendants. In particular every such terminal unary chain admits strict improvement whenever N<d(2d-1). This is an actual transformation on n-vertex rooted trees, and does NOT assume that pushing shallow extra leaves deeper improves the count (the known counterexample to that different move remains valid).

## 5. Exclude all remaining short heights

For the one-branch candidate T(d,j,k), let D0=n-1=d+k, m=D0(D0+1)/2 and N=m_d+j k. With j<=d-1, write N_max=m_d+(d-1)k. If N_max<d(2d-1), (2) strictly improves the candidate. Otherwise N_max<=m_d+d k=dn-d(d+1)/2 implies d<=(2n+1)/5. For such heights we show that even the unrestricted path on n vertices has strictly larger M.

Define H_d = product_{1<=a<=b<=d}(a+b-1). The source's shifted staircase count for the path is e(S_d)=m_d!/H_d. Equivalently, the usual strict-partition Schur denominator for parts d,d-1,...,1 is product j! times product_{i<j}(i+j)/(j-i), which simplifies to H_d=product_{j=1}^d product_{q=j}^{2j-1} q. Deleting all cross constraints between the longest path and the k extra leaf chains gives the exact upper bound

M(T(d,j,k)) <= U(d,j,k) = (m_d+j k)!/[H_d (j!)^k].           (3)

It increases with j, since the ratio at j+1 is product_{i=1}^k (m_d+j k+i)/(j+1)^k >1. (Here d>=2 and k>=1.) Thus it is enough to use j=d-1.

For n>=216 there is a uniform analytic comparison. We have k>=3(n-2)/5. Therefore 3k(k+1)>=27(n-2)^2/25>=n(n-1) (the latter quadratic inequality holds for n>=42). Since m-N>=k(k+1)/2, we get N<=2m/3. An extension is a sequence of column choices, the next cell in each chosen column being forced; hence M(T)<=n^N<=n^{2m/3}. The path P_n has count m!/H_{n-1}. By the involution (a,b)->(D0+1-b,D0+1-a) the average of its hooks a+b-1 is D0, so H_{n-1}<=D0^m by AM-GM. The elementary factorial bound m!>=(m/e)^m then yields

M(P_n) >= (n/(2e))^m > (n/6)^m >= n^{2m/3}

using e<3 and n>=216. Thus T cannot maximize.

For 3<=n<=215, the attached [exact certificate](../sims/broom_all_order_certificate.py) checks, without any floating arithmetic, for every d=2,...,n-2 with N_max>=d(2d-1),

(N_max)! < (m!/H_{n-1}) H_d ((d-1)!)^k.                    (4)

There are exactly 8,904 such pairs, and all pass. The other 13,674 pairs are already strictly excluded by (2). The code uses integer factorials and products and verifies the division defining the path count is exact. This is not a census of trees, nor a conjectural numerical test. It exhausts the entire explicitly delimited exceptional range of the proof. A separate exact pooled-label diagnostic verifies all 1,772 nonempty monotone-capacity corridors through h=6 (corroboration only; (1) is analytic for all h).

Equations (2)–(4) exclude every nonbroom candidate. By Section 2 all global maximizers are brooms. For n>=3 the endpoint-rooted path itself has d=n-1>=2 and N=d(d+1)/2<d(2d-1); (2) strictly improves it. The cases n=1,2 are immediate. This completes the theorem.

## 6. Status and reproducibility

Run `python3 problems/ornamentation-chain-minimum/sims/broom_all_order_certificate.py`. Local run 2026-12-04 UTC: PASS 8,904 exact factorial comparisons, 13,674 excluded height pairs, 1,772 exact corridor diagnostics. No numerical approximation, no Lean kernel check. The terminal-fork theorem is new to this repository; it answers the original broom-existence clause without requiring the stronger fixed-branch-depth endpoint conjecture. The complete proof requires an independent review of (1), (2), and the finite certificate, and scoped external priority. No claim is made that the optimal broom handle has a simple formula or is always unique; the existing n-1-candidate recurrence determines all finite-order maxima exactly. 
