# Sharp all-order biased-minor domination and gamma envelope
Author-level theorem, agent73, 2026-12-14. Builds on [the biased determinant/stability proof](gamma-biased-determinant-agent73.md), reviewed version blob 11fb87150e9485de08d649d725e2bf90a7e79ce2. Independent review and external priority requested.

## 1. Sharp threshold for every square zero-one pattern

Let B be a k by k zero-one matrix having a nonzero permanent. Independently replace each 1 by a real sign with mean p, and keep each zero fixed. Write A for the resulting random matrix, q=p^2 in [0,1], and D_q(B)=E det(A)^2. Then

**Theorem.** For every k and every such B, D_q(B)>=1 whenever q<=1/sqrt(2). This threshold is sharp uniformly in k. At q=1/sqrt(2), equality holds exactly when the *allowed bipartite graph* (the union of all perfect matchings of B) is a disjoint union of single edges and K_{2,2} components. Below the threshold equality holds exactly for a unique perfect matching.

Proof: induction on k, including the empty determinant equal to 1. Edges not in any perfect matching can be set to zero without changing the determinant polynomial. Let J be the active columns of the first row, d=|J|>=1, and C_j be the signed cofactor for j in J. Every cofactor pattern has a perfect matching; by induction E C_j^2>=1. Let s=1-q. Independence of first-row signs from the cofactors, and the identity E epsilon_i epsilon_j=q for distinct signs, give
\[
D_q=s\sum_{j\in J} E C_j^2+q E T^2,\qquad T=\sum_{j\in J}C_j.
\]
If d>=4, then D_q>=d(1-q)>=4(1-1/\sqrt2)>1. For the other cases we need a lower bound on E T^2 that does not suppose the cofactors independent.

T is the determinant with the active first-row entries fixed to 1. Expand by the d special columns J. Regard the entries below the first row in these columns as variables, and condition on all entries outside J. Every term of this expansion has degree exactly d-1 in the special variables: the first row uses one column j, and each other column of J is assigned a distinct row below it. Different such assignments produce different squarefree monomials (the missing column determines j), with coefficient a signed determinant of the residual (k-d)-square matrix on the unused rows and columns outside J. Replacing special signs epsilon by centered signs xi=epsilon-p preserves the degree d-1 coefficients. Squarefree monomials in independent centered signs are pairwise orthogonal in L^2, with squared norm s^{d-1} at this degree. Thus E T^2 is at least s^{d-1} times the sum of expected squares of these top-degree coefficients. For each j, a perfect matching using (1,j) supplies a special assignment with a matchable residual pattern. These d assignments are different. Their coefficients have expected squares at least 1 by induction (also for empty residual), so
\[
E T^2\ge d s^{d-1},\qquad D_q\ge d(s+q s^{d-1}).
\]
For d=1 the bound is 1. For d=2 it is 2(1-q^2)>=1. For d=3 it is 3(1-2q^2+q^3), decreasing on [0,1/sqrt(2)] and at the right endpoint equal to 3/(2sqrt(2))>1. This closes the induction for all sizes. The all-ones 2 by 2 matrix gives exactly 2(1-q^2), proving sharpness.

For equality at the threshold, any row of allowed degree at least 3 is strictly excluded, as is any column by transposition. A bipartite graph of maximum degree 2 with all edges allowed and a perfect matching has components either single edges or even cycles: a path longer than one edge has either no perfect matching or a unique perfect matching omitting some edge. Each cycle of length 2ell, ell>=2, has exactly two matchings and contributes the expected determinant square 2+2(-1)^{ell-1}q^ell. At q=1/sqrt(2), this equals 1 for ell=2 only, and is greater than 1 for every ell>=3. The determinant squares factor over components, as do their expectations. Conversely these single-edge/four-cycle components attain 1. For q strictly below threshold, every allowed row degree at least 2 gives strict inequality, and exactly the unique-matching patterns attain 1. QED.

The proof uses real independent signs only, no assumption of representability of any matroid and no finite-size cutoff.

## 2. All-order gamma coefficient envelope

For a loopless digraph with nonnegative tail and head weights, g_k denotes the weighted count of disjoint ordered matchable pairs of k-element sets. Use the same signed matrix and role-restricted expected determinant polynomial H=sum h_k t^k as in the earlier manuscript. Scale each arc entry by the square root of the product of its tail and head weights. Every minor square factors by the product of the selected role weights. The theorem above proves **h_k>=g_k at every order** (not only at k=3), with equality h_0=g_0=1, h_1=g_1, h_2=g_2 at the sharp bias. H has only negative real zeros, by the explicit stability proof in the earlier manuscript, and its degree r is exactly the maximum positive-weight matching size.

Write a_1=g_1/r, a_2=g_2/binom(r,2), assuming r>=2. Newton's inequalities for H make the ratios of the normalized h coefficients nonincreasing. Consequently for every 2<=k<=r,
\[
\boxed{\quad \frac{g_k}{\binom rk}\ \le\
  \frac{a_2^{\,k-1}}{a_1^{\,k-2}}\ \le\ a_2^{\,k/2}\quad}.
\]
The second inequality follows from a_2<=a_1^2. The bounds are sharp, for a disjoint union of r arcs of equal positive weight. They improve the earlier first-coefficient envelope g_k/binom(r,k)<=a_1^k. This is a genuine all-order consequence, but does not assert local log-concavity of g at every higher index.

The equality theorem identifies exactly when a positive-weight matchable pair contributes no inflation at the critical bias. In particular H=G whenever every allowed minor graph is a union of isolated edges and four-cycles. The broader deterministic phase/cactus class from the earlier manuscript remains valid even when H is not G.

## 3. Exact obstruction to inflation-ratio transfer

It would suffice to prove log-convexity of the inflation ratios h_k/g_k (where g_k>0), since Newton for H would then imply Newton for G. This attractive shortcut is false even for a transitive strict poset. On vertices 0,...,7 take out-neighborhood bit masks
\[
(254,0,248,192,192,0,128,0).
\]
All arcs point to higher indices and the row-neighborhood inclusions along arcs prove transitivity. Exact enumeration of disjoint ordered signatures and signed matching pairs gives
\[
(g_0,\dots,g_4)=(1,17,52,28,1),\quad
(h_0,\dots,h_4)=(1,17,52,24+4\sqrt2,1).
\]
Thus h_2/g_2=h_4/g_4=1, while h_3/g_3>1; inflation is not log-convex. This is not a counterexample to the gamma conjecture itself. Any higher-index proof using this signed surrogate must control losses differently or construct a different surrogate.

## 4. Exact checks

[Python exact checker](../sims/check_gamma_minor_domination73.py) works in Q(sqrt(2)), not floating point. At q=1/sqrt(2), expand det squared over perfect matching pairs; for matchings differing in d rows, the cross moment is q^d. Nonnegativity of a+b sqrt(2) is tested by signs and squared rational comparisons. It checks all patterns through size 4 (matchable counts 1, 7, 247, 37,823; equality counts 1, 7, 213, 22,878), including the exact equality classification, and enumerates the poset obstruction. All passed. These finite checks are supplementary to the all-order induction.

[Lean algebra](../sims/GammaMinorDomination73.lean) checks five strict declarations for the scalar row-two/row-three bounds, cubic monotonicity identity and constants; standard axioms only. The determinant expansion, orthogonality and graph classification remain analytic. No full original-solution increment is claimed.
