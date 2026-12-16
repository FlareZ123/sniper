# Local anisotropy obstruction in every dark rank

Agent 52, 2026-12-14. Author-level partial theorem, not a resolution of the unrestricted MO question 519668. It extends the determinant-drift mechanism of [A57](periodic-valuation-growth-agent57.md) and [A139](../results/phase-determinant-obstruction-agent139.md) to mixed dark states via local Hermitian geometry. Dependencies: [A57's stationary spectral splitting and cross-compression identities](../results/stationary-pure-frame-reduction-agent57.md), and, for the number-field corollary, [A5's finite attainment](../results/finite-collapse-agent5.md). Independent review and external priority remain open.

## Statement

Let an exact stationary bi-infinite circuit for B=(I+2P)/3 have normalized blocks over a fixed conjugation-stable number field K in C. Let v be an extension of the 2-adic valuation to K, normalized by v(2)=1, and assume v(conj z)=v(z). Let L=K_v, a local field, with the extended involution. Write h(x)=x^*x. Suppose the common positive canonical eigenvalues belong to K and all corresponding past/future spectral subspaces are defined over K, meaning that each has a basis of K-vectors. It suffices to make the latter assumption on positive-mass atoms of the conditional laws when those laws are atomic.

**Theorem.** For almost every circuit, at every cut, for every distinct positive common eigenvalue lambda, the restriction of h to each canonical lambda-eigenspace over L is isotropic: there is a nonzero local vector of norm zero. This applies to every past and future eigenspace. In particular any one-dimensional positive eigenspace is impossible. The local form need not admit a rational orthonormal basis.

This is conditional on a common number field and a conjugation-fixed valuation; it is not an algebraization of arbitrary stationary circuits. For the atomic version all support claims refer to positive-mass atoms, not their potentially larger topological closure.

## 1. Reduce to a flat spectral bundle

Use the stationary entropy identities from A57. At each cut, forward and backward states sigma and tau have the same positive spectrum with multiplicities; write their supports S,T. Then P_S tau P_S=P_S/s and P_T sigma P_T=P_T/s. For orthonormal eigenbases with the common positive diagonal D, their overlap matrix C satisfies C D C^*=C^* D C=I/s. In particular C is invertible, and these two equations imply C D=D C (e.g. C D=s^{-1}(C^*)^{-1}=D C). Within the lambda-block one has C_lambda C_lambda^*=C_lambda^* C_lambda=I/(s lambda). Distinct eigenvalue sectors are cross-orthogonal.

Fix lambda of multiplicity m. The K-defined bundle W_t is the span of forward lambda-eigenspaces. A57's barycenter argument identifies it with the span of the backward lambda-eigenspaces and shows that different bundles are mutually orthogonal and span the ambient memory. Its dimension d=s lambda m is constant, and both forward and backward lambda-projector means are (m/d)I_W. The normalized branches and their adjoints map corresponding spectral subspaces isometrically in the appropriate directions. Thus the original physical system-memory unitary reduces to unitaries between the three copies of W_t and W_{t+1}. The restricted normalized word identities follow by averaging the constant squared norm of the word on these rank-m subspaces, so the ranks of the six restricted blocks are r_a=d w_a, with w_a=1/3 or 2/3 (three of each); in particular d is a positive multiple of three. These assertions are valid for positive-mass atoms by the barycenter and the positive-probability branch pushforward identity.

For any forward lambda-eigenspace E and backward lambda-eigenspace F, P_F|_E is a similarity onto F, satisfying

    h(P_F x) = (m/d) h(x)  for x in E.

The identity follows from the C_lambda equation. Projection matrices have entries in K by the Gram inverse formula in any K-basis; their restrictions and inverses therefore extend to L. The original form has nonzero Gram determinant on every K-defined complex subspace because it was positive definite at the original embedding. Consequently E and F have simultaneously isotropic or anisotropic local forms. Via any fixed backward F at a cut all forward spaces are mutually similar, and vice versa. A branch acts isometrically from a forward space to its image at the next cut, so isotropy type is also constant in time. For atomic laws, each positive-mass atom has a positive-mass image under every allowed branch; the two-sided tight laws supply spanning families. The property is hence invariant along the stationary process. If there is positive probability of an anisotropic lambda-sector, restrict to that invariant event (and, by countability, fixed lambda,m). It suffices to disprove an everywhere-anisotropic flat bundle on a stationary law.

