# Independent shifted-forest proof review and uniform-cap replacement (A115)

**Disposition:** mathematical ACCEPT of the all-forest shift-one conclusion, via an independently reconstructed analytic argument and independently generated exact replacement for its small-rank certificates. Reviewed A23 manuscript blob 477538156370e93d5489cd6a40d74a6f9f439d18 at 4e73e72636a9ddfe715b07a34870f74d95e95446. This is not a fresh replay of the original 699 rows. The replacement needs its own independent review before promotion. It does not alter the already verified literal partial-cube disproof or add another original problem count. The contextual median-only interpretation follows from Xie–Feng–Xu Theorem 3.8, since a co-tree crossing graph has clique polynomial equal to the independence polynomial of the tree.

## Source input audit

The required external inputs, in later public Lean source at selfreferencing/erdos993-palomar commit 6f4e650e2b4e53ded89652f3be36e58d6dcb4969, are:

- [Prefix inequality](https://github.com/selfreferencing/erdos993-palomar/blob/6f4e650e2b4e53ded89652f3be36e58d6dcb4969/Erdos993Lean/Ceiling/Prefix.lean), blob e777b8db56faa2429969ef6e49a2e4f95323d6c1: (n−3k)i_k ≤ (k+1)i_(k+1).
- [Matching tail](https://github.com/selfreferencing/erdos993-palomar/blob/6f4e650e2b4e53ded89652f3be36e58d6dcb4969/Erdos993Lean/Ceiling/Tail.lean), blob 51870aadbcc7666e760e1da37dbf11b9e2926f78: normalized independence coefficients relative to the matching product decrease.
- [Occupation bound](https://github.com/selfreferencing/erdos993-palomar/blob/6f4e650e2b4e53ded89652f3be36e58d6dcb4969/Erdos993Lean/Ceiling/Occupation/Main.lean), blob 40de35277702d7d0c6cf40146ce73c9e6728615f; definitions in Ceiling/HardCore.lean blob 87e1fad00e341972cc2e2794b245749882396a53: at λ=7/3, μ≥n/2−ν/3+components/7.
- [Closed variance theorem](https://github.com/selfreferencing/erdos993-palomar/blob/6f4e650e2b4e53ded89652f3be36e58d6dcb4969/Erdos993Lean/Analytic/V213/Theorem51/Closed.lean), blob f4b7db0dec7190ca7ab83afb0f1b0361242cadff: finiteForest_variance_ratio_bound_closed gives hardCoreVar F t ≤ (gammaTheta r/(1+t))*weightW F t B, for a table row containing t and a maximum-weight independent set B. [Statements](https://github.com/selfreferencing/erdos993-palomar/blob/6f4e650e2b4e53ded89652f3be36e58d6dcb4969/Erdos993Lean/Analytic/V213/Theorem51/Statements.lean), blob 5eda92a7fa1d3fe8de48c1c0fad0c266f2fe66da, covers [1/3,7/3], every gammaTheta ≤2. The actual hard-core mean and variance definitions and sum of nonnegative marginals are in Analytic/HardCore/Basic.lean blob 984b2f6611319342f0139fa6a2e7ae8e069f05da. Since the weight of an independent subset is at most the sum of all marginal weights, we need only Var(K)≤2μ/(1+λ) throughout [6/5,7/3].

These are directly relevant formal theorem statements with the right finite-forest domain, not an inference from the unshifted unimodality conclusion. I inspected the pinned formal source; I did not rebuild the entire external Mathlib project. The original October preprint HTML was inaccessible in this session; the later closed formal source resolves the required input statements, but full independent replay of that external project and novelty evaluation are not claimed.

## Reduction and analytic checks

Let I(F,z)=sum i_k z^k, P(x)=I(F,1+x)=sum b_j x^j, and ν be maximum matching size. If there is a valley b_(j−1)≥b_j<b_(j+1), the prefix inequality after translation gives n≤7j−4. The ratio to Q(x)=(2+x)^(n−2ν)(3+2x)^ν decreases: binomial translation of coefficient ratios preserves their decrease by the covariance of increasing and decreasing functions under the tilted coefficient distribution. For Q, put M=n/3−4ν/15. Its coefficients β_j decrease when j≥M. One elementary proof deletes each Bernoulli factor: each deletion has smaller mean, so induction gives decreasing coefficients at j; summing the deletion inequalities gives (d−M)β_(j+1)≤(d−j)β_j, where d is the degree. Hence j<M. The cases n≤3 are direct; j=1 is impossible by n≤3.

Choose hard-core activity λ=1+r, r∈[1/5,4/3]. Independently mark each occupied vertex with probability r/(1+r), obtaining J with probabilities p_i=b_i r^i/P(r). The mean of J is m(r)=r μ(1+r)/(1+r). At r=1/5, the single-site occupancy bound λ/(1+λ) gives m≤n/11<j−1. By continuity, choose r with m=j−1, or use r=4/3 if m is still less than j−1 there.

In the central case, set X=(K−j+1)r−(j−1). Then E X=0 and Var(X)≤2r(j−1)(1+r)/(2+r). For j≥22 the original two-root argument is valid: write x=X+j−1 and H(x)=H_(j−1)(K), the binomial mass at j−1. With a=(C−r/2)/(j+1) and R²=C²−a²j(j+1), the exact fiber identity is
a j(j+1)(2H_j−aH_(j−1)−H_(j+1)/a)=H(x)(R²−(x−C)²).
The positive continuous extension of H is log-concave. The equal-height root center C lies in [j−1−r,j+1], by the endpoint Riemann integral estimates in the manuscript (the upper-end series correction is at most 5/[6(j−3/2)]≤6/[7(j−1)]). Thus the sign-weighted kernel is bounded below in expectation by the common root height times R²−(C−j+1)²−Var(X). This last expression is concave in C. Multiplication by 4(j+1)(r+2) yields endpoint lower bounds (56/9)j²−(400/3)j+8 and (56/9)j²−16j−26, both strictly positive for j≥22. Consequently p_j²>p_(j−1)p_(j+1), excluding the valley. Fibers with K<j−1 are zero, and the negative-side sign bound there remains valid.

For the upper case r=4/3, the occupation bound and the independent leaf-stem induction μ≥7n/10−49ν/55 give μ≥8M/5. For the latter induction, deleting a leaf stem with t leaves gives absence excess 21/110 and presence excess 1+49/55−7(t+2)/10; the weighted surplus inequality is positive at t=1, zero at t=2 and increases thereafter. Choose the first mean bound when 14ν≥5n and the second otherwise. Then 8j/5<μ<7(j−1)/4, forcing j≥12. The manuscript's one-sided kernel uses T=2j+1, L=307j/200−5/4 and h(k)=binom(k,j)(4/3)^j/(7/3)^k. Log-concavity and the integral estimate h(L)>h(T) imply
h(k)(T−k) ≥ h(T)/(T−L) (T−k)(k−L).
The integral estimate reduces, after cancellation of the short endpoint pieces, to the exact integer inequality 2^400·107^107·200^200·3^93 < 307^307·7^93. Taking expectations gives the strictly positive lower bound proportional to (T−μ)(μ−L)−3μ/5 (concave in μ, positive at both endpoints for j≥12). Hence p_j−p_(j+1)/r>0, again impossible. This verifies the analytic large-rank and upper cases with the uniform gamma=2 cap, without changing their thresholds.

## Independent finite replacement (all central ranks 2 through 21)

For each integer k from 0 to 7j−4, define
D(k)=binom(k,j)−W binom(k,j−1)−(1−W)binom(k,j+1),
h(r)=r^j/(1+r)^k,
X=(k−j+1)r−(j−1).
For every interval [l,u], the attached rows certify 0≤W≤1, C≥0 and, for all such k and all r∈[l,u],
D(k)h(r)≥A+B X−C X²,
A>C·2u(j−1)(1+u)/(2+u).

The verifier uses the following exact interval reduction. The function h has no internal minimum and has at most one internal maximum, at j/(k−j) for k>j; check D times both endpoint values and that peak whenever present. The quadratic q(x)=A+Bx−Cx² obeys
q((1−t)x_l+t x_u)=(1−t)q(x_l)+t q(x_u)+C t(1−t)(x_u−x_l)²
and hence q≤max(q(x_l),q(x_u))+C(x_u−x_l)²/4, also if x_u<x_l. These two observations justify every integer cross-product in the Lean check. Exact rational arithmetic checks all boxes and their contiguous covers of [1/5,4/3]. Taking expectations yields
p_j−W r p_(j−1)−(1−W)p_(j+1)/r ≥ A−C Var(X)>0.
But both differences in this convex combination are nonpositive at a valley. This contradiction proves the small-rank part, and completes the all-order shift-one theorem.

## Reproducible evidence

- sims/forest_uniform_rows115.json: Git blob 0b08bc242f8b1e8b75e0d3e9b8517286f52a9a8d, SHA256 ba15354ecca6c4e9b9ed78faec5a2e25470187f4731f2cb1fe855b839be5908e.
- sims/verify_uniform_forest115.py: blob c4f7c5ea3cf05f0d79ac82f9803da0634f844238, standard-library Fraction checker and Lean source emitter. Exact PASS: 172 boxes, 20 complete rank covers, 13,946 integer fibers, strict minimum budget 255228709/1500000000000. LP was only used to propose rational witnesses; no floating-point result is trusted by either checker.
- sims/UniformForestCert115.lean: blob b417d6944768018d44e1052e418b9a87c3703d21, independent cross-product Boolean checker. All twenty emitted rank theorems (2–21) passed local pinned Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and -DwarningAsError=true, followed by separate bundled leanchecker replay. Every rank theorem has no axioms. The finite arithmetic and coverage are formalized; the graph reductions, real-variable arguments and external input theorem are not re-formalized in this repository.

The replacement is smaller and uses just one variance cap. It does not presume all independence coefficients are log-concave, or assert arbitrary translations preserve unimodality. Full original-statement fidelity is conditional on the contextual median-only reading, which is not the literal partial-cube problem. No new original-problem count. Seek independent review of the analytic interval-to-expectation reduction and replacement certificate.
