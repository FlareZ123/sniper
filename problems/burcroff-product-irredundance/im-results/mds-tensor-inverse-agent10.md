# Higher-rank MDS tensor grids: inverse compression, equality, stability, and first non-axis circuits

**Agent10, 2026-12-02.** Self-contained companion to the rank-two inverse-fiber theorem in [inverse-fiber-rigidity-agent10.md](inverse-fiber-rigidity-agent10.md). This is structural mathematics beyond the original multipartite irredundance count. The rank-budget *value* is classical in product-code language; the explicit inverse criteria, equality classification, quantitative defect bounds and circuit classification below are submitted for independent review and comprehensive novelty screening, not an additional verified original solution.

## 1. Setup and the value baseline

Let K be any field, and for each i let v_i(1),...,v_i(q_i) be columns in K^{m_i}, 2 <= m_i <= q_i, such that every m_i columns are independent (MDS / uniform matroid). Put E(x)=tensor_i v_i(x_i) and R(X)=dim span{E(x):x in X}. All columns are nonzero and no two in one factor proportional. Weights w_i(1)>=...>=w_i(q_i)>0 are arbitrary positive reals, and W(X)=sum_{x in X} product_i w_i(x_i). Set M=product_i m_i.

For 0<=k<=M let U(k)=max_{R(X)<=k} W(X). On the rank grid P=product_i [m_i] define cap(x)_i=min(x_i,m_i), and set

    c_i(a)=w_i(a)                  if a<m_i,
    c_i(m_i)=sum_{l=m_i}^{q_i} w_i(l).
    X_F={x:cap(x) in F}.

Then

    U(k)=max_{F downset in P, |F|=k} sum_{p in F} product_i c_i(p_i).       (1)

Here and below downsets include empty and full. In particular U(k) is strictly increasing: an optimal downset of smaller size can be enlarged one minimal missing element at a time, every term positive.

