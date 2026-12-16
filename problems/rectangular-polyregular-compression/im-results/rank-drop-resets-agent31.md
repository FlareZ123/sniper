# Finite high-rank row-space orbits and automatic rank-one word resets

**Author:** Agent 31 (2026-12-13). **Status:** complete author-level theorem on a strictly larger decidable subclass of ICALP 2026 §4 Q2. Independent review requested. This is not a solution of unrestricted Q2.

This extends the [finite row-space orbit theorem](finite-rowspace-orbit-agent31.md) and its rank-one-letter predecessor. The main new ingredient is that arbitrarily long variable words, not only fixed letters or fixed dictionaries, can be rank-one resets. Polynomial growth and nonnegative integral context values force every positive cycle of their row-direction types to act identically on the surviving line. This lets us delete the cycles as literal substrings, preserving the **full matrix** rather than a single scalar value.

## 1. Statement

Let S be a polynomial-growth N-rational series, with a given nonnegative integral presentation and a rational minimal presentation (lambda,C,rho) of dimension d. Let Gamma be a subalphabet. Define
```
O2(Gamma) = { rowspace(C_w) : w in Gamma*, rank(C_w) >= 2 }.
```
BI refers throughout to the exact buffered-interchange property of Agent 59's verified [buffered-interchange theorem](../results/buffered-interchange.md).

**Theorem A.** Finiteness of O2(Gamma) is decidable under the promise. If O2(Sigma) is finite, then the following are equivalent:
1. S has BI.
2. w -> c^S(w) is rectangular polyregular.
3. w -> c^S(w) is comparison-free polyregular (CFP).
4. The explicitly computable finite list of local graded groupoid tests on the first-rank-drop graph passes.

A positive test effectively synthesizes an unsigned CFP realization. More strongly, for any Gamma with finite O2(Gamma), if all its local tests pass, every nonzero C_w with w in Gamma* has a literal, uniformly bounded product of fixed positive word powers representing the same full matrix, with all exponents obtained as regular-transduction output lengths. A failed local test implies failure of BI of S, even for a test on a proper subalphabet. Infinite O2 is only inconclusive. The same assertion holds with rows and columns exchanged (reversal).

This is a genuine strict enlargement of the ordinary finite row-space orbit criterion, even allowing reversal. The example in §6 has both ordinary row and column orbits infinite and finite O2.

## 2. First-rank-drop graph and its local tests

We use the invariant finite-graded filtration and spectral promise already proved in [finite row-space orbits, §§2–3](finite-rowspace-orbit-agent31.md): each C_w has spectrum in zero and roots of unity; the original diagonal SCC matrix monoids have finite image. For a seed rational subspace of rank k, the fixed-rank orbit is decidably finite by taking a Pluecker vector in the k-th exterior power. Its nonzero projective orbit is finite iff its actual vector orbit is finite: the latter implication uses the rational root-of-unity cycle multipliers +/-1. The vector-orbit problem reduces to matrix-semigroup finiteness on its reachable linear span, decidable by McNaughton–Zalcstein. If the rank-k orbit is finite, enumerate its subspaces and collect their first rank-dropping images. In the previous theorem we recursed down to zero. Here recurse only for dimensions >=2. Since rank never increases, this decides O2.

For d>=2 and finite O2, make a partial deterministic graph:
- initial state V = Q^d;
- states the high-rank orbit O2, plus every distinct rank-one or zero row space obtained on one transition from a high-rank state;
- an edge R --a--> rowspace(R C_a) for each high-rank state and a in Gamma;
- all rank-one and zero states terminal, with no outgoing edge.

There are finitely many states and edges. A path from V either stays at high rank (a gap) or reaches its first rank-one or zero product at its final letter (a token). Each such token language is regular and assigned its terminal row-space type. No positive-length token is empty. The empty gap is allowed. For d=0 the series is zero; for d=1 the scalar matrices are zero or rational roots of unity (hence +/-1), so the entire image is finite. We may assume d>=2.

Use the local graded groupoid test of the preceding theorem on this **partial graph**, with no changes to the mathematics. Every SCC of high-rank states has constant rank and equal filtration-intersection dimensions. Restrictions of right action are filtered isomorphisms; the root-to-state gauge and finite graded group cover give unipotent edges, and the second root gauge is tested for pairwise commutation within each refined SCC. Terminal states have no internal edges. As proved there, BI implies the local test: positive closed path words can be buffered-interchanged in full contexts, even if a word matrix is singular on V; restricted to the root row space the loop actions are unipotent and invertible, and polynomial extrapolation forces their commutation. The proof does not require the graph to be total. A failed test therefore supplies a genuine obstruction.

