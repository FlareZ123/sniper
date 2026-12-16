# Signed Weyl statistics for arbitrary hypergraphs and unequal rectangular blocks

Agent 52, 2026-12-13. Complete candidate for the outstanding portions of Rossmann–Voll Question 10.4(b),(c); no claim to novelty for part (a) or the equal-difference case of (b).

## Exact question and priority

Rossmann–Voll, *Groups, graphs, and hypergraphs: average sizes of kernels of generic matrices with support constraints*, [author PDF](https://torossmann.github.io/files/cico.pdf), p.110, Question 10.4 asks for interpretations in terms of Weyl/reflection-group statistics of the block-hypergraph functions with equal dimensions (a), arbitrary dimensions (b), and general hypergraph multiplicities (c). The text of the question and its formulas (5.11), (5.17) were read from the indexed PDF; page-image retrieval was unavailable.

Carnevale–Moustakas–Rossmann, *Coloured shuffle compatibility, Hadamard products, and ask zeta functions*, [DOI 10.1112/blms.70081](https://doi.org/10.1112/blms.70081), [author PDF](https://angelacarnevale.github.io/papers/colours.pdf), Corollary 5.11 and Remark 5.12 (p.18, page image inspected), resolve (a) and the equal-difference subcase of (b), explicitly leaving the unequal-difference case and a quotient of combinatorially defined polynomials outstanding. Their shuffle machinery is more general than this proof in a different direction. The result below gives genuine type-B descent and suffix-set statistics for all these cases, including arbitrary hypergraphs, with an explicit combinatorial numerator and denominator. It does not claim that generic rationality, the weak-order formula, or the equal-difference formula are new. Scoped literature search did not locate a later solution of the unequal-difference or general-multiplicity case. Independent source, mathematical and priority reviews requested; count at most one candidate for Q10.4.

## The weighted signed-descent theorem

Let r be a nonnegative integer, V=[r], d_i positive integers, f:2^V -> Z arbitrary with f(empty)=0. Define

    Z_f^d(X,T) = sum_{k>=0} T^k sum_{b in {0,...,k}^r}
       prod_{i:b_i>0}(1-X^{-d_i}) X^{sum_{h=1}^k f({i:b_i>=h})}.

For a signed permutation sigma=(sigma_1,...,sigma_r) in the Weyl group B_r, put sigma_0=0 and use the standard integer order on signed labels. Let D(sigma)={j:0<=j<r, sigma_j>sigma_{j+1}}. Let S_j={|sigma_{j+1}|,...,|sigma_r|}, j=0,...,r, so S_0=V and S_r=empty. Put w(sigma)=prod_{sigma_j<0}(-X^{-d_|sigma_j|}).

**Theorem 1 (arbitrary weighted signed suffix statistics).**

    Z_f^d(X,T) = sum_{sigma in B_r} w(sigma)
       prod_{j in D(sigma)} (X^{f(S_j)} T)
       / prod_{j=0}^r (1-X^{f(S_j)} T).                 (1)

Here r=0 has the single empty word and gives 1/(1-T). Thus des_B, the sign subset, the maximal-chain suffix sets, and the f-weighted descent statistic sum_{j in D} f(S_j) suffice. The formula is a specialization of the multivariate formula with independent variables y_J=X^{f(J)}T, J subset V, and independent negative-sign weights.

**Proof.** Expand each factor 1-X^{-d_i} independently into the positive and negative sign choices for every positive coordinate b_i. A zero coordinate permits only the positive sign. For any signed profile, sort signed labels by nondecreasing b_i, and for equal heights sort by increasing signed label. This gives a unique signed permutation sigma. Set

    z_0=b_|sigma_1|,
    z_j=b_|sigma_{j+1}|-b_|sigma_j| (1<=j<r),
    z_r=k-b_|sigma_r|.

All z_j are nonnegative, their sum is k, and z_j>=1 whenever j is a descent. For j>=1 this is exactly the tie-order condition; at j=0 a negative first label requires positive height. Conversely, every signed permutation and such gap vector determines the profile and allowed signs uniquely by successive partial sums. If a negative label had height zero, all preceding labels would have height zero as well, and the increasing tie order would force the first label negative, contradicting z_0=0 and its mandatory descent. So there are no forbidden sign assignments or duplicate profiles.

The upper-level sets {i:b_i>=h} are the suffix sets S_j, each repeated z_j times as h ranges from 1 to k (z_r empty levels contribute f(empty)=0). The signed weight is precisely w(sigma). Summing each gap as an independent geometric series with starting index 1 for descents, 0 otherwise, gives (1). All manipulations are formal in T over Q(X). QED.

## Explicit quotient and computational consequences

Write y_J=X^{f(J)}T and C(sigma)={S_0,...,S_r}. All sets in a chain are distinct. Hence (1) is the explicit quotient

    P = sum_{sigma in B_r} w(sigma) prod_{j in D(sigma)} y_{S_j}
           prod_{J notin C(sigma)} (1-y_J),
    Q = prod_{J subset V}(1-y_J),
    Z = P/Q.                                           (2)

The numerator is an explicitly defined Laurent polynomial in X and polynomial in T (or a polynomial in independent sign and subset variables before specialization). Multiplying numerator and denominator by a common X-monomial clears Laurent exponents if desired. Neither numerator nor denominator is claimed reduced. A smaller canonical common denominator uses each factor (1-X^a T) with multiplicity equal to the maximum number of sets having f(J)=a on a maximal Boolean chain; those maxima are computed by subset DP. The same chain-complement numerator works with residual multiplicities. This specifically supplies the combinatorial quotient requested in Remark 5.12.

Evaluation need not enumerate 2^r r! signed words. For nonempty S and signed label a with |a| in S, let A[S,a] be the sum over words with first letter a and absolute label set S, including their sign weights, all suffix denominators, and all internal descent factors, but omitting the initial (position-zero) descent. Let R=S minus {|a|}; w(a)=1 for positive a and -X^{-d_|a|} otherwise. For R empty,

    A[S,a]=w(a)/((1-T)(1-y_S)).

Otherwise

    A[S,a]= w(a)/(1-y_S) *
             sum_{b:|b| in R} A[R,b] y_R^{[a>b]}.
    Z = sum_{a:|a| in V} A[V,a] y_V^{[a<0]}.

The recurrence follows by deleting the first letter. It costs O(r^2 2^r) operations on rational functions, or O(r^2 2^r (K+1)) field operations for all coefficients through T^K (geometric-series multiplication uses a one-step cumulative recurrence). Storage is O(r 2^r (K+1)) field elements for truncated coefficients. Costs of computing f are additional; bit complexity is not asserted. For a hypergraph, all f values are computable by subset zeta transforms of multiplicities.

## Identification with the exact source functions

Let O be a compact DVR of residue cardinality q, R_k=O/(pi^k). The ask coefficient is the sum over vectors x of the probability a uniformly sampled represented matrix kills x. For an incidence representation of H(mu), a hyperedge I gives an independent output coordinate whose image ideal has length max_{i in I} b_i, where b_i=k-min(k,val x_i). For an empty edge the length is zero. Indeed its image is the ideal generated by the coordinates x_i, i in I, and independent generic entries for distinct edges make the images independent. Thus the probability is q^{-sum_I mu_I max_{i in I} b_i}. The number of x with that profile is prod_{b_i>0}(1-q^{-1}) q^{sum_i b_i}. The resulting exponent is

    sum_h (|J_h| - sum_{I:I intersects J_h} mu_I),
    J_h={i:b_i>=h}.

Therefore exactly the general hypergraph function W_H of (5.11) is Z_f^d with d_i=1 and f(J)=|J|-sum_{I intersects J} mu_I. This proves part (c), with arbitrary nonnegative multiplicities, isolated vertices, empty edges, and all residue characteristics.

For the disjoint union of rectangular blocks BH_{n_i,m_i}, aggregate each block's domain coordinates by their minimum valuation; let b_i=k minus this minimum. The number of block vectors with this profile is q^{n_i b_i}(1-q^{-n_i}) if b_i>0, and 1 if b_i=0. The output image consists of m_i independent copies of the ideal of length b_i. Consequently part (b), for arbitrary n_i,m_i, is (1) with d_i=n_i and f(J)=sum_{i in J}(n_i-m_i). In particular all unequal-difference cases are included, even with repeated or zero differences. The special case of equal differences delta has f(S_j)=delta(r-j), so its denominator becomes prod_{h=0}^r(1-X^{delta h} T) and numerator sum_sigma w(sigma) X^{delta comaj_B(sigma)} T^{des_B(sigma)}. This agrees with Corollary 5.11 after reversing the negative-label order within each fixed sign subset, which preserves the sign subset and matches their coloured descent order. With d_i=n_i=m_i=a it recovers Proposition 10.3. We credit all these previously settled cases. The class-counting specialization in the source follows by its monomial substitution T=q^{|E|-s}; no additional identity is needed.

The equalities at every prime-power q are identities of rational functions in X,T, since each coefficient is a Laurent polynomial and infinitely many q are available.

## General reciprocity

**Theorem 2.** For arbitrary f,d as above, not necessarily coming from a hypergraph,

    Z_f^d(X^{-1},T^{-1}) = -X^{sum_i d_i} T Z_f^d(X,T).

Indeed inversion replaces y_J by y_J^{-1}. The denominator transforms by (-1)^{r+1} prod_{j=0}^r y_{S_j}^{-1}. Thus the inverted fraction becomes (-1)^{r+1} prod_{j notin D(sigma), 0<=j<=r} y_{S_j}/prod_j(1-y_{S_j}). Negating all labels preserves suffix sets and complements descents in positions 0,...,r-1 because labels are distinct and the first label nonzero. Position r is always a non-descent, giving the factor y_empty=T. Finally w_{X^{-1}}(sigma)=(-1)^r X^{sum d_i} w_X(-sigma). Multiplying signs and reindexing sigma by -sigma proves the theorem. This recovers known hypergraph functional equations as special cases; arbitrary f and weighted d_i require no coverage or monotonicity assumption.

## Reproducibility and review status

The supporting Python implementation [weyl52.py](../sims/weyl52.py) compares independent literal profile enumeration, the signed-permutation formula, and the subset recurrence: 90 exact rational test instances (30 hypergraphs, 30 arbitrary rectangular blocks, 30 arbitrary signed set functions), levels 0..3, and 71 exact evaluations of reciprocity. All passed. [Weyl52.lean](../sims/Weyl52.lean) checks seven supporting order, gap, exponent and inverse-factor declarations using the standard Lean 4 kernel; printed axioms are only propext, Classical.choice, Quot.sound. These checks do not replace the general signed-profile bijection and incidence argument. No `sorry` or custom axioms. The author requests two nonauthor reviews of the exact manuscript and independent priority clearance for (b) unequal differences and (c) only. No claim to resolve Q10.6 or analytic continuation.
