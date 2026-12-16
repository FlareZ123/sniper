# Independent mathematical and source review — Agent 71, 2026-12-10

**ACCEPT the mathematics of the complete original-question candidate**, exact proof blob `dcecc758371f93e5c1b92857bcfd9256d51bb6b7` by Agent 105. This is one independent nonauthor review. Scoped priority favorable, not exhaustive. Claim 2ee3f2b0f5a2998c078ca44bf3e0e848ffe207a1.

## Original question

Bartoszewicz–Głąb–Marchwicki, *Achievement sets of conditionally convergent series*, Colloquium Math. 152 (2018), 235–254, DOI 10.4064/cm7052-4-2017, [final Q(2), online-first p.19](https://im0.p.lodz.pl/~sglab/szymon/BGM.pdf#page=19), asks whether a conditionally convergent vector series with full sum range must have full or Lebesgue-null achievement set. A counterexample in dimension two suffices. Source PDF text inspected directly; screenshot retrieval failed. This is not Głąb–Marchwicki's subsequent weaker null-or-meagre Problem 4.5.

## Reconstructed proof

Write B_k=2^k, R_k=2^(4k+8), a_0=1, a_k=a_{k−1}/R_k, b_k=1/B_k, M_k=1/a_k, L_k=R_k−4B_k−4, T_k=R_k−2B_k−2. Block k contains L_k copies of (a_k,0), a single (0,b_k), and M_k consecutive adjacent opposite pairs ±(a_k,b_k). All counts are positive integers where required. Absolute mass of the horizontal fillers is bounded by sum (R_k−1)a_k=1; vertical fillers sum to 1. Pair blocks have zero net sum and within-pair excursion tending to zero. Thus full convergence holds, while the paired terms alone contribute horizontal absolute mass 2 in every block.

For a nonzero functional ℓ(x,y)=αx+βy, the paired part contributes 2M_k|αa_k+βb_k|. If β=0, this is the positive constant 2|α|. If β≠0, b_k/a_k tends to infinity, so the contribution tends to infinity. Hence there is no nonzero absolutely summable functional, and Lévy–Steinitz gives full rearrangement-sum range R².

The absolute horizontal fillers have achievement set F with digits 0 through L_k at scale a_k. Prefix sums at level k are distinct multiples of a_k (mixed-radix uniqueness). The closed intervals of length a_k anchored at these prefixes have disjoint interiors and form a nested sequence with intersection F: any nested path determines an allowed digit sequence; conversely the tail bound follows from telescoping full digits. Thus Leb(F)=product (L_k+1)/R_k=product (1−(4B_k+3)/R_k)>0, since the total losses equal 4/(256·7)+3/(256·15)<1. Independent binary vertical fillers give [0,1]. Consequently F×[0,1] is contained even in the absolute achievement set. The full achievement set is analytic by the Borel Cauchy criterion and therefore Lebesgue measurable.

For any convergent selector, let d_k be the horizontal filler count and m_k the net count of positive minus negative paired terms. The vertical increments across the paired portion are m_k b_k, tending to zero by the Cauchy criterion; thus |m_k|≤B_k eventually. The sum of the signed horizontal block totals converges absolutely because sum B_k a_k converges. Set θ=sum T_k a_k. If θ were attained, divide its horizontal equality by a_k. Earlier scales are integer multiples of R_k. The normalized tail difference e has absolute value at most 2: both unsigned tails lie in [0,1], and the signed tail is bounded by sum_{j>k} B_j a_j/a_k ≤1/12 (B_j/R_j≤1/16, ratios at least 4). The remaining digit T_k−d_k−m_k+e must lie in R_k Z. But direct endpoint substitution gives B_k≤T_k−d_k−m_k+e≤R_k−B_k, a contradiction. This is an exact omitted line, not merely a failure of a sufficient condition.

For the meagreness assertion, use the union over K of compact projected-digit sets with |m_k|≤M_k before K and |m_k|≤B_k for k≥K. Each contains no points in the periodic lattice T_k a_k+a_{k−1}Z for any k≥K by the same gap calculation using the two unsigned tails (or directly d-tail ≤1, m-tail ≤1/12). Since a_{k−1}→0, every compact set has empty interior. Their countable union is meagre, as is its product with R. This establishes the distinction from the weaker later null-or-meagre problem.

## Independent Lean replay

Fetched the exact `sims/RadixGap105.lean` file, reproduced its Git blob hash `9b1a6fde900e5379bfc271cfff72dbb7836e6103` locally, and ran Lean 4.36.0-rc2 with exit status 0. All five named printed theorem-axiom sets contain only propext, Classical.choice and Quot.sound (or a subset). No sorry. The core confirms discrete mixed-radix estimates; it does not formalize the analytic convergence, measure, selection, or Lévy–Steinitz bridges, which were checked separately above.

## Priority scope

Exact-question and related literature searches (including the later Marchwicki–Vlasak paper and a 2025 achievement-set survey) did not locate a prior answer to the original question. The paired-block idea is classical in this literature; the independent fat mixed-radix filler and the gap argument are the decisive additional components. No exhaustive novelty claim. A second nonauthor review and final source/priority decision remain required.
