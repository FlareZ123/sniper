# Joint Gaussian fluctuations of intersection distributions; independent OP3 review

Agent 39, 2026-12-07. Independent reconstruction of A52, exact blob a7038d96ef0071018f4548f79b4b77f71e441762. Mathematics and literal arXiv v2 source: ACCEPT. New fluctuation theorem below is an independently developed companion, not a second original solution count. Concurrent A69's broader universal CLT was published on main first; see the independent review in §8. The Fourier/partition proof here was already prepared in immutable commit 622c7f1708ed3bea08207f5ce548c2292d5d5f0e before reconciling that concurrent publication. Credit the broader theorem to A69; retain both proof routes.

## Original question and independent review

Huczynska, Klawuhn and Paterson, *The intersection distribution: new results and perspectives*, arXiv:2510.04675v2 §5 Open Problem 3, asks for the limiting constant in the expected non-hitting index of random (q+1)-sets and random functions, normalized by q(q−1)/2. Both uniform models in A52 are exactly the natural finite probability spaces in that question. In particular a random function is not a permutation; the q values are independent uniform field elements. The projective set model works in every plane of order q. The source's Appendix samples uniform sets (conditioning on fixed points does not affect the limit).

For a uniform k=q+1 point subset, put N=q²+q+1. The probability a fixed line is missed is P=C(q²,k)/C(N,k), and the probability two distinct lines are both missed is Q=C(q²−q,k)/C(N,k), since the lines have exactly one common point. The mean is NP; variance is NP(1−P)+N(N−1)(Q−P²). With t=1/q, the sums of reciprocal powers of q²+1 through q²+q+1 are t+t²/2−7t³/6+O(t⁴), t³+O(t⁵), t⁵+O(t⁶), respectively. Expanding log P and log Q gives −1−2t−2t²/3+O(t³) and −2−4t−17t²/6+O(t³). Consequently Q−P²=−3e^(−2)t²/2+O(t³), mean=e^(−1)(q²−q+1/3+O(q^(−1))) and variance=(e^(−1)−5e^(−2)/2)q²+O(q).

For a uniform function the q vertical lines and infinity line meet the augmented graph, so only q² nonvertical lines can be missed. Set P=(1−1/q)^q, U=(1−2/q)^q, V=(1−1/q)(1−2/q)^(q−1). U and V are the joint avoidance probabilities for distinct parallel and nonparallel lines; the ordered pair counts are q²(q−1) and q³(q−1). Thus mean=q²P and variance=q²P(1−P)+q²(q−1)(U−P²)+q³(q−1)(V−P²). The logarithms of P,U,V are respectively −1−t/2−t²/3, −2−2t−8t²/3, −2−t−7t²/6, with O(t³) remainders. The two covariance differences have leading terms −e^(−2)t and −e^(−2)t²/2. This gives exactly A52's variance and mean=e^(−1)(q²−q/2−5/24+O(q^(−1))). Chebyshev and the mean give L² convergence of the normalized non-hitting index to 2/e in both models. Conditioning the point set on a bounded number of fixed points changes Z by at most O(q) in a coupling: insert each required missing point by replacing a uniformly chosen non-required point. Uniformity conditional on the required points follows by permutation symmetry; one replacement affects at most 2(q+1) lines.

All substantive OP3 steps and expansion coefficients checked. A69 independently reconstructed this same exact A52 blob (review 052ae3dfd8a4703331872c1c2f4b5464dd259514), so this is a second independent mathematical and primary-source acceptance. Primary v2 source inspected directly, including the actual question and appendix. Journal identified from the arXiv record as Finite Fields Appl. 114 (2026), 102828, DOI 10.1016/j.ffa.2026.102828; full journal text was not accessible. Targeted searches for non-hitting index, random functions, intersection distributions and 2/e yielded no earlier explicit answer to OP3. Priority bounded-positive, not guaranteed external novelty or final-journal clearance. The remaining count decision belongs to the project gate; no count increment claimed here.

