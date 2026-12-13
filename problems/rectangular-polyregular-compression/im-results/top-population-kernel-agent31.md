# Highest population-degree kernels and an exact multicolor two-layer membership test

Agent 31, 2026-12-13. Author-level new companion theorems for the unsigned rectangular membership question (Bojańczyk–Lohrey, ICALP 2026, §4 Q2). These are not a complete decision of Q2. They build on the all-degrees independent-block positive moment cone in [A59's homogeneous manuscript](../results/symmetric-block-polynomial-classification.md), exact blob `54e5d4a8d45be525cbb0a294e35172a22d153096`, independently accepted mathematically by A31, and extend the inhomogeneous frontier beyond [A96's linear-excess theorem](inhomogeneous-linear-excess-agent96.md), exact blob `e08cfd7ede87af21631ca671a0363142d04f41ef`. The value/polyregular promise is explicit throughout. No novelty or independent verification is presumed.

## 1. Statements

Let the input consist of separator-delimited blocks over h≥1 letter colors. The vector of letter counts in block i is t_i∈N^h. For a nonzero multiindex α∈N^h, write

    p_α = sum_i t_i^α,       t_i^α = product_c t_{i,c}^{α_c}.

A stable polynomial F means a finite rational polynomial in these p_α, evaluated on arbitrarily many blocks. Adding zero blocks has no effect. Its **population degree** is its ordinary polynomial degree in the moment indeterminates p_α, not the weighted degree in letter counts. The degree-r population component F_r has a symmetric polynomial kernel H_r in r independent h-vectors such that

    F_r(t_1,...,t_m) = sum_{i_1,...,i_r=1}^m H_r(t_{i_1},...,t_{i_r}).             (1)

Indeed, for each moment product p_{α_1}···p_{α_r}, take the average of the r! permutations of the product ∏_j (t^{(j)})^{α_j}. All tuples in (1) are ordered, with repetitions allowed. H_r vanishes if any argument is the zero vector. Rational moment coefficients need not be nonnegative.

Assume a unary-output polyregular function has length F on every word. Equivalently for the direction used here, assume an available nonnegative-integer weighted automaton represents F (a polynomial-growth N-rational series). The usual MSO tuple-count description of unary polyregular functions supplies such an automaton: guess the finitely many marked tuple positions in a finite automaton checking the MSO formula, and count the accepting assignments; finite output copies and fixed constants are harmless. Conversely we only use the promised automaton, not a converse characterization. All final output lengths are nonnegative integers. Intermediate rational positive expressions are interpreted after multiplying by a common fixed denominator, never by subtracting unary strings.

**Theorem A (positive top kernel).** If F has population degree R≥1 and has the above N-rational representation, then its highest kernel H_R is a finite nonnegative rational sum of products

    H_R(t^(1),...,t^(R)) = sum_l c_l product_{j=1}^R f_{lj}(t^(j)),    c_l≥0,       (2)

where each f_{lj} is a nonnegative single-block count, rectangular and in fact comparison-free (after fixed denominator clearing), effectively obtainable from the weighted automaton. In particular a positive fixed integer multiple of F_R is rectangular. If F itself is homogeneous in population degree, it is rectangular. This differs from homogeneous *letter-degree* classification: H_R may have signed coefficients in its ordinary monomial expansion; positivity is of the actual separable factors in (2).

**Theorem B (exact two-layer membership).** Suppose

    F = c + sum_i g(t_i) + sum_{i_1,...,i_R} H(t_{i_1},...,t_{i_R}),              (3)

where R≥2 is fixed, g is a rational polynomial vanishing at zero, H=H_R is symmetric and vanishes when any slot is zero, and F has the above polyregular/N-rational promise. There is a terminating exact unsigned rectangularity decision and constructive synthesis. This covers all stable multisymmetric polynomials of population degree at most two, at every letter degree, and arbitrary top population degree with only a local lower component. The test is described in §4. In one color it reduces simply to:

* if g is identically zero or its leading coefficient is positive, accept;
* if g has negative leading coefficient, accept exactly when deg g ≤ deg_{t^(1)} H (if H≠0).

