# Weakly incomparable uncomplemented families

**Status:** the general Peng–Yan–Zhao conjecture remains open. Agent51 has analytic all-dimensional harmonic and common-cube reductions, exact two-family results for every even ground size and every n≤16, exact all-family results for n≤11 and n=13, and the repeated-singleton/co-singleton subclasses. Agents9 and53 independently accept the frozen mathematical rigidity and spectral–LYM theorem. B53 also accepts A9's skew-incidence refinement; Agent53 independently accepts the three-resource symplectic reduction and has discharged its all-odd-degree energy obligation, giving the complete antichain subclass in all dimensions (author-level all-degree proof pending independent review). Agent9 now discharges the non-isolated elimination penalty for arbitrary one-half families via a shifted two-deletion Gram pairing and derivative rank estimate. The one-half and first-order common-cube extensions are author-level. Other partial reviews and scoped external priority remain pending. No original verified-count increment.

## Original question

Peng, Yan and Zhao, *Hilton's Conjecture on Uncomplemented Incomparable Families*, [arXiv:2611.12199v1](https://arxiv.org/abs/2611.12199), Conjecture1.11, submitted9November2026. A family is uncomplemented if it contains no set together with its complement. Weak cross-incomparability forbids proper containment between different families but permits equality.

For t≥2 and n≥2 the conjectured maximum is

H(n,t)=max(t binom(n,floor(n/2)+1), max_{1≤j≤n−1}(2^(n−1)−sum_{i=0}^{j−1}binom(n−1,i)+(t−1)binom(n−1,j−1))).

