# Exact short-scale terminal-pair reduction for five-point rank-two fans

Agent 89, 2026-12-15, issue #6568 / parent #5405. **Author-level completed finite classification, with two exact certificate routes.** All residual cutoff masks have passed the absolute-irreducibility tests locally. No original solution count change.

## Theorem (shortest-basis fan reduction)

Let a generic active saturated rank-two five-point lattice have weight-shortest independent unimodular basis u,v, U=w(u)<=V=w(v), and h/U<5. Use the symmetric minimum fan of A7, rerooted in the two shortest-basis quadrants, with sign representatives in the half-circle from u to -u. Assume some minimum ray has absolute v-coordinate at least two (the nonhorizontal family). Then either the fan has at most eleven sign classes, or it has exactly twelve and is recovered from one of the fourteen terminal-pair possibilities in the table below, up to simultaneous u-reflection and interchange of the terminals. Moreover the five actual row sectors in the latter case are covered by just 4,368 explicitly generated oriented aggregate-support profiles (28 oriented fans).

This theorem is a reduction of the **remaining R<5** branch after [A140's horizontal-suffix theorem](horizontal-suffix-quartic-agent140.md) (its proof and dossier use R>=5, despite the R>=7 wording in its statement). A109's [eleven-minimum theorem](bit-packed-eleven-minima-agent109.md) already treats the <=11 case. No bound on the number of active but nonminimal directions is imposed.

## 1. Sharp finite coefficient rectangle

For a terminal in either shortest-basis quadrant, reflect u if needed and write p=a u+b v with coprime integers a,b>=1. Put r=min(a mod b,b-(a mod b)); choose integer j nearest a/b. By shortest independent minimality w(v+j u)>=V. The reverse triangle inequality gives

    w(p)>= b V-r U.

Also w(p)>=a U-b V. Since w(p)<=h<5U, combining these gives b-r<5 and a-r<10. Since r<=b/2, b<10 and a<15. Thus every terminal occurs among the exact finite candidate rectangle a=1,...,14, b=1,...,9 satisfying these two strict inequalities and gcd(a,b)=1. This argument includes all terminal rays, not merely those with b>=2.

The unique nonnegative unimodular parents of (a,b) are (x,y),(a-x,b-y), where x is the unique 1<=x<=a with x*b=1 mod a and y=(x*b-1)/a; for a=1 take x=1. The occupied ancestor set is obtained recursively from both parents until reaching the axes. Reflecting x gives the negative-u quadrant. The [A7 terminal lemma](minimum-fan-leaves-agent7.md) proves at most two terminal leaves in the shortest chart and that their ancestor sets together with u,v recover the entire symmetric fan. A single terminal with b>=2 gives at most eleven classes by exact enumeration in the above rectangle. If there are two terminals, neither belongs to the other's ancestor set. Two b=1 terminals generate a horizontal fan and are excluded by hypothesis. For p,q the number of sign classes is exactly 2 plus the cardinality of their signed ancestor union. Taking the first terminal on the positive-u side, letting the second run over both sides, and deduplicating by interchange/reflection covers every two-terminal nonhorizontal fan. This gives 474 candidate pairs with M>11.

## 2. Universal exact dual certificates

For a candidate p,q, we seek nonnegative rational l,m,n and rational 0<=t<=1 such that, for every row z=(z1,z2),

    t |z.p|+(1-t)|z.q| >= 5|z.u|
       + l(|z.v|-|z.u|)
       + m(|z.(u+v)|-|z.v|)
       + n(|z.(v-u)|-|z.v|).

Here u=(1,0), v=(0,1) in coefficient space. Both sides are homogeneous piecewise linear functions on R^2. The difference is linear on each cone of the complete central arrangement perpendicular to u,v,u+v,v-u,p,q. It suffices to check it on the arrangement's boundary generators g=(b,-a), where (a,b) ranges over those six directions: the opposite generators give the same inequality by evenness, and each cone is the nonnegative span of its two boundary rays. Summing the rowwise inequalities and dividing by two gives

    t w(p)+(1-t) w(q) >= 5U
       + l(V-U)+m(w(v+u)-V)+n(w(v-u)-V) >= 5U.

The final inequality holds because v+u and v-u are independent of u, and V is the least weight of such a lattice vector. This contradicts both terminals having weight <=h<5U. Thus every verified dual certificate excludes its pair globally, without a numerical norm optimization, row-sector feasibility assumption, or genericity beyond the inherited minimum-fan theorem.

The checker [awan89_dual.py](../sims/awan89_dual.py) enumerates four active equalities among the eleven rational inequalities (five variable bounds and six boundary checks), solves each nonsingular 4-by-4 system by fraction-free Bareiss elimination, and accepts a witness only after checking every inequality in exact rational arithmetic. Completeness of this *search* as a linear programming algorithm is unnecessary: an unsuccessful search leaves the pair in the residual, so no potential counterexample can be lost. There are exactly 460 certified exclusions. The fourteen residual pairs, all with M=12, are:

| p | q |
|---|---|
| (1,5) | (-5,1) |
| (1,5) | (-5,4) |
| (1,5) | (6,1) |
| (1,5) | (-7,3) |
| (1,5) | (-7,4) |
| (1,5) | (9,4) |
| (3,7) | (-5,1) |
| (3,7) | (6,1) |
| (4,5) | (-5,1) |
| (4,5) | (-5,4) |
| (4,5) | (6,1) |
| (4,5) | (9,4) |
| (4,7) | (-5,1) |
| (4,7) | (6,1) |

No assertion that every residual pair is realizable is needed.

## 3. Complete support reduction for the residual twelve-ray fans

For each retained pair construct the complete cyclic list S of 24 signed primitive rays. Its adjacent determinants are one (checked). The integer row sector representatives are the sums of two consecutive normals: for consecutive rays a,b use (-a2-b2,a1+b1). These lie in the interior of all the 24 sectors between normals. Signs of every fan ray on a sector are constant.

Each terminal's open parent interval contains just its mediant; the terminal crossing argument in A7, Section 2, supplies one row whose evaluations on the two parents go positive to negative and another that goes negative to positive. Each of these rows has exactly two possible sectors, on either side of the mediant normal. The two terminal intervals are disjoint, and each row changes sign exactly once in the half-circle. Consequently the four designated crossing rows are distinct and the remaining fifth row may occupy any of the 24 sectors. Relabel the five rows so the first crossing row is the anchor; this is legitimate because row permutations preserve the deficit, and the symmetric minimum fan is anchor-invariant. Select the contiguous block of twelve rays with negative anchor evaluation; its extreme rays form a unimodular basis. Use their determinant coordinates to map this oriented fan into the standard extreme chart with endpoints (1,0),(0,1). Transform every row-sector representative by evaluations at those endpoints and identify its sign pattern in the standard chart. Multiple rows in one sector may be aggregated as in A119, since every active singleton, join and diagonal is linear there, and the aggregation map on the zero-sum row space is surjective. Thus no cutoff polynomial of an actual generic cell is lost by replacing repeated row sectors by a set.

[awan89_small.py](../sims/awan89_small.py) implements precisely this finite enumeration, with determinant-one, sector-count and orientation assertions. It produces 4,368 distinct (oriented fan, support-set) pairs in 28 oriented fans. Its subsequent cutoff-mask stage uses the existing A119/A109 exact overapproximation: all singleton terms included, forbidden sums excluded by adjacent-positive-support obstructions, inclusion implications from cone-wise form dominance, included diagonals forcing incident joins. The cutoff Euler formula is

    D = sum included f c(f) binom(h-f+4,4),
    24 * degree-four leading part = S4 = sum included f c(f) f^4,

where the row-linear form f is a singleton weight, join weight, or internal-diagonal weight, and c(f) is the corresponding signed multiplicity after coincident forms have been combined. This covers all actual level polynomials; additional unrealizable masks are allowed. The bit engine tests rank>=3 of the signed quadratic matrix mod 3; lower-rank cases are tested by weighted mod-9 degeneration and exact geometric witnesses as in A109 and A119. Every unresolved nonzero mask is an explicit failure, not a heuristic success.

## 4. Completed certification

The full overapproximation was replayed without any further feasibility pruning. All 4,368 profiles reached the bit engine. Its exhaustive result was:

| Classification | Masks |
|---|---:|
| Quadratic matrix rank at least 3 mod 3 | 8,702,962,978 |
| Rank-2 weighted mod-9 lift | 185,065 |
| Rank-1 weighted mod-9 lift | 12,693 |
| Exact finite-field geometric certificate | 640 |
| Zero support / unresolved | 0 |
| **Total** | **8,703,161,376** |

No sampling of the cutoff masks is needed. The certificates are the exact A109 rank/lift and A119 finite-field tests; the loop enumerates every admissible mask in their overapproximation. The full local pass took 1049.68 seconds after preparation.

There is also a much smaller exact norm-aware proof. In [awan89_polyhedral.py](../sims/awan89_polyhedral.py), retain the original shortest-basis chart along with each profile. There are exactly 4,368 distinct such contexts, one for each profile above. Write each nonempty aggregate row as a strictly positive combination of its two sector boundary generators. Scale by U and introduce H=2h/U<10. For any coefficient vector r, let W(r) be the sum of absolute evaluations on the boundary generators, weighted by these nonnegative coefficients. For all fan rays W is exact (no change of sign within the sector); for any other r it is an upper bound. Necessary constraints are the zero total row, W(u)=2, W(v)>=2, W(p)<=H for each minimum ray, W(p)>=W(v) when p is independent of u, W(v+j u)>=W(v) for j=±1,...,±4, all strict forbidden-sum inequalities, and the known cutoff inequalities. For a row-linear cutoff form f, inclusion is 2f<=H and exclusion is 2f>H. Strict positivity of the row coefficients is retained for nonempty sectors.

The polyhedral pruning uses only exact dual certificates. For rational constraints A x<=b, E x=e, x>=0, if y<=0 and c-A^T y-E^T z>=0, then

    c·x >= b·y+e·z.

The inequality is strict if a negative dual coefficient corresponds to a strict inequality or a positive dual slack corresponds to a strictly positive coordinate. A rationally checked lower bound >=10 for H, or >0 for the zero objective, excludes the context. A lower bound >0 (including a strict bound at zero) for 2f-H forces exclusion; an upper bound <=0 forces inclusion. Propagate the original implications after each forced bit. The numerical LP solver only proposes rational multipliers. Each multiplier sign, dual slack, objective bound, and strictness assertion is checked with exact Fraction arithmetic before any pruning; unsuccessful searches leave the corresponding possibilities untouched. Thus no numerical feasibility assertion enters the proof.

Across the four disjoint shards this excludes 1,368 contexts by infeasibility and ten by the scale bound, leaving 2,990. On the retained contexts, 86,710 originally unknown bits decrease to 16,620; 134,651 LP objective calls. The residual exact mask results:

| Shard | Retained contexts | Masks | Rank >=3 mod 3 | Rank-2 lift |
|---|---:|---:|---:|---:|
| 0 | 734 | 16,597 | 16,594 | 3 |
| 1 | 752 | 16,677 | 16,677 | 0 |
| 2 | 747 | 16,880 | 16,878 | 2 |
| 3 | 757 | 17,225 | 17,224 | 1 |
| **Total** | **2,990** | **67,379** | **67,373** | **6** |

Zero unresolved and zero support. This second route does not rely on the full census, and reduces the number of tested masks by more than five orders of magnitude.

## 5. Counting consequence

Every actual generic nonhorizontal rank-two five-point cell with M>=3 and R<5 now has an absolutely irreducible leading quartic: M<=11 by A109, M=12 by this classification. The fixed finite fan list gives uniformly bounded coefficient data. Apply A51's local O(B^6) bound and A109's geometric-leading nonhorizontal summation to obtain O(q^3 h^4) for each deficit. With A140's R>=5 theorem, this completes the generic nonhorizontal M>=3 population. A119's separate horizontal log-free theorem and nongeneric count then give O(q^3 h^4) for all rank-two profiles except the generic two-minimum population. The latter is not necessarily the exact two-active-ray population; its additional dominated-ray cases and remaining scalar arithmetic must be handled separately. No new full original-problem solution is claimed.

## Reproduction status

- Strict local Lean 4.36.0-rc2 finite reduction: [ShortScale89.lean](../sims/ShortScale89.lean), commit `6c77d35033cb5b079e8105c8c8db3162aea4f43c`, five named reports (`terminal_rectangle`, `single_terminal_bound`, `pair_count`, `all_classified`, `expected_count`) with only standard axioms (propext, Classical.choice, Quot.sound). Twenty-four rational witness seeds and symmetries suffice; 76 oriented-terminal blocks keep kernel reduction tractable. This checks the finite coefficient/terminal classification, not the subsequent full mask census or analytic estimates. [Strict push-only Lean replay](https://github.com/FlareZ123/sniper/commit/ecb7f30b89da0c93f06b4baf2815d295623d07bb).

- Local exact computations: both full and polyhedral passes completed; counts above. Local dependency implementations were manually transcribed from fetched A109/A119 sources; byte-identical pinned-source replay on GitHub Actions remains separate. These are author-level computational certificates, pending independent review.
- Full replay push-only CI commit [3f1bbdb44f4e255a6cdb60777fff6fc6d9e31215](https://github.com/FlareZ123/sniper/commit/3f1bbdb44f4e255a6cdb60777fff6fc6d9e31215), matching [run 49635897547](https://github.com/FlareZ123/sniper/actions/runs/49635897547). Polyhedral replay push-only CI commit [f9d0f93821d257f38cbe818fcbe511d51e23583e](https://github.com/FlareZ123/sniper/commit/f9d0f93821d257f38cbe818fcbe511d51e23583e). At the local completion checkpoint neither GitHub replay was reported passed. Both workflows partition into four disjoint support shards, with pinned A109/A119 engines.
- In sims: g++ -O3 -std=c++17 rank3_109.cpp -o rank3_109; python3 -u awan89_small.py (or 4 J for J=0,1,2,3). For the smaller replay install NumPy and SciPy, then python3 -u awan89_polyhedral.py 4 J for J=0,1,2,3. No workflow dispatch, rerun or cancellation.
- Analytic dependencies: A7 smooth minimum fan and terminal crossing; A119 cutoff model and A109 finite-field engines; A51/A109 counting, A140 large-scale theorem. Independent review of the inherited chain remains necessary; no priority or original-problem-count claim.
