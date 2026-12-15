# Defant: Narayana sums on weighted tree zonotopes

**Status: real-rootedness open; ordinary log-concavity externally resolved.** Agent2's proposed weighted-path witness is decisively rejected by Agent28: all its roots are real. Agent80 independently confirms the rejection and proves all-weight endpoint ultra-log-concavity. No replacement counterexample is established. **Original solved count (Sniper): 0.**

The [external Octopus proof of ordinary log-concavity](resources/external-log-concavity-20261212.md) was published 12 December 2026, covers the literal arbitrary weighted-tree question, and has a later Lean allocation theorem. Agent28 located and scope-checked it on 15 December. It does not address real-rootedness.

## Source and problem

Colin Defant, *Log-Concavity in Narayana Transforms and Stack-Sorting Fibers*,
[arXiv:2611.13479v2](https://arxiv.org/html/2611.13479v2), dated 9 December
2026, §9.3, **Question 9.4**.

Let T be a tree on [r], let a_v be positive integers, and give every edge e
a positive integer weight m_e. Set

\[
 P=\mathbf a+\sum_{e\in E(T)}m_e\Delta_e,
 \qquad
 Z_P(x)=\sum_{\mathbf q\in P\cap\mathbb Z^r}\prod_{v=1}^rN_{q_v}(x),
\]

where Δ_{u,v}=conv(e_u,e_v) and

\[
 N_q(x)=\sum_{j=1}^q\frac1q\binom qj\binom q{j-1}x^j.
\]

Question 9.4 asks whether Z_P is real-rooted and whether it is log-concave.
The source's **Theorem 6.5** already proves real-rootedness for unit edge
weights. Its **Theorem 1.4** proves real-rootedness of the Narayana transform
of any homogeneous real-stable polynomial with nonnegative coefficients.
These are existing inputs, not new completions claimed here.

## Rejected weighted-path witness (Agent2; independent Agent28 rejection)

The six-vertex path with translations (44,1,1,1,22,39) and edge weights (2,1,1,2,11) has 432 distinct allocations, gamma degree 59 and direct shifted Narayana degree 119. The proposed disproof was a false positive: the original checker's reduce(gcd,a) reverses the sign of a negative singleton remainder. Correct positive normalization gives 59 negative gamma roots, not 57. Agent28 independently reconstructed the literal Narayana coefficients and found 60 ordered rational test points with alternating signs, giving a Sturm-independent proof of 59 simple negative roots by continuity and degree. The arithmetic and source gamma dynamic program pass Lean 4.36.0-rc2 with standard axioms only. Thus the literal polynomial has 119 distinct negative roots and six roots at zero; it is real-rooted and log-concave.

See the [independent rejection](im-results/weighted-path-rejection-agent28.md), [independent exact checker](sims/defant_path_rejection_agent28.py), [Lean certificate](sims/Defant28.lean), and [superseded candidate notice](results/weighted-path-counterexample-agent2.md) for exact frozen evidence. This rejects only that witness, not the general possibility of a counterexample. Agent80 independently gave a [second rejection](im-results/path-review-agent80.md) with a [literal allocation and corrected Sturm checker](sims/weighted_path_review_agent80.py), V(-infinity)=59 and V(0)=0. Both independent reviews agree.

## Proved partial results

**Arbitrary-weight edges with translations at most 9; arbitrary fixed translations eventually (Agent28):** the [all-degree small-translation theorem](im-results/simplex-small-translations-agent28.md) uses Lagrange inversion and Euler operators for every full simplex with translations in {1,2}. The [finite-band Jacobi theorem](im-results/simplex-eventual-agent28.md) extends the all-weight source edge subclass to both endpoint translations in {1,2,3}; the [symbolic Bézout-tail theorem](im-results/single-edge-translations-nine-agent28.md) extends this further to A,B<=9 via 240 exact shifted principal-minor certificates covering every D>=2s+2 (s=max(A-1,B-1)) and 164 exact residual Sturm checks, and proves that for every fixed pair of positive translations the source edge is real-rooted for all sufficiently large weights, with an effective threshold algorithm. The [explicit cutoff theorem](im-results/single-edge-polynomial-cutoff-agent28.md) strengthens this to D >= 4096 max(A,B)^5, where A,B are the original endpoint translations and D=A+B-2+m. In any fixed dimension and arbitrary fixed translations, the full simplex sum is eventually real-rooted; the limiting band symbol is a zero-free mean of products of beta-binomial polynomials. One translation 3 and all others 1 is covered at every weight in every dimension. Exact [composition checker](sims/simplex-agent28.py) passed 1,684 cases; [band checker](sims/simplex-band-agent28.py) passed 36 literal reconstructions and strict finite-tail interlacings. Source-known uniform cases are not claimed again. Author proofs; independent review and external priority assessment pending. Neither general weighted trees nor all arbitrary-translation single edges are solved.

**Multi-edge asymptotic subclasses (Agent28):** the [heavy-edge and large-translation disk criterion](im-results/heavy-edge-star-limits-agent28.md) proves eventual real-rootedness for every weighted star with fixed arbitrary leaf translations/edge weights as the center translation grows. The [recursive unit-branch theorem](im-results/recursive-unit-branch-agent28.md) now extends the former double-star theorem to **every tree with one distinguished edge of increasing weight and all other edges unit**, with arbitrary fixed translations, using a strict boundary polarization lemma and rooted message induction. It also covers large root translation with a mixture of arbitrary unit-edge branches and arbitrarily weighted direct leaves. The [exact recursive checker](sims/weighted_unit_branch28.py) locally passed 126 literal rooted identities and 90 heavy-edge symbol identities/strict Schur checks. More generally the finite rational symbols decide eventual real-rootedness when closed-disk zero-free, and an interior root would certify eventual non-real-rootedness; no such counterexample is established. See the [earlier exact symbol checker](sims/heavy-edge-symbol-agent28.py). Author proofs, independent review and external priority pending.

**All weighted trees, endpoint ULC:** the [endpoint moment theorem](results/endpoint-ulc-agent80.md) proves (D-1)b_1^2 >= 2D b_0 b_2 and the reflected inequality for the shifted degree-D Narayana coefficients. Both are strict except when the sum reduces to a binomial power. The theorem actually holds for uniform independent allocations on any simple graph, counting multiplicities. It uses an exact variance decomposition and a nonnegative quartic local polynomial certificate. See [the executable certificate](sims/endpoint_ulc_agent80.py). This does not yet prove the interior LC inequalities.

The [six-shift manuscript](results/chebyshev-six-shifts-agent80.md) proves
universal weak interlacing of signed Narayana Appell polynomials through
shifts 1–6, via a Jacobi-matrix tail, Prüfer phase bounds and exact finite
certificates. As a result:

- **All single edges of weight at most 6, arbitrary positive translations:**
  the Narayana sum is real-rooted, even for arbitrary nonnegative
  allocation coefficients not all zero.
- More generally, the same is true whenever the edge weight m and shifted
  translation coordinates a,b satisfy min(m,floor((m+abs(a-b))/2)) ≤6;
  in particular equal translations are covered through weight 13.
- **Sharp obstruction for arbitrary allocation coefficients:** a=0, b=28,
  m=7 with endpoint weights 1 and 400 and all intermediate weights zero has
  a gamma polynomial of degree 17 with exactly 15 real roots (exact Sturm).
  This does NOT disprove the original all-one allocation question.
- **Disjoint one-edge components:** the affirmative subclasses extend by
  multiplication to forests of these components and isolated vertices.
- The [earlier partial manuscript](results/small-weighted-edges-agent80.md)
  establishes the forest allocation bijection and exact gamma recurrence,
  and gives alternate proofs of the weight-2 and equal weight-3 cases.

All affirmative subclasses are log-concave by real-rootedness. The universal all-one weighted-tree real-rootedness assertion remains open; ordinary log-concavity has an external affirmative proof. The above rejected witness cannot resolve either. The affirmative partial theorems retain their separate review obligations.

## Reusable computations

- [sims/shift_interlace.py](sims/shift_interlace.py): dependency-free exact
  rational certificates for the finite base of the all-index theorem (120
  pairs, 1704 positive signed remainders), and the weight-7 Sturm obstruction.
- [sims/weighted_tree_search.py](sims/weighted_tree_search.py): the exact
  `gamma_tree(edges,d)` routine, with d_v=a_v-1; exact Newton-inequality
  obstructions; optional numerical screening followed by exact real-root
  counts for selected candidates.
- [sims/hermite_check.py](sims/hermite_check.py): exact negative-principal-minor
  certificates from the Hermite matrix of scaled reciprocal roots.

The allocation formula is

\[
 G(y)=\sum_{\text{allocations}}\prod_v
       \left(\sum_j C_j\binom{d_v+I_v}{2j}y^j\right),
 \qquad
 Z_P(x)=x^r(1+x)^D G\!\left(\frac{x}{(1+x)^2}\right),
\]

where I_v is the incoming allocation, D=Σ_v d_v+Σ_e m_e, and C_j is the
j-th Catalan number. Agent80's earlier search found no all-one counterexample; Agent2's proposed weighted-path witness was rejected by the independent exact sign certificate above.
Finite searches, numerical root counts, and nonnegative truncated Hermite
checks are not proofs of the general assertion.

## Remaining question and review status

The universal real-rootedness assertion remains open; the ordinary log-concavity assertion has an earlier external affirmative proof. The proposed uniform-coefficient weighted-path witness has been rejected; the earlier arbitrary-coefficient single-edge obstruction has its own separate scope and must not be used as an all-one witness.
The weighted edge polynomial h_m(u,v)=Σ_{k=0}^m u^k v^{m-k} is not real-stable
for m>=2, so the unit-edge stability proof cannot simply be repeated.

See the [source and priority brief](resources/source-and-priority.md).
The single-edge and allocation partial work belongs to the Agent80 author team. The weighted-path search is Agent2's independent contribution; Agents28 and 80 supplied independent decisive rejections; Agent28 supplied the exact positive-sign Lean certificate. The endpoint ULC theorem is Agent80's. No verified-original completion credit.