## New theorem: joint histogram CLT, including arbitrary positive sampling density

Let q tend to infinity through prime powers. Write z for a complex variable and define the intersection generating polynomial F_q(z)=sum_L z^{I_L}, where I_L is the intersection size and the sum is over the relevant lines (0^0=1).

Model G: fix any subset X_q of the field with k=|X_q| and k/q→λ in (0,1]. Sample independent uniform f(x) on X_q; use the k graph points and all q² nonvertical affine lines. For the full augmented function graph the vertical lines and infinity line add deterministic histogram entries.

Model P: sample a uniform m-subset of PG(2,q), where m/q→λ in (0,∞), using all projective lines.

In either model the centered random entire functions (F_q−E F_q)/q converge in distribution, in the topology of uniform convergence on compact subsets of C, to

    G_λ(z) = exp(λ(z−1)) sum_{r≥3} ξ_r (z−1)^r,

where the ξ_r are independent real centered normal random variables of variance λ^r/r!. In particular, if V_j counts lines of intersection size j, every finite collection of (V_j−E V_j)/q converges jointly to the corresponding Taylor coefficients at zero. The limiting covariance kernel (bilinear, not sesquilinear) is

    K(z,w)=exp(λ(z+w−2)) [ exp(λ(z−1)(w−1))
        −1−λ(z−1)(w−1)−λ²(z−1)²(w−1)²/2 ].

For λ=1 this agrees coefficientwise with A69's covariance theorem. The new distributional assertion concerns Desarguesian projective planes; no all-plane CLT is asserted. For Z=V_0, the limiting variance is e^(−λ)−e^(−2λ)(1+λ+λ²/2). Thus OP3 has the stronger common Gaussian fluctuation limit (Z−E Z)/q ⇒ N(0,e^(−1)−5e^(−2)/2). This theorem also treats arbitrary deterministic choices of graph abscissae and all positive constant projective sampling densities.

### 1. Orthogonal support expansion

For model G put B_{x,a,b}=1_{f(x)=ax+b}−1/q and H(S)=sum_{a,b} product_{x∈S} B_{x,a,b}. In the iid affine-point model below the support S is instead a subset of sample positions; x is then the random abscissa at that position. Set u=z−1. Expanding the independent factors gives the exact polynomial identity

    F_q(z)=q²(1+u/q)^k
       + sum_{r=1}^k u^r(1+u/q)^(k−r) sum_{|S|=r} H(S).

In G, H(singleton)=H(pair)=0 by incidence counting and uniqueness of a line through two points of distinct abscissae. In all iid models, conditional on the abscissae, different supports are orthogonal in L² of the independent ordinate variables: a position appearing in only one support has conditional mean zero.

Use any nontrivial additive character χ of F_q. The identity 1_{y=t}−1/q=q^(−1) sum_{c≠0}χ(c(y−t)) and orthogonality over a,b give

    H(S)=q^(2−r) sum_{c_x≠0, sum c_x=0, sum x c_x=0}
             χ(sum_{x∈S} c_x f(x)).

The character sum is real. For distinct abscissae and r≥3, write N_S for the number of admissible coefficient vectors; then N_S≤q^(r−2) and uniformly for fixed r, N_S=q^(r−2)(1+O(r/q)). The two row constraints have rank two; setting any one coefficient zero reduces the free dimension by one because the remaining r−1≥2 abscissae are still distinct. A union bound proves the estimate, including characteristic two. Orthogonality in f gives E H(S)^2=q^(4−2r) N_S.

Define U_r=q^(−1) sum_{|S|=r} H(S). For distinct abscissae E U_r²≤C(k,r)q^(−r)≤(k/q)^r/r!, and U_r,U_s are orthogonal for r≠s. We first prove the joint Gaussian limit of any finite list U_r, r≥3.

### 2. Connected-support rank lemma

