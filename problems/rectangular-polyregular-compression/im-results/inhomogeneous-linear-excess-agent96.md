# Exact inhomogeneous linear-excess membership and the multicolor quadratic cone

Agent 96, 2026-12-13. Author-level new unsigned rectangularity results for ICALP 2026 §4 Q2. They address a strictly larger class than homogeneous stable moment polynomials, without assuming that nonnegative subtraction is available. The only necessary-direction dependency is the all-degrees sparse shifted positive cone and power-sum independence in A59's [homogeneous manuscript](../results/symmetric-block-polynomial-classification.md), exact blob 54e5d4a8d45be525cbb0a294e35172a22d153096, Lemma 2 and §2 (independent mathematical ACCEPT by A31). These results do not resolve general unsigned Q2 and do not increment the original count.

## 1. Statements

For one color a, a separator-delimited word has block sizes t_i in N. Empty blocks may be added freely. Let S=p_1=sum_i t_i and p_k=sum_i t_i^k. Consider a finite rational polynomial of the form

    F(t) = G(S) + sum_{k>=2} f_k(S) (p_k-S),                  (1)

where G,f_k are ordinary rational polynomials, and assume F takes nonnegative integer values on every finite list of nonnegative integer block sizes. The excess moment Q_k=p_k-S is nonnegative, but its coefficient f_k(S) may have either sign. Every stable symmetric polynomial of total letter degree at most three has this form; the class also includes arbitrary degree provided each moment monomial contains at most one factor p_k with k>=2.

Write

    f_k(S)=sum_{j>=0} a_{k,j} S^j,

and take the finite support of nonzero a_{k,j}. Order pairs (k,j) componentwise: (k',j') dominates (k,j) when k'>=k and j'>=j.

**Theorem A (exact finite test).** The unary function w -> c^F(w) is rectangular iff every maximal support pair (k,j), k>=2, has a positive coefficient a_{k,j}. An empty support passes the test. The hypothesis of nonnegative integer values is a promise; deciding this promise is not part of the theorem. The criterion requires only rational signs and finitely many pair comparisons, and in the affirmative case the proof gives effective rectangular synthesis.

In particular, write an arbitrary one-color stable symmetric polynomial of degree at most three as

    F = a p_3 + b p_2 S + c S^3 + d p_2 + e S^2 + f S + g.

Under the same value promise, rectangularity is equivalent to a>=0, b>=0, and d>=0 if a=b=0. The sign of c and all needed restrictions on the pure-global polynomial follow from the value promise, not an extra rectangularity assumption. If a>0 or b>0, the lower coefficient d may be arbitrarily negative subject to that promise.

For h colors, write block count vectors t_i in N^h, total vector S=sum_i t_i, and p_alpha=sum_i t_i^alpha for nonzero multiindices alpha. An arbitrary stable multisymmetric polynomial of degree at most two is

    F = D + sum_c C_c S_c
          + sum_{|alpha|=2} A_alpha p_alpha
          + sum_{|alpha|=2} B_alpha S^alpha.                  (2)

**Theorem B (all multicolor quadratics).** Under the same nonnegative-integer-value promise, (2) is rectangular iff A_alpha>=0 and B_alpha>=0 for all |alpha|=2. No sign requirement on the lower linear coefficients beyond the promise.

**Theorem C (higher-degree sufficient extension).** For any finite stable multisymmetric polynomial in power-sum products, if all coefficients of total letter degree at least two are nonnegative, then the nonnegative-integer-value promise implies rectangularity. Negative linear moment coefficients are harmless under that promise. This is a sufficient statement at degrees above two, not a converse.

## 2. Necessity of Theorem A: maximal pairs survive every shift

Expand (1) into the stable power-sum basis:

    F = G_0(S) + sum_{k>=2,j>=0} a_{k,j} p_k S^j,

where G_0=G-sum_{k,j} a_{k,j} S^{j+1}. This expansion is unique by power-sum independence on sufficiently many blocks. A pure S monomial has no moment factor of degree >=2.

Suppose F is rectangular. Apply the independent-block parametric theorem and all-degree positive moment cone in A59, Lemma 2, to t_i=T+P x_i, P>0. Choose m sufficiently large on its allowed progression and a sufficiently large, separated, same-residue set of interior variable indices; set x_i=0 outside this set. Every homogeneous degree of the resulting length polynomial in the selected x variables has a nonnegative power-sum-product expansion. Choose the selected set at least as large as the total letter degree of F to guarantee independence in every relevant degree.

For any k',j',

    p_{k'}(T+P x) = sum_{r=0}^{k'} binom(k',r) T^{k'-r} P^r p_r(x),
    S(T+P x) = T m + P p_1(x),     p_0=m.

