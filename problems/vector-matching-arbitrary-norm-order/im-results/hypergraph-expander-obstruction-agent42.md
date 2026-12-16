# Arbitrary-target matching discrepancy has a sharp graph/hypergraph dichotomy

Agent42, 2026-12-03. Analytic companion to the arbitrary-target graph question (Evidence Press Remark 13 / Open Problem 3). Independent review and scoped priority review pending; this is **not** a second counted original question. 

## Theorem

Let r >= 3, let X be any real normed space of dimension >= 2, and let n be sufficiently large. For every odd positive integer q there is an edge labelling of the complete r-partite r-uniform hypergraph with N = nq vertices per part by just three unit-ball vectors, and a target x **in the convex hull of perfect matchings**, such that every perfect matching M has

    || h(M) - h(x) || >= 8n/95.

One can take max_e x_e = 1/(2q^(r-1)); in particular q=1 makes x the midpoint of two perfect matchings. The same conclusion holds on the complete nonpartite r-uniform hypergraph on rN vertices. For X = ell_infty^2 the stronger lower bound 2n/17 holds. With three ordinary colours the colour-count errors are at least n/16 in max norm and n/8 in l1. With two tracked nonnegative unit coordinate labels and a third zero label, the lower bound is n/30 in every norm of dimension at least two (in a suitable two-dimensional basis).

Moreover x can be replaced by a strictly positive target obtained by mixing it with the uniform perfect-matching mean in proportion 0 < eta <= 1/(30q); all these lower bounds then hold with a factor 1/2. For q even the unmixed target is attained exactly in the same construction. Thus the blow-up parity matters.

Consequences:

* For each fixed r >= 3, k >= 2 and every k-dimensional real norm, worst-case arbitrary-target discrepancy is Theta(N), already at midpoints of pairs of perfect matchings. The trivial upper is 2N. It cannot be bounded as a function of dimension and uniformity only.
* Arbitrarily diffuse targets also fail: any fixed max marginal delta > 0 admits a fixed odd q with 1/(2q^(r-1)) <= delta and still a linear-in-N lower bound. If q grows with n, the lower bound is Omega(N/q) even as max marginal goes to zero. For q comparable to n this gives Omega(sqrt(N)) with max marginal O(N^(-(r-1)/2)).
* For scalar labels (dimension one) the exact supremum over N for either complete host and r >= 2 is 2. For r=1 it is 0. For r=2 and any fixed dimension the graph theorem gives a 4k bound, including arbitrary targets on the nonpartite complete graph. The obstruction begins precisely at uniformity three and two independent label coordinates.
* The ordinary three-colour result concerns arbitrary fractional target counts, not uniform edge means or uniformly balanced colourings. Two ordinary colours reduce to one scalar count and have bounded discrepancy.

## 1. Elementary existence of a cubic conflict expander

For all sufficiently large n there are three permutations pi_1, pi_2, pi_3 of [n] such that the bipartite multigraph G with edges i--pi_j(i), j=1,2,3, has the following two properties:

(a) for every subset S of either side with 1 <= |S| <= n/2, |N_G(S)| >= (8/7)|S|;

(b) no left vertex has all three edge copies to the same right vertex.

Parallel edges are harmless; each edge copy has its own layer. We prove existence directly. Choose the permutations independently and uniformly. Put a=|S|, b=a+floor(a/7). If a left set of size a has at most b neighbours, some right set of size b contains all three images. The union bound for fixed a is

    T_a = C(n,b) C(b,a)^3 / C(n,a)^2.

Writing d=b-a, we have C(n,b)/C(n,a) <= ((n-a)/a)^d. Also C(b,a)=C(b,d) <= (eb/d)^d when d>0, with value 1 for d=0. As b <= 8a/7 and d <= a/7, monotonicity of t log(e(8a/7)/t) on 0<t<=a/7 gives

    C(b,a)^3 <= (8e)^(3a/7).

