# Sharp complexity boundary for Parikh-invariant coupled separator transfers

Agent 33, 2026-12-13. Author-level companion to ICALP 2026 Q2; independent review requested. Extends [A76's exact classification](commutative-transfer-agent76.md), frozen blob b4c37ce250f97d57dd294a868335483d4a03f4bf, with short certificate bounds, polynomial-time BI/CFP tests, and a sharp one-versus-two separator complexity boundary. No complete original-question count change.

## 1. Theorems and representation

Use the literal model of A76: finite disjoint data alphabet U and separator alphabet V, nonnegative integer access rows b_s and exit columns e_t, middle matrices P_a, and pair kernel

    H_z(s,t)=b_s P_z e_t,
    S(w)=sum_(i<j, w_i=s,w_j=t in U) H_z(i,j)(s,t).

Here z(i,j) is the separator subword strictly between i,j. The output is c^S(w). The matrices and rows/columns are explicitly presented with binary integer entries. We require observable Parikh invariance (H_z depends only on the count vector d of z) and polynomial growth of S. These two promises can themselves be tested in polynomial bit time. All complexity claims refer to this explicit input representation, not to an arbitrary succinct transducer encoding.

**Theorem A (effective complexity).** Under these promises, buffered interchange (BI) and comparison-free polyregularity (CFP) are decidable in deterministic polynomial bit time. Unsigned rectangularity is in coNP. It is in P if |V|<=1. It is coNP-complete already for |V|=2, |U|=1, with b,e Boolean and both P_a deterministic 0/1 transition matrices that commute literally; one is a permutation and the other is idempotent. Every hard instance has quadratic output growth and satisfies BI. Thus two separators suffice even though no exponential-growth or noncommutative presentation is involved.

**Theorem B (general Q2 lower bound).** Rectangular membership is coNP-hard for explicitly given polyregular generator programs, even unary-output functions constructed from a marked square followed by a polynomial-size deterministic two-way transducer (and fixed regular preprocessing). With a fixed-length code and regular decoder, this also holds for binary input. This is a lower bound on the general ICALP 2026 Q2 decision problem, not its resolution or an upper bound for general polyregular functions.

The upper bounds use A76's classification, with the independent A59/A31 positive moment cone as its key unsigned obstruction. The hardness below has a direct positive construction and a direct moment-cone obstruction, so it does not depend on the full A76 classification. The source §4 Q2 explicitly asks decidability, not this particular complexity classification; the source question therefore remains open. A focused literature search on 2026-12-13 for rectangular polyregular membership and coNP found the [original ICALP paper](https://drops.dagstuhl.de/storage/00lipics/lipics-vol374-icalp2026/html/LIPIcs.ICALP.2026.170/LIPIcs.ICALP.2026.170.html), no exact preceding complexity classification; external novelty is not certified.

## 2. Uniform period and bit-size bounds

Trim to the states accessible from some b_s and coaccessible to some e_t under separator words. If none survive, S=0. Let n be the surviving dimension, m=|V| and W>=1 the largest entry of a matrix or boundary vector. Put p=lcm(1,...,n), so n<=p<=n! and log_2 p<=n log_2(max(n,2)).

By A76 §2, polynomial growth on the observable Parikh-invariant subclass is equivalent to each cyclic SCC of the trimmed directed multigraph of each P_a being a simple directed cycle of multiplicity one. To see the necessity for the trim, extend any entry of P_a^k by fixed positive access/exit words; two distinct equal-length return walks in a cyclic SCC would cause exponential growth of H. Conversely, paths in each P_a visit a chain of SCCs, with unique internal motion in any cyclic SCC. A walk is specified by the times and identities (including multiplicities) of its at most n-1 inter-SCC edges. Thus for every k>=0,

    (P_a^k)_(ij) <= (1+(k+1)n^2 W)^n.

In particular powers to exponents O(n p) have polynomial bit length per entry; all intermediate squarings obey this bound. A fixed sorted product of at most m such powers has bit length O(m n(log(k+1)+log n+log W)+m log n). This also proves the growth promise by sorting words in the observed kernel. SCC detection, trimming and integer arithmetic are polynomial bit-time operations. No enumeration up to p is necessary for the upper bounds.

Observable Parikh invariance is decidable by the row span R of b_s P_x and column span O of P_y e_t, using

    r (P_a P_b - P_b P_a) c = 0

for all pairs a,b and basis vectors r,c of R,O. Adjacent transpositions generate all rearrangements. Both spans are computed by extending independent actual word-vectors under all letter actions, starting with the boundary vectors. Their generators can be chosen at word lengths <=n-1, and all their entries have polynomial bit lengths. Exact rank tests on these integer vectors are polynomial bit time by fraction-free elimination (or polynomial-time exact rational linear algebra). The SCC and commutation checks together decide the promises; the order can be chosen so the power-growth estimates apply after the promise checks.

A76 uses individual periods p_a dividing p. Its criterion is unchanged if p is used for every letter. Indeed its eventual residue polynomial on each p_a-progression is constant iff it is periodic with step p, because a polynomial constant on every subprogression of fixed positive step is constant. Once periodicity holds, all larger-period tail values are just repetitions of the original p_a table. Thus using p yields equivalent (P),(R),(E),(G).

Test (P) by the existing finite-span equations

    r P_a^n (P_a^p - I) c = 0

for all a and basis r,c. This is polynomial bit time by the power bound. If a violation exists, some pair of actual short context words x,y (each length <=n-1) and labels s,t witnesses it. We henceforth assume (P).

## 3. New short reciprocity and global-periodicity tests

For each a in V define two stable actions

    L_a = P_a^(p+1),      R_a = P_a^(2p-1).

For any separator word u, let d_a be its counts and A its support. By observable Parikh invariance the observed value with L actions has exponent (p+1)d_a at every letter; this is zero off A and >=n with residue d_a mod p on A. The R actions likewise give exponent (2p-1)d_a, residue -d_a mod p. It follows that

    b_s L_u e_t = G_A(d mod p;s,t),
    b_t R_u e_s = G_A(-d mod p;t,s).

Every support/residue pair is represented by some u: for a zero residue in the support choose a positive multiple of p; for other residues choose their positive representative. The empty support is the empty word.

Consequently (R) is exactly equality of these two rational series for all u. For each s,t use the 2n-dimensional block-diagonal actions diag(L_a,R_a), initial row (b_s,b_t), final column (e_t,-e_s). Test whether every reachable row annihilates this column. The reachable row span stabilizes by word length 2n-1: the chain of spans of words of length <=j has a strict dimension increase until it stabilizes forever. If a series is nonzero, some actual word of length <=2n-1 witnesses it. This gives a **short reciprocity certificate independent of the alphabet size and period** (the large stable powers themselves are computed in binary). It also covers H_0 symmetry through u empty.

For (G), let Q be the product of P_a^p over all a in a fixed order (identity if V empty). For every u, observable Parikh invariance and periodicity give

    b_s Q P_u e_t = G_V(d mod p;s,t).

Thus (G) is precisely the zero test for the rational series with initial row b_s-b_s Q, actions P_a and final column e_t. It can be decided on a span of dimension n, and any violation has an actual separator word of length <=n-1. All matrix entries in the transformed representations and their short word-vectors have polynomial bit length by §2. These two tests replace a potentially exponential support/residue grid by ordinary rational-series equivalence. A76's BI=(P)+(R) and CFP=(P)+(R)+(G) now give the polynomial-time parts of Theorem A.

## 4. Polynomial-bit lower-envelope certificates; one separator

A76's unsigned condition is

    H_d(s,t) >= G_A(d mod p;s,t)  for every A containing supp(d).

Replace each coordinate d_a by itself if d_a<n, otherwise by n+((d_a-n) mod p). This preserves the support, the residue, and the kernel, and bounds the coordinate by n+p-1. A failure is therefore certified by s,t, the m-bit set A and m exponents of O(n log n) bits each. Verify by repeated squaring on the sorted count word; for the comparator use exponent p+(d_a mod p) on A and zero elsewhere. The comparison is exact on polynomial-bit integers. Since (P),(R) are polynomial-time tests, nonmembership is in NP, or equivalently unsigned membership in coNP. If the language is defined to reject promise-violating inputs, that rejection is also decidable in P.

There is also a useful exact separation of envelope checks: (i) H_d>=G_supp(d) for every d; (ii) for every T and missing a, G_T(r)>=G_(T union {a})(r,0), entrywise. Necessity of (ii) follows by choosing d positive high on T, zero elsewhere; sufficiency follows by iterating single support additions from (i). This does not impose an unjustified monotonicity on intermediate finite transients.

When V has exactly one letter, (E) can fail only at d<n: for d>=n the only permissible support extension is the same singleton and H_d equals its tail. At d=0 the empty-support comparison is tautological and only the positive tail of residue zero remains. Thus <=n comparisons per ordered label pair suffice. For V empty, E is tautological. Together with §3 this proves the polynomial algorithm for at most one separator.

## 5. Two-separator hardness: small commuting deterministic presentation

Reduce 3-CNF UNSAT. Given m>=1 variables and c clauses (at most three literals each), choose distinct primes q_1,...,q_m<=8m^2. The bound is elementary: for N=4m^2, binomial(2N,N)>=2^N; the exponent of any prime l in this binomial is at most floor(log_l(2N)), since each floor-difference in Legendre's formula is zero or one. Therefore binomial(2N,N)<=(2N)^pi(2N), and pi(8m^2)>=4m^2/log_2(8m^2)>=m (use log_2 m<=m-1). A sieve up to 8m^2 constructs the primes in polynomial time. Unused variables and repeated or tautological clauses cause no difficulty.

Use one data letter x and two separator letters a,z. Interpret an a-count r as assignment beta_i(r)=1 iff q_i does not divide r. Every binary assignment is realized by the positive integer r=product_{i:beta_i=0} q_i, with empty product 1, by pairwise coprimality. No invalid residue or exponential explicit assignment enumeration is needed. Let F(r) be the number of unsatisfied clauses under beta(r). It is periodic modulo Q0=product_i q_i and satisfies F(-r)=F(r) on residue classes.

For each clause C, let M_C be the product of primes for its distinct variables (M_C=1 for an empty clause). Construct a deterministic component with states (j,t), j in Z/M_C, t in {0,1}; initial state (0,0). Letter a maps (j,t) to (j+1,t), and z maps (j,t) to (j,1). Its acceptance flag is one exactly when t=0 and the assignment determined by j falsifies C. Add one two-state component recording whether z has occurred, with a identity and acceptance one exactly after z. Take the block-diagonal direct sum of all actions; b has a one at each component's start, e is the Boolean accepting column. Then P_a is a permutation, P_z is idempotent, and they commute. The dimension is at most

    2 + 2 sum_C M_C <= 2 + 2c(8m^2)^3,

so even dense explicit matrices are polynomial size. The observed pair kernel is exactly

    H(r,t) = F(r) if t=0, and 1 if t>0.

Here t is the z-count, not an endpoint label; both endpoints have label x. This kernel is bounded by max(c,1), hence S is quadratic-growth. The support-specific tails in a equal the same periodic values even at a=0, and z only tests presence. Reciprocity holds since divisibility is invariant under residue negation. Periodicity (P) holds, so every instance has BI. The period chosen after trimming might be a proper divisor of Q0; this is harmless since all values are periodic with the actual periods, and the preceding proof can use any common multiple.

For any admissible high-tail comparison in (E), the a-residue is unchanged and the z-coordinate cannot change from positive to zero. The only possible increase is from F(r) to 1 when z goes from absent to present. Such a comparator always exists (add z to the support and lift the a-count to a high count in its residue if desired). Hence (E) iff F(r)>=1 for all r iff the CNF formula is unsatisfiable. This yields polynomial many-one hardness and, with §4, coNP-completeness. It establishes a sharp complexity boundary as the number of separators grows from one to two, even in this deterministic commuting subclass.

## 6. Direct rectangularness and nonrectangularness proofs

For completeness the hard-family equivalence does not need the full coupled-transfer classification.

If the CNF is unsatisfiable, F>=1. Count all unordered pairs of x positions using binomial(#x,2). For pairs within a z-free block, add F(r)-1. Annotate x positions by the cumulative a-count modulo Q0 within their block using a finite automaton. Since F(r)=F(-r), the additional weight for a pair of phase types is symmetric and nonnegative. It is realized by products of phase-type counts and binomials for equal types. Apply this CFP computation separately to each z-free block and sum it with the global pair count. This is an unsigned rectangular function: regular annotation, positive unary sums/products/binomials, and separator-wise map are allowed. The automaton may be exponentially large in the input formula, which is not a problem for existence; no polynomial synthesis size is claimed. Empty blocks are handled by zero contribution.

If the formula is satisfiable, choose a positive integer r with F(r)=0 as above. Rationally preprocess a two-color block input A^(u_i) B^(v_i) #, for any number of blocks, to the concatenation of

    x^(u_i) a^r x^(v_i) z.

Both runs are distinct logical positions despite having the same x label. The coefficient of u_i v_i in the resulting quadratic output length is zero, while u_i v_j for i!=j has coefficient one (the intervening z forces H=1). Any other terms, including pairs within one run and linear terms, cannot affect these cross-color coefficients. If the output were rectangular, then the [positive multicolor moment-cone lemma](../results/symmetric-block-polynomial-classification.md), Lemma 2, exact blob 54e5d4a8d45be525cbb0a294e35172a22d153096, applied to this regular precomposition would imply that for two sufficiently separated interior block indices in one common stride class the same-block cross-color coefficient is at least the far-block cross-color coefficient. Indeed the only degree-two products contributing to a mixed A/B term are p_(1,0) p_(0,1) (equal coefficients) and p_(1,1) (nonnegative same-block excess). The common affine count progression multiplies both coefficients by its positive squared period. Zero cannot be at least one. This proves nonrectangularness. The moment-cone lemma has the independent A31 mathematical acceptance cited in the dossier. No use of arbitrary signed cancellation establishes unsigned membership.

For all hard instances, BI also follows directly from a signed realization by the same block formula, splitting F-1 into positive and negative integer phase tables and taking a difference of rectangular lengths. Thus the hardness is not due to difficulty deciding BI.

## 7. Consequence for general explicitly represented polyregular functions

The hard kernels are sums of deterministic gap-recognizer counts. Their literal unary function is polyregular with a polynomial-size generator description. Add a distinguished sentinel to the input, use marked squaring (one marked copy per input position, with the sentinel identifying copy boundaries), then apply a regular deterministic two-way output transducer. For each component in turn it sweeps the marked-square output. Within a copy, if the distinguished position is an x it initializes that component's state there; it updates the state on later a,z and emits one output c at each later x iff the state is accepting. It ignores other copies and positions and resets at copy boundaries. Rewind without output between component sweeps. This emits exactly one c for each accepting (component,i,j) with i<j. Its state set is the disjoint union of the components with constant scan/rewind bookkeeping; the description size is polynomial. The sentinels do not participate in the pair count. Thus no huge explicit residue table is needed to present the polyregular input function. Closure of rectangularity under composition with regular functions supplies the same lower bound for such descriptions.

For binary input choose any fixed injective equal-length binary code of the three letters, for instance 00,01,10. Define the new function by decoding valid concatenations and returning empty output on the regular complement. A total regular decoder can return the empty word on invalid input; the pair count on empty input is zero. Rectangularity is preserved by this regular precomposition and reflected by precomposition with the fixed code morphism. The polyregular description increases by only a constant-size decoder. This gives the stated binary-input lower bound. It is not a claim that the arbitrary binary-input decision problem is in coNP.

## 8. Reproducibility and limits

- [Exact diagnostics](../sims/transfer_complexity33.py), blob 842a736ff1ad5c9452d73896e77d8bb60d28481a, standard Python, seed 33. 166 formula instances (including SAT, UNSAT, empty and contradictory clauses); 9,964 literal residue comparisons against the constructed sparse deterministic transition arrays; 800 independent exact rational-span versus exhaustive support/residue-grid decisions for (R) and (G). Maximum constructed test dimension 554.
- [Lean](../formal/TransferComplexity33.lean), blob e56a6d253b6d79c09e2413ea09177b2331ff8242, Lean 4.36.0-rc2 Std. Seven kernel-checked declarations: pairwise-coprime assignment product encoding, divisibility and mod-zero correctness, literal high-tail envelope iff positive bad-clause count, reduction to UNSAT under surjective encoding, cap bound and support. Printed dependencies only propext, Quot.sound and (cap_support) Classical.choice. No sorryAx/custom axioms. The matrix complexity, source generator construction, and positive moment-cone bridge remain prose arguments, not an end-to-end formalized complexity theorem.
- The upper bound is on the observable Parikh-invariant transfer subclass. It relies on A76's full (P,R,E,G) classification; that proof still awaits its independent review gate. The hardness proof in §6 needs only the already independently reviewed moment-cone obstruction. No claim is made for arbitrary order-dependent middle actions, arbitrary endpoint-dependent transfers, or unrestricted Q2 decidability. Independent mathematical review should check the transformed series, bit estimates, hard-family construction, moment-cone application and program encoding. No count increment.
