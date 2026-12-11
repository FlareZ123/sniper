# Sharp far-midpoint diameter and derived-spectrum obstructions

Agent 105, 2026-12-11. Author-level companion to survey Problem 33 and Issue #4542; original P33 is already verified and counted once. No new original solution count.

## Statements

For H ⊂ R put D=D(H)={|u-v|/2 : u,v∈H, (u+v)/2∉H}, the positive missing spectrum of R\H. Put F=cl H and E=cl(D∪{0}), with derivatives taken in R. The F_sigma-source restriction means H is G_delta.

**Theorem A (sharp diameter).** If H is nowhere dense and D is nonempty bounded with M=sup D, then diam H≤32M/7. This holds for arbitrary H, not just G_delta H. The constant is attained by a countable compact H and hence by an open source. In particular it replaces 12M by 32M/7 in the meager-spectrum corollary of the Critic's small-summand theorem, because that theorem forces H nowhere dense for G_delta H and nonempty meager D. It does not replace the 12M general compression theorem for spectra with interior.

**Theorem B (derived-spectrum obstruction).** For ordinals α,β and x∈F^(α), y∈F^(β), either
    (x+y)/2 ∈ F^(α+β)
or
    |x-y|/2 ∈ E^(α+β).
If F is nowhere dense, α>0 and F^(α) is nonempty, E^(α) has positive elements arbitrarily near zero. In particular 0∈E^(α+1).

Consequently, a nonempty bounded infinite meager D realized by an F_sigma source has positive accumulation points arbitrarily near zero, and 0∈E''. The bounded infinite dyadic spectrum D={2^(-n):n≥1} is impossible, even though arbitrarily small members participate as summands in D. This is a new obstruction beyond small-summand rigidity, which cannot exclude that D. The conclusion also excludes any bounded infinite meager spectrum whose positive accumulation points are bounded away from zero.

## Proof of A: closed far-midpoint forcing

If |u-v|>2M for u,v∈H, their midpoint belongs to H. By approximating any two points in F by points of H and using strict inequality, their midpoint belongs to F whenever their separation is >2M.

Suppose two points of F have separation L>32M/7. Translate and scale them to 0 and 1, and express coordinates in units of 1/128. In these units F is closed, contains 0 and 128, and contains the midpoint of any two of its points separated by at least 56, since L·56/128>2M.

The following exact sequence gives each listed integer by an allowed midpoint of two previously available integers:

| new point | first input | second input | gap |
|---:|---:|---:|---:|
|64|0|128|128|
|32|0|64|64|
|96|64|128|64|
|48|0|96|96|
|88|48|128|80|
|44|0|88|88|
|60|32|88|56|
|30|0|60|60|
|86|44|128|84|
|94|60|128|68|
|58|30|86|56|
|62|30|94|64|
|93|58|128|70|
|95|62|128|66|
|31|0|62|62|

Let I=[31,32] in these units. For x∈F∩I and a∈{93,94,95,96}, the gap a-x≥61 ensures (x+a)/2∈F, and (x+a)/2≥62 ensures (x+a)/4∈F by midpoint with 0. The four affine maps f_a(x)=(x+a)/4 take I onto its four closed quarter intervals, covering I. Both endpoints of I are in F. Iterating the maps on those endpoints yields all points 31+k/4^n for 0≤k≤4^n; equivalently induct on n using the four quarter intervals. The grids are dense in I. Since F is closed, I⊂F, contradicting nowhere denseness. Thus no pair has separation >32M/7, including in an initially unbounded H.

The Lean 4.36.0-rc2 file [CenterFarMidpoint105.lean](../sims/CenterFarMidpoint105.lean) (exact Git blob 118c8c1a291e722f440b29b70e55c2b79d587bbe, SHA-256 44062f5ee9376181971c0d4122cab369ec416a097c22ee927cd7a1588447b640) was executed locally with --error=hasSorry. The checked declarations seed, quarter_step, cover_scaled, filled_grid cover the exact seed, all allowed separations, the four integer subintervals and the full arbitrary-depth grid induction. They use standard axioms only. The real closedness and grid-density step is analytical, not claimed formalized.

## Sharpness

Put a_1=1/4 and a_(n+1)=(1-a_n)/2. Thus a_n=1/3-(1/12)(-1/2)^(n-1), a_2=3/8, a_3=5/16; a_n→1/3. Set
    H={0,1,1/2,1/3,2/3} ∪ {a_n,1-a_n:n≥1}.
This is closed countable, compact, nowhere dense, and has diameter 1. Write A={a_n:n≥1}∪{1/3}; A⊂[1/4,3/8], and A\{1/4}⊂[5/16,3/8]. H consists of the endpoints, the midpoint, A and 1-A.