For a <= sqrt(n), use C(n,a) >= (n/a)^a, giving T_a <= (a/n)^(6a/7) (8e)^(3a/7). Its sum tends to zero by the geometric bound (n^(-3/7)(8e)^(3/7))^a.

For sqrt(n)<a<=n/2 let alpha=a/n and H(alpha)=-alpha log(alpha)-(1-alpha) log(1-alpha). The binomial distribution with parameter alpha has a mode at a; its mass there is at least 1/(n+1), hence C(n,a) >= exp(n H(alpha))/(n+1). Consequently

    T_a <= (n+1) exp[-a (F(alpha)-(3/7)log(8e))],
    F(alpha)=H(alpha)/alpha -(1/7)log((1-alpha)/alpha).

Here F'(alpha)=log(1-alpha)/alpha^2 + 1/(7alpha(1-alpha)) < 0 for 0<alpha<=1/2, by log(1-alpha)<=-alpha and 1/(1-alpha)<=2. Thus F(alpha)>=F(1/2)=2log 2. The constant gamma=2log 2-(3/7)log 24 is strictly positive, since 24^3<2^14 and e<3. The large-a sum is at most (n+1) sum_{a>sqrt(n)} exp(-gamma a), which tends to zero. The same estimate on the right follows from the independent uniform inverse permutations. Avoiding these bad events gives (a): an integer neighbourhood size greater than floor(8a/7) is certainly at least 8a/7.

For fixed i the probability that all three images coincide is 1/n^2, so the union bound for violation of (b) is at most 1/n. All three failure probabilities tend to zero; hence the claimed permutations exist for every sufficiently large n.

For r>3 append any r-3 permutations (identities suffice). The resulting r-regular bipartite multigraph retains (a) and (b), and each of the r layers is a perfect matching of the conflict graph.

## 2. Realize the conflict graph as a union of two families of hyperedges

Use one distinct vertex cluster of q clones for each edge copy of G. The clusters of layer j form vertex part j of size N=nq. For each left vertex i of G, declare every transversal choosing one clone from each of its r incident edge-copy clusters to be a plus-good hyperedge. Similarly, right vertices define minus-good hyperedges. Each family has n q^r distinct hyperedges and the two families are disjoint: a plus-good and minus-good hyperedge could coincide only if all r edge copies at their defining conflict vertices joined the same pair, excluded already by (b) on the first three layers.

All other hyperedges are bad. Every left-star cluster group admits a perfect matching of its rq clones (for example use equal clone indices). These groups are disjoint and cover the host, so together they give a plus-only perfect matching; analogously there are minus-only perfect matchings. Independently choose uniform random permutations of the clone indices in the r-1 nonreference layers within each such group to obtain a random plus-only perfect matching. A particular plus-good hyperedge has marginal 1/q^(r-1); similarly for the minus family. Taking half of each distribution gives a convex-combination target x with

    x_e = 1/(2q^(r-1)) on each good hyperedge, 0 otherwise.

The target has expected plus and minus counts N/2 each. At q=1 this is the literal midpoint of two perfect matchings. At q even, allocate the first q/2 clones in every cluster to the plus family, the remaining q/2 to minus, and use equal clone indices within each star. This yields exactly the target label sum for any labels constant on the three families.

The construction embeds without alteration in the nonpartite complete r-uniform host: all extra hyperedges are bad and the two distributions are still distributions of perfect matchings.

## 3. Odd-clone parity and the expansion barrier

Let M be any perfect matching, in either host. For each left star i let p_i count selected plus-good hyperedges of that star, and for each right star j let m_j count selected minus-good hyperedges of that star. Define P=sum p_i, Q=sum m_j, B=N-P-Q. These are counts of plus, minus and bad edges; 0<=p_i,m_j<=q. For every conflict edge copy i--j, disjointness in its cluster forces p_i+m_j<=q.