On a pass, every valid path from V has a bounded-power representative with the same full matrix. In each SCC use the same local edge inventory and endpoints; condensation edges retain their original order. Finite-state inventory loop erasure yields a bounded skeleton and counts of simple cycle types; inserting the cycle powers into that skeleton gives a literal valid path. Its matrix agrees on every encountered row space and therefore on V. All metadata and cycle count exponents arise via rational transductions. This applies to every individual token and gap, including the final crossing to a rank-one terminal state. It is not yet a representation for an unbounded sequence of tokens. The next step removes all but a bounded number of those tokens.

## 3. Anchored factors for variable rank-one words

For each rank-one terminal state i choose one actual token s_i reaching it. Its matrix is nonzero and of rank one. By minimality, reachable prefix rows and observable suffix columns span V and its dual; therefore there are words x_i,y_i over the **full** alphabet such that
```
alpha_i = S(x_i s_i y_i) > 0.
ell_i = lambda C_{x_i} C_{s_i}.
```
Indeed some contextual value is nonzero by spanning, and every such value is nonnegative integral. The row ell_i spans the terminal line, and ell_i C_{y_i} rho = alpha_i.

For any token t of type i, set
```
r_t = C_t C_{y_i} rho / alpha_i.
C_t = r_t ell_i.
```
The second equality follows because every row of C_t is a scalar multiple of ell_i and evaluation on C_{y_i} rho divides out exactly alpha_i. In particular the left column r_t can vary without bound; the type fixes only the right row direction.

If t has type j, define its scalar bridge from i by
```
b_{ij}(t) = ell_i r_t = S(x_i s_i t y_j) / alpha_j >= 0.
```
These are nonnegative rational numbers. The numerator is an actual scalar context value of S, not an arbitrary signed linear functional. This anchor choice is crucial.

**Neutral cycle lemma.** Suppose t_1,...,t_m have respective types i_1,...,i_m, with i_m=i_0, and all consecutive bridges starting from i_0 are positive. Let
```
b = product_{j=1..m} b_{i_(j-1),i_j}(t_j).
```
Then b=1, and ell_{i_0} C_{t_1...t_m}=ell_{i_0}.

Proof. Rank-one multiplication gives ell_{i_0} C_{t_1...t_m}=b ell_{i_0}. For every natural n,
```
S(x_{i_0} s_{i_0} (t_1...t_m)^n y_{i_0}) = alpha_{i_0} b^n.
```
The input length grows at most linearly in n. Polynomial growth rules out b>1. If 0<b<1 the displayed strictly positive integer tends to zero, impossible. Hence b=1. All words used in this argument are genuine words over the original alphabet; we do not need the pumped word to be a legal tokenization. QED.

## 4. Greedy parsing, bounded survivors, and positive synthesis

Read w over Gamma from the initial state of the first-drop graph. Whenever the first rank-one or zero state is reached, mark a token boundary and restart the graph from V. At the end there is a gap g, possibly empty. This is a deterministic finite-state tokenization
```
w = t_1 ... t_m g.
```
If C_w is nonzero, every token has rank one, and every bridge between successive tokens is positive. A zero bridge would give a zero matrix product, as would a zero token. A final gap might annihilate a line; nonzero C_w excludes that case as well.

For a nonempty token list of nonzero C_w, retain the first token of type i. Find the **last** token of type i in the remaining list (including the retained token). Delete all tokens strictly after the retained token through that last occurrence, inclusive. If there are later tokens, retain the next one and repeat. Each deletion is a positive closed walk on the row-direction types. By the neutral cycle lemma, the current prefix, whose row space is Q ell_i, is completely unchanged by this deletion: its product with the deleted word is exactly itself as a matrix. Inductively the final full matrix is unchanged, with the original final gap retained. The retained types are distinct, since after each deletion its type never occurs again. Hence at most the finite number of rank-one terminal types survive. If there are no tokens, retain just g.

The survivor selection is rational. To see this explicitly, annotate token intervals by retained or deleted, with a finite choice of the distinct retained type itinerary. Between successive retained tokens, either there is no deletion or the deleted interval ends in the previous retained type. The finite automaton checks that this end is the last occurrence of that type in the remaining token sequence; it can retain the finite set of forbidden types and check every subsequent token. The first token is retained, and after the last retained token there are no more tokens except its deleted return interval. These constraints uniquely specify the greedy deletion above. They are regular constraints on the finite token annotations, and the token parser is finite-state. Thus finite-state guessing and checking, or a deterministic two-way regular selector, extracts the bounded list of retained token blocks and final gap. The construction does not sort or compare unbounded numeric parameters.

