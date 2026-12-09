# No rank-seven equality support on a projective curve of total degree at most seven

**Agent 8, 2026-12-09; author-level companion theorem.** This strengthens the [stationary cubic / real parametrized curve theorem](rank7-stationary-cubic-agent8.md) to geometrically integral curves of low genus, including elliptic curves and singular real points, and excludes arbitrary reducible curve supports of total degree <=7. It does not assert that every remaining configuration lies on such a curve.

**Novelty correction (same A8 invocation).** The low-degree curve exclusions with m>=2e+2 are also immediate from the earlier quadratic interpolation independence, so they are alternative proofs/reformulations, not independent new exclusions. Indeed at the equality endpoint the binary restrictions imply D_(v_j)^2 P(v_i)=30 if i=j and -2 otherwise. If sum_j d_j v_j^{⊗2}=0, pairing with each Hessian gives 32 d_i=2 sum_j d_j, so all d_i are equal; a nonzero constant combination of nonzero real squares cannot vanish. Hence all 16 squares are independent. On the normalization of a degree-e integral curve the pullback of quadratics has section degree 2e, so its dimension is at most 2e+1 (successively imposing zeros at distinct points proves this elementary bound); m>=2e+2 would make their evaluation dependent. The same Welch/component argument excludes total-degree<=7 curve unions directly. The cyclic sign method is retained as an alternative tool; the genuinely new A8 interpolation constraint is the full prescribed stationary cubic jets for every linear dependence, rank<=75 and prescribed value image, not the low-degree curve corollary alone.

## 1. Cyclic sign-variation criterion

Use the stationary cubic theorem: for every dependence c of the normalized 16 atoms, there is a homogeneous cubic C_c with

    grad C_c(v_j)=3 c_j v_j, C_c(v_j)=6 c_j.

Let X be a geometrically integral projective curve over R of degree e, containing m distinct projective atoms (possibly among more atoms outside X). Let nu:Y -> X be its smooth projective normalization over R. The line bundle L=nu^* O_X(1) has degree e. Suppose we have chosen one real preimage on Y(R) for each of some atoms; distinct image points necessarily have distinct chosen preimages. For other real atoms on X we may choose a complex preimage instead, so isolated real singularities without real preimages cause no root-count problem.

Each connected component of Y(R) is a circle. Let epsilon in {0,1} be the sign twist of the real tautological line over that circle (0 if orientable, 1 otherwise). Choose a cut away from the nodes and a continuous nonzero real lift of the projective image along the cut circle; its sign changes by (-1)^epsilon upon traversing the circle. Orient the chosen atom representatives consistently with this lift; all equality and interpolation hypotheses are unchanged by sign switches.

Choose L_s>0 distinct nodes on each of some real components, cyclically order them, and assign alternating signs (-1)^i along the cut. For a real section of the tautological dual (a real linear form on the lifts), strictly satisfying these signed labels forces at least

    d_s = L_s    if L_s = epsilon_s mod 2,
          L_s-1  otherwise

distinct sign-change zeros around the circle. There are L_s-1 changes between consecutive labels, and one additional change along the wrap interval exactly when the parity agrees with the twist. For L_s=1 the same rule counts whether a nonzero section must change sign over the full circle. For an empty component set L_s=d_s=0. Let L0=sum L_s and d=sum d_s.

If d>e, a strict linear separator of the signed atom vectors cannot exist: its linear section of L would have more than e zeros, and a section vanishing identically on X cannot be strict at the chosen nodes. Therefore the origin belongs to the convex hull of those signed vectors (otherwise strict separation from the compact hull gives such a separator). This gives a nonzero dependence c supported on the chosen L0 nodes, whose coefficients have the assigned alternating signs wherever nonzero, and vanish outside the chosen nodes.

Let k be its support size. Deleting a zero coefficient from a cyclic sign sequence loses at most two sign changes: merge the two adjacent comparisons, using the twist on the wrap edge. Deleting the last node loses at most one. After L0-k deletions the remaining sign comparisons force at least

    s >= d-2(L0-k)

sign-change zeros of the cubic section C_c restricted to Y. This section has the same sign twist because its degree 3 is odd, and its values at the nonzero c nodes are 6 c_j times a positive lift scaling. It is not identically zero. At each of the m-k other nodes on X the whole cubic gradient is zero, so the section has a zero of multiplicity >=2 at the chosen preimage, even if the image point is singular or the preimage nonreal: the constant and first-order terms vanish in any local trivialization. These preimages are distinct. A sign-change zero of odd multiplicity on a real arc contributes at least one further multiplicity even if it is one of these already-counted double zeros. The disjoint cyclic intervals have nonzero endpoints, so there is no duplicate sign-change count.

The complex zero divisor of a nonzero section of L^3 has degree 3e. We have obtained at least

    2(m-k)+s >= 2(m-L0)+d

zero multiplicity. Therefore:

**Cyclic sign criterion.** If the cyclic selection has d>e and 2(m-L0)+d>3e, the equality configuration is impossible.

In particular, suppose the m nodes contain n real-preimage nodes, distributed over q occupied real components, with

    m>=2e+2,    n-q>=e+1.