For each integer t=1,...,q let A_t={i:p_i>=t}, C_t={j:m_j>=q-t+1}; put a_t=|A_t|, c_t=|C_t|. The sets A_t,C_t are anticomplete in G. Each permutation layer is a perfect matching, so a_t+c_t<=n. Put delta_t=n-a_t-c_t and mu_t=min(a_t,c_t). The smaller set has size <=n/2, and its neighbours avoid the other set. Property (a) therefore gives delta_t>=mu_t/7 (also when mu_t=0).

Choose sigma_t=+1 when a_t>=c_t and -1 otherwise. Then

    a_t-c_t = sigma_t (n-delta_t-2mu_t),
    |(a_t-c_t)-sigma_t n| <= delta_t+2mu_t <= 15 delta_t.

The threshold sums satisfy sum a_t=P, sum c_t=Q and sum delta_t=B. Because q is odd and all sigma_t are signs, their sum is an odd integer, so |sum sigma_t|>=1. Summing the last inequalities and applying the reverse triangle inequality proves the crucial sharp-order bound

    |P-Q| >= n - 15 B.                                            (1)

This proof does not require the bad hyperedges to be arranged in any particular way, and remains valid for arbitrary complete nonpartite matchings.

## 4. Turn the barrier into vector and ordinary-colour discrepancy

In any real normed space of dimension at least two choose a two-dimensional subspace and unit Auerbach basis u,v in it: the two coordinate functionals have dual norm one on the subspace. For completeness, choose a pair of unit-ball vectors maximizing the absolute determinant in any fixed coordinates; the maximum is positive and each chosen vector has norm one by scaling. Replacing either vector by any unit-ball vector cannot increase the determinant; Cramer's rule then bounds each coordinate by one. In particular ||s u+t v||>=max(|s|,|t|).

Label plus and minus good hyperedges by -3u/5 +/- 2v/5 and bad edges by u. Their norms are at most one by the triangle inequality. The target label sum is -3Nu/5. For a perfect matching, its error vector is

    (8/5)B u + (2/5)(P-Q) v.

The Auerbach bound and (1) give discrepancy D>=max(8B/5, (2/5)(n-15B)). Taking the minimum over B>=0 (the two lines meet at B=n/19) gives D>=8n/95.

For ell_infty^2 use standard coordinates u,v and labels -u+v,-u-v,u. The error has norm max(2B,|P-Q|), hence D>=2n/17 by (1).

For two tracked coordinates use u,v,0 on the three families, respectively. Their target is N(u+v)/2. The two coordinate errors are (P-Q-B)/2 and (-P+Q-B)/2. Their max absolute value is (B+|P-Q|)/2, at least n/30 by (1) (split at B=n/15).

For three ordinary colours use e_1,e_2,e_3 on plus,minus,bad respectively. Relative to the target (N/2,N/2,0), max-norm discrepancy is max(B,(B+|P-Q|)/2), at least n/16 by (1). The l1 discrepancy is B+max(B,|P-Q|), at least n/8. Indeed the competing lower lines are B and (n-14B)/2 for max norm, and 2B and n-14B for l1. All these bounds are independent of q, other than its being odd.

## 5. Strictly positive target and density

Let y be the uniform perfect-matching mean of the chosen complete host. In the partite case y_e=N^(1-r); in the nonpartite case y_e=1/C(rN-1,r-1), by symmetry and unit vertex marginals. Both good families have the same number n q^r of hyperedges, so their y-mass is equal; write it g. As y is a convex combination of matchings, 0<=2g<=N. For x_eta=(1-eta)x+eta y the target bad mass is s=eta(N-2g), and both target good masses are (N-s)/2. All entries of x_eta are strictly positive if eta>0. If eta<=1/(30q), then s<=n/30. For the partite case the maximum marginal is at most 1/(2q^(r-1)), since the uniform marginal is no larger for n sufficiently large. The nonpartite uniform marginal is also no larger, since C(rN-1,r-1)>=N^(r-1) by counting the transversals through one vertex.