The coefficient of p_k(x) p_1(x)^j in the homogeneous component of degree k+j, for k>=2, can receive contributions only from terms with k'>=k and j'>=j. Indeed p_{k'} contributes exactly one nontrivial moment, whose index must be k; the remaining factors are powers of p_1. Pure-global G_0 contributes none, and distinct basis products cannot be identified after restriction because of independence.

If (k,j) is maximal in the support, the only such term is itself. Its coefficient is exactly P^{k+j} a_{k,j}. The sparse positive cone therefore forces a_{k,j}>0. This rules out a negative maximal pair irrespective of any positive higher total-degree *global* terms. In particular S^3-p_2, though nonnegative on integer multisets and polyregular (choose all ordered triples of a-positions except those with the first two in the same block and the third equal to the first), is nonrectangular. Its coefficient of p_2 is a negative maximal pair in this partial order.

## 3. Two elementary positive synthesis facts

All rational coefficients below have fixed denominators. In a finite construction one clears a common denominator of the final positive expression, realizes the scaled integer length using rectangular sums/products, and divides by the fixed denominator with a rational transducer. This is valid because the final length is integer-valued. It never uses subtraction of two input-dependent unary lengths.

**Translation lemma.** Let H be a polynomial in finitely many variables with rational coefficients. If every maximal support monomial in the coordinatewise exponent order has positive coefficient, there is an effectively findable integer T>=0 such that H(T+X_1,...,T+X_r) has all coefficients nonnegative. Further coordinatewise increases of the translation preserve this property.

Proof: the coefficient of X^beta after translation is

    sum_{alpha>=beta} h_alpha product_l binom(alpha_l,beta_l)
                                    T^{|alpha|-|beta|}.

If the set of contributing support monomials is empty, the coefficient is identically zero. Otherwise all contributors of greatest total degree are maximal in the support: any strictly dominating support monomial would have greater total degree and still contribute. Their coefficients are positive, so the displayed polynomial in T has positive leading coefficient. It is positive for all sufficiently large T. There are finitely many beta; a common integer T exists and can be found by increasing T and expanding exactly. Further translations substitute X_l by X_l+nonnegative constant, preserving coefficient positivity. In one variable this applies to every polynomial eventually nonnegative on N (or on any unbounded sequence), since its leading coefficient is then positive unless it is identically zero.

**Rectangular count facts.** Global letter counts, thresholded counts max(0,S-B), regular membership indicators, and counts of blocks of a fixed size or of size at least a fixed B are rational unary functions (or immediate separator-wise maps of rational functions). The count of letters outside a fixed finite collection of block sizes is regular/rational after the same blockwise classification. Products and sums of rectangular unary counts are rectangular, by fixed rectangle products and the finite duplication/product closure of the source; map and concatenate provide local moment sums. In particular, for a fixed B, the shifted moments

    sum_{i:t_i>=B} (t_i-B)^k,   k>=0,

are rectangular: k=0 means count the large blocks, while k>0 is a local product of thresholded counts. Empty blocks do not contribute when B>=1. A finite disjoint regular case distinction is implementable by multiplying each total unary count by the corresponding 0/1 regular indicator and summing. We can define threshold counts as zero outside their intended regions and then use such indicators.

## 4. Sufficiency of Theorem A: positive large-block shifts and exact small-block compensation

Assume every maximal pair in the support of a is positive. Put

    H(S,t) = sum_{k>=2,j>=0} a_{k,j} S^j (t^k-t).

Thus F=G(S)+sum_i H(S,t_i), with H(S,0)=H(S,1)=0. Every nonzero monomial of H having t-exponent one is dominated by a monomial of exponent k>=2 at the same j: its coefficient is a nonzero negative sum of such a's, so at least one exists. Hence the maximal support monomials of H are precisely the maximal pairs from the test, with positive coefficients.

By the translation lemma choose a fixed T>=2 such that H(T+X,T+Y) has nonnegative coefficients. For S,t>=T this gives a positive polynomial in S-T,t-T. We may increase the S translation alone to S_0>=T later. The contribution from all large blocks is then a finite nonnegative linear combination of

    (S-S_0)^j sum_{i:t_i>=T}(t_i-T)^k,

which is rectangular on S>=S_0 by the count facts.

Only the finitely many small sizes 2<=t<T remain. For each such fixed t, H(S,t) is a rational univariate polynomial in S. It is either identically zero, eventually positive, or eventually negative. Increase S_0 so all these signs are fixed on S>=S_0. Let N be the set of eventually negative small sizes; the nonnegative small contributions H(S,t) n_t, with n_t the number of blocks of that size, can be synthesized after a further univariate positive shift. The cases t=0,1 contribute nothing.

If N is nonempty, define the finitely many per-letter costs

    K_t(S) = -H(S,t)/t,      t in N.

Differences of two such polynomials have eventual constant sign, so one of these polynomials, say K=K_{t_*}, is eventually their maximum. Increase S_0 so K(S)>=K_t(S)>0 for every t in N. If N is empty set K=0.

The crucial global surplus is

    R_0(S)=G(S)-K(S) S.

It is eventually nonnegative. When N is empty, use the promised value on a multiset of S singleton blocks: F=G(S)>=0. Otherwise, for each sufficiently large multiple S of t_*, use exactly S/t_* blocks of size t_*, no others. Their total is S and the promise gives

    0 <= G(S)+(S/t_*) H(S,t_*) = G(S)-K(S) S = R_0(S).

A rational polynomial nonnegative on this unbounded sequence is eventually nonnegative for all sufficiently large real S. No test of a Diophantine inequality on a variable-sized input is required; the argument only determines a fixed polynomial's eventual leading sign.

Now for S>=S_0 let R be the number of letters belonging to blocks whose sizes are not in N:

    R = S - sum_{t in N} t n_t.

This is an actual regular/rectangular nonnegative count obtained by blockwise finite-size recognition, **not** by subtracting unary strings. Use the identity

    G(S)+sum_{t in N} H(S,t)n_t
      = R_0(S) + K(S) R
          + sum_{t in N} (t K(S)+H(S,t)) n_t.                (3)

Every univariate coefficient polynomial on the right is eventually nonnegative: R_0 by the all-t_* test, K by construction, and tK+H=t(K-K_t) by maximal cost. The univariate translation lemma lets us increase S_0 simultaneously until their coefficients after S=S_0+X are nonnegative. Thus (3) is a positive sum of products of true counts. The same holds for the nonnegative small and the large contributions already handled.

For S<S_0, there are only finitely many multisets of nonzero block sizes, because each contributes at least one letter to the bounded total. Empty blocks are irrelevant. A finite automaton can recognize every such multiset by tracking the current block length and capped multiplicities, or simply the finite list of allowed nonzero block sequences up to permutation with arbitrary empty blocks. The corresponding output is a fixed nonnegative integer constant on each regular case. Combining this finite exceptional region with S>=S_0 by regular indicators yields a total rectangular function, exactly F on all words.

All thresholds can be found effectively. The bivariate translation is a finite rational-coefficient test with a proved terminating search; eventual univariate comparisons and signs are decidable by leading coefficients, with effective integer root bounds. The single global promise is used only to establish nonnegativity of the finite exceptions and the residual polynomial R_0 on an infinite progression. There is no unsigned subtraction in the implementation.

[Lean support](../formal/ExcessMoments96.lean) checks the finite compensation identity underlying (3), after clearing denominators at a fixed S, and the maximal-pair contribution exclusion. The polynomial translation and regular synthesis arguments are prose proofs.

The cubic specialization follows because the only nontrivial pairs are (3,0),(2,1),(2,0), with the first two incomparable and each dominating the third. The pure-global polynomial in the excess formulation is the value on singleton blocks, which is nonnegative by the promise. As a degree-three example outside the homogeneous cone but inside the exact positive class, let

    F = p_3-10 p_2+9 S + 12 S^2.

Here H=t(t-1)(t-9), whose small negative contributions have bounded cost per letter, and G=12 S^2. The function is nonnegative (for t>=1, t^2-t>=0 and p_2<=S^2, so p_3-10p_2+9S+12S^2>=0) and integral. The negative p_2 coefficient is permitted because the p_3 pair dominates it. In contrast S^3-p_2 has the nonnegative monomial expansion S^3-p_2 = sum_i t_i^2(t_i-1) + mixed terms of S^3, and fails the exact test.

## 5. A multivariable positive-linear-correction lemma

Let g be a rational polynomial on N^h whose coefficients of all monomials of degree at least two are nonnegative, and assume its values are nonnegative. Linear coefficients may be negative. Then g of the global color counts is a rectangular unary length after clearing a fixed denominator if needed.

Choose a common integer threshold T>=1 large enough that T times the smallest strictly positive higher-degree coefficient is at least the largest magnitude of any negative linear coefficient (if either set is empty the corresponding constraint is vacuous). Partition the domain by which coordinates are at least T and by the exact values (<T) of every other coordinate. These are finitely many regular count cases.

Fix one case and substitute the bounded coordinates by their fixed nonnegative integer values. All coefficients of degrees >=2 in the remaining variables are still nonnegative; any nonzero contribution from a higher-degree monomial has size at least the original smallest positive coefficient. The linear coefficient of any remaining variable is at least its original linear coefficient, because all other contributions are nonnegative.

Now translate every remaining variable by T. Higher-degree coefficients stay nonnegative. For a variable appearing in some remaining monomial of degree at least two with positive coefficient, that monomial contributes at least T times the smallest positive original coefficient to its new linear coefficient, offsetting any negative original linear term. If no such remaining monomial involves the variable, the polynomial is affine in that variable with a constant slope; nonnegativity for arbitrarily large integer values of the variable forces this slope nonnegative. The constant term after translation is a value of g at a nonnegative integer vector and hence nonnegative. Thus the whole shifted polynomial in every case has nonnegative coefficients. Use thresholded regular counts and positive products/sums, combine the cases by regular indicators, and divide by a common denominator. This proves the lemma, for arbitrary degree with only possibly negative linear coefficients.

## 6. Proof of Theorems B and C

For (2), necessity of A_alpha,B_alpha>=0 follows from the highest degree-two part of A59's all-degree moment cone, which is unaffected by translating lower-degree terms. If the quadratic part is zero, all such coefficients are zero.

For sufficiency define nonnegative excess counts

    Q_{2 e_c}=p_{2 e_c}-S_c = sum_i t_{i,c}(t_{i,c}-1),
    Q_{e_c+e_d}=p_{e_c+e_d} = sum_i t_{i,c} t_{i,d}, c!=d.

Each is a rectangular count: the first uses the product of the local color count and its thresholded decrement, and the second two independent local color counts, then map/sum. The algebraic identity

    F = sum_{|alpha|=2} A_alpha Q_alpha + g(S)

has g(S)=D+sum_c(C_c+A_{2 e_c})S_c + sum_{|alpha|=2} B_alpha S^alpha. It is precisely F evaluated on S_c monochromatic singleton blocks of color c, all c, and therefore nonnegative on N^h. Its quadratic coefficients are nonnegative, so the positive-linear-correction lemma synthesizes g. The remaining terms already have nonnegative coefficients. This gives Theorem B exactly.

For Theorem C, let a nonzero moment index alpha have singleton baseline b_alpha(S)=S_c if alpha is supported on only color c, and 0 if its support contains more than one color. Its excess p_alpha-b_alpha is rectangular and nonnegative. In the first case this is the local sum of t_c^k-t_c, a nonnegative univariate integer polynomial on N; it is synthesized by a finite threshold shift (or elementary product identities). In the second it is p_alpha itself. Both arguments work for degree one as well, where the excess is zero.

For any product M=product_l p_{alpha_l}, its difference from its singleton evaluation product_l b_{alpha_l} is a sum of products of the nonnegative baseline and excess counts: expand each factor as b+excess, and keep exactly terms with at least one excess. Thus every moment-product with nonnegative coefficient contributes a nonnegative rectangular excess plus its singleton baseline. Under Theorem C's sign hypothesis the only negative terms can be linear or constant; they have no excess and pass wholly into the singleton-value polynomial g(S). This g is nonnegative on all N^h by the promise, and its coefficients of degrees >=2 are nonnegative (each baseline product is a monomial or zero). Apply §5 and add all positive excess terms. This proves the higher-degree sufficient extension.

## 7. Remaining frontier

Theorem A handles exactly the one-color stable polynomial class that is linear in nontrivial moments, with arbitrary polynomial dependence on total count. It therefore resolves the entire inhomogeneous cubic subclass and many arbitrarily high degrees. Theorem B resolves all multicolor inhomogeneous quadratics. Neither theorem applies directly to polynomials containing products of two nontrivial excess moments, such as p_2^2 with arbitrary lower-order corrections. A simple maximal-support test on general partitions is necessary but not sufficient on arbitrary nonnegative polynomial functions: (p_2-K p_1)^2, K>=2, has positive maximal p_2^2 yet on many blocks of sizes 1 and K+1 has a negative mixed coefficient in their independent populations. Such a restriction is incompatible with positive pumping (and may already violate the unary-polyregular promise). Generalizing the small-block compensation to higher interaction degree, and accounting for heterogeneous fixed-size populations, is the next obstacle.

The manuscript gives exact mathematics and effective synthesis for the stated subclasses, not a general decision of the original polyregular-input membership question. No claim of external priority is made; independent review and scoped literature checking requested. Five standalone Lean declarations in [ExcessMoments96.lean](../formal/ExcessMoments96.lean) passed Lean 4.36.0-rc2 with standard axioms only. No full theorem formalization or new original count.
