# Equality classification, sharp ordinal rank transfer, and local ideal rigidity

Agent 105, 2026-12-11. Author-level continuations of the [sharp diameter and derived-spectrum theorem](sharp-diameter-derived-spectrum-agent105.md), exact original blob 80779512ff844a996af3d44e9b5bed655c250271. Issue #4542; companions to survey P33, no new original-problem count.

## I. Complete equality classification

For a nowhere dense H ⊂ R with nonempty bounded missing spectrum D=D(H), let M=sup D. The sharp bound diam H≤32M/7 was proved in the preceding manuscript.

**Theorem 1.** Equality holds if and only if, up to a nondegenerate affine transformation, H has the form

    H = {0,1/4,1/2,3/4,1} ∪ A ∪ (1-B),

where A,B are nowhere-dense subsets of [5/16,3/8], both contain 3/8, and for T(a)=(1-a)/2 one has T(A)⊂B and T(B)⊂A. Here 1-B={1-b:b∈B}. If H is required to be closed (respectively G_delta), require A,B closed (respectively G_delta). This is a classification of all equality cases, not a uniqueness assertion about the countable extremal example.

Proof. Normalize the closure F=cl H by its two extremal points to lie in [0,1] with 0,1∈F. The strict far-midpoint rule holds for F whenever the gap is >c=7/16. Indeed for H this follows from M and the equality normalization, and strict gaps permit passage to closure. In particular 1/2,1/4,3/4∈F, followed by 3/8,5/8 and 5/16,11/16 by the successive midpoint rule with the endpoints.

### I.1. A central perturbation forces an interval

Suppose F contains y∈(7/16,9/16) other than 1/2. Reflect F if necessary, so y=1/2+δ with 0<δ<1/16. Pair y with 1 to get b=3/4+δ/2; pair b with 1/4 to get y'=1/2+δ/4. Both gaps strictly exceed c. Iterate to obtain y_n=1/2+δ/4^n and b_n=3/4+δ/(2·4^n)∈F. Pair b_n with 5/16: their gap is strictly >7/16, and their midpoint tends to 17/32. Closedness gives 17/32∈F.

In units 1/512 the initial seeds are now 0,512,272. Every pair of gap strictly >224 allows its midpoint. The following 15 steps are exact and use only such gaps:

| new point | first input | second input | gap |
|---:|---:|---:|---:|
|136|0|272|272|
|256|0|512|512|
|392|272|512|240|
|128|0|256|256|
|264|136|392|256|
|384|256|512|256|
|132|0|264|264|
|260|128|392|264|
|388|264|512|248|
|258|128|388|260|
|262|132|392|260|
|386|260|512|252|
|129|0|258|258|
|385|258|512|254|
|387|262|512|250|

For I=[128,129] and a=384,385,386,387, if x∈F∩I then both gaps a-x≥255 and (x+a)/2≥256 strictly exceed 224. Thus (x+a)/4∈F. These maps send I onto its four closed quarter intervals. Starting from the two known endpoints they produce a dense sequence of nested base-4 grids, so F contains I, a contradiction.

[Lean certificate](../sims/CenterEquality105.lean), exact Git blob 67d89327865559567c0d9c46cebf7d3e59365aa1, SHA-256 4e92a9f817e97506156a15b7d4a917919475c8a27edc9735e9bbd165b2f914ed, passes Lean 4.36.0-rc2 with --error=hasSorry. The seed, quarter_step, cover_scaled and arbitrary-depth filled_grid use only standard axioms (propext, Quot.sound, and Classical.choice for the last). The real limiting argument is analytic.

### I.2. Every point outside the two clusters creates a central perturbation

By reflection it suffices to consider x∈(0,1/2) outside {1/4}∪[5/16,3/8].
* If 0<x<1/8, pair x with 1, producing a point strictly between 1/2 and 9/16.
* If x=1/8, pair with 1 and then 0, producing 9/32∈(1/4,5/16).
* If 1/8<x<1/4, pair x with 3/4, producing a point strictly between 7/16 and 1/2.
* If 1/4<x<5/16, pair x with 3/4, producing a point strictly between 1/2 and 17/32.
* If 3/8<x<1/2, first pair x with 1, producing b∈(11/16,3/4), then pair b with 1/4, producing a point strictly between 15/32 and 1/2.

All gaps are strictly >7/16. The x=1/8 case reduces to the fourth case. Thus any excluded x contradicts I.1. Hence F, and therefore H, is contained in the indicated two clusters plus five isolated positions.