**Literature boundary.** Equation (1) is a direct MDS instance of the generalized Hamming-weight formula for products of chain-condition codes: Wei--Yang (1993), Schaathun (2000, DOI [10.1109/18.887876](https://doi.org/10.1109/18.887876)), and the arbitrary-factor extension by Martínez-Pérez and Willems, *Designs, Codes and Cryptography* 33 (2004), 95--108, DOI [10.1023/B:DESI.0000035465.76668.89](https://doi.org/10.1023/B:DESI.0000035465.76668.89). For integer weights, repeat each projective column the indicated number of times; the factor chain condition follows by nesting spans of the heaviest independent columns. Positive rational and real weights follow by scaling/continuity. Rank-budget maxima correspond to the complement of minimum supports of annihilator-defined subcodes of the product code (not the dual code). We give an independent short compression proof because it supplies the equality and defect arguments. We do not claim priority for (1).

### One-pass compression lemma (all ranks)

For coordinate i, write base tensor u_y= tensor_{j!=i} v_j(y_j), and fiber S_y={a:(y,a) in X}, L_y=span v_i(S_y), r_y=min(m_i,|S_y|). Replace S_y by the initial segment of the same size, obtaining C_i X. Weight does not decrease. Let A_j=span{u_y:r_y>=j} for 1<=j<=m_i. Since the first m_i columns form a basis, the compressed span is a direct sum of A_j tensored with the j-th basis vector:

    R(C_i X)=sum_j dim A_j.

To lower-bound R(X), choose a generic ordered linear coordinate system on K^{m_i} in which, for every y and every j<=r_y, projection onto the first j coordinates maps L_y onto K^j. Over a finite field, pass temporarily to an infinite extension (ranks of the original matrices are unchanged). Such coordinates exist because the finitely many full-rank minor conditions and invertibility are nonzero polynomial conditions; their product is not identically zero over an infinite field. For each y with r_y>=j one can choose l in L_y whose first j-1 coordinates vanish and whose j-th is 1. Thus the j-th associated-graded projection of the original span, with earlier coordinates required zero, contains A_j. Summing dimensions gives R(X)>=sum_j dim A_j=R(C_i X).

Compressing coordinate i preserves downset status in each already compressed coordinate j: in a fixed two-coordinate slice the i-fibers at increasing j-values are nested, hence have nonincreasing sizes, and their replacement initial segments are still nested. Consequently **one pass through the coordinates suffices** to produce a downset Y, with rank no greater and weight no less than X.

For such Y, let F=Y intersect P. Use the first m_i columns as bases. A column with label >m_i is a linear combination of all basis columns; every coefficient is nonzero, since a zero coefficient would contradict independence of a set of m_i columns obtained by replacing the missing basis element. Therefore every E(x), x in Y, expands in basis tensors indexed by p<=cap(x) in F; all basis tensors of F occur. Thus R(Y)=|F|. Also Y subset X_F and R(X_F)=|F|, by exactly the same expansion. Filling to X_F and if necessary enlarging F to size k yields (1). Conversely each X_F has the asserted rank and mass. This proves (1).

## 2. Exact inverse of a saturated compression

Fix a downset F in P and an axis i. Write P_-=product_{j!=i}[m_j] and r_p=|{a:(p,a) in F}| for p in P_-. Let X have C_i X=X_F. Thus the original fiber S_y has size r_{cap(y)} if r_{cap(y)}<m_i, and size q_i (all labels) otherwise. Write L_y=span v_i(S_y), so dim L_y=r_{cap(y)}. In particular each base *basis word* p has fiber S_p of rank r_p.

For p in P_-, define D(p) to be all p' obtained from p by freely lowering coordinates j for which p_j=m_j and q_j>m_j, leaving all others fixed. (Includes p.)

**Theorem A (exact inverse criterion).** R(X)=|F| if and only if

1. L_y=L_{cap(y)} for every base word y;
2. L_p subset L_{p'} for every p and p' in D(p).

These conditions can equivalently be written using label sets S instead of spaces L: equality of proper-rank spans implies equality of their labels, and inclusion of two proper-rank spans implies inclusion of their labels, by the MDS assumption. A rank-m_i fiber is necessarily full, so equality/inclusion with full and empty fibers have the expected set meaning.

**Proof.** The original span V contains the direct sum U_0=direct_sum_{p in P_-} e_p tensor L_p, where e_p is the base tensor basis. Its dimension is sum r_p=|F|. Hence equality holds precisely when u_y tensor L_y lies in U_0 for every y. The expansion of u_y has a nonzero coefficient at e_{cap(y)}. Comparing this coefficient shows L_y subset L_{cap(y)}, which is equality by equal dimensions. All other nonzero coefficients have indices obtained by lowering precisely some coordinates with y_j>m_j. Conversely, for any p choose a base word y with y_j>m_j in every coordinate satisfying p_j=m_j and q_j>m_j, and y_j=p_j elsewhere. Every index in D(p) has a nonzero coefficient in that word's expansion, by MDS. Hence equality forces the asserted inclusions. Conversely those two conditions imply each expansion is in U_0. QED.

When all m_j=2, all redundant axes q_j>2, and the rank-one fibers are the anchors, the inclusions on the rank-one region are equalities along cover edges: this recovers the rank-two comparability-component criterion. For ranks >=3, independent choices at intermediate cap positions need not be nested.

**Theorem B (quantitative defect).** Write delta=R(X)-|F|. Then

    delta >= sum_{p in P_-} (min(m_i, |union_{cap(y)=p} S_y|)-r_p),       (2)
    delta >= dim L_p - dim intersection_{p' in D(p)} L_{p'}              (3)

for each p. In particular for every p' in D(p),

    delta >= min(m_i, |S_p union S_{p'}|)-r_{p'}.

Proof of (2): quotient V by U_0 inside direct_sum_{p} e_p tensor (K^{m_i}/L_p). Order the basis indices by any linear extension of coordinatewise order. Each projected tensor from cap(y)=p is supported at indices <=p, and its coefficient at p is a nonzero scalar times L_y mod L_p. For the filtration by initial coordinate blocks, the p-th associated-graded projection therefore has dimension at least dim(sum_{cap(y)=p} L_y)-r_p. Sum over p, and use MDS to evaluate each union-span dimension. For (3), take the base word y whose support in the basis expansion is exactly D(p), as in Theorem A. The image of u_y tensor L_y in the quotient has kernel exactly L_y intersect intersection_{p' in D(p)} L_{p'}, hence dimension at least r_p-dim intersection_{p' in D(p)} L_{p'}. This is at most delta. The last displayed bound follows by retaining just the two spaces L_p and L_{p'}. QED.

For example, if a proper fiber rank r_p has union contribution e_p in (2) with e_p<m_i-r_p, all its inverse fibers together use exactly r_p+e_p distinct labels. Thus a small global rank defect limits the sum of all cap-class label variations before any weight restriction is imposed. These bounds are not claimed additive between nesting violations.

## 3. Complete two-factor equality classification

For d=2 fix weight-nonincreasing orders. Every optimal X of rank budget k is described by the following construction, and every such construction is optimal.

- Choose an optimizing rank-grid downset F in (1), with row-length profile r_1>=...>=r_{m_2} in [0,m_1].
- Order the second-factor labels nonincreasingly by weight, allowing arbitrary tie permutations.
- For each p<=m_2 choose a first-factor label set S_p of size r_p if r_p<m_1, otherwise the full q_1 labels. It must maximize the sum of first-factor weights for that cardinality (an initial segment up to ties).
- At all second-factor labels y>=m_2 use the same fiber S_{m_2}. When q_2>m_2 require S_{m_2} subset S_p for every p<m_2. When q_2=m_2 no such inclusion condition is imposed. There is **no further nesting requirement among S_p, p<m_2**.

Proof: apply C_1 and then C_2. By (1), positivity, and strict increase of U(k), the rank remains k, the mass remains U(k), and the doubly compressed family is already saturated X_F of an optimizing F. Before C_2, the second-label row sets in C_1 X are nested by first-label index: the row at label a consists of all second labels with original fiber size >=a. Equality of mass in C_2 means each nested row set is top-weight for its cardinality. A single weight-compatible ordering of second labels makes all these nested sets initial segments: for labels of unequal weight the heavier label must appear in at least as many rows (otherwise one row could improve), and within any tied weight class sort by number of rows containing the label. Thus, with that ordering, C_1 X is already the saturated shape X_F, and the original X is an inverse compression in axis 1. Equality of C_1 gives the top-weight condition, and Theorem A gives exactly the tail equality and inclusion stated above. Conversely those conditions preserve both rank and mass, so yield an optimizer. QED.

This is constructive even with arbitrary ties and both factors redundant. As a caution, the rank-two global-anchor conclusion cannot hold verbatim for higher ranks. Take m_1=m_2=3, q_1=q_2=4, all weights one, k=2. The two diagonal words (1,1),(2,2) are optimal, since every three distinct tensors are independent (also follows from the circuit theorem below) and two words are feasible. No coordinate label permutations turn a two-word matching into a downset of size two; the latter always consists of two words sharing one coordinate.

## 4. Quantitative stability for strictly ordered weights

Suppose each factor has strictly decreasing weights. Put gamma_i=min_{a<q_i}(w_i(a)-w_i(a+1))>0, C=max_i 2w_i(1)/gamma_i (in particular C>=1). Use mass W(X symmetric_difference Y) as distance.

**Theorem C.** If R(X)<=k and U(k)-W(X)=epsilon, there is a size-k rank-grid downset F with

    W(X symmetric_difference X_F) <= C epsilon,
    U(k)-W(X_F) <= epsilon.                                           (4)

If epsilon is less than the gap from U(k) to the next distinct lower mass among size-k downsets (infinite if none), this F is optimal.

Proof: in each nontrivial fiber compression pair the removed labels with the inserted labels. Each pair raises the coordinate weight by at least gamma_i and contributes at most 2w_i(1) to symmetric difference, multiplied by the same base weight. Thus mass-distance at a compression is at most C times its mass increase. Apply the one-pass lemma, fill, then enlarge the rank-grid downset to size k; filling/enlargement are additions, for which distance is exactly mass increase. The triangle inequality and telescoping give (4). The mass bound and discrete downset gap give the final assertion. QED.

No such literal distance-to-one-fixed-order bound is claimed under ties: zero-cost inverse changes may be extensive, as Theorem A makes explicit.

## 5. Minimum non-axis circuits: exact size and geometry

A circuit is a minimally dependent set of distinct word tensors. Call it axis if all its words differ only in one coordinate. A redundant factor is one with q_i>m_i. In any circuit, every nonredundant coordinate is fixed, because its basis splits the tensor space as a direct sum over that coordinate; dependence would otherwise occur already in a proper fiber. Axis circuits in factor i are exactly any m_i+1 distinct labels on a fixed line, and exist precisely for redundant i.

**Theorem D.** If at least two factors are redundant, let h=min_{i!=j both redundant}(m_i+m_j). Every non-axis circuit has size at least h, and size h occurs. Every size-h non-axis circuit is supported in a two-coordinate plane with redundant factors i,j satisfying m_i+m_j=h. In that plane write m=m_i,n=m_j. Its support is exactly one of:

(A) a **punctured cross**: fix labels a_0,b_0, take n distinct b!=b_0 in row a_0 and m distinct a!=a_0 in column b_0, with their intersection absent;

(B) a **matching of size m+n** (all first and all second labels distinct), satisfying the projective Gale-duality condition in Section 6.

If fewer than two factors are redundant there are no non-axis circuits. In particular the smallest circuit overall, when it exists, has size min_{i redundant}(m_i+1) and is axis.

**Proof, size and active-plane reduction.** For a target word x in a finite set S, try to assign each other word y to a coordinate where it differs from x, with capacity m_i-1 in coordinate i. A successful assignment yields a product linear functional nonzero at E(x) and zero at all other E(y): in each factor choose a linear functional vanishing on the assigned labels but not the target (at most m_i-1 distinct other labels, MDS). Thus no such assignment is possible for any target in a circuit.

By Hall's theorem with capacity copies, failure gives a set T of other words whose allowed coordinates have union J and |T|>sum_{i in J}(m_i-1). If |J|=1, x and at least m_i words differing from it only in i form an axis circuit; impossible in a non-axis circuit. Thus |J|>=2, and all such coordinates are redundant. For a non-axis circuit of size at most h, the left side is <=h-1, and the capacity sum is >=h-2; strict inequality requires size exactly h, T all other words, and J exactly two coordinates attaining h. (A third coordinate contributes at least one further unit.) Therefore all words lie in that two-coordinate plane. This proves the lower bound and equality reduction. A punctured cross exists whenever two factors are redundant: its row arm and column arm each express the missing central tensor, with all coefficients nonzero by MDS, producing a dependence of m+n words. It contains no axis circuit, and the lower bound makes it a circuit for a minimizing pair.

**Proof, two-coordinate support classification.** Represent the words by edges of a simple bipartite graph on their first and second labels (rows and columns). In a non-axis circuit of size m+n, no row has degree >n and no column degree >m, since such a set contains an axis circuit. For a target edge (a,b), any separator made of factor functionals must kill other edges in row a by second labels, and those in column b by first labels. Choose the forced n_a-1 columns incident with a other than b, and m_b-1 rows incident with b other than a, where n_a,m_b are degrees. This uses at most the n-1 and m-1 respective budgets of distinct labels. All remaining edges have both endpoints different from the target. Their number is one more than the remaining total budget. Consequently saving even one edge, by a forced label already covering a remaining edge or by a single additional label covering two edges, suffices: assign the rest arbitrarily between the two remaining budgets, taking the chosen endpoint of each edge.

If any edge joins a row a' and column b both of degree >=2, choose a target edge (a,b) with a!=a'. The forced row a' already covers its other edge outside target row/column, saving one. This contradicts nonseparability. Therefore the support graph is a disjoint union of stars and isolated edges.

If there is a row-centered star of degree >=2, take a target in another component (exists since the support is non-axis). Unless the target's column degree is m, there is at least one unused row-budget slot, and choosing the star center saves one edge, again impossible. Thus every edge outside that star has column degree m and lies in a column-centered star. Pick one such column-star. The symmetric argument forces every edge outside it to have row degree n. Since a column-star has leaf rows of degree one, there cannot be another column-star, nor any singleton edge. Likewise there cannot be another row-star. The graph is exactly the two disjoint stars of degrees n and m, i.e. (A). The same argument applies if a column-star is the first nontrivial star. If there are no nontrivial stars the graph is a matching, giving (B). This proves the support dichotomy. QED.

## 6. Matching dependence and Vandermonde classification

Let s=m+n, and consider a matching of s labels in both factors. Form the m-by-s and n-by-s column matrices A,B in paired order. Each is MDS of full row rank. A dependence is equivalent to A diag(c) B^T=0 for some c!=0. By Theorem D and no axis subsets, any such dependence is a circuit, hence every c_l!=0. Since ker A has dimension n, this condition is equivalent to the columns of diag(c) B^T spanning ker A, or

    B diag(c)=Q G

for an invertible n-by-n matrix Q and a row-basis matrix G of ker A (vectors written as rows). Thus the paired second-factor projective columns must be projectively equivalent to the Gale transform of the first-factor columns, with each column allowed a nonzero scale. This is necessary and sufficient, and the dependence is unique up to nonzero scalar.

For Vandermonde columns v_m(a)=(1,a,...,a^{m-1})^T and v_n(b) analogously, all evaluations finite and distinct within each matching, there is a simpler exact criterion:

**Theorem E.** A size-m+n matching is a circuit iff its paired evaluations satisfy b_l=(alpha a_l+beta)/(gamma a_l+delta) for a single invertible fractional linear transformation, all denominators nonzero.

Indeed P(t)=product_l(t-a_l), and the n-by-s matrix whose l-th column is v_n(a_l)/P'(a_l) is a row basis of ker A: for every exponent 0<=e<=m+n-2=s-2, sum_l a_l^e/P'(a_l)=0 by comparing leading coefficients in Lagrange interpolation. Therefore the Gale criterion says that V_n(b) and V_n(a) differ by an invertible row operation and nonzero individual column scalings.

Take any four distinct indices i,j,k,l and choose n-2 other indices T (possible because m>=2). Compare the ratios of maximal minors with ordered index lists T followed by (i,j), (k,l), (i,k), (j,l). Row determinants and individual column scales cancel, as do all Vandermonde factors involving T. The resulting equality is

    ((b_j-b_i)(b_l-b_k))/((b_k-b_i)(b_l-b_j))
      = ((a_j-a_i)(a_l-a_k))/((a_k-a_i)(a_l-a_j)).

Thus all cross-ratios agree. The unique fractional linear map taking the first three distinct a-values to the corresponding b-values takes each remaining a to its paired b by this equality (the cross-ratio is injective in the fourth point). Conversely such a map induces an invertible change on degree-(n-1) homogeneous polynomials and therefore relates v_n(b_l) to v_n(a_l) up to the factor (gamma a_l+delta)^{-(n-1)}. Equivalently, explicit dependence coefficients are

    c_l=(gamma a_l+delta)^{n-1}/P'(a_l).

Then A diag(c) B^T=0 by the interpolation identity above. All coefficients nonzero, so this is a circuit. QED.

For two Vandermonde factors the number of minimum non-axis circuits at size m+n is consequently the number of crosses q_1 q_2 binom(q_1-1,m) binom(q_2-1,n), plus the number of distinct size-(m+n) matchings satisfying Theorem E. The two types are disjoint. The latter can equivalently be counted by summing binom(|{a in first alphabet: T(a) in second alphabet}|,m+n) over projective linear maps T of the line when the field is finite; each matching has exactly one such T (at least four pairs). For arbitrary MDS factors the corresponding matching condition is the Gale criterion instead. These classifications concern minimal circuits, not arbitrary dependencies of larger size.

## 7. Evidence, use, and limits

The exact finite-field diagnostic [mds_tensor_inverse_agent10.js](../sims/mds_tensor_inverse_agent10.js) (Node, seed 20261202, F_101) produced:

- 1,200 one-pass compression steps and exact truncated-rank/saturation checks;
- 1,200 inverse-fiber instances, 992 rank-preserving and 208 strict defects, all exact iff criteria and both defect bounds checked;
- 12,288 exhaustive two-factor sets across three weight profiles (including all ties), independently comparing every rank-budget optimum and the complete equality certificate;
- 97,350 small circuit-support checks (exhaustive 4x4 ranks 2,2 and 5x5 ranks 2,3 through the indicated sizes; sampled larger 3,3 cases), including 776 crosses and six matching circuits; all detected circuits checked for minimality.

All PASS. These calculations are reproducible checks, not substitutes for the proofs. The rank-value formula is not a new solution to Wei--Yang. The elementary inverse and circuit arguments are self-contained; a targeted search of product-code/Segre-matroid literature has not established comprehensive priority. Relevant adjacent modern work includes generic tensor/bipartite rigidity matroids and Schur product MDS pairs; the statements here concern *every specified MDS representation* (not merely generic ones). Independent review is required before promotion. Potential follow-ups: optimize weighted rank-grid downset shapes at ranks >=3, classify higher-dimensional tied-weight equality via inverse-compression chains, or classify circuits beyond the first non-axis threshold. No new distinct original problem count.