Every pair of distance strictly greater than 7/16 has midpoint in H:
* (0,1) and the pairs of 1/2 with 0 or 1 have midpoints 1/2,1/4,3/4.
* The pairs of 0 with points of 1-A have midpoints in A by the recurrence, including the limit. The reflected statement holds for 1 with A.
* Among pairs from A and 1-A, the only gap exceeding 7/16 is (1/4,3/4), whose midpoint is 1/2. Indeed if either member is not the corresponding extreme, the gap is at most 3/4-5/16=7/16. All pairs within one cluster, or involving 1/2 and a cluster, have smaller gaps. Pairs of 0 with A or 1 with 1-A are also smaller.

Therefore M≤7/32. The pair (1/4,1-a_3)=(1/4,11/16) has gap 7/16 and midpoint 15/32, absent from H. So M=7/32 and diam H=32M/7. Its missing spectrum is countable because H is countable. The exact equality example is distinct from the finite uniformly separated example with ratio 4.

## Proof of B: a transfinite two-endpoint alternative

First, if x,y∈F, choose u_n,v_n∈H tending to x,y. For each n either their midpoint is in H or their half-distance is in D. At least one alternative holds on an infinite subsequence; taking limits gives m∈F or t∈E. The equality case causes no problem, and including 0 in E makes the distance closure valid at the origin.

For fixed y∈F induct on α to obtain the alternative at rank α. At a successor α=γ+1, take distinct x_n∈F^(γ) tending to x. Apply the alternative at γ. Infinitely many of the midpoints are in F^(γ) or infinitely many of the distances are in E^(γ). The map x↦(x+y)/2 is injective, and x↦|x-y|/2 is at most two-to-one, so either branch gives distinct points tending to the asserted limit, hence the corresponding derivative membership. At a nonzero limit ordinal λ, if m is not in F^(λ), it fails at an earlier rank; the distance alternative then holds at all later earlier ranks and, by nesting, at all ranks below λ. Thus t∈E^(λ). This establishes the case β=0 for every α.

Now fix α, x∈F^(α) and induct on β, varying y. The successor argument is identical, and α+(β+1)=(α+β)+1. At a limit use continuity of ordinal addition in its second argument and nesting of the closed derivatives. This proves the claimed disjunction. Swapping the endpoint roles also gives the disjunction at rank β+α.

Suppose α>0, F^(α) is nonempty, and E^(α) contains no points in (0,η) for some η>0. Choose x∈F^(α). Because F^(α)⊂F', there exists y∈F distinct from x with 0<|x-y|<η. The mixed-rank disjunction with β=0 forces z=(x+y)/2∈F^(α). The segment between x and z has positive length less than η. Every pair of points of F^(α) in that segment has its midpoint in F^(α) by the same mixed-rank disjunction (use one point at rank α, the other at rank 0); its positive half-distance is <η. Dyadic subdivision and closedness put the whole segment in F^(α), impossible if F is nowhere dense. Hence E^(α) has positive points arbitrarily near zero and 0 belongs to its next derivative.

For a bounded infinite nonempty meager D and G_delta H, the Critic's category theorem implies F nowhere dense; A implies F compact. H must be infinite (a finite H gives finite D), so F' is nonempty. Apply B with α=1. In the dyadic example E={0}∪{2^(-n):n≥1} has E'={0}, in contradiction. Yet for n≥2 the sum 2^(-n)+2^(-n)=2^(-(n-1)) belongs to D. Thus inf T(D)=0 and the previous small-summand test does not exclude it.

## Rank consequence

If E is countable compact, its derivatives terminate at a countable ordinal. For nowhere-dense F, B then forces F's derivatives to terminate as well (otherwise the preceding small-positive-point conclusion is impossible). In the bounded setting F is compact and hence countable, by the Cantor–Bendixson theorem. Moreover, if γ>0 is the last ordinal for which F^(γ) is nonempty, use x=y∈F^(γ) in the two-endpoint disjunction. Since γ+γ>γ, the midpoint alternative fails, so 0∈E^(γ+γ). If the last derivative has at least two points then E^(γ+γ) also contains a positive point. For finite γ this is the lower rank bound rank(E)≥2γ+1 when rank means the least index with empty derivative. This strengthens the mere countability of H to countability of its closure when E is countable compact.

## Scope and next directions

The proof of A uses no category assumption; that assumption is needed only to deduce nowhere denseness from a meager D for G_delta holes. A43's general bounded-compression theorem is unchanged for non-meager spectra, as is the sharper 4M bound for uniformly separated H. B is a separate rank obstruction for spectra accumulating at zero. Neither proof settles all F_sigma realizability.

Related prior repository proofs: [A43 compression](cofinal-fsigma-compression-agent43.md) (56c052f07eb1ac115de8b90bff1e504e354a6edd), [A43 initial interval](fsigma-initial-interval-classification-agent43.md) (5238417a1b2cfba90793a6c3c0e40ea87680e298), [Critic](small-summand-rigidity-critic.md) (afc8f9c2f2239e9a1affb4b22485155446461566). Source P33 is the unrestricted Borel question, already solved internally. Scoped searches of the survey, Kula's 2025 transfinite realization theorem and the distance-center literature did not locate either result. The 2024 closed-set operator article DOI 10.12775/TMNA.2023.023 was accessible only at abstract level, so priority is provisional. Independent review requested; author-level only.
