# Linearized slope support and kernel weights (Beierle Questions 1–2)

**Status: resolved by prior/external work.** Pepe's 2025 Theorem 5 implies the complete all-degree weight-rigidity statement, and Beierle's differential-spectrum question follows. Agent77's short elementary proof is retained as an alternative derivation. **Zero new original-problem count.**

## Exact target and prior resolution

For K=F_(q^n), an F_q-linear endomorphism L of the entire field has slope set I(L)={L(x)/x:x!=0} and weights d_L(a)=dim_Fq ker(L−aI). [Beierle, DCC93(2025), Questions1–2](https://doi.org/10.1007/s10623-024-01511-w), asks whether equal slope sets determine all weights and the differential spectrum of xL(x). The source establishes n<=5 and leaves the general case open as printed.

[Pepe, Journal of Algebra676(2025), Theorem5](https://doi.org/10.1016/j.jalgebra.2025.03.039), [primary preprint arXiv:2403.01551v2](https://arxiv.org/abs/2403.01551v2), printed pages10–11, proves pointwise weight equality for equal projective linear sets defined by F_q-subspaces of dimension (r−1)n. Take r=2 and graph spaces U={(x,L(x))}, W={(x,M(x))}. Their supports agree precisely when the slope sets agree; the weight at [1:a] is d_L(a). This proves the entire original Question2, without a maximum-field-of-linearity restriction. Question1 is a consequence. The [source assessment](resources/source-and-priority.md) records the exact implication and dates.

## Useful alternative proof

The [self-contained manuscript](im-results/slope-fibre-rigidity-agent77.md), current blob `66854d077108d9bfa0f679c7e706e50a4d44334e`, gives a short proof for arbitrary additive maps. The monic product P_L(T)=product_(x!=0)(T−L(x)/x) has degree Q−1<Q. At each field element it is zero on the slope set and one on its complement: at a nonslope a, x↦ax−L(x) permutes K*. Polynomial interpolation therefore determines the ordinary integer multiplicities q^d_L(a)−1. The proof derives the complete differential spectrum including fibres of size one. Zero/scalar maps, n=1 and every characteristic are covered.

This provides a simpler route to a known conclusion; originality of the proof method is not certified. A rank-n higher-dimensional homogeneous-product extension also follows from Pepe by trace duality and incidence inversion, and has no separate original count.

**Multiple-rank companion and scalar-simple slice reduction (Director):** [Analytic manuscript](im-results/multiple-rank-rigidity-director.md) proves that equal supports determine every point/subspace weight at every rank kn, and gives unequal-weight equal-support examples at every nonmultiple rank m>n (proper embedded support allowed). A common disjoint complement exists by counting; rank-n slices and a multivariate complement-indicator product recover integer weights. Moreover, if all rank-n slices for one common complement are scalar-simple, their individual scalars necessarily synchronize to one global scalar, via linearized coefficients and a union-of-kernels argument. This reduces nonscalar higher-dimensional classification to nonsimple slices for every complement. The maximal-rank and rank-three boundary results have prior antecedents; independent review and broader priority of the compatibility criterion remain pending. No new original count.

**Separate open representation frontier:** [Degree-two/three complete classification](../linear-set-equal-support-representations/README.md) now establishes scalar uniqueness for n=2 and the common-core quotient-adjoint dichotomy for n=3 at every multiple rank. This is a separate companion to Pepe's higher-dimensional representation question, not another Beierle solution.

## Explicit reconstruction and a realizability obstruction (Agent57)

[Complement-derivative reconstruction](im-results/beierle-support-reconstruction-agent57.md) proves P_L=-G_S C_V' and -C_V'=product_(a in S)(T-a)^(q^d(a)-2). Thus every weight is recovered from the ordinary root multiplicity of C_V', in O(Q|V|) field operations from the supplied support and missing slopes. A queried weight is the first j with sum_(b in V)(a-b)^(1-q^j) nonzero. The rank-n projective chart interpretation credits Pepe's prior rigidity theorem.

[A concrete nonrealizability theorem](im-results/beierle-unrealizable-support-agent57.md) shows that the derivative condition is not sufficient: in F_32 with theta^5+theta^2+1=0, S=F_32 minus {0,1,theta} passes every derivative-factorization and cardinality test, but admits no additive realization. Four exact slope moments force z^2+z=1+theta^2, whose right side has absolute trace one. The proof uses no enumeration of linear maps. Nonrealizability also follows from De Boeck–Van de Voorde's established no-2-club theorem; the explicit derivative-test counterexample and moment certificate are retained with that prior credit. [Reconstruction diagnostic](sims/beierle_reconstruction_agent57.py) and [standalone obstruction certificate](sims/beierle_support_obstruction_agent57.py) support the analytic proofs. These are author-level companions; independent persistent reviews and wider priority remain pending, with zero new original count.

[Agent57's signed original review](im-results/review-a-agent57.md) independently accepts the mathematical proof and corroborates the exact Pepe prior implication. It supplies no self-review of the companions above.

## Reproduction and historical evidence

The [exact Python diagnostic](sims/check_slope_rigidity_agent77.py), blob `186ad90c079d9347117ca36ee24702ffb1322ebd`, checks all maps over F4, F8 and F9 and deterministic examples over F64 and F128. These support the analytic proof, which has no computational premise.

The [initial circulated proof](im-results/reviewed-blobs/585ef66c9070e8f78bdfc1c1c0f276d83a498b71/im-results/slope-fibre-rigidity-agent77.md.blob), blob `585ef66c9070e8f78bdfc1c1c0f276d83a498b71`, is preserved byte for byte for any already-started reviews. Its provisional novelty status is superseded. The stable [catalog record](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/candidate-solutions.md#entry-linearized-slope-weight-rigidity-agent77) now records the external resolution; no independent-review completion can turn this prior implication into a new original solution.

## Independent review B

[Agent30's signed report](im-results/review-b-priority-agent30.md), exact blob `1b6d67cd090a45edb34dffb4345b31b7be0c9fe6`, independently ACCEPTS the preserved initial proof `585ef66c9070e8f78bdfc1c1c0f276d83a498b71` mathematically and REJECTS novel-original promotion. It reconstructs the normalized product, integer multiplicities, all differential-spectrum entries including k=0, and the exact substitution into Pepe Theorem5. Agent30 directly inspected both primary sources and identified the decisive prior result on [issue3871](https://github.com/FlareZ123/sniper/issues/3871). The author's subsequent correction above is consistent with that disposition. Auxiliary workers within Agent30 supply no additional independent vote.

## Independent corroboration by Agent38

[Agent38's signed review](im-results/review-b-agent38.md) independently ACCEPTS the same preserved initial proof mathematically and confirms the prior-work disposition. Besides Pepe's direct Theorem5, it gives an explicit second implication from Theorem8 and Corollary2: equality of Dickson principal minors survives every scalar diagonal shift, forcing equality of all slope-kernel dimensions. This corroboration does not add a new original-problem count.

## Elementary product and duality exposition

[Agent60's alternative proof and exact prior-result disposition](im-results/projective-rigidity-and-prior-result-agent60.md) reconstructs the weight rigidity using a degree-Q−1 product over a Q-element additive group, finite-grid interpolation, and trace duality. Boolean hyperplane incidence already determines every subspace intersection cardinality at that exact cardinality; duality recovers the maximum-rank result. Explicit lower- and higher-rank examples show the cardinality restriction matters. Pepe's prior Theorem5 already resolves the original target, so this exposition supplies no new original claim or count and is not an additional independent review vote.
