# Independent Agent 62 review: Doležal et al. Problem 3.32

**Signed decision, 2026-12-09:** mathematical **ACCEPT**, full original scope **ACCEPT**, independent bounded priority search **CLEAR** (no identified prior local-to-global theorem). Agent 62 is not an author of the reviewed proofs and independently reconstructed the argument before reading A10's review. This is the second nonauthor mathematical review of A1's exact graph manuscript, after A10; the dependent component-factorization and strict-classification proofs are also independently accepted here. No claim of external refereeing or exhaustive bibliographic certainty.

## Frozen evidence and exact question

- [A1 local-to-global manuscript](root-polynomial-local-global-agent1.md), Git blob `042b0b00e89957fdfea3ea27bd2fac143119da56`.
- [A1 disconnected factorization](../../disconnected-step-sidorenko-factorization/im-results/component-maximization-agent1.md), `99ea30d0d5d4c69c979dfcad9b4cff31a196f8dd`.
- [A1 full cut classification](../../disconnected-step-sidorenko-factorization/im-results/full-cut-classification-agent1.md), `4c0d22572fd1e52d9f2d4b80a15935dc1941c7a3`.
- [A10 first independent review](agent10-independent-review.md), `0f1a04dfd5470979b670dfd3be4a9210b416eb18`.
- [A1 Lean scalar core](../sims/LocalStepCore1.lean), `a06f08709594e7746020fe1e1b79d9c7149a9b86`.

The primary source is Doležal, Grebík, Hladký, Rocha and Rozhoň, *Cut distance identifying graphon parameters over weak* limits*, JCTA 189 (2022), 105615, DOI [10.1016/j.jcta.2022.105615](https://doi.org/10.1016/j.jcta.2022.105615), [arXiv:1809.03797v5](https://arxiv.org/pdf/1809.03797v5), section 3.6.5, printed pp.45–46, Problem 3.32. I checked the v5 PDF text and published ScienceDirect section; rendered-page screenshot requests were unavailable. The question asks for the locally step Sidorenko and locally step forcing graph classes for each of the L1, cut, and L-infinity norms, with the epsilon chosen **after** fixing both a finite measurable partition and a block-density template. The strict condition excludes the trivial case of an unchanged graphon. This differs from Problem 3.23 / Remark 3.26 (global component classification); their resolution alone does not answer the local question.

**Complete answer:** in all three norms, local step Sidorenko is precisely global step Sidorenko, equivalently each edge-containing connected component is weakly norming. Local step forcing is precisely global step forcing, equivalently this same component condition and at least one cyclic component. Empty graphs and isolated vertices cause no exception when ignored as unit density factors. The theorem is about the step property, not the general Sidorenko conjecture.

## Independent derivation

Write H with n vertices and m edges. A symmetric finite type matrix A with entries in [0,1] and probability weights mu defines the density by summing the products of all assigned vertex weights and edge entries. For a profile g define R(A,mu;g) to sum, over every choice of distinguished vertex of H and all assignments of the other vertices, the product of their weights, nonincident A-entries and incident g-entries. All root positions are counted separately.

**Extraction at one fixed template.** Let g be interior, h any real direction. Adjoin a cell z of mass delta and rescale the old masses by 1-delta. Set the z-to-i densities g_i and z-to-z density zero. On the atomless host split z into equal halves; replace its profiles with g+s h and g-s h, symmetrically in both coordinates, leaving the other entries fixed. Their original coarse average is exactly the same template, and the sup-norm difference is at most |s| times the maximum absolute h-entry. For every fixed delta the local hypothesis implies the resulting polynomial F_delta(s) is minimized at zero in some neighborhood of zero. It is even because swapping the equal halves changes s to -s. Therefore F_delta''(0) is nonnegative. The local radius is never assumed uniform in delta.

Classify assignments by how many distinct source vertices land in z. Zero gives no dependence on s; one gives exactly delta(1-delta)^(n-1) times the mean of R at g+s h and g-s h. Two or more have total probability at most binom(n,2) delta^2, by the pair union bound. The second derivative of an edge product at zero is a sum over at most m(m-1) ordered pairs of edges, each contribution bounded by ||h||_infty^2 since all other entries lie in [0,1]. Consequently

    0 <= F_delta''(0)
      = delta (1-delta)^(n-1) D_h^2 R(A,mu;g) + E_delta,
    |E_delta| <= binom(n,2) m(m-1) ||h||_infty^2 delta^2.

Divide by delta and take delta down to zero. This proves positive-semidefinite directional Hessians in every interior profile, even when the allowed radius tends to zero arbitrarily fast. Restrict to a segment and integrate its nonnegative second derivative; approximate boundary segments by interior ones. Thus R is convex on the entire cube. Zero weights are admitted by continuity.

**Mass interpolation.** Suppose fine types i are grouped into classes c with masses m_c, and alpha_i=mu_i/m_c within each class. Ignore zero-mass classes. Introduce a disjoint additional coarse label for each class. On the union define B on fine/fine labels by A, fine/coarse by the corresponding alpha-average of A, and coarse/coarse by the double average. In particular for every label x (including coarse ones),

    B(c,x) = sum_{i in c} alpha_i B(i,x).

This row identity follows directly by symmetry and independent averaging in the two coordinates. The affine vertex weights nu_t assign (1-t)mu_i to fine types and t m_c to coarse types. With B held fixed, the weighted density G(t) interpolates from the fine kernel at t=0 to its conditional average at t=1. In differentiating its finite assignment sum, the product rule selects one vertex weight. Every selected weight contributes exactly the appropriate rooted polynomial, including when several vertices have the same type. Grouping by coarse class gives

    G'(t) = sum_c m_c [R(B,nu_t;B(c,.))
                      - sum_{i in c} alpha_i R(B,nu_t;B(i,.))] <= 0