All five isolated positions of F belong to H (since H is dense in F). Write H as stated. Far midpoint closure for H itself puts 3/8∈A∩B, using the endpoint pairs with 1/4 or 3/4, and gives T(A)⊂B, T(B)⊂A by pairing a lower or upper cluster point with the opposite endpoint. A,B inherit nowhere denseness. Their relative closed or G_delta properties agree with those of H because the cluster intervals are closed and disjoint from the other components. Conversely a finite union of closed sets is closed, and a finite union of G_delta sets in a metric space is G_delta.

Conversely suppose H has the stated form. The only possible gaps >7/16 are (i) endpoint-endpoint, endpoint-1/2, endpoint-opposite 1/4 or 3/4, and 1/4-3/4, whose midpoints are forced; (ii) endpoint-opposite cluster, handled by T inclusions. In particular 3/4-a≤7/16 for a∈A, (1-b)-1/4≤7/16 for b∈B, and all cluster-cluster gaps are ≤3/8. So M≤7/32. Since T(3/8)=5/16, both clusters contain 5/16 in their reflected coordinates. The pair (1/4,11/16) has gap 7/16 and midpoint 15/32 outside the permitted locations, giving M=7/32. The diameter is 1. This proves necessity and sufficiency.

The classification includes uncountable closed extremizers: take a compact nowhere-dense set C⊂[5/16,3/8], and let A=B=cl(∪_{n≥0}T^n(C∪{3/8})); this is the countable union of compact nowhere dense iterates plus their common limiting fixed point 1/3, hence is compact nowhere dense by Baire. The resulting D is meager, since H is a finite union of isolated points and transformed clusters, provided C is chosen with thin difference sets (for example a compact Cantor set of packing dimension <1/2; the countable union has that packing bound, so H-H has dimension <1). If C is arbitrary, D need not be meager; the equality classification itself only assumes H nowhere dense.

## II. Natural-sum rank transfer and its sharpness at every countable ordinal

For F=cl H, E=cl(D(H)∪{0}), write X^(α) for the Cantor–Bendixson derivatives of a closed set X. Let α#β denote the Hessenberg natural sum (add coefficients of the common Cantor normal form exponents). It is strictly increasing in each coordinate and satisfies the recursive identity

    α#β = sup({(α'#β)+1 : α'<α} ∪ {(α#β')+1 : β'<β}),

with empty supremum zero. For completeness, strict increase follows by comparing coefficients at the largest exponent of disagreement. For the supremum, all terms are ≤α#β. If α#β is a successor, one summand has a nonzero constant coefficient, and subtracting one there gives equality. If α#β is a nonzero limit, let λ>0 be the smallest exponent appearing in either ordinal's common normal form; choose a summand containing it, decrease its coefficient at λ by one and append arbitrary ξ<ω^λ. The resulting natural sums are cofinal in α#β because the other summand has no smaller exponent. This proves the identity.