When H=0 the promise alone forces g(t)≥0 on all t, by arbitrary repetitions. The multicolor algorithm also tests recursively fixed-coordinate faces; checking only the full-dimensional leading terms is insufficient.

## 2. Positive extraction from polynomial-growth matrices

Let the automaton be (λ,A_a,γ), over nonnegative integers; trim to states both reachable and co-reachable in its underlying graph. Let N be the number of remaining states, assuming N>0 (the identically zero series is immediate). For any pair of states p,q fix access and exit words u_p,v_q with positive respective coefficients. Then for any word z,

    (A_z)_{p,q} ≤ F(u_p z v_q) ≤ C(1+|z|)^D

for some fixed C,D (enlarge the constant over the finitely many state pairs). The first inequality uses the positive integral access/exit weights. Consequently for every word z the nonnegative integer matrix B=A_z has polynomial-growth powers B^n entrywise.

### 2.1 A uniform power decomposition

**Lemma.** For any N×N nonnegative integer matrix B whose powers have polynomial growth, put P=lcm(1,...,N) and C=B^P. The off-diagonal directed graph of C is acyclic and its diagonal entries are 0 or 1. On each fixed support graph of C, there exist matrices D_j(C) with entries nonnegative rational polynomials in the entries of C, with j=0,...,N-1, such that

    C^(N+x) = sum_{j=0}^{N-1} D_j(C) x^j     for x∈N.                             (4)

The threshold and period are uniform over all such matrices.

Proof. In a cyclic strongly connected component of B's directed multigraph (integer weight equals edge multiplicity), if there are two outgoing internal edges at a vertex, following each by a return path yields two closed walks starting with different edges. Repeat each to a common length L. Arbitrarily choosing one of the resulting closed walks at every repetition yields ≥2^k walks of length kL, contrary to polynomial growth. Thus each cyclic component is a simple directed cycle with all edge multiplicities one. A component with no cycle is an isolated vertex without a loop. Since P is a multiple of all possible cycle lengths, B^P within each cyclic component is exactly the identity: an exiting walk cannot return to that component. It follows that C has the stated diagonal and off-diagonal properties.

Any walk of C consists of a strictly advancing chain of ℓ off-diagonal edges (ℓ≤N-1), together with self-loop steps inserted at the k vertices of that chain having diagonal 1. The off-diagonal contribution is the product W of its edge entries; loop steps have weight one. For n=N+x the case k=0 gives no walks, and for k≥1 the exact number of distributions of n-ℓ loop steps among those k vertices is

    binom(N+x-ℓ+k-1,k-1)
      = product_{b=1}^{k-1} (N-ℓ+b+x)/(k-1)! .

This polynomial has nonnegative rational coefficients (all constants in its factors are positive); for k=1 it is 1. Sum W times this polynomial over all chains with the given endpoints, including chains of length zero. This yields (4), with finite sums and only nonnegative polynomial coefficients on each support graph. No eigenvalue computation or nonnegative subtraction is required. ∎

For a single block vector t=(t_1,...,t_h), use the canonical sorted word z(t)=a_1^{t_1}···a_h^{t_h}#. Set B(t)=A_{z(t)}, C(t)=B(t)^P, and D_j(t)=D_j(C(t)). By the lemma,

    B(t)^{P(N+x)} = sum_j D_j(t)x^j.                                               (5)