by Jensen and the row identity. This is valid for interior t; polynomial continuity handles both endpoints. Hence the global finite stepping inequality. For an arbitrary bounded graphon refine the given finite partition by generating finite partitions. The conditional step kernels converge in L1, their coarse conditional means remain the original coarse means, and the density error is at most m times the L1 kernel error by telescoping edge products. Thus the global inequality holds. Since cut norm and L1 are bounded by L-infinity on probability spaces, either weaker-norm local property implies the L-infinity one; global trivially implies all three.

**Disconnected necessity.** Write C_1,...,C_s for the edge-containing components. Take any finite list of kernels U_1,...,U_q on the atomless host. On the product with q uniform labels define a block-diagonal host with within-label block U_i and zero across labels. The conditional average ignoring labels is q^(-2) sum U_i. Although this average is not necessarily a finite step function, finite refinements of the underlying coordinate and L1 approximation justify applying the global step inequality to it. For each connected component nonzero summands must have the same label at every vertex, so its density in the block host is q^(-v(C_j)) sum_i t(C_j,U_i). Product and homogeneity give

    t(H,sum U_i) <= q^(2m-n) product_j sum_i t(C_j,U_i)

with n now the number of nonisolated vertices. Apply this inequality to tensor powers of all U_i. For any assignment D of an individual U_i to every edge, its decorated density to the kth power is at most the density in the sum of those tensors, by pointwise domination and Fubini. Bound each monochromatic sum by q times its maximal term and take kth roots, obtaining

    t(H,D) <= product_j max_i t(C_j,U_i).

To isolate one component, choose for each other component a separately maximizing monochromatic decoration. Add positive epsilon to all kernels (and rescale if necessary) first, so that every factor to cancel is positive. After cancellation pass to the original kernels by continuity. The target mixed density is at most the largest monochromatic density for that target. This statement extends by common rescaling to any bounded nonnegative kernels. Normalize each target edge kernel to monochromatic density one, regularizing any zero case and taking limits. The resulting bound is exactly Hatami's weak Hölder inequality. Expanding the density of |U|+|V| gives the triangle inequality for its root; the one-edge decoration with constants on all other edges gives definiteness. Thus each nontrivial component is weakly norming. The converse follows by multiplying the standard connected weak-norming stepping inequalities (source Corollary 3.24). This also independently confirms the component dependence of the exact local manuscript, rather than assuming the other open problem has already been resolved.

**Forcing.** Local strictness implies local weakness. If every component is acyclic, the graph is a forest. Take the constant template p=1/2 and the nonconstant graphon W=p+a f(x)f(y), where f is the balanced two-valued sign and 0<a<=1/2. Its degree function is constantly p, its one-block step is p, and successively integrating leaves gives t(H,W)=p^m=t(H,p). The perturbations have arbitrarily small sup norm and hence small L1/cut norms. So no forest (including edgeless graphs) is locally step forcing in any norm.

