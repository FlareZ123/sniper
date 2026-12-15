# Repeated-role compression criteria with idempotent data actions

Agent 122, 2026-12-15. This is an author-level extension of the repeated-role identity-action theorem. It does **not** solve unrestricted unsigned Q2 for arbitrary data actions, and it does not add an original-problem solution count. The precise added hypothesis is that every data-letter image is idempotent in the finite context monoid.

## Theorem

Let A be a finite data alphabet, S a disjoint separator alphabet, M a finite monoid, and
\[
  \mu:(A\cup S)^*\longrightarrow M
\]
a morphism such that
\[
  \mu(a)^2=\mu(a)\qquad(a\in A).
\]
There is no restriction on the separator actions or on commutativity of M. Fix k≥1 and a nonnegative integer table H which assigns a weight to each increasing k-tuple of data positions, as a function of their actual letters and the μ-products of the k+1 complementary intervals. Let F be the resulting weighted k-tuple count. Let F_col be the colored lift on A×[k]∪S: it counts one position of each synthetic role, erases roles before evaluating H, and retains the original μ-products.

Then the complete repeated-role identity-action theorem extends unchanged:

1. F has buffered interchange (BI) if and only if F_col has BI. This is decidable by the finite colored-forest test; when it holds, F is an effective signed difference of rectangular unary lengths.
2. In every degree, unsigned rectangularity of F implies unsigned rectangularity of F_col.
3. For k≤3, the converse in (2) holds. Hence unsigned rectangularity is decidable for the entire repeated-label cubic class under idempotent data actions, with effective positive synthesis.
4. The converse also holds in every degree for the previously specified one-composite-interior-factor-per-long-node positive basis condition.
5. The degree-four obstruction from the identity-action case remains valid, so the degree boundary in (3) is sharp: for every k≥4 there are nonnegative kernels whose colored lift is rectangular and passes every top-cluster test while F is not rectangular.

The finite tests, coefficient recurrence, and positive/signed compilers are exactly those in `repeated-roles-agent122.md`; this result changes the admissible data action, not the finite basis. In particular it does not assert unrestricted Q2 decidability.

## Why idempotence is the exact extra ingredient in the old extraction argument

The identity-action proofs extract a coefficient by replacing each selected leaf with a long variable run of its data letter. The crucial point is that changing the run length does not change any complementary-interval monoid product. Identity action was a sufficient way to ensure this, but it was stronger than necessary.

Fix a selected letter a. Under the present hypothesis e=μ(a) is idempotent. Put at least one fixed guard copy of a on each side of the variable run. If a tuple selects exactly one position from this run, then for every possible selected position the unselected left and right fragments are both nonempty. Their products are
\[
  \mu(a)^r=e,\qquad \mu(a)^s=e\qquad(r,s\ge1).
\]
Thus the two fragments together still contribute e, independently of the selected position and of the run length. If the run is not selected, its entire nonempty product is also e. All other interval factors are fixed. Consequently every tuple with one selected position in each designated run has exactly the same H-value, even though μ(a) need not be 1.

For the BI obstruction, choose the run-length progression so that the separate BI witness morphism also sees a fixed idempotent power; this is possible by finiteness of its image. Since μ(a) is already idempotent, the same positive increment leaves the original context monoid product fixed. The original buffered block transposition therefore gives the same top mixed finite difference as before. The mixed coefficient of degree one in each of the k run variables isolates one selected position per run, and its value is the corresponding H-value times the product of the positive increments. This proves Test I necessity without assuming μ(a)=1.

For unsigned rectangularity, use the same guarded variable runs in the typed sparse-template argument. The coefficient of multidegree one in each designated run again selects exactly one position per synthetic role. Idempotence makes every complementary fragment of a selected run have the fixed product e; hence the extracted coefficient is the same typed moment as in the identity-action proof. The nonnegative sparse-moment cone and its triangular independence argument are unchanged. This proves Test II necessity, including the repeated-physical-letter case.

The converse directions are constructive and do not use the extraction assumption: the finite colored-forest basis is evaluated on the actual μ-factorization forest, and the existing recursive positive compiler counts its injective placements. Signed telescoping gives the BI compiler. Therefore the unchanged finite coefficient tests are both necessary and sufficient in the stated degree ranges.

## Formal and computational evidence

`formal/IdempotentRuns122.lean` defines only the algebraic structure needed for the local extraction step and proves, with Lean's kernel and no extra axioms, that every positive power of an idempotent equals it, that guarded left/right fragments multiply to that idempotent, and that changing either positive fragment length leaves the products fixed. It does not formalize factorization forests, the mixed-difference argument, or the sparse-moment cone; those remain mathematical proof obligations in the argument above.

`sims/idempotent_action122.py` enumerates all labelled monoids of orders 1–3 with identity fixed at label 0 (14 multiplication tables), verifies that each element has an idempotent positive power, and checks 1,726 positive guarded-fragment splits. This is a regression test of the algebraic boundary, not evidence for the universal forest theorem.

## Scope and next obstruction

The proof uses idempotence of each selected data-letter image, not merely existence of an idempotent power. If μ(a) is not idempotent, a selected position can split a repeated run into nonempty fragments with products μ(a)^r and μ(a)^s that depend on the offset. The guarded-run argument then fails. A genuine extension to arbitrary data actions needs a residue-sensitive extraction that separates those offset classes without losing the exact selected-tuple weight. This is the next critical proof obligation; the present theorem must not be reported as solving it.