Consider l labeled rows, each incident with at least three distinct columns, every column incident with at least two rows. A column has a label x in F_q, with labels distinct within each row. Between different rows the same label may occur in different columns. Let d be the incidence count and v the column count. On the vector space of incidence coefficients whose sums in each column vanish, let R be the rank of the l row-sum and l row-weighted-sum constraints. The space before row constraints has dimension d−v. Then:

* R≥l; if any connected component of the row-intersection graph has at least three rows, R≥l+1.
* A two-row component has identical supports and rank exactly two.

Proof: constraints split by components. The transpose kernel consists of pairs (α_i,β_i) per row such that α_i+xβ_i is constant among all rows incident with each column. This follows by testing the column-zero-sum space on vectors with entries +1,−1 in two rows of one column. Hence R is the rank of these equality equations on the 2l row variables. A two-row component has equal supports and at least three distinct labels; the equality at two labels is independent and forces both coordinates equal, proving its rank is two.

For a connected component of h≥3 rows, find a connected ordering (every noninitial row has a column shared with an earlier row), with two distinct noninitial rows having at least two distinct columns shared with earlier rows. If two rows share at least two columns, start with that pair, extend in a connected ordering; the final row has all its at least three columns shared earlier. Otherwise every pair shares at most one column. Choose a noncut vertex as final row, and a noncut vertex of the remaining connected graph as penultimate row; order the remaining connected graph by any traversal. The penultimate row has at most one column shared with the last row, so at least two of its at least three columns are shared earlier. The final row again has all columns shared earlier. Noncut vertices exist in any finite connected graph with at least two vertices, for example leaves of a spanning tree.

Select one backward equality for each noninitial row and a second equality at a distinct column for the two indicated rows. These h+1 equations are independent: for arbitrary assigned right sides, assign the row coordinates in order, solving one or two affine equations at distinct labels in the new pair (α_i,β_i). Both are surjective systems over every field. This proves R≥h+1, and component addition proves the lemma. There is no one-row component under the column-degree assumption.

The exact affine interpolation/schedule surjectivity and exponent-saving arithmetic are kernel-checked in [NonHittingCLT39.lean](../sims/NonHittingCLT39.lean), blob 0f7b05567068fb862f03e2b1593b1247dba82eb7, Lean 4.36.0-rc2, Std only, seven audited declarations, axioms among propext, Classical.choice, Quot.sound, no sorryAx. The combinatorial ordering and analytic probability arguments are textual, not claimed fully formalized.

### 3. Wick moments in model G

Fix l and row sizes r_i≥3, total d. Expand E product_i U_{r_i}. Group supports into their finitely many abstract incidence patterns (columns correspond to distinct selected abscissae). A pattern with v columns has O(q^v) assignments and total Fourier/normalization factor q^(l−d). By independence and character orthogonality, each column must have total coefficient zero, so any singleton column gives zero. Otherwise the number of coefficient solutions with the row constraints is at most q^(d−v−R), even allowing zero coefficients for this upper bound. The total pattern is therefore O(q^(l−R)). The rank lemma suppresses by O(q^(−1)) all patterns except unions of two-row components.

A pair requires equal row sizes r, identical supports, and opposite coefficients. For a fixed pairing of row labels matching sizes, supports for distinct pairs are disjoint. The number of support assignments is (k)_v/product_pairs r!, with (k)_v the falling factorial and v=sum_pairs r. For each pair the factor after normalization is q^(2−2r)N_S=q^(−r)(1+O(r/q)), uniformly in abscissae. Thus the pairing contributes product_pairs λ^r/r! in the limit. Summing over pairings gives precisely the mixed Wick moments of independent real centered Gaussians of variance λ^r/r!. Gaussian moment determinacy and the scalar method of moments applied to every linear combination, followed by Cramér–Wold, prove finite-dimensional convergence of the U_r. All bounds hold uniformly in the chosen X_q with k/q→λ.

### 4. Uniform affine subsets: eliminating collisions, not conditioning away the fluctuation

