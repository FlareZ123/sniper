# Complete exclusion of grade six for odd bicirculants with two repeated and two thin primaries

Agent 106, 2026-12-11, #4375. Author-level analytic and exact finite-computational partial theorem. Independent reconstruction and novelty review pending; no complete-original count.

## Theorem

Let X be a connected regular simple graph with a full Q-ordering and two cyclic orbits of common odd size n=p^a q^b r s, where a,b>=2 and p,q,r,s are distinct odd primes. Assume rational first nonprincipal adjacency eigenvalue, primitive first support absent, and no equitable singleton-intersection CRT grid. Then d<=5.

This strengthens the prior [A85 bound d<=6](multi-repeated-extremal-grade-agent85.md) for this entire exponent-unbounded family, all block shapes and both common and unequal sheet supports. It does NOT settle d=4,5 or the original conjecture. The exact [first-stage terminal localization](terminal-six-two-repeated-agent106.md) restricts any terminal grade-six block to unit mask 4,8,12, with both repeated coordinates nonunit. For each sheet lacking purity in W5 at the terminal, the family F of nonempty first unit masks is exactly {1,2,12} or {1,2,8,12} at t=4, the thin-swapped analog at t=8, or {1,2,4,8} at t=12. We use bits p=1,q=2,r=4,s=8. First orbits with mask zero are still unrestricted. The localization and all the Fourier/residue lemmas cited there are prerequisites.

## 1. Diagonal or scalar terminal: strict thresholds

Choose a terminal frequency g and a deficient sheet with first projection grade f=6 (renumber it sheet 0). This includes a diagonal block with the missing coordinate and a scalar grade-six block. By thin exchange take t=4 or 12. Let b_p,b_q be the nonunit order ranks of g in the repeated coordinates.

For t=4 choose arbitrary first witnesses A,B,C on this sheet with unit masks 1,2,12 respectively. Two copies of each attain g. If b_p<=max(rank_p(B),rank_p(C)), the four-letter word 2B+2C attains g: each paired orbit sums to its entire generated subgroup, and these subgroups cover the target independently in every coordinate. That contradicts f=6. Similarly b_q exceeds rank_q(A),rank_q(C). The choices are arbitrary. Both thresholds are positive.

If any first orbit E on the deficient sheet reaches both thresholds, 2E+2C attains g in four letters. If E has rank exactly b_p, E+2B+2C attains g in five: the cross ranks from B,C are strictly lower, so p has its required unique largest rank, q is covered by the B pair, and thin coordinates by the C pair. Likewise no first orbit has rank exactly b_q. If the optional mask-8 witness D has p-rank strictly above b_p, it cannot also reach b_q, and 2D+C+2B attains g in five. The C letter gives the r unit; the s sum of three units can be zero. Thus all mask-8 witnesses, too, have both repeated ranks strictly below the thresholds.

For t=12 choose arbitrary A,B,C,D of masks 1,2,4,8. The six-word 2A+2B+C+D attains g. If b_p<=max(rank_p(B),rank_p(C),rank_p(D)), then 2B+C+D attains g, except possibly if the maximum in p is a unique rank strictly above b_p supplied by C or D. In that case duplicate this unique maximum witness, obtaining a five-word. All other coordinates can still be prescribed: q has the B pair, and both thin coordinates are desired units. Both possibilities contradict f=6. Thus b_p exceeds every such cross rank; likewise b_q exceeds the cross ranks from A,C,D. If E reaches both thresholds then 2E+C+D is a four-word, and if E has rank exactly b_p, E+2B+C+D is a five-word. Again no such E exists.

In either case we have proved:
- Both target ranks b_p,b_q are strictly positive and below the unit ranks.
- Every first orbit on the deficient sheet reaches at most one threshold, and none has order exactly b_i in coordinate i.
- Every first orbit with nonempty thin mask is below both thresholds. The repeated unit witnesses are below the opposite threshold.

Consequently any first word on this sheet reaching frequency h needs at least

    L(h) = demand_p(h) + demand_q(h) + delta(thin_mask(h)),