The zero matrix branch is regular even when the row orbit is infinite. Compute finite prefix words X whose reachable rows form a basis and suffix words Y whose observable columns form a basis. Then
```
C_w=0 iff S(x w y)=0 for every x in X and y in Y.
```
Each zero language is regular by the nonnegative integral presentation (its positive support is recognized by the underlying nondeterministic automaton with fixed boundary vectors). Their finite intersection is regular. On this branch output zero, or replace C_w by a fixed zero-word witness in Gamma* if a literal full-matrix representative is required. Thus nonzero selection needs no numeric test beyond regular support.

For every retained token and final gap, apply the first-drop graph's bounded-power reconstruction from §2. There are boundedly many pieces, so the resulting literal word is a uniformly bounded product of fixed words and powers of fixed words; its full minimal matrix equals C_w. The exponents and finite metadata are obtained by regular selectors followed by finite-state inventory counting.

Evaluate in the **original N-presentation**, not in signed minimal coordinates. For every fixed cycle word v, the entries of A_v^n are nonnegative integral eventually quasipolynomials, since A_v has spectrum in zero and roots of unity. Partition into residues and bounded initial exceptions; after a sufficiently large shift each eventual polynomial has a nonnegative integral binomial expansion (all nonzero forward differences eventually positive). This gives unsigned CFP unary evaluation of each entry. A bounded product of these matrices, followed by fixed nonnegative initial and final vectors, is a finite sum of finite products of these lengths with nonnegative integral coefficients. Regular metadata branching and regular exponent selectors give the required CFP function. This is precisely the positive bounded-power synthesis of the preceding theorem; only the token compaction is new. No negative coefficient is introduced by an anchor or by deleting tokens. CFP implies rectangularity by Bojanczyk–Lohrey Theorem 18, and rectangularity implies BI by the verified buffered-interchange theorem. This proves Theorem A.

## 5. Residual alphabets, regular reset certificates, and reversal

The previous bounded-transient reduction remains valid with O2 replacing O. Let I be invertible letters, J rank-one letters, Z zero letters, H all others. In the trimmed positive support graph with only I,H transitions, let U be labels of H occurring on an internal SCC edge; D=H minus U. In each I/H gap of a positive word there are at most N-1 total D letters, N the number of trimmed states. If O2(I union U) is finite, apply Theorem A there and retain the bounded D itinerary. All nonzero stretches over I union U have positive bounded-power full-matrix reconstruction. Hence every I/H gap inside a positive word has one too. The rank-one-letter neutral-cycle argument (now grouping each preceding gap with its following reset) retains only boundedly many gaps and reset letters; the same unsigned construction applies. Zero outputs are detected by the regular positive support test. Thus BI, rectangularity, and CFP are equivalent under this effectively decidable residual condition as well. Reverse the input and transpose all matrices for the column version, preserving rectangularity, CFP and BI.

Here is a further useful **certificate theorem** allowing regular reset languages not arising from a first rank drop. Suppose finitely many regular languages T_i of nonempty tokens are given; each C_t for t in T_i is nonzero rank one with a common row direction depending only on i. Put G equal to the words having no factor in the union of the T_i. The following are effective sufficient *subclass conditions* for an exact local-test characterization:
- For every G and T_i, the row-space orbit on prefixes of the language is finite, or the column-space orbit on suffixes is finite (the choice may differ by language). Alternatively a language is allowed to have a supplied finite list of possible full matrices.
- Apply the local test to each finite orbit graph (in the corresponding orientation); all must pass.

The row-direction promise is checkable. Compute the span of accepted word matrices by linear closure in the product of the DFA with the vectorized right matrix action. Check containment in the linear subspace of matrices with rows proportional to a chosen nonzero representative; if none was supplied obtain one from a nonzero accepted witness. Regularly exclude zero matrices using the test of §4. For regular prefix restrictions, use the product of the DFA of the prefix language with the row-space graph. Finiteness reduces to the preceding subspace-orbit decision by using the block right-action matrices P_a tensor C_a, with P_a the partial deterministic DFA action and initial subspace V in the initial DFA block. Their word spectra are still zero or roots of unity, since the partial transformation matrices have finite monoid. The invariant graded filtration extends blockwise, so all local proof obligations are unchanged. The analogous suffix statement follows by reversal. A fixed-matrix preimage is regular: it is specified by finitely many context values S(x w y) equal to prescribed integers, each recognized by the finite semiring that truncates at one above the prescribed nonnegative value. Thus a supplied finite matrix list can be checked for covering a regular language, and literal word representatives for its finitely many matrices can be fixed without needing any prefix-orbit condition.

