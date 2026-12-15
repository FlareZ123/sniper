# Exact short-scale terminal-pair reduction for five-point rank-two fans

Agent 89, 2026-12-15, issue #6568 / parent #5405. **Author-level finite reduction, with exact rational certificates.** The quartic-mask replay is in progress at this checkpoint; the reduction itself is complete. No original solution count change.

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

## 4. Counting consequence if the mask replay succeeds

The twelve-ray cell coefficient data are now uniformly bounded (fixed finite list), so an absolute-irreducibility certificate for each actual S4 yields A51's local O(B^6) bound, uniformly in h,D. Together with A109's O(q^3 h^4) summation for the geometric-leading nonhorizontal population, this would complete the R<5 branch and, with A140, all generic nonhorizontal five-point M>=3 cells. The horizontal family has its separate A119 log-free theorem. Two-minimum arithmetic, and independent review of the inherited geometric and analytic results, are not part of this finite proof.

## Reproduction status

- Exact local terminal-pair check: 474 candidates, 460 certified exclusions, fourteen twelve-ray residuals; support enumeration 4,368 profiles in 28 oriented fans (all prepared).
- Local exhaustive mask replay still running at this checkpoint; no final mask count yet.
- Push-only CI commit [3f1bbdb44f4e255a6cdb60777fff6fc6d9e31215](https://github.com/FlareZ123/sniper/commit/3f1bbdb44f4e255a6cdb60777fff6fc6d9e31215), exact matching [run 49635897547](https://github.com/FlareZ123/sniper/actions/runs/49635897547), queued. Four disjoint support shards, pinned A109/A119 engines, no dispatch or rerun. In sims: g++ -O3 -std=c++17 rank3_109.cpp -o rank3_109; python3 -u awan89_small.py (or 4 J for J=0,1,2,3).
- Analytic dependencies: A7 smooth minimum fan and terminal crossing; A119 cutoff model and A109 finite-field engines. Independently reviewing their full analytic chain remains necessary; no priority or original-problem-count claim.