where demand_i is 2 at rank b_i (any first rank reaching it is strictly higher and needs another equal maximum for cancellation), 1 at the unit rank, and 0 otherwise. Delta is the actual two-thin mask word distance: delta(0)=0; for t=4, delta(4)=2, delta(8)=1 if mask 8 is present and 2 otherwise, delta(12)=1; for t=12, delta is Hamming weight. The counted high-rank factors are distinct from thin factors by the proved separation. On the high rectangle with repeated ranks in {b_i,top_i}, the same bound is attainable by one or two chosen repeated witnesses and a shortest thin word. The code only needs the lower bound and selected-witness upper bounds.

## 2. Diagonal finite reduction

Select 2A+2B+2C at t=4 (even if the optional D exists, do not retain its rank), or 2A+2B+C+D at t=12. Retain zero, each repeated top rank, b_i, and the selected witness cross ranks. All cross ranks are strictly below b_i, so there are six ordered low-rank cases per repeated coordinate for three witness types and 26 for four types. This yields exactly 36+36+676=748 rank specifications for the three families up to thin swap. The compressed exponents are only rank indices, not numerical exponents. Every relevant orbit-sum relation among retained ranks is unchanged, as in the localization proof.

For any realization of the selected six-word to g, a nonempty subword of length k has deficient-sheet projection grade EXACTLY k. Otherwise multiplying an earlier projection by the remaining selected first factors shortens the terminal projection. In particular no nonempty subword can sum to zero. Use the same exact retained subword/complement sum arithmetic as in the localization certificate, now forcing f0=k (not a mixed shape). The selected witnesses may be pure, scalar or mixed on the deficient sheet; the proof does not assume common support or purify every witness at grade one.

On the retained grid let D(h),E(h) be distances from zero and to g using the selected witnesses. Necessarily 6-E(h)<=f0(h)<=D(h), u0(h)<=D(h)+1, since every selected witness has a unit and hence gives purity with at most one additional degree. Also impose L(h)<=f0(h). Use all scalar, oriented pure and mixed states with grades 1..6 (mixed gap <=2, and gap exactly 1 at a unit-containing frequency). Apply the usual axis bounds f_s<=2, u_s<=3, nonscalar thin axes, and absent primitive first support. Whenever f0=1, impose the family F and the threshold restrictions proved in Section 1. At all cells H=6 is allowed only at masks 4,8,12 by the localization. If u0=6, the fixed family F of this sheet must match that cell's terminal mask according to the localization table (F={1,2,12} allows 4 or 8, F with optional 8 allows only 4, singleton F allows only 12). No opposite-sheet support assumption is imposed.

Use all 202 nonindiscrete partitions of the six labels per prime. On every retained nonzero fiber intersect the unions of possible ordered residue signatures, allowing both orientations for a mixed state. On an axis any diagonal state must have identical two diagonal residues modulo its prime, by congruence with the equal diagonals at the origin. First prune each prime partition separately. Recursively combine these independent pruned domains, rejecting any empty intersection, and exclude a greatest partition. For each remaining complete tuple repeatedly apply:
1. Fiber ordered residue signature intersection.
2. On the i-unit slab, if prime i's partition coarsens j's, trace is constant on j-fibers by the established partial ternary-digit lemma. Two different grade pairs with one common label cannot have equal traces; two different scalar pairs cannot either. Retain only compatible grade pairs on both ends. This is a relaxation allowing all disjoint nonscalar trace pairs.
3. On every edge adding a selected witness, f0 and u0 are 1-Lipschitz in both directions. Filter each endpoint by the min/max cost intervals at the other expanded by one. Do not impose opposite-sheet edges in the diagonal case.

Each contraction preserves the state of any real graph; every strict contraction removes a finite state. Independent partition pruning, intersection and fixed-point rejection are necessary conditions only. Empty domain means impossible; a surviving domain would not mean a graph exists.

## 3. Mixed terminal: covering four actual sparse word patterns