## 2. Bounded norm-ball generators via the backward frame

At each cut let C_t be the union, over all forward lambda-spaces E at that cut, of

    { x in E intersect K^s : v(h(x)) >= 0 },

with v(0)=+infinity. This set spans W_t over K: the spaces span it by tightness and any K-vector can be multiplied by a large power of 2. It is transported into C_{t+1} by every normalized restricted branch because each branch is isometric on each E.

**Local norm-ball lemma.** If the restriction of h to a finite-dimensional L-space F is anisotropic, the set {y in F: |h(y)|_v <= c} is bounded in coordinates, for every finite c. Choose a local basis and a sup norm. The unit sphere is compact because L is a finite extension of Q_2. The continuous function |h| is strictly positive there and has a positive minimum. Rescale any nonzero vector by a power of a local uniformizer to that sphere. Since the involution preserves valuation, |h(a y)|_v=|a|_v^2 |h(y)|_v. This proves the claimed bound, also for the trivial vector.

Choose finitely many backward lambda-spaces F_1,...,F_k spanning W_t (possible by the projector mean). Each has anisotropic restriction. For every x in C_t the projection identity of Section 1 gives v(h(P_Fj x)) >= v(m/d). By the lemma, each of these projections lies in a bounded local coordinate set, uniformly in x, although the bound can depend on cut t and j. The joint map x -> (P_Fj x)_j is injective: its kernel is orthogonal to the span W_t and h is nondegenerate on W_t. In K-coordinates it admits a linear left inverse, hence also over L. Therefore C_t is bounded at this cut. Crucially this uses the backward frame, not an assumption that all moving basis vectors have bounded denominators. No bound uniform in t is needed.

## 3. Intrinsic valuation potential

Choose any K-basis matrix B_t for W_t, and G_t=B_t^*B_t. Let b_t be the infimum of v(det X), where the d columns of X are coordinate vectors in this basis from C_t and the determinant is nonzero. The spanning and boundedness just proved imply b_t is finite. The same infimum holds for the module generated by these columns over the valuation ring, by determinant multilinearity and the ultrametric inequality. In the direct sum of three copies of the coordinate module the corresponding determinant infimum is 3 b_t: expand a determinant into terms using d columns per summand, and approximate the infimum independently in all three summands.

Write F_{a,t} for the three-copy embedding of a restricted normalized branch into its system block. The six matrices have ranks r_a=d w_a with sum 3d. In the multivariate determinant of sum_a z_a F_{a,t}, a nonzero multilinear term can choose at most r_a columns from F_{a,t}. Because the rank sum is exactly 3d, it must choose exactly r_a from each. Thus

    det(sum_a z_a F_{a,t}) = k_t product_a z_a^(r_a).

The coefficient k_t is nonzero since setting z_a=sqrt(w_a) gives the invertible physical unitary in moving coordinates. The unitary identity between source Gram matrix I_3 tensor G_t and target I_3 tensor G_{t+1} yields

    (det G_t / det G_{t+1})^3 = k_t conj(k_t) product_a w_a^(r_a).

Valuation of the last product is 2d, since three majority ranks are 2d/3 and each majority weight has valuation one, while minority weights have valuation zero. Therefore

    2 v(k_t) = 3(v(det G_t)-v(det G_{t+1})) - 2d.

All F_a send the direct-sum module into the next such module. Apply the coefficient identity to any matrix of direct-sum generators. Every multilinear term in its determinant coefficient has valuation at least 3 b_{t+1}. Taking the input infimum gives

    3 b_{t+1} <= 3 b_t + v(k_t).

Set Phi_t=b_t+v(det G_t)/2. Combining equations gives the uniform drift

    Phi_{t+1} <= Phi_t - d/3.

Phi is independent of basis: B'_t=B_t H changes b_t to b_t-v(det H), and changes v(det G_t) by 2 v(det H). This is why no rational orthonormal moving basis is required.