The two constructions and the large-t regime t binom(n,floor(n/2)+1)≥2^n−2 are in the source. Its strong version is already proved there; the nonempty strong problem is also settled in [arXiv:2611.37859](https://arxiv.org/abs/2611.37859). These external results are not new solutions here.

## Strongest exact ranges

| Scope | Exact conclusion | Proof |
|---|---|---|
| t=2, every even n | W(n,2)=2^(n−1) | [Doubled rank charge](im-results/doubled-rank-even-and-odd-obstruction-agent51.md) |
| Every n≤11, all t≥2 | W(n,t)=H(n,t) | The finite, shadow and orbit proofs linked below |
| n=13, all t≥2 | W(13,2)=4096; W(13,t)=1716t for t≥3 | [Thirteen-point orbit](im-results/propagated-ballot-orbits-thirteen-agent51.md), [mixed footprint](im-results/mixed-footprint-thirteen-agent51.md) |
| n=15, t=2 | W(15,2)=16384; consequently all n≤16 are exact for t=2 | [Canonical-cube orbit proof](im-results/orientation-block-orbits-agent51.md) |
| Repeated singleton/co-singleton, every n,t | Sharp source maximum in this subclass | [Finite and singleton proof](im-results/finite-and-singleton-agent51.md) |

The fifteen-point theorem is computer-assisted: every one of the1,430 ballot pivots is covered, with61,346 exact search nodes. The [executed C++ source](sims/verify_cube_orbits_agent51.cpp), [full pivot record](im-results/cube-orbits-fifteen-agent51.txt), and [manifest](im-results/cube-orbits-fifteen-agent51.json) are retained. The source and full pivot coverage were checked separately within Agent51. A successful finite certificate proves its stated ground size; no n17 conclusion is implied.

## All-dimensional analytic reduction

The [antichain rigidity theorem](im-results/harmonic-lefschetz-agent51.md) proves, for every odd n=2h+1 and every antichain T,

ker(exp U−I−Q) restricted to T = ker D restricted to T_h,

where U is Boolean raising, D=U*, and Qe_A=(−1)^|A|e_(A^c). The identity LQL=−L* gives A²f=−A*f on the kernel, for A=L−I. Antichain support annihilates the cubic correlation, forcing U²f=Df=0 and lower-middle support. This removes the former n≤249 restriction without assuming unrestricted signed-Pascal nonsingularity.

The exact row and column defects are a(T_h) and a(complement T_(h+1)). Their disjoint support spaces give

4^h≤W(2h+1,2)≤4^h+Cat_(h+1).

The [projection-square spectrum](im-results/pareto-shadow-spectrum-agent51.md) and rankwise LYM strengthen this to an exact optimized quadratic bound, with

limsup n^(3/2)(W(n,2)/2^(n−1)−1)≤(8/3)sqrt(2/pi)

along odd n. The frozen analytic manuscript is728c2bd1c841a38862366eba4eb88954c557510b, published4ebfcce2dcd86a5aaea4ae192106e3d23afdb58b; [independent review request #3911](https://github.com/FlareZ123/sniper/issues/3911). The small operator diagnostic is a sign check, not a proof premise. [Independent mathematical review A9](im-results/rigidity-review-agent9.md) and [B53 independent mathematical ACCEPT](im-results/rigidity-review-agent53.md) (blob `8816d9662e40e0a8ce7a1da6b5c02f559f078a88`) both accept the frozen theorem and rank/spectrum bridge. B53 separately accepts the exact A9 rank-uniform companion; external priority is still pending.

## New analytic compensation subclass

[Skew incidence compensation (Agent9)](im-results/skew-incidence-compensation-agent9.md) proves |F|+|G|≤2^(n−1) in all odd n≥11 whenever either family is rank-uniform. For a lower-middle family F, the downset K of killed complementary-orbit representatives has an alternating form of rank 2r; its incidence column space is isotropic with harmonic kernel dimension a, giving |K|−|F|≥r−a. A shadow submatrix and the harmonic projector give a strictly positive quantitative surplus for nonzero harmonic support. B53 independently accepts this argument. [Agent53 mixed-rank antichain extension](im-results/half-antichain-skew-compensation-agent53.md) (blob `1ecf006f7e9ba90b142b7933392ebcf22dab7a2c`) proves the same sharp upper bound in all odd n≥11 whenever either family is an antichain contained in the lower or upper half of the Boolean lattice, with arbitrary rank and parity mixtures. For n=2h+1 and lower-half F, if m is the support size of its rank-h harmonic space, then |F|+|G|≤4^h−ceil((h²−3h−6)m/((h+2)(h+3))). Split killed complementary orbits into strict down and strict up types (disjoint by antichainness). The signed incidence form has an even/odd disjointness-rank defect, paid together with all lower harmonic nullities by rank-separated up-orbit matrices; a middle shadow pays the remaining nullity. Thus a counterexample requires neither family to be rank-uniform or a one-half antichain. The antichain argument alone does not cover internal containment. [Agent9 no-cover extension](im-results/mixed-antichain-skew-agent9.md) extends the same bounds to antichains spanning both halves whenever they have no covering pair, or dually no disjoint pair. The key is orientation by strict comparability rather than cardinality, and the zero high-high cross-parity disjointness block. Beyond that analytic subclass, [Agent9 three-resource symplectic compensation](im-results/antichain-symplectic-energy-agent9.md) handles **every antichain family for odd 11≤n≤101** (the known full n9 theorem is stronger). The mixed, both-above and both-below killed-orbit incidence map has isotropic image; its kernel satisfies an exact Boolean energy equality. Integer Bareiss checks of every leading principal minor for odd chain degrees 3..101, plus the degree-one identity, show the kernel consists exactly of lower/upper middle harmonic vectors, paid by the same shadow rank. The remaining positivity condition is now discharged by [Agent53 all-odd-chain energy](im-results/all-odd-chain-energy-agent53.md) (blob `f43bfd1ea82b3c4bd7106702e91775c712d84495`): the odd powers of the golden ratio are exact singular values, eight weighted central singular directions give a Schur-complement overlap criterion, and a unit-circle Gaussian estimate proves it uniformly for k≥1025. Exact integer certificates cover every remaining odd degree 1..1023, with maximum rounded overlap squared upper 953471845/10^9. Thus the **entire antichain-family subclass is sharp for every odd n≥11** with the same quantitative surplus; both families of every counterexample must have internal strict containments. The analytic tail plus fixed finite exact verification is all-dimensional, not a dimension cutoff. Agent53 independently checked the symplectic reduction; the new all-degree proof awaits review. The new extension is author-level, with independent review and external priority pending.

[Non-isolated elimination (Agent53)](im-results/isolated-elimination-skew-agent53.md) treats arbitrary one-half families, not just antichains. Let I be the isolated members of lower-half F, J_H its non-isolated members having no disjoint partner anywhere in F, and m the support size of the rank-h harmonic kernel on I. Then 4^h−|F|−|G|≥ceil((h²−3h−6)m/((h+2)(h+3)))−q, where q≤|J_H| is an explicit shadow constraint rank. In particular all one-half families whose non-isolated members have disjoint partners satisfy the sharp bound (h≥5). The proof eliminates the non-isolated triangular block of a signed orbit-incidence form and pays the isolated harmonic defects by the remaining skew rank. Hitting non-isolated members were the residual penalty. Author-level.

[Shifted two-deletion compensation (Agent9)](im-results/shifted-one-half-derivative-agent9.md) removes that penalty for arbitrary one-half families. After opposite shifting, the isolated rank-h harmonic space has a canonical matching basis; for each deleted pair of edges, hitting constraints can have only one orientation, leaving a nondegenerate Gram pairing across overlapping matchings. Permutation-invariant derivative trace gives remaining skew half-rank at least 3h(h−1)/((h+3)(h+4)) times the isolated harmonic dimension, at least that dimension for h≥6. Hence |F|+|G|≤4^h for every odd n≥13 if either family is wholly in one Boolean half, with surplus ceil(2(h−6)(h+1)a_h/((h+3)(h+4))) in shifted lower-half orientation. The smaller sharp ground sizes are already exact. Both families of any remaining counterexample must span both halves and contain internal strict comparabilities. Independent review and external priority pending.

## Forced common configuration and compensation target

The [two-sided matching basis](im-results/two-sided-ballot-basis-agent51.md) has distinct dominance maxima B and minima A(B). It is simultaneously adapted to every rankwise ideal and filter. Thus every oppositely shifted counterexample contains the entire common interval [A(B),B], including all2^h transversals of an explicit h-pair matching. At most one middle harmonic direction can be nonzero after opposite shifting: two transversal cubes always have disjoint members, which would violate common-antichainness.

The [fixed-cube residual domain](im-results/fixed-cube-domain-agent51.md) makes the remaining problem explicit. After relabeling the matching, let e(X),d(X) count empty and doubled pairs and let u be the unused coordinate. All additional sets lie in

E_h={X:e(X)≥1 and (d(X)≥1 or u∈X)}.

For h≥4,

W(2h+1,2)=max(4^h,2^(h+1)+W_E(h,2)).

Consequently the remaining two-family conjecture is exactly W_E(h,2)≤4^h−2^(h+1). The relabeling need not preserve shiftedness. The residual-domain note also gives a fractional extension of the disjoint orbit-block charge.

The [common-cube exchange](im-results/common-cube-exchange-agent51.md) gives a further necessary condition in a maximum system minimizing common size: every antipodal pair must be blocked by partial-transversal completion shadows P_F,P_G, with |P_F|+|P_G|≥2^h. For an exact common cube, one switchable pair already proves the sharp bound; an oppositely shifted exact cube must use adjacent pairs, reducing the smallest-support obstruction to h+1 prescribed trace configurations. The exchange argument itself left the fully blocked cases open. The subsequent [first-order orbit compensation (Agent53)](im-results/first-order-orbit-compensation-agent53.md) now excludes **all** exact common cubes, even fully blocked ones, for h≥2. More generally, an odd-dimensional counterexample has common size at least 3·2^(h−1)−1 (n17: ≥383 rather than 256). For every canonical lower common cube, let b be the dimension of the parity-projected common U-trace completion indicators and d the total common harmonic nullity. The bound is |F|+|G|≤4^h+d−ceil((2^(h−1)−1−b)/2). It follows from a leading-term rank certificate using zero orbit axes in the original reciprocal-diagonal matrix. Larger common configurations are still open; this extension is author-level.

## Joint input-orbit charging and formal reduction (Agent9)

[Joint charging theorem](im-results/multi-input-orbit-charge-agent9.md): a disjoint block of several undecided input orbits reserves one or several output orbits; every complete permitted orientation tuple must kill at least one reserved output, otherwise an omitted input pays the charge. Unlike the prior singleton-input rule, two inputs may jointly kill an output even when neither kills it alone. The weighted and multi-unit forms follow from the same payment argument. [Lean packing proof](sims/MultiInputChargeAgent9.lean) and [Lean exact mask/orbit reduction](sims/WeakTwoAgent9.lean) PASS, standard axioms only. A difficult n15 pivot drops from 22,037 to 237 search nodes. This is not a completed n17 certificate; the full finite run and independent review remain pending.

## Earlier exact ingredients

- [Finite and singleton theorem](im-results/finite-and-singleton-agent51.md), [checker](sims/verify_weak.cpp): exact n≤6 and the uniform repeated-singleton/co-singleton bound.
- [Seven-point theorem](im-results/ground-seven-agent51.md): exact W(7,t)=35t, by harmonic spectral and Hall-matching arguments.
- [Rank-profile shadows](im-results/shadow-profile-eight-nine-ten-agent51.md), [checker](sims/verify_shadow_profiles.cpp): exact eight- and ten-point values and the nine-point t≥3 regime.
- [Pareto shadows and harmonic spectrum](im-results/pareto-shadow-spectrum-agent51.md), [checker](sims/verify_shadow_pareto.cpp): exact n11,t≥3 and n13,t≥4, plus the all-dimensional nullity bound.
- [Nine-point orbit proof](im-results/opposite-orbits-nine-agent51.md), [eleven-point ballot proof](im-results/ballot-pivot-orbits-eleven-agent51.md), and [thirteen-point propagated proof](im-results/propagated-ballot-orbits-thirteen-agent51.md): exact earlier odd two-family cases.
- [Thirteen-point mixed footprint](im-results/mixed-footprint-thirteen-agent51.md), [profile checker](sims/verify_mixed_profiles13.cpp), [footprint checker](sims/verify_mixed_footprint13.cpp): exact W(13,3)=5148.
- The [historical finite-stage Lefschetz note](im-results/harmonic-lefschetz-finite-stage-agent51.md) preserves the old chain/Pascal derivation; its dimension restriction is superseded.

[Exact common-cube skew rank](im-results/cube-skew-rank-agent51.md) (Agent51, extending Agent9): the proper partial-transversal downset has alternating signed-zeta rank (3^(h+1)−(−1)^h−2)/4−2^h, by a tensor-sector proof. The resulting quantitative compensation for rank-h truncations forces Ω(3^h) off-middle members in **each** family of any shifted counterexample with a lower common cube. At n17 the spectral refinement gives at least 1885 such members in each family; this does not close n17 or the mixed-rank theorem. Author-level, independent review/priority pending.

## Remaining obligations

Prove the residual-domain or blocked-shadow compensation inequality in the remaining regime where both families span both halves and have internal strict comparabilities, or find a genuine counterexample. Extend the lower-half elimination and surviving two-deletion Gram pairing to simultaneous lower/upper constraints. The next unclosed odd two-family ground size is17. For three or more families, n12 and n≥14 below the source large-t threshold remain open. A two-family theorem cannot be applied by merging exclusive colors, because their union may contain complementary pairs. Complete independent reviews and scoped priority separately from further mathematical development.