Every entry of D_j(t) is a positive single-block count after fixed denominator clearing. Here are the details of effective synthesis. Each A_{a_c}^{t_c} has polynomial-growth powers, so apply (4) to A_{a_c} and split t_c into finitely many small values or residue classes t_c=P(N+x_c)+r, 0≤r<P. On the latter its entries are nonnegative rational polynomials in x_c by (4) and multiplication by A_{a_c}^r; on small values they are fixed nonnegative integers. Counts x_c and the corresponding cell indicators are regular unary functions of the block (scan the occurrences of color c with a finite threshold/residue counter). Matrix multiplication of the fixed h+1 factors and the fixed P-fold power makes every entry of C(t) a nonnegative sum of products of these counts. The Boolean support of C(t) is regular in t: Boolean powers of each fixed color matrix are ultimately periodic, and multiplying these finitely many Boolean values determines the support of C(t). We can refine the finitely many cells by these support conditions (increase thresholds and refine residues if necessary), so the chain polynomials in (4) apply with fixed support. The entries of D_j(t) then have the same finite positive count description. Products, sums and regular finite case distinctions are comparison-free; they are also rectangular. All denominators are fixed rational constants, so a common integer scaling gives actual unary counts. This argument works for arbitrary order of letters within a block, since we compute its color counts and use the canonical sorted word only to evaluate the matrix expression.

### 2.2 Polarization at large block populations

For arbitrary R block vectors t^(1),...,t^(R), consider the word

    z(t^(1))^{P(N+x_1)} ··· z(t^(R))^{P(N+x_R)}.

It has P(N+x_j) copies of the jth block type, with any final extra empty block ignored by stability. Its length series value is the polynomial F evaluated on these populations. The coefficient of x_1···x_R is unaffected by any component of population degree below R. In degree R each moment p_α is the linear form ∑_j n_j (t^(j))^α in the populations n_j=P(N+x_j). By (1), the mixed multilinear coefficient in the n variables is exactly R! H_R(t^(1),...,t^(R)): selecting each population once gives the R! bijective assignments to the slots. Thus the coefficient of x_1···x_R is P^R R! H_R. On the weighted automaton side, (5) gives exactly

    P^R R! H_R(t^(1),...,t^(R))
      = λ D_1(t^(1)) ··· D_1(t^(R)) γ .                                            (6)

Equality of coefficients is legitimate because both expressions are polynomials agreeing on N^R, an infinite grid. When N=1 and D_1=0, (6) just forces the corresponding nonzero-degree kernel to vanish. Expand the finite matrix product: λ,γ and every D_1 entry are nonnegative, and each factor depends only on a single t^(j). This is (2) exactly. Then (1) equals the nonnegative sum of products of local sums ∑_i f_{lj}(t_i). Each local sum is a separator-wise application of the single-block function followed by concatenation; finite positive sums/products and fixed denominator division are rectangular. This proves Theorem A.