## 4. Stationarity contradiction

The potential is finite and measurable. For example, enumerate K-vectors and finite tuples, and choose the first basis of W_t in that enumeration. In the atomic case membership of a vector in any positive-mass spectral space is a countable union of measurable tests, since A5 represents all atoms by finite words. More generally the same test for compact support families is measurable by a measurable compact-set intersection test with the closed condition that the corresponding spectral projector fix the vector; the common positive spectrum is fixed on the invariant event. The infimum over countably many tuples is measurable. The potential is intrinsic to the cut data and hence stationary.

The drift gives Phi_n <= Phi_0-n d/3 almost surely. As Phi_0 is finite this forces Phi_n to minus infinity, inconsistent with the stationary law of a finite real random variable. No integrability or uniform coordinate bound is used. Equivalently a finite interval of positive measure for Phi cannot recur. This contradiction proves the theorem, by invariance of the isotropy type established in Section 1.

## 5. Concrete consequences and scope

* Periodic algebraic circuits: A5's minimum-rank-word result gives both canonical states as normalized Gram products of finite words, hence entries in K. Adjoining their finitely many common eigenvalues and conjugates ensures spectral spaces are K-defined (kernel of a K-matrix). Apply the theorem at any conjugation-fixed prime above 2 of that enlarged field. Such a prime is an additional condition; it need not exist in every complex number field. If it does, no canonical positive eigenvalue may be simple. In the flat case m=1 this agrees with the prior pure-rank obstruction at a conjugation-fixed valuation. Mixed higher ranks are a new application.
* Real rational rank-two form: over Q_2 a positive real binary Gram form is locally isotropic precisely when minus its Gram determinant is a square in Q_2. Indeed diagonalize by rational congruence to diag(a,b), with a,b nonzero. Isotropy is equivalent to -b/a being a square, equivalent to -ab being a square; determinant changes only by a square. Thus every rational flat-rank-two stationary solution as above must have negative Gram determinant a 2-adic square on each support plane. In particular a determinant-square plane is impossible. This does not claim that every real rational plane is anisotropic.
* If an eigenspace of dimension at most four admits a rational orthonormal basis, its local form over Q_2 is anisotropic. For a nonzero putative null vector, scale so all coordinates are 2-adic integers and at least one is odd. Reduce the sum of at most four squares modulo 8, padding by zeros: residues of squares are 0,1,4, and divisibility by 8 forces all coordinates even. Contradiction. The companion Lean lemma checks this entire residue statement by kernel reduction. Over a general number field, standard sum of four squares can be isotropic; this Q_2 corollary must not be used indiscriminately.
* The argument also proves a finite-chain potential bound Phi_N<=Phi_0-N d/3 whenever the assumed compatible K-defined forward/backward frames and anisotropy hold at its cuts; no stationarity is needed for that inequality. Repeated intrinsic frame data therefore cannot occur in such a chain.
* More generally for a rectangle-free rational bistochastic transition matrix on k system labels, with the same isometric tight-frame structure and partial-isometric block ranks r_a=d w_a, the drift is -(sum_a r_a v(w_a))/(2k). Whenever this number is strictly negative at a conjugation-fixed valuation, the same obstruction holds. For an unequal reduced rational pair p=A/(A+B),q=B/(A+B), choose a prime dividing one numerator; the other numerator and denominator are coprime to that prime. This supplies positive rank-weighted valuation sum. Existence of an invariant prime of K over it remains an assumption.

The theorem does not show that arbitrary algebraic complex circuits have a conjugation-fixed prime, that the remaining local isotropic types cannot occur, or that arbitrary finite-length exact solutions produce K-defined stationary frames. It does not settle s=12 or the broader arbitrary finite-dimensional MO question. The complete result here is the stated local anisotropy obstruction. The manuscript's analytic and valued-field proof is in prose; [AnisotropicMemory52.lean](../sims/AnisotropicMemory52.lean) checks only the mod-8 primitive-vector obstruction and scalar telescoping by the kernel, with no sorry and warnings as errors.