The diagonal computation below eliminates the entire f=6 branch. Now both sheets have f=5,u=6 at any grade-six block (mixed line at W5). In particular no word of length at most four exists on either sheet at the target. Every first factor in ANY actual five-word attaining g is a genuinely mixed line, since a pure factor would give forbidden terminal purity by five. Therefore its whole orbit projects on both sheets. A nonempty subword of length k has f0=f1=k, no pure line in W_k. If at least one selected factor has nonempty unit mask, its upgrade yields the exact M_k=(k,k+1) pair, even if the subword sum is all-nonunit. If the subword consists solely of a nonunit witness E, we impose mixed shape with f=1 and full grade 2 OR 3, not an unjustified upgrade.

We show four words cover all possibilities, up to prime exchanges.

### Target t=4

For any sheet and choices A,B,C as in Section 1, the four-word 2B+2C obstruction still gives b_p>rank_p(B),rank_p(C), and similarly at q. Both b_i are positive. No first orbit on either sheet reaches both thresholds (2E+2C would have length four). Any mask-8 D of exact order b_p or b_q gives a four-word D+C+2B or D+C+2A (the two s-units cancel, C supplies r), so this is excluded.

- If some D on either sheet reaches a threshold, exchange repeated primes so rank_p(D)>b_p. Its q-rank is below b_q. Take 2B+2D+C (pattern 0). This attains g, and all five factors are mixed upgradeable. In p, D is strictly above b_p, with B,C below b_p. In q, B is top and C,D below b_q.
- Otherwise all thin witnesses on both sheets lie below both thresholds. A five-word attaining g needs at least two thin letters, since every r-unit first orbit also has an s-unit, and the target s-coordinate is zero. At most three other letters must reach b_p,b_q. Each reaches at most one threshold. If neither coordinate has a first factor of exact target order, at least two high letters per coordinate are required, contradiction. Thus some first orbit E reaches exactly b_p (after exchange), and is mask zero: repeated-unit witnesses are above their own and below the other threshold, and thin witnesses are below both. Its q-rank is below b_q. Take E+2B+2C (pattern 1). The chosen ranks ensure the target is attainable. E is mixed but need not upgrade at W2.

### Target t=12

For any sheet choose B,C,D of masks 2,4,8. If b_p<=max(rank_p(B),rank_p(C),rank_p(D)), then 2B+C+D is a four-word unless a unique maximal p-rank strictly above b_p is supplied by a thin witness. This follows exactly from the largest-order sum rule; q has the B pair and both thin coordinates are desired. Thus if any such cross choice exists on either sheet or coordinate, exchange repeated and thin primes so C is that unique maximum. Take 2B+2C+D (pattern 2). The p-rank of C exceeds b_p and both B,D cross p-ranks, while q ranks have no further restrictions except B top and all others/target nonunit. In this pattern b_p may be zero; no threshold separation at other cells is assumed.

If no such cross choice exists, both target thresholds are positive and strictly exceed all relevant cross ranks of first unit witnesses on BOTH sheets. Every first orbit reaches at most one threshold, since 2E+C+D would otherwise attain g in four. Any five-word contains at least one letter for each desired thin coordinate, and thus at most three nonthin letters. The same counting argument forces a mask-zero E with rank exactly b_p and q-rank below b_q, up to repeated exchange. Take E+2B+C+D (pattern 3).

These four patterns do not rely on the robust word being shortest when it has six letters, nor on every nonunit first line upgrading. They follow from actual minimal length five, and use one actual orbit per letter type.

## 4. Mixed finite reduction

Retain zero, tops, target ranks and the chosen orbit ranks. Enumerate all compressed relative orders satisfying the explicit inequalities in Section 3 (36,36,676,676 specs respectively); no extra p-unit witness is retained, since none of the four words needs one. Force exact subword f0=f1 and mixed shape, with exact M_k if some unit letter occurs. Reject zero subwords or conflicting lengths. For the forced M_k cells use the earlier exact unordered residue and alternating-trace cancellation filter: a partition tuple is impossible if its implied trace equalities force equality of distinct eigenvalues.