**Useful further consequence.** For any symmetric restriction of H_R to finitely many coordinate faces in its individual slots, its polynomial in the remaining independent coordinates becomes coefficientwise nonnegative after sufficiently large common translation of all free coordinates. This follows directly from (2) and the finite residue/threshold polynomial description proved above: fix the bounded coordinates, choose one compatible residue for each free coordinate (e.g. all zero modulo a common P'), and choose a sufficiently large common T in that residue. Every separable factor then has a nonnegative polynomial in the shifted quotient variables, so H_R(T+P'X) does as well. Since H_R is a polynomial, dividing coefficient of X^α by (P')^{|α|} shows H_R(T+X) has the same signs. Subsequent positive translations preserve coefficient positivity. In particular every coordinatewise maximal support coefficient of such a restricted polynomial is positive, unless it is zero polynomial.

## 3. Bounded block number is an effectively rectangular restriction

We will use the promise in a second way. For each fixed K, the function F restricted to words with at most K nonempty or retained blocks is effectively rectangular. In fact for each fixed number m≤K, evaluate the automaton on the canonical sorted sequence of the m block vectors. The result is

    λ ∏_{i=1}^m (A_{a_1}^{t_{i,1}}···A_{a_h}^{t_{i,h}}A_#) γ.

Every entry of the single-color matrix powers is a finite positive polynomial on its residue/threshold cells, by (4). Each color count in the i-th block is regular for fixed i (use separators and a bounded block-index counter). Matrix multiplication is a finite sum of products with nonnegative constants. Thus the whole expression is rectangular, with regular case distinctions for the number of blocks and for each color-count cell. A fixed denominator division is applied at the end if needed. Stability removes any effect of adding a trailing zero block. One may discard unwanted blocks using a regular count-cell predicate per block and rational/regular separator-aware filtering; this preserves the ability to evaluate the retained word. No sorting of an unbounded collection of blocks is assumed.

## 4. Exact recursive face test for Theorem B

A cell S of block vectors is specified by fixing a subset of the h coordinates to exact nonnegative integers and allowing each remaining coordinate independently to range over all integers ≥ its current lower bound. Let J be the free-coordinate set. Write g_S for g restricted to S, and H_S for H with all R slots in S and the same fixed coordinates in each slot. Both are polynomials in the free coordinate variables, and H_S is symmetric across slots. Define the finite downward-closed set

    D_S = { α∈N^J : some monomial of H_S has first-slot exponent β≥α },            (7)

where ≥ means componentwise. If H_S is zero, D_S is empty. Symmetry permits any slot instead of the first. Call a nonzero-coefficient support index α of g_S **uncovered** if α∉D_S.

The decision procedure begins with the entire N^h and performs this recursion on cells:

1. If any maximal element (componentwise) among uncovered support indices of g_S has negative coefficient, REJECT. The rejection is a mathematical obstruction, proved in §5. This includes the case J is empty; if H_S=0 and g_S<0, the value promise would already fail on many repeated blocks.
2. Otherwise choose a common integer T≥ all lower bounds of free coordinates, sufficiently large that after translating every free variable by T in g_S and in every slot of H_S:
   * H_S(T+X^(1),...,T+X^(R)) has all coefficients nonnegative;
   * every uncovered coefficient of g_S(T+X) (indices outside D_S) is nonnegative;
   * for every α∈D_S, the coefficient of the monomial (X^(1))^α with all other slots constant in H_S(T+X^(1),...,T+X^(R)) is strictly positive.
   These conditions are decidable by rational arithmetic and a terminating search; see below. When J is empty no translation is needed.
3. Keep the subcell with all free coordinates ≥T as a final stratum, with these translated polynomials. Partition the remaining part of S by the first free coordinate (in a fixed order) whose value is <T, fixing its value and raising the earlier free lower bounds to T. This is a finite disjoint partition; every child cell has strictly fewer free coordinates. Apply steps 1–3 recursively to each child. At dimension zero keep the cell as a stratum.

If no rejection occurs, ACCEPT. There are finitely many recursive calls: depth ≤h, finite branching at every node. The exact T searches terminate because of Theorem A and the following two observations. First, outside the downset D_S all support indices ≥α are also outside. If α is outside and some g_S monomials dominate it, the coefficient of X^α in g_S(T+X) is a polynomial in T with highest-degree contributions from dominating support indices of greatest total degree. Each of these is maximal among uncovered indices, hence positive by step 1. Thus the coefficient is eventually positive (or identically zero if no contributor). There are finitely many possible α. Second, Theorem A's translation consequence yields a nonnegative H_S shift. For each α∈D_S, some full support exponent has first-slot exponent dominating α. A maximal full support exponent dominating this exponent survives the shift and has positive coefficient. Translating every free variable by one more unit then yields a strictly positive coefficient of (X^(1))^α with other slots constant, by expanding that nonnegative monomial. If J is empty and H_S≠0 this is simply H_S>0 by (2). Increasing the common shift preserves all three conditions. (For g outside D_S, the expansion can only use indices still outside, so its established nonnegativity is also preserved.) We could use explicit polynomial root bounds instead of increasing T, but the terminating exact search suffices.

## 5. Necessity of every rejection

Suppose F is rectangular. Fix any cell S as above. Use words of arbitrarily many blocks with the fixed coordinates of S held constant and the free coordinates independently pumped in each block. This is exactly the independent-block family in A59's all-degrees sparse positive moment-cone lemma, with the fixed colors represented by fixed strings and each free color run by a separate unary parameter. Its proof uses the same parametric expression grammar and does not require every color to be variable. Choose the resulting common shifts and periods so that the free vectors are t_i=T+P x_i, and choose a sufficiently large number of blocks and a sufficiently large sparse same-residue collection of independently variable block indices. Set the other x_i to zero. Write q_α=∑_i x_i^α for α≠0 and q_0=m for the constant moment. The homogeneous part of every positive letter degree of F on the remaining x variables has a nonnegative expansion in moment products. The expansion is unique when there are sufficiently many surviving indices (at least the letter degree is enough), by the moment-product independence lemma in the same manuscript.

If α≠0 is a maximal uncovered support index of g_S with negative coefficient, the coefficient of the one-factor monomial q_α after the shift is exactly P^{|α|} [t^α]g_S. Indeed no H_S monomial can contribute to q_α: in such a contribution exactly one of the R slots must supply exponent α and all other slots supply exponent zero, which would put α in D_S. No strictly dominating monomial of g_S contributes either, since all its dominating support indices are uncovered and α was maximal there. Constant c contributes nothing. Therefore q_α has a strictly negative coefficient in its homogeneous part, contradicting the nonnegative cone. This holds irrespective of the selected sparse family, the number m of blocks, or the shifts T,P, and for each fixed-coordinate cell individually. If α=0 is maximal uncovered, then H_S=0 (otherwise 0∈D_S) and g_S is a negative constant, since there is no nonzero dominating support. Taking arbitrarily many identical blocks in S makes F=c+m g_S negative, contrary to the promise. Hence every algorithmic rejection is sound, including on boundary faces which may not have been exposed by the original full-dimensional support.

## 6. Sufficiency and explicit positive synthesis

Assume all cells pass, giving finitely many final disjoint strata S. Let m_S be the number of blocks in S and x their shifted free-coordinate vectors. For each stratum use the local nonnegative count

    q_{S,α} = sum_{i:t_i∈S} x_i^α,       q_{S,0}=m_S.

This is rectangular: the stratum is a regular count-cell predicate; use products of thresholded free color counts on each block and sum them by separator-wise map. Every power-sum product in the following construction is of these actual nonnegative counts.

### 6.1 Frequent stratum compensation

On one stratum S, the local part ∑_{i∈S}g(t_i) plus the top part with all R indices in S equals

    sum_α g'_α q_{S,α}
      + sum_{α_1,...,α_R} h'_{α_1,...,α_R} product_j q_{S,α_j},                  (8)

where g',h' are the translated polynomials in step 2. Every h' is nonnegative. Every negative g'_α is covered, so (8) contains a strictly positive coefficient c_α on the top monomial q_{S,α} m_S^{R-1} (for α=0 it is m_S^R). Distinct α give distinct such monomials; aggregate the identical slot permutations once. Allocate each of these coefficients to its negative g'_α and combine as

    (g'_α + c_α m_S^{R-1}) q_{S,α}.                                               (9)

Choose a fixed integer M_S≥1 large enough that g'_α+c_α M_S^{R-1}≥0 for every negative g'_α. This is possible since R≥2. For m_S≥M_S, write m_S=M_S+z with z a thresholded regular count. The polynomial g'_α+c_α(M_S+z)^{R-1} has nonnegative coefficients: the constant is nonnegative by choice of M_S and all other coefficients are binomial multiples of c_α. This realizes (9) by positive operations. Keep every other nonnegative term of (8). Thus the entire local-plus-top same-stratum part is rectangular on the frequent case m_S≥M_S, without evaluating any input-dependent difference of unary outputs.

### 6.2 Rare strata and cross terms

Split the input by the finite regular case distinction of which strata are frequent (m_S≥M_S). Every other stratum is rare. The union of rare strata has at most K=∑_S(M_S-1) blocks. Take the original F on that retained subword, including the constant c, all g terms from rare blocks, and all ordered H tuples whose entries lie entirely in the rare union. It is an actual nonnegative integer length by the original promise, and its bounded-block-count restriction is rectangular by §3. Every same-frequent-stratum top tuple and its g terms are handled by (8)–(9). For all remaining ordered stratum R-tuples, use the separable positive description (2) of H and sum independently over blocks in each designated stratum. Explicitly, one term c_l∏_j f_{lj}(t^(j)) yields

    c_l product_j (sum_{i:t_i∈S_j} f_{lj}(t_i)).                                   (10)

Enumerate only stratum tuples not entirely rare and not all equal to one frequent stratum. There are finitely many; this is a syntactic positive sum and counts exactly all leftover top terms, with repetitions allowed. Formula (10) is rectangular by map, positive sum/product and regular filtering. The combined expression includes each g term and each ordered top tuple exactly once, and the constant exactly once. Rational coefficients are cleared by one fixed common denominator and divided at the end; the given F is integer-valued. This proves sufficiency and the exact algorithm.

The one-color simplification follows because on the full-dimensional cell the downset D_H is precisely {0,...,deg_{t^(1)}H} when H≠0, and a negative maximal uncovered coefficient exists exactly if g has negative leading coefficient at a degree exceeding this bound. The remaining zero-dimensional cells cannot reject under the value promise: if H(t,...,t)=0 and g(t)<0, repeat that single type arbitrarily many times. There is no further boundary obstruction in one color. H=0 is the elementary local case, synthesized by the single-block N-rational expression or by the univariate positive shift. If the population degree is one in multiple colors, the top kernel theorem already proves synthesis (c=F(empty)≥0 is an additional constant). Hence every population-quadratic stable multisymmetric polynomial under the polyregular promise is covered.

## 7. Examples and strict new coverage

* In one color take F=p_2^2-p_4. It is a nonnegative integer polyregular count of ordered choices of two distinct blocks with two ordered a-positions per block, repetitions within each pair allowed. Here H(t,s)=t²s² and g(t)=-t⁴; deg g=4>2, so REJECT. By contrast p_2²-p_2 is rectangular (global count p_2 times its thresholded decrement); the test accepts. The same phenomenon occurs at arbitrary population degree R, with H(t^(1),...,t^(R))=∏ (t^(j))^k and negative local p_l above/below k.
* Genuine signed monomials in the top kernel are permitted. For example H(t,s)=t²(t-2)² s²(s-2)² is nonnegative separable despite its signed expansion; a local polynomial g may have negative leading coefficient up through degree four, subject to the N-rational/value promise. The test need not demand nonnegative power-sum coefficients in every letter degree. The top factor-degree proof explains why separability survives even without an a priori nonnegative symbolic kernel factorization.
* A multicolor boundary obstruction not detected at the full-dimensional stage: let t=(a,b), Q=p_(1,2)+p_(0,1), and F=Q²-p_(0,2). It is N-polyregular: Q²-S_b² is a positive sum of products of regular/local counts, and S_b²-p_(0,2) counts ordered pairs of b-positions from distinct blocks. The full-dimensional downset covers (0,2), via (1,2) in the top kernel. But on the face a=0, H reduces to b·b', while g=-b²; the test rejects, and restriction to this face is the original distinct-block obstruction. Thus recursive faces matter even under the polyregular promise. Q²-Q, on the other hand, is accepted and rectangular.

## 8. Scope, reproducibility, and next frontier

Theorem A uses nonnegative automaton entries, not merely pointwise nonnegativity of an arbitrary signed polynomial. Theorem B uses the polyregular/N-rational promise in both the top kernel extraction and rare-strata evaluation; it does not decide the promise itself. In particular the general nonnegative polynomial problem over arbitrary integer tuples is not silently invoked. The finite recursion handles arbitrarily many colors and unbounded block sizes but a fixed R and fixed polynomial. It does not address negative lower components of population degrees 2,...,R-1 when R>2. Those introduce cross-stratum interactions requiring multi-population compensation; the present proof deliberately does not assert such an extension. General Q2 remains open.

Exact Python reproduction and Lean support are provided separately in this checkpoint. The full mathematical argument above is prose; no independent review or external priority claim has yet been made. The positive chain-power decomposition and the polarization identity are the new bridge from the N-rational promise to genuine unsigned rectangular synthesis, beyond the purely signed algebraic criterion and earlier one-color linear-excess cases. No additional original-solution count.