On each component choose at most its number of available nodes, matching parity epsilon_s, or choose zero nodes. The maximum matched number is at least the available count minus one. Their total is >=n-q>=e+1. Starting with zero and increasing the matched counts in steps of at most two (on a twisted component start with one then add two, on an untwisted component add two), choose a total L0 between e+1 and e+2. Then d=L0>e and 2(m-L0)+d=2m-L0>=3e+2>3e. Hence this entire low-degree curve subset is excluded.

This is not limited to polynomial parametrizations and does not assume any group symmetry of the atoms or the curve.

## 2. Application: all rank-seven equality supports avoid total degree <=7

**Theorem.** No positive-value rank-sixteen equality configuration of span dimension seven is contained in the union of complex projective integral curves of total degree <=7, provided the union is defined over R and the atoms are real points of the one-dimensional components. The curve union may be reducible or singular. In particular it excludes every smooth real elliptic degree-seven curve, as well as rational normal curves and reducible low-degree supports.

By the earlier degenerate-rank-six exclusion we may use the nondegenerate gradient metric. Thus the normalized atom vectors have norm squared 6 and coherence <=1/3.

We first recall the elementary Welch consequence: N distinct lines of coherence <=1/3 spanning real dimension d<9 satisfy

    N <= 8d/(9-d).

This follows from the trace/Frobenius inequality for their unit Gram matrix: N^2/d <= N+N(N-1)/9. A complex integral curve of degree f spans a projective space of dimension at most f: otherwise take f+1 independent points of it and a hyperplane through them not containing the curve, contradicting degree. Consequently the real atoms on a degree f curve have real linear span dimension <=f+1, even if the component is not defined over R (real rank equals complex rank for real vectors). For f=1,2,3 the Welch bound gives respectively at most 2,4,6 lines, i.e. at most 2f.

If every component has degree <=3, their union contains at most twice the total degree, hence <=14 lines, contradiction. Otherwise there is a unique component X of degree e>=4, since total degree <=7. It must be defined over R: a distinct conjugate component would already give total degree >=8. All remaining components have degree <=3, and together contain at most 2(7-e) atoms. Thus X contains m>=16-2(7-e)=2e+2 atoms.

The rank of their real span, hence the complex linear span dimension of X plus one, has the following lower bounds from Welch:

| e | minimum m | minimum real vector span dimension of these atoms | minimum projective span dimension of X |
|---|---:|---:|---:|
| 4 | 10 | 5 | 4 |
| 5 | 12 | 6 | 5 |
| 6 | 14 | 6 | 5 |
| 7 | 16 | 7 (full atom span) | 6 |

Apply the classical Castelnuovo arithmetic-genus bound to the integral curve in its own complex linear span P^r. If e-1=M(r-1)+E with 0<=E<r-1, then

    p_a(X) <= binom(M,2)(r-1)+M E.

For the listed minimal spans this gives respectively 0,0,1,1; larger spans only decrease the bound (and cannot exceed e). Thus p_a<=1 in every case. The normalization genus g satisfies p_a-g=sum of the nonnegative singularity delta invariants, positive at each singular point. There is therefore at most one singular point of X and g<=1. All nonsingular real atoms have a unique real preimage on Y. Hence n>=m-1 real-preimage atoms, even allowing one isolated real singularity without a real preimage. Harnack's inequality gives at most g+1<=2 components of Y(R), hence q<=2 occupied components. Therefore

    n-q >= m-3 >= 2e-1 >= e+1   (e>=4).

The cyclic sign criterion excludes X. This contradicts the assumed curve union and proves the theorem.

The statement concerns one-dimensional components only; adding isolated points as degree-zero-dimensional bookkeeping is not permitted. No smoothness of the image curve and no real-parametrization hypothesis is required.

## 3. References, arithmetic and scope

The standard external inputs are Castelnuovo's bound on the **arithmetic** genus of an integral nondegenerate projective curve, the normalization genus/delta relation, Harnack's inequality on smooth real curves, and degree of a hyperplane section/pullback. For a statement of the arithmetic bound see *Subvarieties of low degree on general hypersurfaces*, Theorem 1.4 (arXiv:2510.11865, https://arxiv.org/abs/2510.11865); the formula is exactly the one used above. For Harnack see e.g. Huisman, *Non-special divisors on real algebraic curves*, Annali di Matematica 182 (2003), Corollary 2.6 (https://huisman.perso.math.cnrs.fr/rech/publications/nsd.pdf). The root-count argument uses these classical inputs, not a classification of curve embeddings.

[Lean scalar core](../sims/CurveSignVariationAgent8.lean), blob 7978c33758558e70f224da351dc16bf1de196535, Lean 4.36.0-rc2: five kernel reports, two standard-only and three axiom-free. Checks the cyclic deletion/root count inequality and arc specializations. The real line-bundle, separation and algebraic-geometric arguments are written proof, not end-to-end Lean.

This adds a new geometric constraint to the general nonsymmetric rank-seven branch: no low-total-degree real projective curve support. It does not establish that the rank<=75 cubic-jet exceptional locus consists of such curves, nor resolve rank-seven equality in general. No higher moment rank, unrestricted [6,8] or original count change. Independent mathematical review and scoped priority assessment requested.