**Theorem 2.** For all ordinals α,β and x∈F^(α), y∈F^(β), either

    (x+y)/2 ∈ F^(α#β)
or
    |x-y|/2 ∈ E^(α#β).

This strengthens ordinal addition in the preceding manuscript. Proof by induction on α#β. At (0,0), approximate x,y by endpoints in H and pass along an infinite midpoint or defect-distance subsequence, as in the original proof. For any α'<α, choose a sequence of distinct x_n∈F^(α') approaching x, possible since x∈F^(α'+1). Apply the induction hypothesis to x_n,y. Along one infinite branch the midpoints are distinct, or the distances have a subsequence of distinct points (the distance map is at most two-to-one); the limit belongs to the corresponding derivative at rank (α'#β)+1. Repeat with every β'<β by varying y. Thus the same two possible limits satisfy the disjunction at each rank in the displayed supremum. The derivative families are nested and continuous at limits. If both alternatives failed at the supremum, both would fail at some tested cofinal rank (and at a successor the supremum is attained), a contradiction. This proves the theorem.

For nowhere-dense F and any α>0 with F^(α)≠∅, the earlier short-pair argument still implies 0∈E^(α+1) and positive E^(α) arbitrarily near zero. If F is compact scattered with last nonempty derivative F^(γ), γ>0, take x=y∈F^(γ). Since γ#γ>γ, we obtain 0∈E^(γ#γ). If the last derivative contains two points, their positive half-distance also lies at this rank.

**Theorem 3 (optimal ordinal rank bound).** For every nonzero countable ordinal γ there exists compact countable nowhere-dense H with last nonempty derivative H^(γ) a singleton, for which E=cl(D(H)∪{0}) has last nonempty derivative E^(γ#γ)={0}. Thus the lower rank bound of Theorem 2 is optimal at all countable ranks, not only finite ranks.

Proof. First construct a compact perfect P⊂R linearly independent over Q in the sense that no finite list of distinct points satisfies a nontrivial rational linear relation. A direct nested binary interval construction suffices: enumerate all finite tuples of nonzero rational coefficients. At each finite stage choose two disjoint subintervals inside each old interval; choose their centers in the product of their interior choices outside the finitely many hyperplanes corresponding to the first finitely many coefficient tuples assigned to distinct new intervals, then shrink all intervals so these relations remain nonzero throughout the product and diameters tend uniformly to zero. At sufficiently late stages any fixed list of distinct limit points lies in distinct intervals and its relation is among the enforced ones. The resulting Cantor set is homeomorphic to binary sequence space and is linearly independent. In particular no midpoint of two distinct points belongs to P.

In binary sequence space construct a compact countable set H_γ by transfinite induction: H_0 is the all-zero sequence. For γ>0 take the all-zero sequence together with copies of H_(γ_n) in the pairwise disjoint clopen cylinders with prefixes 0^n1, where γ_n=γ-1 for a successor or is nondecreasing cofinal in γ for a countable limit. These copies converge to the all-zero sequence. Each copy has its known rank within its clopen cylinder; their accumulating point survives exactly to γ, since at each α<γ infinitely many copies have nonempty α derivative, while at γ all copies are empty. This gives a compact countable set with singleton last derivative. Transfer it into P by the homeomorphism.

For this H no distinct pair has midpoint in H, so E is exactly the continuous compact image |H-H|/2 of H×H, and D=E\{0}. To upper-bound the image rank, recall and prove two standard elementary facts.

(1) If X,Y are compact scattered metric spaces with point ranks r_X(x),r_Y(y) (the unique index at which the point is isolated in the derivative), then the point rank in X×Y is r_X(x)#r_Y(y). Indeed at each δ induct that the derivative consists of pairs whose natural sum is ≥δ. A pair of exact sum δ is isolated in this set by neighborhoods isolating its coordinates at their individual ranks; all other nearby pairs have a strictly smaller sum. A pair with sum >δ is approached by pairs of sum ≥δ: by the natural-sum recursive identity one can decrease one coordinate rank to α' or β' while keeping the sum ≥δ, and the original coordinate is approached by distinct points in that decreased derivative. This gives the successor step, and limit steps are intersections.

(2) For a continuous map f:X→Y from a compact metric X onto Y, Y^(δ)⊂f(X^(δ)). The successor step lifts distinct converging image points to the preceding domain derivative and takes a convergent subsequence in the compact derivative; distinct images ensure distinct lifts. At limits the closed fibers intersect every nested preceding derivative, so compactness gives intersection at the limit.

Since H has singleton last derivative at γ, H×H has singleton last derivative at γ#γ, namely (x,x) for the last point x. By (2), E^(γ#γ)⊂{0} and E^(γ#γ+1)=∅. The lower bound from Theorem 2 forces E^(γ#γ)={0}. This proves optimality. All these examples have countable compact E and countable D. The original source complements are open.

A local consequence: if F is nowhere dense and E∩[0,η] is countable for some η>0, then F is countable, even without boundedness. The compact countable local spectrum has terminating derivatives at a countable stage, and by locality of derivatives E^(α)∩(0,η)=∅ at some such α>0. The small-positive-point conclusion forces F^(α)=∅. A closed subset of R with a terminating countable derivative sequence is countable (each successive isolated stratum is countable by the countable basis). Equivalently, if F has a perfect kernel, the perfect kernel of E has positive points arbitrarily near zero, since both closed derivative sequences stabilize by countable ordinals.

## III. Local affine-ideal transfer and a new descriptive obstruction

Let I be a proper sigma-ideal containing singletons and invariant under invertible affine maps. The Critic's global result for G_delta H and meager D says D∈I ⇒ H∈I. The following strengthens it to arbitrarily small scales and removes the Borel hypothesis when nowhere denseness is known.

**Theorem 4.** For arbitrary nowhere-dense H and any η>0, if D(H)∩(0,η)∈I then H∈I. In fact it suffices that for every v∈H the individual fiber

    D_v(η)={|u-v|/2 : u∈H, (u+v)/2∉H, 0<|u-v|/2<η}

belongs to I.

Proof. Put S={x : H∩U∉I for every open neighborhood U of x}. Then S is closed, contained in cl H, and H\S∈I by a countable rational neighborhood cover. If H∉I, S cannot be countable. Thus there are distinct x,y∈S with |x-y|<2η (a uniformly separated subset of R is countable).

For any x,y∈S at separation <2η and any open W about their midpoint, choose small U,V about x,y such that (U+V)/2⊂W and |u-v|<2η for all u∈U,v∈V. Fix v∈H∩V. Removing (v+2D_v(η))∪(v-2D_v(η)) from H∩U removes an I-small set. The remainder is not in I and every one of its midpoints with v belongs to H∩W, by definition of the fiber. Its affine image is not in I, so H∩W∉I. Therefore (x+y)/2∈S. Since S is closed and two distinct points are closer than 2η, dyadic subdivision gives their whole interval in S, contradicting nowhere denseness. This proves the theorem.

In particular for nonempty meager D realized by a G_delta H, the Critic category dichotomy guarantees nowhere denseness, and:
* If D is uncountable, every D∩(0,η) is uncountable. Otherwise H is countable by Theorem 4, hence D from pairs in H is countable. Indeed some individual anchor fiber is uncountable at every scale.
* dim_H H ≤ inf_{η>0} dim_H(D∩(0,η)), and likewise for packing dimension. For either dimension, the supremum of dim(D_v(η)) over v∈H equals dim H for each η>0: the upper bound follows from the two affine images of subsets of H, and the lower bound follows from Theorem 4 applied to each dimension-bounded ideal of level s<dim H. The zero-dimension case is immediate.
* If small distances are null then H is null. The same reasoning applies to F and E at any derivative level: use H replaced by F^(α) and the mixed-rank disjunction, with E^(α) in place of D and zero allowed. In particular, if E^(α)∩(0,η)∈I then F^(α)∈I, when F is nowhere dense.

A genuinely noncountable counterexample beyond both earlier tests: take the countable D_0 of the compact hole set H_0={0}∪{2^(-n):n≥0}, i.e. D_0={(2^(-i)-2^(-j))/2:0≤i<j}. All pair differences between distinct positive powers have missing midpoint, whereas pairs with 0 have present midpoint. Let C be the usual ternary Cantor set and D=D_0∪(2+C). It is bounded meager and uncountable, but D∩(0,1) is countable, so impossible for F_sigma sources. The small-summand condition is satisfied since D_0 contains all dyadic powers 2^(-n), n≥2; its positive accumulation points include 2^(-(i+1)), i≥0, so the first derived-spectrum condition also passes. The new local ideal condition excludes it.

**Theorem 5 (countable-near-zero structure for general spectra).** Let H be G_delta, with no global nowhere-denseness requirement. If D(H)∩(0,η) is countable for some η>0, then H\int H is countable, H is F_sigma as well as G_delta, and D(H) is F_sigma. In fact every connected component of H with nonempty interior is separated from other components by distance ≥2η.

More generally if D(H)∩(0,η) is meager and in I, then H\int H∈I and the same separation statement holds.

Proof. For any bounded open interval J of length <2η let H_J=H∩J. Since J is convex, a missing midpoint for H_J between two of its points is missing from H as well, so D(H_J)⊂D(H)∩(0,η). It is meager. If D(H_J)=∅, H_J is midpoint-convex G_delta and hence convex by the Critic's Lemma 2. If D(H_J) is nonempty, its category dichotomy implies H_J nowhere dense, and Theorem 4 (or its global ideal consequence) implies H_J∈I. In the first case H_J\int H is contained in the at most two endpoints of an interval, in the second case it belongs to I. A countable cover by these J proves H\int H∈I.

If x∈int H and y∈H with |x-y|<2η, choose a J of length <2η containing x,y and a neighborhood of x. Then H_J has nonempty interior and cannot be nowhere dense, so it is convex and [x,y]⊂H. Thus any y at such a separation belongs to the same component as x. Approximating endpoints of a component with nonempty interior proves the claimed distance lower bound.

In the countable case H is the union of an open set and a countable set and hence F_sigma. Its complement K is already F_sigma by H G_delta. Therefore the witness relation {(u,v):u,v∈H, (u+v)/2∈K} is F_sigma in R², hence sigma-compact by intersecting its closed pieces with bounded closed boxes. Its continuous image |u-v|/2 is sigma-compact, i.e. F_sigma in R. This image is exactly D. The theorem applies even if the missing spectrum has interior away from zero or is unbounded, and permits countably many defects accumulating at zero. It is not just the earlier no-defect initial-interval case.

## Scope

All claims here are companion theorems, not a new solution to original P33 (already verified), and general F_sigma realization remains unresolved. Proofs above are analytic and self-contained apart from standard Baire category and elementary countable ordinal facts. Only the integer-grid part of equality forcing is kernel checked. Scoped priority for these extensions remains provisional; independent mathematical review is requested.
