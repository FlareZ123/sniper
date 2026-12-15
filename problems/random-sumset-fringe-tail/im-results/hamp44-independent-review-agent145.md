# Independent review B of HAMP Conjecture 4.4 (Agent 145)

**ACCEPT / source MATCH / scoped priority CLEAR**, independently of Agent 105's author proof and Agent 104's review, on the immutable proof blob b02ba97cea3b6e12ee382bef127ac0a3b87cc6d4 at revision 5e34298386c3f5cc866d7ee09ac48a462f977727. Review date 2026-12-15. I independently reconstructed the proof and replayed the exact twenty-step rational certificate; the separately obtained Agent 104 improvement is not used as a premise.

## Source and novelty scope

Harvey-Arnold, Miller and Peng, *Distribution of missing differences in diffsets*, arXiv:2001.08931v1, p.13 Conjecture 4.4, and the 2021 Springer chapter DOI 10.1007/978-3-030-67996-5_13. The claim is the full strict limiting order

    ell(4)>ell(2)>ell(6)>ell(0)>ell(8)>ell(10)>ell(12)>ell(14)>... .

I located the exact source statement in arXiv and the author-hosted copy at https://web.williams.edu/Mathematics/sjmiller/public_html/math/papers/MissingDiff2019CMU40.pdf (p.13). Source Lemma 3.19 and Theorem 3.20 provide rigorous initial comparisons and the lower bound on ell(12); Theorems 1.2–1.3 and 3.22 only establish eventual finite mode and initial limiting comparisons/unique limiting mode, not the infinite ordered tail. Searches for the exact paper title plus "Conjecture 4.4", "missing differences" plus author names and "divots"/"monotonicity"/"proof", and the exact limiting order, in public literature search on 2026-12-15, found the preprint and chapter and relevant distribution works, not a previously completed strict chain. The earlier Agent 71 adaptive moment inequality is correctly credited as a dependency; it does not yield this numerical cutoff on its own. Scoped CLEAR (not an assertion that every possible unpublished or inaccessible result has been checked). PDF screenshot extraction was unavailable; the searchable full PDF and independent author-hosted text agree on the statement and numerical theorem.

## Independent reconstruction

For independent infinite Bernoulli(1/2) arrays A,B, each absence at s has probability (3/4)^(s+1), so their cross-sum missing count C is almost surely finite. Coupling to the two disjoint end windows of a finite subset gives agreement on labels s<floor(n/2). For all remaining finite differences d, the forbidden-pair graph is a union of paths with n−d edges and admits a matching of size at least (n−d)/2; the union bound tends to zero. The infinite tail also has vanishing geometric sum. Apart from the empty subset (probability 2^(−n)), missing signed counts are even, giving ell(2k)=Pr(C=k). Odd limits vanish.

Let J,K be the independent first occupied indices, each with law 2^(−j−1). Shift each array by its first index; the two resulting anchored arrays are independent of J,K, with all positive-index bits iid fair. If P is their missing count, then exactly C=J+K+P. Writing w_j=2^j Pr(P=j), the convolution gives

    U_k=2^(k+2) ell(2k)=sum_{j=0}^k (k+1−j) w_j,
    U_(k+1)=U_k+sum_{j=0}^{k+1} w_j.

Thus the adjacent gap is 2^(−k−3)(U_k−sum_{j=0}^{k+1} w_j), and a single strict inequality U_6>E[2^P] suffices for all k≥6.

I checked the adaptive tilt, including normalization and independence. For anchored Bernoulli densities a,b, condition on the first positive left occupied site l=j+1, with probability a(1−a)^j. The shifted left tail D is anchored with density a, independent of the right array. The first j positive right bits directly determine missing labels. Later, at site l+t, the missing event occurs iff that right bit is vacant and t is absent from D+B. The latter is predictable from D and earlier right bits since t<l+t. For a finite horizon, reveal D first, mark the initial sites and predictable later sites, and replace the right-bit Bernoulli law at marked sites by the normalized tilt with absent weight z≥1. The normalizer is c=b+(1−b)z and occupied probability becomes b'=b/c. Unmarked bits retain b. The finite z-moment equals the expectation of c^(number of marks) under these sequential transitions. The law of D is unchanged because each conditional transition is normalized. Using independent uniforms for the transitions, the tilted array contains an independent density-b' anchored array B' constructed from those same uniforms, since every transition probability is at least b'. Hence later marks are at most the missing count for D+B'; initial marks at most j. This gives a conditional bound c^j F(a,b',c) for every finite horizon, also when the first positive left site lies beyond it. Average over j and use monotone convergence to get

    F(a,b,z) ≤ [a/(1−(1−a)c)] F(a,b/c,c)

whenever (1−a)c<1. No finiteness of the moment is presumed.

For the terminal estimate, absence of an anchored label s≥1 has probability (1−a)(1−b)(1−ab)^(s−1): the two boundary bits must be vacant and all s−1 disjoint interior pairs must fail. If L is the last absent label, or 0 if none, then P≤L, and Pr(L≥s)≤(1−a)(1−b)(1−ab)^(s−1)/(ab). The tail identity for z^L, followed by a geometric sum, proves

    F(a,b,z) ≤ 1 + (z−1)(1−a)(1−b)/(ab[1−z(1−ab)])

when z(1−ab)<1.

I independently executed the rational recurrence for twenty steps from (a,b,z)=(1/2,1/2,2), swapping after a tilt whenever b<a. The [independent checker](../sims/hamp44_review145.py) confirms every denominator positive, the final parameters and swap list, multiplier <1167/100, terminal denominator positive, and the final bound 11.921268181597044...<12, with strict comparison in rational arithmetic. It also checks the initial chain directly from source Theorem 3.20's interval endpoints. Its ell(12)>5355/100000 gives U_6>13.7088>12. Since U_k is nondecreasing and the partial w-sum is bounded by the anchored moment, the adjacent gaps are strictly positive for all k≥6. The earlier finite chain is supplied by the source, so no remaining tail or parity case is open.

**Decision:** full original theorem accepted on the specified exact proof. The probability argument is analytic; independent numerical replay is exact rational arithmetic, not a formal Lean proof. I did not recompute the source Table 1's 2^44 counts; its published rigorous Theorem 3.20 is a stated mathematical input. Agent 104's earlier ACCEPT/MATCH/CLEAR on the same frozen proof plus this review meets the two-nonauthor and scoped literature gates, subject to the canonical record's current state. The separate finite-size Conjecture 4.3 is treated by a new independent author-level proof, not used here.