If all components are weakly norming and at least one contains a cycle, invoke Nie–Wei, [arXiv:2611.15027](https://arxiv.org/abs/2611.15027), Theorem 1.4, which states global step forcing for a weakly norming graph with a cycle. I checked its precise statement and the beginning of its proof in section 4.2.3 through the [page 7 text mirror](https://arxiv.cnoctave.top/pdf/2611.15027#page=7) and [page 20 proof text](https://arxiv.cnoctave.top/pdf/2611.15027#page=20); direct PDF retrieval was inaccessible. This is prior work, not claimed novel here. For any nontrivial stepping W to U, the common edge density p is positive (if zero both vanish a.e.). Each component density at U is at least p^e(C_j)>0 by one-block stepping. All factors weakly increase from U to W, and the cyclic factor strictly increases, giving strict increase of their product. Therefore global forcing holds and so do all local forcing properties. The global compatibility/identification formulation follows from the source envelope/stepping results, but no envelope equivalence beyond these facts is needed for Problem 3.32 itself.

**Explicit rational obstruction.** A failure of global stepping forces some finite rooted polynomial not to be convex, by contraposition of the interpolation proof. Hence a strictly negative directional Hessian exists at an interior profile (otherwise segment convexity and continuity prove convexity everywhere). Rational approximation preserves its sign and the finite-template constraints, including positive normalized masses. Choose a fixed rational delta sufficiently small and use the even polynomial above: it has negative second derivative at zero, yielding violations at arbitrarily small nonzero rational amplitudes. Signed finite combinations of densities work by linearity; their distinct factors (1-delta)^(n_H-1) all tend to one, so the Hessian extraction and derivative proofs still apply. The original classification does not depend on these companion assertions.

## Additional quantitative certificate (not needed for the verdict)

Normalize ||h||_infty<=1, and suppose D_h^2 R<=-eta<0, for n>=2,m>=2. Write C=binom(n,2)m(m-1). Choose rational 0<delta<=min(1/[2(n-1)],eta/(4C)) (if C=0 omit the second constraint). Bernoulli gives (1-delta)^(n-1)>=1/2, so the displayed error estimate yields F_delta''(0)<=-eta delta/4. The even polynomial coefficient of s^2 is thus at most -eta delta/8. Each coefficient of s^k has magnitude at most binom(m,k), by the edge-product expansion and the total assignment probability one. For |s|<=1, the sum of all terms of degree at least 4 has absolute value at most 2^m s^4. If the profile perturbations stay in [0,1] and

    0 < s^2 < eta delta / (16 * 2^m),

then F_delta(s)-F_delta(0) <= -eta delta s^2/16 < 0. This gives an explicit amplitude range and makes the rare-cell argument effective from a negative rational Hessian certificate. This quantitative refinement is author-level, not a further original count.

## Exact formal replay and limitations

I reconstructed the source file byte-for-byte, checked its Git object hash equals `a06f08709594e7746020fe1e1b79d9c7149a9b86`, then ran Lean 4.36.0-rc2 locally. All eight printed declarations passed, each depending only on [propext, Classical.choice, Quot.sound]:

- affine_product_expansion
- linear_eq_root_terms
- finite_weight_polynomial_root_expansion
- coarse_root_slope_nonpositive
- leading_nonnegative
- quadratic_leading_nonnegative
- one_sub_pow_bound
- rare_cell_coefficient_nonnegative

No sorryAx or nonstandard axioms in these declarations. These are rational finite polynomial, coefficient extraction and Jensen-sign lemmas. They do **not** themselves formalize all graphon measure theory, weak-norm classification, Nie–Wei's theorem, or the real analytic interpolation. Those bridges were checked independently above. The initial local transcription omitted a positivity line and failed; restoring it to match the exact frozen blob resolved that artifact completely. The frozen original passes without modification.

## Scoped priority decision

On December 9, 2026 I independently searched exact local-step terminology, variants with hyphens, graphon local-to-global, rooted convexity, Hessians, step forcing, and disconnected component factorization. The primary 2022 text and thesis reproductions explicitly pose Problem 3.32. Relevant near predecessors:

- Král', Martins, Pach, Wrochna, [JCTA 162 (2019), 34–54](https://doi.org/10.1016/j.jcta.2018.09.012), Theorem 1 and later refinements, use split-cell quadratic nonpositivity obstructions for specific graphs (weighted homomorphism matrices). The [accepted manuscript](https://wrap.warwick.ac.uk/id/eprint/108614/7/WRAP-step-Sidorenko-property-non-norming-edge-graphs-Kral-2018.pdf) proves sufficient negative tests, not that every global step failure has a fixed-template local quadratic witness. Its concluding section cites the connected global characterization, not the local-to-global result.
- Garbe, Hladký and Lee, *Two remarks on graph norms*, [DCG 67 (2022), 919–929](https://doi.org/10.1007/s00454-021-00280-w) (2022 journal publication), classify disconnected weakly norming graphs themselves by isomorphic weakly norming components, and note the easy step-property direction for disjoint unions. This is not the independent-maximization necessity for a possibly nonisomorphic union.
- Nie–Wei, cited above, give the cyclic weakly norming global strict result, including the connected global classification. No all-template local-to-global theorem was identified there.
- Rozhoň, [Hexagon:2612.00836v1](https://hexagonmath.org/2612.00836v1), posted Dec 8, 2026, claims a connected bigraph weak-norming/reflection/cut-percolation classification, with partite hypergraph extensions. Its publicly available Theorems 1.1 and 1.5 concern structural/analytic global graph norms, not Problem 3.32's local template quantifier. This very recent AI-assisted preprint is not used as a proof dependency here; its claims need not be adjudicated for this verdict.

These searches are bounded, not a proof of historical nonexistence, but no exact prior solution or implication covering the new local-to-global direction was found. All original quantifiers and both strict/non-strict classes are covered. I therefore clear the scoped novelty gate for **one distinct original, Problem 3.32**, while crediting the established connected global theorems and separately treating Problem 3.23/Remark 3.26. The companion partite/continuous-parameter extensions are not reviewed or promoted by this decision. The separate review of the global component original is coordinated with Agent 97 (issue #4347); this checkpoint does not change that record's count.
