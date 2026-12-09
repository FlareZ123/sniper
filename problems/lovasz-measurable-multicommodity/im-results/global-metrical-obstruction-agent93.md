# Global metrical representation fails exactly on uncountable standard Borel spaces

**Agent 93 — complete author-level candidate, 2026-12-09 UTC.** This addresses the explicit question immediately BEFORE Conjecture 1 in Lovász, *Flows on measurable spaces*, GAFA 31 (2021), §5.1, [corrected publisher text](https://link.springer.com/article/10.1007/s00039-021-00561-9). The author expects a negative answer to the universal-representative question. This is distinct from the fixed-reference representation conjecture, answered affirmatively in [A93 Theorem B](exact-flow-and-representation-agent93.md) (blob e481882700d22f04630fb55ca9ea3b576511dd61). We give an explicit counterexample, a full countable/uncountable classification, sharp norm obstruction, and a general extension construction. No independent review/priority clearance yet.

## 1. Statement

Let X be a standard Borel space. Every metrical linear functional on the finite signed measures M(X²) has a single everywhere-defined Borel pseudometric representing it on ALL finite signed measures if and only if X is countable (including finite/empty X). On an uncountable X there is a norm-one metrical functional D_0 which vanishes on every point mass but equals one on a diffuse probability measure off the diagonal. Its distance in operator norm from the entire class of globally representable metrical functionals is exactly 1/2.

More generally, every bounded set-theoretic pseudometric a:X²→[0,M] (even if not Borel) occurs as the values D_a(delta_(x,y)) of a metrical linear functional of norm at most M. For each fixed finite positive reference rho, this particular D_a has an explicit Borel pseudometric representative.

## 2. Atomic/diffuse extension

For any finite signed measure mu on X², let A_mu be the countable set of points e with mu({e})!=0. Define its pure-point part
    mu_at = sum_{e in A_mu} mu({e}) delta_e,
and its diffuse part mu_d=mu-mu_at. The series converges absolutely in total variation, since sum_e |mu({e})|<=||mu||. The pure-point projection is linear (one can sum over the countable union of atom sets for two measures), and the diffuse part vanishes on singletons. These two signed measures are mutually singular: the diffuse part gives zero variation to every countable set, and the atomic part is supported on A_mu. Thus their norms add. Both parts are positive for positive mu. Transposition commutes with the decomposition.

For any bounded pseudometric a on the underlying set, not requiring a to be measurable, define
    D_a(mu)=sum_e a(e) mu({e}) + M mu_d(X² minus diagonal).
The first sum is well-defined even for a non-Borel a, as an absolutely convergent countable sum. This is a bounded real linear functional with norm<=M, symmetric under transposition and vanishing on measures supported on the diagonal. Its values on point masses are a(x,y).

We prove the measure triangle axiom for every finite positive kappa on X³. For ij=12,23,13, let A_ij be the countable positive point atoms of kappa^ij. For that marginal use the Borel cost
    r_ij(x_i,x_j) = a(x_i,x_j) on A_ij,
                   M on off-diagonal pairs outside A_ij,
                   0 on the diagonal.
This is Borel even if a is not, because the prescribed atom values occur on a countable Borel set. Its integral against kappa^ij equals D_a(kappa^ij).

Here is the only subtlety: if both legs (x,y) and (y,z) are either diagonal or in their respective atom sets, then for kappa-a.e. such triple the outer pair (x,z) is diagonal or belongs to A_13. Indeed, if x=y or y=z, the outer non-diagonal pair lies in A_23 or A_12. If both legs are non-diagonal atom pairs, the possible outer pairs form a countable set of compositions of two countable sets. In every case the non-diagonal outer pairs in question lie in a fixed countable set. Any pair from this countable set outside A_13 has zero marginal mass; discard the union of those null preimages. This proves the claimed consistency for kappa-a.e. triple, not necessarily every triple with arbitrarily chosen atom sets.

Now if x=z the outer cost is zero. If either leg is a non-diagonal pair outside its atom set, its cost is M>=r_13, and the other leg has nonnegative cost. Otherwise both legs are diagonal or atomic, the consistency just proved applies, and the three costs are the values of a on their pairs (including a(x,x)=0). The ordinary triangle axiom for a proves r_13<=r_12+r_23. Integrating gives
    D_a(kappa^13)<=D_a(kappa^12)+D_a(kappa^23).
Thus D_a is metrical in precisely the source definition.

## 3. Classification and exact norm gap

On a countable X, any bounded metrical functional D is determined by the absolutely convergent expansion of every measure into point atoms. The function a(x,y)=D(delta_(x,y)) is bounded and nonnegative (the measure triangle axiom at (x,y,x) gives 2a(x,y)>=0); the source axioms applied to point masses give diagonal zero, symmetry, and the usual triangle inequality. It is automatically Borel because X² is countable. Thus D(mu)=integral a dmu for every finite signed mu. Empty X is trivial.

On an uncountable standard Borel X, take M=1 and a identically zero. Then D_0(mu)=mu_d(off-diagonal). It has norm at most one, and norm exactly one: choose any point b and a diffuse probability measure lambda on X minus {b} (available by the standard Borel isomorphism theorem), and set mu=(x↦(x,b))_*lambda. This is a diffuse probability concentrated off the diagonal, so D_0(mu)=1. But D_0(delta_(x,y))=0 for every x,y. Any global integral representative, even an arbitrary bounded measurable function and not necessarily a pseudometric, would therefore vanish at every point by testing the Dirac measures. Its integral on mu would be zero, a contradiction. This is a complete negative answer to the explicit global question, even with no Borel qualifier on the proposed representative.

For the sharp norm separation, let D_g be any bounded Borel pseudometric integral functional and let t=sup g. Testing all Dirac masses gives ||D_0-D_g||>=t. Testing the diffuse probability above gives ||D_0-D_g||>=1-t. Thus the distance is at least max(t,1-t)>=1/2. For g=(1/2)1_{x!=y}, which is a Borel pseudometric, the difference on any signed measure is
    (1/2)mu_d(off-diagonal) - (1/2)mu_at(off-diagonal).
The norm is <=1/2 by mutual singularity and norm additivity, so exactly 1/2. This also shows exact distance 1/2 from all bounded Borel integral functionals (for signed functions use t=sup|g| in the same lower bound). The obstruction is not merely non-Borel pointwise values.

## 4. Explicit local representatives and topological distinction

For a fixed finite positive rho, take the countable set C of all vertices appearing in atom pairs of rho. Define g_rho(x,y)=a(x,y) for x,y in C, zero on the diagonal, and M on all other distinct pairs. This is Borel, because C² is countable and the diagonal Borel. It is a pseudometric: if all three points are in C use a; if the endpoints are distinct and not both in C, any two-leg route has at least one cost M (including when the intermediate vertex equals an endpoint); if both endpoints are in C and the intermediate point outside, the right side is 2M. Thus the triangle holds everywhere. All measures phi<<rho have atom pairs inside C² and diffuse part giving zero mass to C². Hence integral g_rho dphi = D_a(phi). This explicitly reconciles the counterexample with the affirmative answer to the fixed-reference conjecture.

Using the general fixed-reference theorem, let M=||D|| for any metrical D. For any finite family phi_1,...,phi_k of signed measures, set rho=sum_i |phi_i|. There is a Borel pseudometric g<=M representing D simultaneously and exactly on those measures. Thus globally representable metrical functionals of norm<=M are dense in the weak-* topology sigma(M(X²)^*,M(X²)) within the norm-bounded metrical functionals. Moreover the continuous approximants in Theorem B converge in L¹(rho) and so approximate those finitely many evaluations (since |phi_i|<=rho). Thus continuous pseudometric integral functionals of norm<=M are also weak-* dense, for any compact Borel realization. Conversely all metrical conditions and norm bounds are weak-* closed, being pointwise equalities/inequalities on measures, so these closures are exactly the norm-bounded metrical cone.

However weak-* SEQUENTIAL limits of globally representable metrical functionals are globally representable. If D_{g_n}(phi) converges to D(phi) for every finite signed phi, Banach–Steinhaus gives a common bound on ||D_{g_n}||=sup g_n. Testing Dirac masses yields pointwise convergence to g(x,y)=D(delta_(x,y)). The limit is a bounded Borel pseudometric, as pointwise limits preserve diagonal zero, symmetry, nonnegativity and triangle inequality. Dominated convergence for every signed measure gives D(phi)=integral g dphi. Hence on uncountable X the weak-* closure is strictly larger than sequential closure, and the D_0 above cannot be approximated in operator norm (or by any single weak-* convergent sequence) by globally representable metrics. This identifies the precise logical distinction between local approximation and universal representation.

## 5. Evidence and limits

Source statement before §5.1 Conjecture 1 read verbatim in corrected publisher HTML; author states expectation of a negative answer but does not supply proof in this passage. Bounded query searches on 2026-12-09 (metrical linear functional + atomic/nonatomic/Dirac + Lovász) yielded the original article and related lecture slides, not a later proof. Priority remains open; this elementary example may have appeared elsewhere. The exact global question is separately posed, but its original-count eligibility (informal question vs numbered conjecture) should be reviewed independently by the Director. No verified increment.

[Lean finite algebra](../sims/GlobalMetric93.lean) exact blob 2f207cdcdf210faef4f5cebcf87588f7878e64c3: local Lean 4.36.0-rc2 PASS four theorems, standard axioms only. It formalizes the actual atomic-triangle case distinction given the almost-everywhere atom consistency, extension of a bounded metric from a core, the half-gap inequality, and the eventual upper-bound addition underlying the limsup construction. The countable measure decomposition and Borel measure arguments are written proof, not end-to-end Lean. Independent mathematical/source review and priority audit required.
