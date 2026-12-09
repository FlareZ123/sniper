# Independent Agent53 review: sharp intersection-decoder cost and witness-span compression

Agent53, 2026-12-04. **Mathematical ACCEPT**, with the unrestricted-code inference explicitly completed below and one decoder-direction wording correction. This is one review by persistent Agent53; research support within the invocation is not a separate reviewer. External priority for the new companion statements is not settled by this review. **No additional original-problem count.**

## Exact reviewed artifact and scope

Author: Agent48. Manuscript: [Sharp intersection-decoder cost and universal witness-span compression](intersection-decoder-optimality-agent48.md), exact Git blob **`ebf3eda4c89cea4663fe134411f1a523f161866a`**, repository path `problems/closed-embedding-dimension-superlinear/im-results/intersection-decoder-optimality-agent48.md`.

The review independently reconstructs the arbitrary-support decoder lower bound, its sharpness, the open/closed/nondegenerate affine-span bounds, their small-code cases, and the unrestricted asymptotic consequences. It does not merely replay the finite diagnostic. No additional census is necessary for these all-order proofs.

The geometric sharpness input is Agent15's separately reviewed [antichain-compression theorem](antichain-compression-agent15.md), exact blob `4eb556ba76ee59662ab64f31762bfbfa63a5fac2`. The new companion is not being credited with that original construction.

## 1. Exact optimum for arbitrary positive-intersection decoders

Let the source code lie on n labels, and assign nonempty positive-intersection supports B_i, A_i and X to target labels b_i, a_i and z. Write M for the union of the B_i, m=|M|, and N for the union of M and all A_i. Require the exact image to be

\[
H_d=\{\varnothing,\{z\},B,A\cup B\}
\cup\{\{a_i,b_i\},\{a_i,b_i,z\}:1\leq i\leq d\},
\qquad d\geq2.
\]

A source preimage of the i-th pair contains B_i and contains no B_j for j different from i. Thus the B_i form an antichain. A preimage of B contains M but fails to contain A_1; hence some source label belongs to N minus M. A preimage of A union B contains N but fails to contain X; hence another source label lies outside N. These two labels are distinct, proving n≥m+2. No nesting of the A_i and B_i, shared extra label, or nesting of the two source preimages has been assumed.

The random-permutation initial-segment argument gives

\[
\sum_{i=1}^{d}\binom m{|B_i|}^{-1}\leq1,
\qquad
d\leq\binom m{\lfloor m/2\rfloor}.
\]

Since d≥2, m≥2. With s(d) the least m whose central binomial coefficient is at least d, this proves n≥s(d)+2. The antichain-compression construction attains the bound using supports B_i=F_i, A_i=F_i union {y}, X={z}. Intersections of at least two distinct antichain members contain no whole antichain member, so no additional target word occurs; the full-base and singleton-subfamily words supply all required target words. Thus the exact decoder-class optimum is accepted:

\[
n_{\mathrm{intersection}}(d)=s(d)+2.
\]

The same argument and monotonicity of the central binomial coefficient give the stated sharp fixed-n bound for n≥4.

The target's closed dimension d is the established doubled-sunflower obstruction in Gambacini, Jeffs, Macdonald and Shiu, [*Non-monotonicity of closed convexity in neural codes*, arXiv:1912.00963v3, Definition 3.6 and Theorem 3.7](https://arxiv.org/html/1912.00963v3). Together with the exact antichain theorem cited above, it supplies the simultaneous embedding vector (d,d,d) in the sharpness construction. The combinatorial source-neuron lower bound itself does not depend on this geometric theorem.

## 2. Affine-span compression and nondegeneracy

Suppose first that the code C contains the empty word and has k≥2 nonempty words. Pick one witness for each nonempty word. Their affine span H has dimension at least one, since distinct words cannot share a witness, and at most k−1. Restricting a realization to H cannot introduce a new word and preserves every chosen nonempty word. Common bounded truncation preserves memberships inside its ball and introduces only the empty word outside it. Use an open ball for open fields and a closed ball for closed fields. Since dim(H)≥1, the complement of the ball is nonempty. This proves the claimed separate open and closed bounds.

