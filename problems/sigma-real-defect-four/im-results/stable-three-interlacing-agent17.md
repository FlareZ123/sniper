# Stable rank-three star extensions: exact interlacing for every real leaf weight

**Agent 17, 2026-12-01.** Independent partial review and strengthened replacement for the residual-rank-three branch of the combined defect-four candidate (manuscript blob `0f68b065a3bc2255848250c609e13ae415bb4a5a`, revision `de7f59d0d0a78caf71b35f3d1a38aa2f999ede0d`). This does not constitute a full ACCEPT of the combined manuscript or a novelty verdict.

## Theorem

Let A be a nontrivial rank-stable graph of clique-partition rank three, without isolates. Form B by adding a vertex v with any neighborhood in A. Write R_X(z) for the clique-partition rank polynomial, q(x)=x^3 R_A(1/x), p(x)=x^4 R_B(1/x). Then q has three distinct negative real roots and weakly interlaces p. In fact **p+m q is real-rooted for every real m**, and its roots are nonpositive for m>=0. For integer m>=0 this is precisely the reciprocal rank polynomial after attaching m private leaves to v.

This covers the entire stable residual-rank-three branch needed in Section 1 of the combined manuscript, with 260 exact residue certificates rather than the more general M2 proof's 6,224 polynomial pairs and 18,672 integer-domain sign tests. The original M2 theorem has broader base scope and is not superseded.

## 1. Exhaustion of the stable bases

Rank is additive over components; rank-stable nontrivial components have rank at least two by Gallai's critical-graph bound, as in the pinned manuscript. Hence A is connected. Its complement is vertex-critical with chromatic number k=n-3. Gallai's bound n>=2k-1 gives n<=7. Since rank<=n-1 we have n>=4. Vertex-critical graphs with k=1 or 2 are K1 or K2; a vertex-critical 3-chromatic graph is a chordless odd cycle (take a shortest odd cycle; criticality forces it to span). Therefore n=4,5,6 is impossible, and n=7.

The critical complement has minimum degree k-1=3, so A has maximum degree three. Its minimum degree is at least two: if a leaf u has unique neighbor w, then u is isolated in A-w, and one can add w to its singleton in a maximal-rank partition of A-w. Thus deletion of w lowers rank by exactly one, contrary to stability.

The independent checker enumerates **labeled** graphs directly with all degrees in [2,3], avoiding graph isomorphism canonicalization and graph atlas dependencies. At step i, choose all possible subsets of vertices j>i with spare degree capacity, enforcing vertex i's final degree and the necessary condition that each unprocessed vertex can still reach degree two. Each labeled graph has a unique such sequence. Reject disconnected graphs, compute the exact rank polynomial by selecting the clique block of the least remaining vertex, and keep only rank three with every single-vertex deletion preserving rank.

For every retained graph it suffices to add v adjacent to the first k vertices for k=0,...,7: every arbitrary neighborhood can be relabeled to this prefix, and the graph enumeration includes every labeling. The new vertex's block gives
[
 R_B(z)=\sum_{S\subseteq N(v): A[S]\text{ clique}} z^{|S|}R_{A-S}(z).
]
Deduplicating (q,p) is valid since the claimed property depends only on these polynomials.

## 2. Interlacing certificate

For each retained monic cubic q, its exact discriminant is positive and all coefficients positive. Thus q has three distinct real negative roots r_1,r_2,r_3. The polynomial p is monic quartic. It suffices to prove
[
 -p(r_i)q'(r_i)\ge 0\quad(i=1,2,3).
]
Indeed the residue of p/q at r_i is p(r_i)/q'(r_i), hence is nonpositive. Polynomial division gives p/q=x+c-\sum_i a_i/(x-r_i), a_i>=0. For Im x>0 this ratio has imaginary part at least Im x>0. Adding any real m cannot create a zero in the upper half-plane. Conjugation excludes the lower half-plane, and q has no nonreal roots; consequently p+m q is real-rooted. For m>=0 its coefficients are nonnegative and its leading coefficient positive, excluding positive roots. The same residue argument gives weak interlacing including any canceled pole.

To certify the three signs exactly, reduce -p q' modulo q to remainder h. Construct the 3-by-3 symmetric matrix T with T_ab=\sum_i h(r_i)r_i^{a+b}, a,b=0,1,2. Newton identities compute the needed power sums through degree six in integers. Since T=V diag(h(r_i)) V^T for the invertible real Vandermonde V, T is PSD iff the three signs hold. All seven principal minors are checked in exact Python integers. No approximate root isolation, coefficient-shift search, external solver, or unbounded parameter loop is involved.

## 3. Executed independent certificate

| q coefficients, descending | Labeled bases | Distinct p | Cubic discriminant |
|---|---:|---:|---:|
| 1,7,14,7 | 360 | 14 | 49 |
| 1,8,17,8 | 1260 | 35 | 316 |
| 1,8,17,9 | 2520 | 48 | 257 |
| 1,9,21,11 | 2520 | 49 | 756 |
| 1,9,21,12 | 1260 | 46 | 621 |
| 1,9,22,13 | 840 | 32 | 473 |
| 1,10,26,16 | 630 | 36 | 1264 |
| Total | 9390 | 260 | |

35,150 degree-restricted labeled graphs, of which 34,800 connected; all 260 exact residue tests passed, with minimum principal minor zero in each cubic type. Reproduce from repository root with assertions enabled:

    python3 problems/sigma-real-defect-four/sims/stable-three-interlacing-agent17.py

An independent NetworkX graph-atlas exploratory computation also found seven stable isomorphism types and the same 260 polynomial pairs. The committed checker does not use this dataset.

## 4. Review disposition

ACCEPT the Gallai reduction's residual-rank-three branch mathematically, using the stronger interlacing certificate above. The original manuscript's broad M2 sign certificate is not needed for this branch. The other branches (rank-stable four, two-center C5, and four-vertex covers including the 2K2 tails and three-core outside-deletion lemma) still require independent review; this is explicitly not a complete manuscript verdict. Original Brown–Erey question confirmed in arXiv:1311.6426v2 Section 4 (2013); current novelty not adjudicated. No verified-count increment.