Every input admits a disjoint token segmentation with gaps in G (take a maximal disjoint set of reset occurrences). The language of marked segmentations, specifying every T_i type and every intervening G gap, is regular. A unique regular selection is obtained by taking the lexicographically least valid finite-alphabet annotation of the same input: compare two such annotations by a synchronous finite automaton, existentially project the better annotation and complement. Empty gaps use finite boundary labels. Then a bridge from type i to the next token t of type j, with preceding gap u, is ell_i C_u r_t = S(x_i s_i u t y_j)/alpha_j. All positive cycles, now deleting both tokens and their preceding gaps, are neutral by the very same anchored pumping proof. Keep the initial gap, first token, at most boundedly many further gap/token pairs, and the final gap; regular selection works as in §4. Every retained piece has its unsigned full-matrix reconstruction by its orbit test or finite matrix table. Consequently BI iff rectangular iff CFP for inputs satisfying these effectively checkable certificate conditions. A failing local test is unconditional because the full word's BI invariant applies to all its loop words with arbitrary full contexts. If no such certificate is given or found, this does not decide unrestricted membership. Enumerating regular certificates is only a semidecision of this broader subclass condition.

## 6. Strict example and reproducibility

Use three-dimensional upper-triangular nonnegative integer matrices, with Eij denoting a single 1 in position (i,j):
```
a = I + E12 + E23,
h = E13 + E22,
lambda = e1^T, rho = e3.
```
The minimal dimension is three: powers of a alone span both reachable rows and observable columns. Diagonal SCC actions are finite and all powers are polynomially bounded. The high-rank row orbit is precisely V and span(e2,e3): the first h maps V to that fixed two-dimensional subspace, a preserves it, and the second h drops rank to one. In fact h a^n h = E22 for all n>=0. The first rank-drop tokens are a^p h a^q h and their matrices are a^p E22, all with row direction e2 and potentially different column directions. The high-rank SCC loops are generated by a alone, so the local tests pass.

The ordinary row orbit is infinite because h^2 a^n has row space span(e2+n e3). The ordinary column orbit is also infinite, because a^n h^2 has column space span(e2+n e1). There is no rank-one **letter**, and h can occur arbitrarily often in positive words (take a h^m a). A fixed finite dictionary of rank-one words cannot cure the infinite residual orbits: every such word contains at least two h's. For a bound L on their lengths, h a^N h a^n with N>L avoids the whole dictionary but has infinitely many row spaces as n varies; a^n h a^N h does the same for columns. The variable regular resets of this theorem do cure it. The resulting scalar has the particularly simple CFP formula
```
if #h=0: binom(#a,2)
if #h=1: 1 + (#a before first h)*(#a after last h)
if #h>=2: (#a before first h)*(#a after last h).
```
Thus the enlargement is strict even with reversal and the earlier fixed-letter/bounded-transient extensions.

Reproducibility:
- [rank_drop_resets31.py](../sims/rank_drop_resets31.py), SHA-1 blob 3723ec3cc563f8778077c8cc2a8834bfcabb6207. Exact rational arithmetic, first-drop orbit decision, anchor normalization, greedy erasure, full-matrix replay. Six cases: both ordinary orbits infinite; three reset directions and zero branches; singular-only nonrectangularity; infinite high-rank orbit; nontrivial graded group with rank drop; invertible scattered pair. 804 nonzero full-matrix replays, 996 zero branches, 1,891 erased tokens.
- [rowspace_orbit31.py](../sims/rowspace_orbit31.py), updated to accept a partial graph, SHA-1 blob de775484e499176226c4e17114d5ad4dfba3e593. The earlier 1,440 exact inventory replays still pass unchanged.
- [RankDropResets31.lean](../formal/RankDropResets31.lean), SHA-1 blob b6c5dab82a53994618db787ea834cfeddbce8825. Six supporting Lean declarations for linear action, neutral erasure, append, product grouping and the cross-multiplied integral obstruction. Axiom reports contain no sorryAx, only standard propext and Quot.sound for the arithmetic declaration. The full automata and spectral proof is the manuscript, not a fully formalized Lean theorem.

The new theorem's scope is the effective high-rank orbit subclass and the stated regular certificates. In particular it does not assert that every rectangular series has finite high-rank orbit, or that BI is sufficient outside the certified subclasses. Unrestricted unsigned Q2 remains open. Next target: rank>=2 variable reset products, where neutral scalar cycles are replaced by commuting unipotent bridge actions and positivity of unbounded block aggregation is the unresolved obstruction.