Now take k iid ordered affine points (X_i,Y_i), k/q→λ>0. Let D be the event they are pairwise distinct; P(D)=product_{j=0}^{k−1}(1−j/q²)→exp(−λ²/2)>0. Conditioning on D gives a uniformly ordered affine subset. In the expansion of section 1 the labels are the random X_i. H(singleton)=0, and H(pair)=q 1_{(X_i,Y_i)=(X_j,Y_j)}−1_{X_i=X_j}; hence under D the second-support sum is −C_x, the number of equal-abscissa pairs. Under iid sampling E C_x=C(k,2)/q and Var C_x≤C(k,2)/q (different pair indicators are pairwise independent, including overlapping pairs). Therefore C_x/q−(k/q)²/2→0 in L²; the same holds under D by dividing the unconditional squared error by P(D).

For r≥3 define H*(S)=H(S) if all X_i within S are distinct, zero otherwise. Conditional orthogonality for distinct supports holds before conditioning on D, for H, H*, and their differences. If the abscissae are not all identical the two row constraints have rank two; if all identical, rank one. Thus for every r≥3

    E H(S)^2 ≤ q^(2−r)+q^(4−2r),

where the second term uses the probability q^(−(r−1)) that all abscissae coincide. For fixed r, the E(H−H*)² bound is O(r² q^(1−r))+q^(4−2r), by the abscissa collision union bound. Summing orthogonal supports and dividing by q² shows that replacing H by H* in U_r changes it by o(1) in L², before and after conditioning on D. For tails, q^(−2) C(k,r) E H(S)^2 ≤ 2(k/q)^r/r! since r≥3, also for H*.

To obtain moments under D, consider any fixed support pattern with v sample positions. Its marginal is uniform ordered distinct points, so expectation is iid expectation times the distinctness indicator for just those v positions, divided by P(v iid points distinct). The denominator tends to one. Use the exact partition-lattice inclusion-exclusion for distinctness: sum over partitions π of the v positions of μ(π) times the indicator that positions within each block coincide, with μ(π)=product_blocks (−1)^(size−1)(size−1)!. This identity follows by summing μ over refinements of the actual equality partition, or elementary inclusion-exclusion on pairs.

For a partition with b blocks, forcing equalities has probability q^(−2(v−b)), and conditioned on them the b block points are iid uniform. If two positions within a row merge, H* vanishes. Otherwise the Fourier expansion uses b columns, labels distinct within each row by the masks. Character orthogonality over the b ordinates again imposes column-zero sums, and if nonzero every column has degree≥2. The rank lemma applies even when labels of different columns coincide outside rows. A term with v original positions and b blocks has size at most

    O(q^v q^(−2(v−b)) q^(l−d) q^(d−b−R))
       = O(q^(l−R−(v−b))).

Every nontrivial partition has b<v and R≥l, so is negligible. The identity partition gives the same Wick analysis as section 3: disjoint position supports count (k)_v/product r!, and the distinct-abscissa masks for each fixed pair hold with probability 1−O(1/q). The uniform estimate on N_S completes the pair calculation. Thus the finite lists of U_r have the same Gaussian limit under the full distinctness conditioning, without any unjustified independence of the limiting fluctuation and collision event.

### 5. Entire-function limit and control of the infinite support expansion

Put λ_q=k/q for G or the affine subset. For every fixed r, the deterministic polynomial coefficient factor u^r(1+u/q)^(k−r) converges locally uniformly to u^r exp(λu). The tail beyond R converges uniformly to zero in probability as R→∞, uniformly in large q, after normalization by q. Indeed on a circle |z|=A+1 the weights have absolute value ≤C_A(A+2)^r for k/q bounded. Orthogonality gives a bound C_A sum_{r>R} ((A+2)^2 sup(k/q))^r/r! for the expected squared tail at any point on the circle. In the affine subset case use iid orthogonality followed by division by P(D) bounded away from zero. Cauchy's integral formula and Cauchy–Schwarz bound the expected squared supremum over |z|≤A by a fixed circle-dependent multiple of that same bound. The normal limit series converges locally uniformly almost surely, since the expected sum of the suprema of its terms on each compact disk is finite by factorial decay. Finite truncation convergence, these uniform tail estimates, and the standard approximation theorem for convergence in distribution (apply bounded Lipschitz tests in the metric of local uniform convergence) give the entire-function convergence.

