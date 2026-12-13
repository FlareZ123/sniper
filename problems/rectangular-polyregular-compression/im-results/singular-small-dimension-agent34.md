# Low-dimensional nonnegative rational series: exact singular thresholds

Agent 34, 2026-12-13. Author-level complete answer to Director issue #5071 and a sharper three-state companion. Independent review requested. No new original-problem count.

## 1. Statement and scope

Let \(\Sigma\) be finite, and let \(S(w)=\lambda M_w\rho\) have a representation by \(n\)-by-\(n\) nonnegative integer letter matrices, with nonnegative integer initial row and final column. Suppose \(S(w)=O((1+|w|)^k)\) uniformly over all words for some fixed \(k\). Interpret it as the unary-output function \(w\mapsto c^{S(w)}\). Trim unreachable or non-coaccessible states; delete the zero series as a trivial case.

Write BI for the buffered-interchange property of [Agent 59's theorem](../results/buffered-interchange.md), exact manuscript blob bfa07ff87b615afcb0d779f2be97d2ed51a2abd9: there exist a finite monoid morphism \(\eta\) and \(L\ge1\) such that exchanging \(u,v\) in \(xw^{r_0}u w^{r_1}v w^{r_2}y\), with all \(r_i\ge L\) and \(\eta(u)=\eta(v)=\eta(w)\) idempotent, preserves the scalar length. Rectangular functions satisfy BI. CFP denotes comparison-free polyregularity.

The terminology matters. The exact [Bojańczyk–Lohrey ICALP 2026 publisher text](https://drops.dagstuhl.de/storage/00lipics/lipics-vol374-icalp2026/html/LIPIcs.ICALP.2026.170/LIPIcs.ICALP.2026.170.html), §4 question 2, asks whether rectangular membership of a given polyregular function is decidable; Theorem 18 explicitly states CFP is a proper subclass of rectangular. The issue's phrase identifying original Q2 with CFP realization is inaccurate. We settle the bounded N-rational membership/synthesis investigation, not that general decision problem. In particular a separator-wise map is legal for rectangular functions but not a general CFP closure.

**Theorem A (two states).** Every polynomial-growth series with a nonnegative representation of dimension at most two is already a rational unary transduction; BI is automatic, irrespective of singular letters. For a trimmed two-state presentation the complete possibilities, up to simultaneous state permutation, are:

1. One strongly connected component: either every letter matrix is row-substochastic (all row sums at most one), or every letter matrix is column-substochastic. Every word product is binary and the series is bounded.
2. Two singleton components: all matrices are upper triangular \(\left(\begin{smallmatrix}a&b\\0&d\end{smallmatrix}\right)\) with \(a,d\in\{0,1\}\), \(b\in\mathbb N\). The series is at most linear. A letter is singular precisely when \(ad=0\).

These conditions are necessary and sufficient for polynomial growth of the corresponding trimmed presentations. They give a finite test and constructive unary transduction, with no minimization or invertibility promise. More generally, any polynomial-growth N-rational series of rational Hankel rank at most two is regular (and in fact has rational unary output), even if its smallest N-presentation uses more states; see §6.

**Theorem B (three states).** For a nonnegative presentation of dimension at most three, BI is equivalent to rectangularity, effectively and constructively. If trimming leaves at most two SCCs then the unary function is rational. Otherwise there are three singleton SCCs and we simultaneously permute states to write
\[
M_\sigma=\begin{pmatrix}
 a_\sigma&b_\sigma&c_\sigma\\
 0&d_\sigma&e_\sigma\\
 0&0&f_\sigma
\end{pmatrix},\qquad a_\sigma,d_\sigma,f_\sigma\in\{0,1\}.
\]
Put \(K=\lambda_1\rho_3\), \(U=\{\sigma:a_\sigma=d_\sigma=f_\sigma=1\}\), and \(Z=\{\sigma:a_\sigma=f_\sigma=1,\ d_\sigma=0\}\). Then:
- If \(K=0\), the function is rational.
- If \(K>0\), rectangularity (equivalently BI) holds exactly when
\[
 b_\sigma e_\tau=b_\tau e_\sigma\qquad(\sigma,\tau\in U). \tag{C}
\]
- Under (C) and \(K>0\), CFP holds exactly when \(Z=\varnothing\) or every \(\sigma\in U\) satisfies \(b_\sigma e_\sigma=0\).

Thus there is an exact finite three-state decision, separating rectangular and CFP realization. The last condition is essential, not a limitation of the construction.

**Theorem C (sharp dimensions).** In the class measured by the least dimension of a nonnegative integer presentation, three is the first possible dimension of a singular BI series that is not CFP, and four the first of a singular BI series that is not rectangular. The examples below also have rational Hankel ranks three and four, respectively. The exclusion of lower-dimensional *rectangular* counterexamples here concerns N-presentation dimension, not all rational-rank-three series with arbitrarily large positive presentations.

## 2. Trimmed SCCs and the full two-state classification

A positive entry counts paths with transition multiplicity. For any states \(p,q\) in the same SCC, the entry of every word product restricted to that SCC is at most one. If it is at least two for a word \(u\), select a return path \(q\to p\) with word \(v\) and positive multiplicity. The diagonal entry for \(uv\) is at least two. Concatenating \(r\) copies yields at least \(2^r\) paths from \(p\) back to itself. Fixed positive access and coaccess words exist by trimming, contradicting the uniform polynomial bound. The same argument applies to singleton SCCs, forcing each diagonal letter entry to be zero or one.

Hence a one-SCC two-state representation has only binary word products. The binary two-by-two letter matrices with at least three ones have a nonbinary square: with four ones this is immediate; with three, the single missing entry can be on or off the diagonal, and one of the four entries of the square is at least two. Thus every generator has at most two ones. If a generator has a row containing two ones and another has a column containing two ones, their ordered product has an entry two. Consequently either every generator has at most one one per row, or every generator has at most one one per column. Conversely both types are closed under ordinary multiplication: for example, a row of a row-substochastic product is zero or one row of the right factor. Transpose for columns. This proves case A1 (including zero matrices and singular partial maps). A finite-state transducer stores the product in the finite binary matrix monoid and emits \(c^{\lambda M_w\rho}\) as a bounded final output.

If the graph is not strongly connected, choose the triangular state order. The diagonal terms are regular tests, while the sole off-diagonal entry is
\[
(M_w)_{12}=\sum_i b_{w_i}\prod_{j<i}a_{w_j}\prod_{j>i}d_{w_j}.
\]
A deterministic finite prefix automaton and a finite suffix type tell whether each product equals one. The suffix type can be guessed in a one-way transducer with local consistency checks and its terminal type fixed: it is uniquely determined by the word. Emit the fixed multiplicity at each eligible letter, plus the two bounded diagonal terms. This is a functional rational transducer. The off-diagonal sum is bounded by \(|w|\max b_\sigma\), proving sufficiency as well. If a state is removed by trimming the same reasoning applies to dimension one. In a minimal N-presentation no irrelevant state survives: deletion would give a smaller representation.

For later use the SCC argument extends: if there are at most two SCCs of any sizes, an accepting path either stays within one SCC or makes exactly one forward SCC jump. Each diagonal SCC action is finite (ordinary binary matrices), and a single jump at a marked position contributes a fixed weight depending only on the prefix/suffix diagonal types and that letter. Sum over the finitely many starting, ending, and jumping states. This is the same rational unary construction. For one or two SCCs it applies to all dimension-three cases except three singletons.

## 3. Exact rectangularity in the three-singleton case

Let \(w=w_1\cdots w_N\); abbreviate the six entries at position \(i\) by \(a_i,b_i,c_i,d_i,e_i,f_i\). All no-jump and one-jump contributions to \(S\) are rational, as above. The only other term is \(K Q(w)\), where
\[
Q(w)=\sum_{1\le i<j\le N} b_i e_j
 \left(\prod_{\ell<i}a_\ell\right)
 \left(\prod_{i<\ell<j}d_\ell\right)
 \left(\prod_{\ell>j}f_\ell\right).                         \tag{1}
\]
This follows either by listing the possible paths, or by triangular matrix multiplication: the two-jump path goes from 1 to 2 on \(i\), then from 2 to 3 on \(j\). There is no simultaneous two-jump on one letter; the direct 1-to-3 transition \(c_i\) is already a one-jump term.

**Necessity of (C).** Suppose \(K>0\). Restrict to two letters \(\sigma,\tau\in U\). On these words all diagonal bits are one, and (1) is the weighted scattered-pair count. Every term other than the difference of the two cross-letter pair counts depends only on the two letter counts. Given any proposed BI morphism and bound, choose \(p,q>0\) so the two letter \(p\)-powers have idempotent images and \((\eta(\sigma^p)\eta(\tau^p))^q\) is idempotent. Put
\[
 W=(\sigma^p\tau^p)^q,\quad
 X=(\sigma^{2p}\tau^p)^q,\quad
 Y=(\sigma^p\tau^{2p})^q.
\]
For \(r\ge L\) the words \(W^rXW^rYW^r,W^rYW^rXW^r\) are one legal interchange. They have identical Parikh vectors. With \(h=pq\), their \(\sigma\tau\)-pair difference is \((2r+3)h^2\), from the three middle count vectors \((2h,h),(rh,rh),(h,2h)\); the reverse-pair difference is its negative. Consequently the scalar difference is
\[
 K(2r+3)h^2(b_\sigma e_\tau-b_\tau e_\sigma).
\]
Thus BI forces (C), and rectangularity implies BI by the cited invariant. No rational minimality is required: the coefficient \(K\) is exactly the observable positive multiplicity. If \(K=0\), (1) contributes nothing and no test is necessary.

**Sufficiency.** The following gives an actual nonnegative realization, not signed subtraction.

Let \(A\) be the first \(a_i=0\) position (or \(N+1\)), and \(F\) the last \(f_i=0\) position (or 0). A pair in (1) is eligible precisely if \(i\le A,\ j\ge F\) and no \(d=0\) letter occurs strictly between \(i,j\). All letters may be rationally annotated with the two monotone eligibility bits \(P_i=[i\le A]\), \(T_i=[i\ge F]\) and the two boundary markers (if present). The notation in brackets denotes a Boolean truth value. Such marking is a finite regular prefix/suffix computation; the consistent suffix-guess construction in §2 proves it is rational.

Cut at all positions with \(d=0\). Include each genuine cut letter as the right endpoint of the preceding gap and the left endpoint of the next gap; use no genuine letter at the imaginary exterior endpoints 0 and \(N+1\). If two cut letters are adjacent, their gap still has those two endpoints, and if a cut is first or last it is copied into the appropriate exterior gap. Each eligible ordered pair of distinct positions lies in exactly one of these augmented gaps: if either endpoint is a cut, it selects the gap in the direction of the other endpoint, and an interior pair cannot straddle a cut. Rational preprocessing makes the augmented gaps separate blocks with fresh delimiter, duplicating each cut once and retaining its original annotation. Empty input and empty gaps produce zero counts.

In a single augmented gap, give the two genuine endpoints their own singleton segment; do likewise for positions \(A,F\) if they lie in its interior. Divide the other letters into maximal consecutive intervals with constant \((P,T)\). The number of segments is uniformly bounded by eleven: the two monotone flag changes and four singleton splits add at most ten cuts. No unbounded block indexing is required. Segment roles/order can be marked by a finite automaton scanning the gap. A segment with both eligibility bits one, not a singled-out boundary or endpoint, contains only \(U\)-letters: \(F<i<A\) implies \(a_i=f_i=1\), and all interior \(d_i=1\). A segment with one bit zero has no internal eligible pair. Singletons have no internal pair.

For segment \(s\) let \(B_s=\sum_{i\in s}P_i b_i\), \(E_s=\sum_{i\in s}T_i e_i\), nonnegative weighted letter counts. For each distinct ordered pair of segments \(s<t\) add \(B_s E_t\). In a two-bit ordinary segment, with letter counts \(n_\sigma\) for \(\sigma\in U\), its internal contribution is, by (C),
\[
 \sum_{\sigma\in U} b_\sigma e_\sigma \binom{n_\sigma}{2}
 +\sum_{\sigma<\tau\in U}b_\sigma e_\tau n_\sigma n_\tau .  \tag{2}
\]
Here \(<\) in the second sum is any fixed alphabet order; for distinct letters either input order gives the same coefficient. This accounts for every eligible pair once.

All quantities are CFP lengths on the single gap. Weighted counts are rational. CFP lengths are closed under finite nonnegative sums, products and regular conditionals, by substitution (Nguyễn–Noûs–Pradic, ICALP 2021 [DOI](https://doi.org/10.4230/LIPIcs.ICALP.2021.139), Definitions 4.1–4.2 and Proposition 4.8). For the only nonlinear univariate ingredient \(\binom n2\), if \(n=2m\) with \(m\ge1\), use \(m(2m-1)\) with both factors rational unary counts (group into pairs, delete one output symbol); if \(n=2m+1\), use \(m(2m+1)\); \(n=0\) is a regular exceptional case. Thus (2), and the ordered segment sum, have CFP realizations without negative coefficients. Rectangular functions contain CFP and are closed under separator-wise map, composition and concatenation (source Definition 16, Theorem 18; or its equivalent generator/combinator descriptions). Map the gap realization separately over the fresh delimiter, erase the delimiters, and add the rational zero/one-jump term with the constant multiplier \(K\). This yields an unsigned rectangular realization on all words. It proves (C) implies rectangularity and hence BI. In particular there is no need to test more complicated mixed singular products in dimension three.

## 4. The exact comparison-free refinement

The difference between CFP and rectangularity is the number of unbounded nonlinear gap evaluations. We prove both directions of the additional criterion.

### Sufficiency when the reset or the quadratic core is absent

Pairs in (1) with a genuine cut endpoint can all be counted by a single rational function, independently of (C). For an interior position \(j\), the preceding cut (if any) gives its unique possible earlier cut partner, and the next cut (if any) its unique later cut partner. Eligibility bits and weights of these neighboring cut letters can be tracked by finite prefix/suffix states. Two cut endpoints contribute only when consecutive; count that pair at its right endpoint using the previous cut's finite type. Multiply the fixed weights and eligibility bits and sum per position. This counts all such pairs once, without an unbounded product or subtraction.

For interior–interior pairs, a gap is distinguished if its closure contains an actual boundary position \(A\) or \(F\). There are at most four such gaps: a marked position is either inside one gap or is a cut belonging to two neighboring gaps. Their membership and their left-to-right enumeration up to four are regular: a gap's marked status is determined by the nearest cut positions and whether its finite interval contains a marker, all finite prefix/suffix tests. Extract each one separately by a rational transduction, using empty output for absent slots, and apply the single-gap interior realization of §3. Since the number of slots is fixed, their sum is CFP. Restrict the gap function to interior pairs only by setting endpoint weights to zero. This works also when \(A=F\), one or both boundaries do not exist, or there is no overlap.

In an undistinguished gap any eligible interior pair has both endpoints strictly between \(F\) and \(A\): if \(i<F\le j\), or \(i\le A<j\), the interval between the pair would contain the corresponding actual marker, making the gap distinguished. Equality at a boundary also makes it distinguished. Therefore every contributing interior letter is from \(U\), and the whole relevant interval is a run with \(a=d=f=1\).

If every \(b_\sigma e_\sigma=0\) on \(U\), condition (C) implies every \(b_\sigma e_\tau=0\) on \(U^2\): for a nonzero product \(b_\sigma e_\tau\), equality would force \(e_\sigma,b_\tau>0\), contradicting the diagonal vanishing. Hence all undistinguished interior pairs vanish.

If instead \(Z=\varnothing\), there is no cut in the strict central interval \(F<i<A\), since all its letters have \(a=f=1\). Thus at most one undistinguished gap can contribute interior pairs, identifiable by rationally testing whether it meets that interval and contains neither actual marker. Extract it (or empty input) and use the single-gap CFP formula. These finite CFP sums plus the rational endpoint terms give the claimed realization. No unbounded map is used in this argument.

### Necessity: a reset with a positive diagonal quadratic

We first prove a useful general CFP obstruction, using only the actual CFP inductive definition.

For every CFP function with arbitrary finite output alphabet, each output letter count is a polynomial with nonnegative integer coefficients in finitely many regular-function letter counts on the original input. For a regular function this is trivial. Under composition by substitution the count is \(\sum_i |f(w)|_i |g_i(w)|_c\), so the assertion follows inductively; this uses the full Definition 4.2, not a restriction to a particular machine. Conversely sums/products of such counts are CFP unary functions. The obstruction below even applies to signed polynomials in those regular factors.

Fix finitely many regular letter counts \(R\) on \(\{\sigma,\tau\}^*\). Each can be written as a bounded regular end contribution plus a sum over positions of a fixed nonnegative weight depending on the letter and finite-monoid types of the preceding prefix and following suffix. Indeed take deterministic two-way transducers for the regular functions. On a halting run a state/cell configuration is visited at most once, otherwise determinism causes a loop. For every transition type the language of words with one marked position at which the run takes that transition is regular: a two-way finite automaton simulates the transducer and tests whether that marked cell is visited in that state; two-way finite automata recognize exactly the regular languages. Endmarkers have a separate finite regular test. Combine all finite transition monoids for those marked-language automata, using the unmarked copies of letters for the prefix/suffix actions. A marked letter's transition bridges those two types, so the stated formula follows. It also gives an equivalent rational unary realization by finite suffix guessing.

Choose a common \(p>0\) so \(\eta(\sigma)^p\) is idempotent for that combined monoid. On words
\[
 w(x)=\prod_{i=1}^{m}\sigma^{3p+px_i}\tau,\qquad x_i\in\mathbb N,
\]
every full block has the same monoid type \(v=\eta(\sigma)^p\eta(\tau)\), independent of \(x_i\). Within each \(\sigma\)-run, the first and last \(p\) positions have fixed prefix/suffix types for given \(i,m\) and fixed position relative to the endpoint, since powers beyond \(p\) are periodic with period \(p\). The other positions have types periodic modulo \(p\); the number of middle full periods is \(1+x_i\). Separator and end contributions are constant in \(x\). Hence for each regular count
\[
 R(w(x))=C_m+\sum_{i=1}^{m}h_{m,i}x_i.
\]
Its slopes depend only on \(v^{i-1},v^{m-i}\) and the common fixed core types (including the suffix \(\tau\) of each run). For sufficiently large \(m\) there are two distinct indices \(i,j\) whose two powers coincide: choose them sufficiently interior, separated by a period of the eventually periodic powers of \(v\). The same pair works for every regular factor, since the finite monoid is common. On the slice with all other \(x_k=0\), every polynomial in these regular counts depends only on \(x_i+x_j\).

Now suppose \(Z\) contains \(\tau\), and \(U\) contains \(\sigma\) with \(b_\sigma e_\sigma>0\), and \(K>0\). On the displayed words, all \(a,f\) bits are one, and \(d=0\) exactly on the \(\tau\)'s. The pair formula has no quadratic interaction between two distinct runs: \(\tau\) between them blocks the middle state. Its only degree-two part in run lengths \(t_i=3p+px_i\) is
\[
 \frac{K b_\sigma e_\sigma}{2}\sum_i t_i^2.
\]
Endpoint contributions are linear in individual lengths or constant; zero/one-jump terms are also affine here (each loop condition is constant once run lengths are positive), or equivalently their regular-count affine form applies after a common monoid refinement. For the chosen pair the second finite difference of the values at \((x_i,x_j)=(2,0),(1,1),(0,2)\) is \(2K b_\sigma e_\sigma p^2>0\), where the middle value has coefficient \(-2\). The three arguments have the same sum, so this contradicts every CFP realization. This proof includes unary output and does not rely on the known separation for a string with separators retained. Necessity of (C) for CFP follows from CFP \(\subset\) rectangular. The exact three-state refinement follows.

## 5. Sharp minimal singular examples

Use \(\lambda=e_1^\top,\rho=e_n\) (row and column coordinate vectors). For \(\Sigma=\{a,\#\}\), the matrices
\[
 A_3=\begin{pmatrix}1&1&0\\0&1&1\\0&0&1\end{pmatrix},\qquad
 B_3=\operatorname{diag}(1,0,1)
\]
give \(S_3(w)=\sum_i\binom{t_i}{2}\), where \(t_i\) are the lengths of the maximal separator-delimited a-blocks, including empty exterior blocks. This is rectangular by map (or Theorem B); its only core letter commutes, but its central reset is active, so it is not CFP by §4. The Hankel submatrix on prefixes and suffixes \(\epsilon,a,aa\) is
\[
\begin{pmatrix}0&0&1\\0&1&3\\1&3&6\end{pmatrix}
\]
with determinant \(-1\), hence rational rank exactly three and least N-presentation dimension three. \(B_3\) is singular, and this cannot be removed by a similarity in the minimal rational representation. Theorem A excludes lower positive dimension.

For four states take
\[
 A_4=\begin{pmatrix}1&1&0&0\\0&1&0&0\\0&0&1&1\\0&0&0&1\end{pmatrix},\qquad
 B_4=\begin{pmatrix}1&0&0&0\\0&0&1&0\\0&0&1&0\\0&0&0&1\end{pmatrix}.
\]
The reachable row records \((1,x,y,z)\), where \(x\) is the current block's a-count, \(y\) the sum of previous block a-counts, and \(z\) the number of a-pairs in distinct blocks seen so far. Letter a increments \(x\) and adds \(y\) to \(z\); the separator resets \(x\) and adds it to \(y\). Thus \(S_4(w)=\sum_{i<j}t_it_j\). This is precisely Agent 59's [unsigned diagonal obstruction](../results/unsigned-diagonal-obstruction.md), frozen blob 18a81044513c6b01a5ad1cae147e6625a25f03b1, with A31 independent review in [hierarchical moment cone](hierarchical-moment-cone-agent31.md). We use that established nonrectangularity, not claim a new proof of it. It has BI because
\[
 S_4(w)=\binom{|w|_a}{2}-S_3(w)
\]
and both terms are rectangular unary lengths. Taking the direct product of their BI witness monoids and the larger bound makes their difference invariant. The Hankel submatrix with prefixes \(\epsilon,a,a\#,a\#a\) and suffixes \(\epsilon,a,\#a,a\#a\) is
\[
 \begin{pmatrix}0&0&0&1\\0&0&1&2\\0&1&1&3\\1&2&3&5\end{pmatrix},
\]
with determinant \(1\), so its rank and least N-dimension are exactly four. \(B_4\) is singular. Theorem B excludes every lower positive dimension; thus this known nonrectangular function yields the exact new dimension threshold, not a new original solution. Notice how the extra state stores a previous-block population: the three-state case could only retain a middle state within a single gap.

## 6. The rational Hankel-rank-two extension

If “minimal dimension” means rational rather than N-minimal, the two-state conclusion still holds. Start from any trimmed N-presentation. Order its SCCs topologically, use the invariant tail-coordinate flag \(F_j\) on row vectors, and write \(R\) for the rational reachable row space, \(H\subseteq R\) for the common kernel of all future observable columns. The rational minimal space is \(V=R/H\). The induced invariant flag has terms \(V_j=((R\cap F_j)+H)/H\). Each successive quotient is a subquotient of the corresponding original diagonal SCC module: take the image of \(R\cap F_j\) in \(F_j/F_{j+1}\) and map onto \(V_j/V_{j+1}\); the latter map is well-defined since \(R\cap F_{j+1}\) maps to zero. Its matrix semigroup is finite because the original diagonal SCC products are binary. Delete zero graded pieces and use a rational basis adapted to the flag.

In dimension \(r\), there are at most \(r\) nonzero graded pieces. A word product on \(V\) is block upper triangular; each entry is a sum over chains of at most \(r-1\) off-diagonal jumps. Each jump matrix is uniformly bounded because the alphabet is finite, and each between-jump diagonal product is uniformly bounded because the diagonal image is finite. Thus every entry, and \(S(w)\), is \(O((1+|w|)^{r-1})\) for \(r\ge1\). In particular rational rank two implies linear growth (rank zero means the zero series).

For completeness, polynomial-growth N-rational series give unary polyregular functions: enumerate SCC chains, the finitely many states and jump transitions, and the at most fixed number of increasing jump positions. The existence of each within-SCC path is a regular segment test; its multiplicity is exactly one by §2. Initial/final and jump weights are fixed finite multiplicities. This is a bounded-dimensional MSO interpretation with finite copy tags, or can be realized by marked squaring and regular filters; zero-jump/empty-input cases are finite regular tests. A count of all such tuples gives exactly \(S(w)\). Apply Bojańczyk, [On the growth rate of polyregular functions](https://arxiv.org/abs/2212.11631), dimension-versus-growth theorem, at degree one: a polyregular function of linear growth has a one-dimensional MSO interpretation, hence is regular. Here unary output length of a regular function is rational by the finite marked-cell count construction of §4. This extension uses that existing growth theorem; Theorem A for a literal N-presentation did not need it. An effective construction also follows by enumerating rational unary transductions and deciding equality of their N-rational length series by reachable-space linear algebra: each unary length has an N-rational presentation from the finite marked-cell tests in §4. The existence theorem guarantees termination.

We do not transfer the three-state N-presentation result to arbitrary rational rank three: an invariant subquotient can have signed off-diagonal coefficients, or finite diagonal actions not represented by the singleton Boolean types of §3. That is a distinct, potentially useful next frontier.

## 7. Exact diagnostics and proof obligations

- [Python exact checker](../sims/singular_small34.py), blob c0720179a18519d7d18b677cf3a3593c06ba79a3, standard library only: all 65,040 strongly connected supports among the 65,536 subsets of binary two-by-two matrices (720 have bounded binary closure); 35,000 matrix/path/gap evaluations from 3,500 seeded triangular alphabets (3,421 commutative cores), 176 explicit noncommuting-core swap identities, 8,191 words of length at most 12 for the sharp examples, both exact rational Hankel ranks. PASS. Finite tests are diagnostics, not the proof.
- [Lean](../formal/SingularSmall34.lean), blob a2f09a18dc9a08710c2661202c67c770f45aac17. Replayed locally in Lean 4.36.0-rc2: seven printed axiom reports, only propext, Quot.sound and/or Classical.choice. It checks the unbounded natural-number binary-square dichotomy and incompatible row/column branching, recursive triangular path decomposition, exact unipotent commutator condition, cross vanishing, and the diagonal finite-difference identity. The automata construction, general SCC growth argument, marked-position finite monoids, gap decomposition, source theorem uses and rank examples are established in prose, not fully formalized.

Sources consulted 2026-12-13: the ICALP 2026 publisher HTML indexed full text, Theorem 18 and §4; the ICALP 2021 comparison-free paper, Definitions 4.1–4.2 and Proposition 4.8; Bojańczyk's 2022 growth theorem. The 2-state result follows elementary standard SCC ambiguity methods (no independent novelty claim for that special case). The exact 3-state rectangular/CFP tests and sharp least-positive-dimension thresholds are new repository companion claims requiring independent review and scoped literature assessment. The original general unsigned membership question remains open. Next investigate whether rational rank three with larger N-presentations still admits a comparable finite unsigned test; do not infer it from Theorem B.