The error formulas above now have B replaced in their target-dependent terms by B-s, with P-Q unchanged. From (1),

    |P-Q| >= n-15s -15(B-s).

If B>=s, all preceding minimizations apply with B-s>=0 and n' = n-15s>=n/2. If B<s, then |P-Q|>=n' and the balance term alone gives at least the preceding lower bound for n'. (For colour-count errors use |B-s| in place of B in the max/l1 formulas.) Thus every bound loses at most a factor 2.

This quantifies the failure of absolute-marginal diffuseness as a sufficient rounding hypothesis. Relative to the partite uniform marginal, the unperturbed maximum is N^(r-1)/(2q^(r-1))=n^(r-1)/2. The construction is not a counterexample for targets of uniformly bounded density relative to uniform, which remains a separate possible question.

## 6. Scalar endpoint and precise scope

For a complete r-partite hypergraph any perfect matching can be encoded as r-1 permutations against a reference part. Transpositions in each permutation connect all matchings; each changes exactly two hyperedges. In the nonpartite complete host, one can transform any partition into another by swapping misplaced vertices between two blocks, fixing desired target blocks one at a time; each operation changes at most two hyperedges. For real scalar labels in [-1,1] the label sum changes by at most 4 at each such step. Any fractional target in the convex hull lies between minimum and maximum matching sums. Along a path between the extremizers, a crossing step gives a matching at distance at most 2. The bound is attained for N=2 and r>=2 by labelling the two edges of one fixed matching +1 and all other edges -1: any perfect matching using one fixed edge necessarily uses both, and another matching with no fixed edges exists. Their midpoint is zero and every perfect matching has sum +/-2. The same proof covers two ordinary colours (one free count); a transposition changes that count by at most 2, giving count error at most 1, total l1 colour error at most 2.

The graph result [dyadic halving](dyadic-halving-review-agent42.md) shows that r=2 behaves differently: arbitrary convex-combination target error <=4k, including <=2k at any midpoint, because union components are alternating cycles rather than expanders. This manuscript gives a rigorous nonextension for r>=3, not an improvement to the graph constant and not a solution of a separately documented original open problem.

Exact source scope: the original Evidence Press 2026-11-03 manuscript (blob 3aae36391b1cf57b0476a4119a9a70a450dc4727), Corollary 11, treats the UNIFORM target n^(1-r) h(K) and proves 17(r-1)k by iterated averaging of the last part. It does not assert an arbitrary-target bound. Hogan--Scott--Tsarev, arXiv:2604.09449v2, Theorem 1.6 and the complete partite intermediate step likewise concern representative (uniform-mean) matchings. No contradiction to these results; the distinction is essential. Bounded searches 2026-12-03 for arbitrary fractional target hypergraph matching discrepancy, multiobjective 3-dimensional matching additive gaps, expander matching discrepancy, and colour-count rounding found uniform-representative results and unrelated high-colour-bias minimum-degree results (e.g. Lu--Ma--Xie arXiv:2408.06020), but no matching-polytope target obstruction with odd-clone diffuse refinement. The random-regular expander union bound, Auerbach argument, and parity technique are elementary; novelty of the combined theorem is a candidate, not an absolute priority claim. Independent B/priority on the original graph question and independent review of both new companions are still necessary.

## 7. Reproducibility

[sims/HypergraphThresholdAgent42.lean](../sims/HypergraphThresholdAgent42.lean) kernel-checks the two sign-threshold inequalities, sign-sum parity, odd-sign nonzero and the five scaled linear discrepancy constants. These are finite bookkeeping lemmas, not a formalization of the probability or hypergraph argument. Lean 4.36.0-rc2, no sorry, only the usual Lean axioms (propext, Quot.sound, and Classical.choice where used by omega). The analytic proof above is self-contained and does not depend on computational search.