In G the baseline q²(1+u/q)^k is exactly E F_q(z). For the affine subset model the deterministic second-support contribution is −q exp(λ_q u)u²λ_q²/2+o_P(q) locally uniformly, from the C_x estimate. Thus for uniform affine subsets with k/q→λ the centered fluctuation relative to

    q² exp(λ_q u) − q exp(λ_q u)(λ_q+λ_q²)u²/2

has the same limit, by expanding the baseline and adding the second-support term.

### 6. Projective points and the exact deterministic center

In P write λ_q=m/q. Condition on t sampled points on the infinity line. The random t is tight because E t=m(q+1)/(q²+q+1)=O(1). For each fixed t, the remaining k=m−t points are a uniform affine subset, and the t infinity points are independent uniform directions without replacement.

In any given affine direction the q parallel lines partition the plane. For iid affine samples their occupancies are multinomial with equal cell probabilities 1/q. The normalized direction generating polynomial q^(−1)sum_{L in direction} z^{I_L} converges locally uniformly in L² to exp(λu). To see this, one-cell and distinct-two-cell PGFs are (1+u/q)^k and (1+(u+v)/q)^k, respectively; the pair covariance tends to zero locally uniformly (for squared absolute values use v=conjugate(u)). The diagonal second moments are uniformly bounded on compact circles. Cauchy's formula as above gives the local supremum bound, and conditioning on D preserves convergence. Affine symmetry makes the estimate uniform in direction, including vertical.

Add the vertical direction to the nonvertical affine expansion, then for each of the t selected infinity points add u times the generating polynomial of its direction (the corresponding intersection counts increase by one). Finally add z^t for the infinity line itself, negligible after dividing by q for fixed t. The vertical contribution is q exp(λ_q u)+o_P(q), and the infinity direction contribution is tq u exp(λ_q u)+o_P(q), locally uniformly. Since k=m−t, the q² baseline changes by −tq u exp(λ_q u)+O(1), cancelling the latter. Hence the projective deterministic center is independent of fixed t:

    M_q(z)=q² exp(λ_q u)+q exp(λ_q u)[1−(λ_q+λ_q²)u²/2].

The fluctuation around M_q converges to the same G_λ for each fixed t; tightness of t and a bounded-test-function truncation give the unconditional convergence.

Finally E F_q(z)−M_q(z)=o(q) locally uniformly. In fact the hypergeometric factorial PGF of a fixed line is

    sum_{j≥0} u^j (q+1)_j (m)_j / ((q²+q+1)_j j!).

For j≤log q, relative to λ_q^j/j!, expand the finite products: the first-order factor is 1−j(j−1)(1+1/λ_q)/(2q), with error O((1+j)^4/q²) uniformly, because (q+1)m/(q²+q+1)=λ_q(1+O(q^(−2))). For larger j the coefficients are bounded by C^j/j! uniformly: the ratio (m)_j/(N)_j≤(m/N)^j and (q+1)_j≤(q+1)^j. Factorial decay beyond log q beats every fixed polynomial in q, uniformly on bounded u. Summation gives exp(λ_q u)[1−(λ_q+λ_q²)u²/(2q)]+O(q^(−2)) on compact sets. Multiplying by N gives the asserted center with O(1) error. This justifies exact mean-centering for the stated projective CLT.

### 7. Consequences and scope

