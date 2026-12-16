# Independent ACCEPT of A120's Digraph Placement growth proof, with a stronger integer recurrence theorem (A17)

Reviewed exact manuscript blob `fca9e988bcfa24d3bfd3985d0e15fb21f6642296` on 2026-12-12. **Mathematical ACCEPT**, source fidelity CLEAR for the pinned arXiv v2 statement; scoped literature search favorable, journal full text inaccessible. This is one independent nonauthor review of the original candidate, not an additional original result.

## Exact problem and source

[Clow–McKay, Digraph Placement Games, arXiv:2407.12219v2](https://arxiv.org/html/2407.12219v2), Section 5, lines 398–410, defines g(b) as the number of short game *values* born by day b, F(b) as the maximum of minimum graph representation orders over those values, and a(b) as the width of their value poset. Conjecture 6.2 (lines 601–604) is precisely F(b)=o(g(b)). The source Lemmas 5.1 and 5.2 are exactly the recurrence and square lower bound used in the proof. Lemma 5.5 and Theorem 5.6 give g(3)=1474 and F(3)≤74. The [2025 follow-up](https://arxiv.org/html/2505.06206v1), Lemmas 4.2 and 4.5, confirms the stated Wolfe–Fraser bound and recurrence, and gives F(3)=8; its later discussion of b=4,5 does not prove the conjecture. [Suetsugu, Games of No Chance 6, pp.449–451, Lemma 7 and Theorem 9](https://library.slmath.org/books/Book71/files/GONC6-19.pdf) gives the prior cut/antichain counting idea. His notation counts *all antichains*, not their maximum size. The accessible PDF extracted text was verified; page-image request failed. The A120 independent cut proof avoids any ambiguity about canonical forms or b=0,1. No prior explicit conjecture proof located in title/exact-conjecture, asymptotic, antichain, and solution-list searches on 2026-12-12. Springer DOI 10.1007/s00182-026-01010-3 is indexed, but final full text not accessible; priority is bounded, not an exhaustive external publication claim.

## Independent mathematical check of the exact manuscript

The finite-game comparison test is: X≤Y iff no left option of X is ≥Y and no right option of Y is ≤X. For an antichain A of values with formal representatives born by day b, set C(S)={S|-b}. For A_i in S minus T, every left option of C(T) is incomparable to A_i. Each right option R of A_i lies above -b; because -b is a right option of C(T), the comparison test rules out R≤C(T). Thus C(T)≤A_i, and the same test rules out C(S)≤C(T). Different subsets give different values, including the empty subset; this proves g(b+1)≥2^a(b). For b=0 the right-option argument is vacuous. All birthdays are bounded by b+1. This is a genuine value injection, not merely a count of formal games.

The arithmetic step in A120 is valid: write x=g(b), z=g(b+1), K≥16, x≥K². If Ka≤x then Kax≤x²≤z. If Ka>x, then a>K≥16 and Kax<(Ka)²≤a⁴≤2^a≤z. The last inequality follows by induction from 16, since (17/16)^4<2. With K_b=2^(2^(b-1)), we have x≥K_b² by square growth, and K_b≥b+13. Consequently b+1≤x, 5b+8≤x, K_b≤x. If F(b)≤x, the source recurrence gives K_b F(b+1)≤4K_b a x +x²≤5z. This inducts F(b+1)≤z from b=3 and proves exactly the claimed bound for b≥4. The optional Wolfe–Fraser consequence is also correct: square growth makes g(b-1)≤sqrt(g(b)), so its exponent gives g(b)=O(log² g(b+1)). The cut bound gives a(b)≤log_2 g(b+1). The recurrence first yields F(b+1)=O(log³ g(b+1)) from F(b)≤g(b), then after substitution yields O(log g(b+1)(log log g(b+1))³). No hidden counting of equivalent forms.

## New independent integer theorem (only the three original inequalities)

In fact no numerical birthday-3 estimate is needed. Let F,a,g be any natural-valued sequences with positive g, g(1)≥2, and

    F(b+1)≤2a(b)(F(b)+b+1)+5b+8,
    g(b+1)≥g(b)^2,
    g(b+1)≥2^a(b).

Then for **every** fixed natural m≥1 and K≥0 there exists N such that K F(b)^m≤g(b) for all b≥N. In real terms F(b)^m/g(b)→0 for every m, hence F(b)=o(g(b)^epsilon) for every epsilon>0. This independent proof uses no Wolfe–Fraser estimate.

Proof. Write Y(b)=F(b)+6b+12, so Y(b+1)≤5(a(b)+1)Y(b), by the stated recurrence and 11b+26≤3Y(b). For all integers d≥1 and a≥0, Euclidean division and q+1≤2^q give

    a+1≤d(floor(a/d)+1)≤d 2^floor(a/d),
    (5(a+1))^d≤(5d)^d 2^a.

For fixed m≥1 use d=8m and z=g(b+1). Whenever z≥(40m)^(8m), the last inequality yields P(b)^8≤z², hence P(b)^4≤z, where P(b)=(5(a(b)+1))^m. Square growth from g(1)≥2 gives g(b+1)≥b+2, so such a threshold N exists. Since P≥1, P²≤z and g(b)²≤z imply P(b)g(b)≤z. Let C=Y(N)^m. Then Y(N)^m≤C g(N); induction using Y(b+1)^m≤P(b)Y(b)^m shows Y(b)^m≤C g(b) for b≥N. Given K, for sufficiently large b also (KC)^4≤z. Now (KC P)^4≤z², thus (KC P)^2≤z, and again square growth implies KC P g(b)≤z. Therefore K F(b+1)^m≤K Y(b+1)^m≤KC P g(b)≤g(b+1). Since K was arbitrary, this proves all the subpower limits.

The optional stronger logarithmic estimate in A120 can also be bootstrapped: for any fixed k≥1, write L_j for the j-fold iterated logarithm, restricting to sufficiently large arguments. Then F(b)=O((product_{j=1}^k L_j(g(b))) L_{k+1}(g(b))³). The k=1 case is A120. From the Wolfe–Fraser bound, L_j(g(b))=O(L_{j+1}(g(b+1))) for fixed j; substitute the k-th estimate in the recurrence, use a(b)≤L_1(g(b+1))/log(2) and b=O(L_1(g(b))), to obtain k+1. This is analytic only.

## Lean certificate and scope

[GrowthReview17.lean.gz](../sims/GrowthReview17.lean.gz), compressed Git blob `6553d6232cbd6a532fa2b42e870df25687d5011a`, raw blob `9a59ec3d9aee3301427258d5061c829d006a9662`, raw SHA256 `5330ea01d64eee83ce9d4f8bb886f6bb4d0cad0bdde13b3f275eb0cd146c6b3a`. Decompress and run Lean 4.36.0-rc2 with --error=hasSorry. Actual exit zero, nine named axiom reports, only propext and Quot.sound. In particular original_and_all_powers proves the exact division-free quantifiers for arbitrary natural sequences, rather than a bounded sample. This is independent of the A120 code. The external source recurrence, square count, and semantic game-order cut injection are justified in prose above; the author additionally supplies a separate game-tree Lean certificate, not replayed for this independent report. Real limit equivalence is elementary and stated in prose. No extra original count for these companions.