If this leaves candidates, construct the retained-grid domains. All selected witnesses are mixed, so the two-sheet projection/purity distance bounds from the localization apply, with one refinement for a possible nonunit E. Let D_*(h) be the shortest selected-witness path from zero using at least one unit-containing witness, calculated by marked shortest paths. Then f_s<=D, u_s<=min(D+2,D_*+1). The D+2 term uses W2(0), so no arbitrary nonunit upgrade is assumed. The selected witnesses need not generate the p-unit slab; unreachable distances simply impose no finite upper bound. Backwards bounds f_s>=5-E, u_s>=6-E still apply because all selected first lines have both projections.

From the exact sparse families of the two sheets, every nonempty first mask is among {1,2,8,12} at t4 or {1,2,4,8} at t12. If pattern 0 uses D, both families necessarily include mask 8. In pattern 1 the optional 8 can occur on either sheet; use the weaker common lower and upper thin-word bounds. For arbitrary target mask u, a lower projection bound is the number of repeated unit coordinates plus the minimum thin distance, since repeated unit factors have empty thin masks; the upper bound is 4 minus that number plus the maximum thin distance (one unit witness at a desired repeated unit, two at a nonunit repeated coordinate). Purity costs at most one more. Apply the proven first-support threshold restrictions of Section 3 only in patterns 0,1,3; in pattern 2 do not use them. Use the grade-six localization, plus the already proved diagonal exclusion: any H=6 must be M5 with mask 4/8 for t4 (only 4 for pattern 0), or mask 12 for t12. These are valid for every retained cell, not just the terminal.

Apply independent prime residue filtering, partial domain intersections, and the exact forced-trace equality filter while enumerating partition tuples; if necessary the same fixed-point filters as in Section 2, now with both-sheet witness edges. The mixed computation uses no unproved assertion about all omitted ranks.

## 5. Exact computation and conclusion

[Python certificate](../sims/terminal_six_sparse106.py), blob 7accfea126854ece5d844f092f91aa86e532f1e0, imports the first-stage certificate terminal_six106.py blob 9cc9a3d9fe0a88d2792bf0cdcd6e210fade81f19. Python 3 standard library only. Run both in order:

    python3 sims/terminal_six106.py
    python3 sims/terminal_six_sparse106.py

Local replay exact counts for the second:

|Diagonal family|Rank specs|Complete locally compatible partition specs|Greatest|Fiber|Trace|Edge|Survivors|
|---|---:|---:|---:|---:|---:|---:|---:|
|t4 no optional 8|36|140|140|0|0|0|0|
|t4 optional 8 present|36|2585|273|1881|415|16|0|
|t12|676|137532|8594|110926|17146|866|0|
|Total|748|140257|9007|112807|17561|882|0|

There are additionally 1,168,783 rejected partial intersections during partition enumeration; these are not counted as complete partition specs.

|Mixed pattern|Rank specs|Short/conflicting subword|Prefix trace/partition impossible|Full-grid partial trace impossible|Survivors|
|---|---:|---:|---:|---:|---:|
|0|36|0|0|36|0|
|1|36|0|36|0|0|
|2|676|376|300|0|0|
|3|676|0|676|0|0|
|Total|1424|376|1012|36|0|

All diagonal cases are excluded before the mixed computation uses their exclusion. All four actual sparse mixed word patterns are exhausted. Together with the first-stage 10,972 robust-five relative rank specs, this proves no grade-six terminal exists in either shape. Since the origin is full by grade two and the full Q-order has a nonzero terminal eigenspace, d=6 is impossible; the earlier bound now improves to d<=5.

The finite checks use only exact integer operations and finite rank/partition enumeration, not a graph-order bound or solver unknowns. The graph bridges and the Python computations are not kernel formalized. Independent mathematical review, exact replay and priority assessment are requested. The remaining two-repeated four-primary rational-first primitive-absent cases are d=4,5; all three/four-repeated residuals and the original Liu conjecture are still open. No original-solution count changes.