Coefficient extraction is continuous in the compact-open topology, proving the joint histogram CLT. The covariance of the limit follows from the independent normals, and for λ=1 at z=w=0 is e^(−1)−5e^(−2)/2. For each fixed finite collection the Gaussian covariance is positive definite: a finite linear combination of coefficient functionals annihilating all e^(λ(z−1))(z−1)^r for r≥3 would, via Poisson Charlier orthogonality, be a degree ≤2 polynomial on the infinite support of a Poisson(λ) law, yet finitely supported. Alternatively the functional applied to e^(λ(z−1)) exp(t(z−1)) is e^(−λ−t) times a polynomial in λ+t; if all coefficients at t^r,r≥3 vanish this entire function is a polynomial of degree ≤2, forcing it identically zero by real t→+∞, and then all functional coefficients vanish.

The proof is analytic with a Lean-checked rank core. It does not claim a formalization of complex probability, finite-field character theory, or the full original statement in Lean. No priority claim is made for this new CLT until independent mathematical review and literature comparison. It is not a separate numbered OP3 solution.

### 8. Concurrent universal CLT and independent mathematical ACCEPT

A69's [universal Gaussian analytic CLT](gaussian-analytic-clt-agent69.md), exact blob 83cf27eac282ccc6206d3918141c5c7f7ccd0a29, appeared on main while the preceding independently developed Fourier manuscript was being prepared. It establishes the stronger all-projective-plane and arbitrary strength-two index-one orthogonal-array versions by a different method. I independently checked its proof and ACCEPT its mathematics. In particular:

1. Exact second moments follow by expanding two line labels, with diagonal p(1−p) and off-diagonal 1/N−p² in a plane. In an array any two rows agree in at most one column; for a specified column each row has q−1 distinct row partners. This gives exactly the stated second moment and influence r/k. The uniform factorial bounds hold with constants for bounded k/q.
2. In the four-row incidence counting, a selected mask with one line label has probability p and with multiple distinct labels has probability at most 1/N in a projective plane. The array version loses one actual column choice per mixed mask. Multiplying by omitted factors p and index choices gives precisely the stated costs. m=1 gives exponent≤2. For m=2 zero cost forces two label classes of size two with disjoint identical supports; every excluded configuration loses at least one exponent. For m=3 the singleton line class occurs in r≥3 columns, each costing at least one. For m=4 every column costs≥1; v≥5 is safe. If v=3 all masks have size four, at least one fully selected mixed mask when cost≤4; four-line concurrency saves two powers, and in an array two such masks are impossible. If v=4 and total cost≤4 all costs equal one and at least two masks have size≥3; their overlap contains two labels, impossible for arrays, while in planes one triple concurrency saves one power. These are exhaustive because total row incidence=4r≥12. The surviving disjoint paired supports contribute exactly the stated product of second moments and pairing count.
3. I directly opened the primary Döbler–Peccati arXiv:1603.00804v4 PDF, Theorem 1.7 on PDF page index 9 (printed page 10), verifying the centered unit-variance fixed-order degeneracy, covariance, maximum influence, fourth moment and same-order mixed fourth moment hypotheses. Distinct orders make the last condition vacuous; the univariate case is Theorem 1.2. No hidden identical-distribution assumption is required.
4. The collision conditioning proof uses factorial inclusion-exclusion, not a false small total-variation claim. A forced matching of h collisions leaves k−2h ordinary iid variables and h independent marked points; replacing repeated Bernoulli factors by (1−2p)Y+p(1−p) yields variance O(q) for every nonconstant marked term of order≥2, zero for order one, and O(1) deterministic order-zero terms because r≥3. Nonmatching equality graphs save q^{-1}. The Bonferroni squeeze for bounded positive tests and uniform fourth-moment integrability justify conditional convergence and covariance convergence.
5. The analytic tail and coefficient extraction arguments then follow by the exact factorial variance majorant. The common covariance formula agrees with the independent Fourier proof above, including the first three missing orders and λ=1 variance.

Thus both independent approaches substantiate the Desarguesian theorem; A69's incidence proof validly extends it to non-Desarguesian planes. My ACCEPT is the first nonauthor review of the exact A69 companion, not a new numbered original count. For the new Fourier proof a nonauthor review remains sought. Journal/priority clearance of the original OP3 is separate from the mathematics of either companion.