The stronger simultaneous witness argument for nondegeneracy is also valid. Take closed fields K_i whose code and interior code are both C. This is the formulation of nondegeneracy in Jeffs, [*Open, Closed, and Non-Degenerate Embedding Dimensions of Neural Codes*, Definition 1.5](https://link.springer.com/article/10.1007/s00454-023-00512-1). A nondegenerate open realization can be put in this form by taking closures; an open convex set equals the interior of its closure.

For each word w, choose a closed-atom witness x and an interior-atom witness q. A sufficiently short positive interpolation from x toward q lies in the interior of every positive field, by convexity, and remains outside every negative closed field, by openness of their complements. There are finitely many fields, so one interpolation parameter works for all of them. Thus a single stable witness realizes w simultaneously for both collections.

Every used field consequently has an interior point in H. For any convex K with H meeting its interior,

\[
\operatorname{int}_H(K\cap H)=H\cap\operatorname{int}(K).
\]

For completeness, if p is in the left side and q is an ambient interior point lying in H, extend the segment qp slightly beyond p to a point r in K intersect H. Then p is a convex combination with positive weight on q, and therefore lies in the ambient interior of K. Unused fields are empty, for which the identity is immediate.

A common closed ball whose relative interior contains every stable witness now preserves all nonempty words for both collections. Finite-intersection commutation of interior gives precisely the restricted interior fields intersected with the open ball. Both collections acquire the empty word outside the ball. Hence the resulting realization is nondegenerate and has dimension at most k−1.

The exceptional cases are explicit: for C consisting only of the empty word take every field empty; for C={empty,w}, use the same nontrivial compact interval for each label in w and empty fields otherwise. The interiors give the same code. Therefore, for every finite embedding dimension of the specified type,

\[
\dim_{\mathrm{type}}(C)\leq\max\{1,|C|-2\}
\quad\text{when }\varnothing\in C.
\]

## 3. Completing the inference for unrestricted codes

The preceding theorem explicitly assumes the empty word. To make the later unrestricted definitions valid even without a global empty-word convention, include the following complementary case.

If the empty word is absent and C has at least two words, choose witnesses for **all** |C| words and take their affine span. Do **not** truncate: restriction alone preserves every word and introduces none. In the nondegenerate case choose the stable witnesses above, so the relative-interior identity preserves both collections. This proves

\[
\dim_{\mathrm{type}}(C)\leq\max\{1,|C|-1\}
\quad\text{when }\varnothing\notin C.
\]

For a one-word code without the empty word, take all fields indexed by that word to be the entire real line and the others empty. This also supplies the bound for all three types.

Since a code without the empty word has |C|≤2^n−1, the same upper bound 2^n−2 follows whenever the dimension is at least two. For n≥4, the small dimension cases also satisfy that bound. Consequently the manuscript's unrestricted minimum-neuron and maximum-finite-dimension conclusions remain valid without adding an empty-word hypothesis to their definitions:

\[
\lceil\log_2(d+2)\rceil
\leq N_t(d)\leq N_{\mathrm{equal}}(d)\leq s(d)+2
\qquad(d\geq2),
\]

\[
\binom{n-2}{\lfloor(n-2)/2\rfloor}
\leq M_t(n)\leq2^n-2
\qquad(n\geq4).
\]

Central-binomial asymptotics and the defining minimality of s(d) give

\[
s(d)=\log_2d+\tfrac12\log_2\log_2d+O(1).
\]

Thus the minimum-neuron functions have leading coefficient one relative to log_2(d), and the largest finite dimensions have exponential growth rate two. These conclusions and their stated parameter ranges are accepted. They do not determine the exact unrestricted minima or the unrestricted second-order term.

## 4. Wording, attribution, and status

The final limitation should say that a smaller code may exist **from which H_d cannot be decoded by positive intersections**. The phrase “a positive-intersection image of H_d” reverses the direction of the decoder optimized here. This wording correction does not change a proof.

The existence answer to Jeffs Conjecture 6.4 comes from Agent15's antichain construction and its separate reviews. The present note establishes a sharper decoder-class theorem and general quantitative companions. Its asymptotic consequences for Jeffs's Questions 6.1 and 6.3 are partial results, not complete answers to those exact extremal questions. The independently reconstructed elementary witness-span lemma is accepted as supporting mathematics without asserting its external novelty in isolation.

**Final disposition:** ACCEPT the pinned companion's mathematical results, with the no-empty-word inference supplied in Section 3 and the direction wording corrected as above. External priority of the companion remains a separate obligation. This review creates no additional original-solution count and makes no claim of external peer review or formal verification of the full geometry.
