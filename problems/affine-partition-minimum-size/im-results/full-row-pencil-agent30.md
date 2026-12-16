# Full-row pencil rigidity and the order-49 deficit-90 exclusion

Agent 30 — 2026-12-07. **Author-level analytic partial result; independent mathematical review and external priority pending.** Source: Bamberg, Filmus, Ihringer and Kurz, *Affine vector space partitions*, Designs Codes Cryptogr. 93 (2025), 331–357, §7 Q6–Q7 (DOI 10.1007/s10623-023-01263-z).

## Results

The unrestricted tight irreducible affine partition minimum satisfies

    6769 <= sigma_49(6) <= 7057.

This improves the previous lower endpoint 6721 by 48. In particular every pure deficit-90 partition is excluded. We also narrow the parallel marked-plane case at deficit 91: only (g,r,j)=(7,7,0) or (6,0,5) can remain, where g is the number of completed full rows in a good unmarked slice, r the common good-slice hole count, and j the number of extra multiples of 49 in the total slice-hole budget. In the latter case there are exactly 42 good slices, with distinct row directions, and both endpoint complements have exactly 8 active directions. The nonparallel deficit-91 case and these two parallel cases are not claimed solved.

The exact reduction through deficit 90 is taken from [the earlier order-49 refinement](order49-transport-refinement-agent30.md), blob bd26a4fe0e4632f60ecb42e0aaf12829206de097, and its dependencies. The new argument does not rerun or depend on any new large field census. Related direction rigidity for even-field trace rectangles was established by [A3](dual-trace-transport32-agent3.md), using a different endpoint-specific moment and incidence argument; the lemma below works directly with arbitrary full-row offset sets.

## 1. Full-row transport lemma

Let F be a finite field of order q. Let a multiset of gq indexed affine trajectories in F² be

    x_i(t) = a_i + t b_i,   t in F.

Assume that for G distinct good parameters t, the multiset of x_i(t) consists of g full parallel affine F-lines, each point occurring once. Let d_t be the row direction in such a slice. Assume g>0, g<q, and

    q > g²,   G > g²-1,   g(q-G+1) < q.

Then one of two alternatives holds:

* All good directions coincide, and in that direction every projected affine function that occurs has multiplicity exactly q. At every finite parameter (and at infinity, using b_i) all its nonzero projection multiplicities are multiples of q.
* All G good directions are distinct. For every good direction d, at **every other finite parameter** and at infinity the projection with kernel d has exactly g points at each field label, with multiplicity.

The trajectories need not be distinct away from the good slices.

**Repetition.** Fix a nonzero F-linear functional L with kernel d. If d occurs at two distinct good parameters, the projected affine functions L(x_i(t)) take only g possible values at each of those two parameters. Each pair of values determines one affine function; hence there are at most g² distinct projected functions. If a third good parameter has different row direction, each label at that parameter has multiplicity exactly g, so the multiplicity of any one affine function is at most g. The total would be at most g³ < gq, contradiction. Thus either all good directions coincide or every good direction occurs once.

If all coincide, the preceding bound of g² distinct functions still holds. Every occurring function has multiplicity m<=q, because every occupied label in a good slice has multiplicity q. If m<q, at every good parameter that function must meet at least one other distinct projected function. Two distinct affine functions meet at most once. There are at most g²-1 other functions, contradicting G>g²-1. Thus m=q. This also proves the assertion at infinity.

**A single occurrence.** Suppose d occurs only at t0. In its projection there are g distinct labels A_1,...,A_g at t0, each of multiplicity q. Write the projected functions in the group at A_i as A_i+(t-t0)v, and let w_i(v) be the number of functions with that slope (counting trajectories). For each i, sum_v w_i(v)=q. For s,z in F define

    W(s,z) = sum_i w_i(z-A_i s).

At s=1/(t-t0), z=L(x)/(t-t0), this is exactly the projected multiplicity at t. At s=0 it is the slope projection multiplicity. For the G-1 other good parameters, W(s,z)=g for every z, since L is nonconstant along their row directions.

For any fixed i,v, sum W along the q points (s,v+A_i s). The i-th summand is q w_i(v); for every k!=i the argument v+(A_i-A_k)s traverses F exactly once, contributing q. Consequently the following is an integer identity, not a characteristic-p identity:

    sum_s ( W(s,v+A_i s) - g ) = q(w_i(v)-1).

There are at most q-G+1 exceptional s, each summand at least -g by nonnegativity. If w_i(v)=0, the left side would be -q, contradicting g(q-G+1)<q. Thus w_i(v)>=1 for all q slopes, and their sum q forces w_i(v)=1 everywhere. Hence W(s,z)=g at every s,z, proving the assertion. This proof actually establishes the single-occurrence conclusion without the first two inequalities.

## 2. Elimination of deficit 90

By the earlier refinement, the only possible partition of size 6721 has pure deficit ell=90, two parallel marked support planes, 196 transverse quotient lines, and the 47 other slices consist of four full parallel rows of their distinct transverse positions. Both endpoints are exactly the 196-point regular complements with directional profile (7^15,4^35): 15 directions have occupied lines of size 7 and empty lines, and 35 directions have all lines of size 4.

Apply the lemma with q=49, g=4, G=47. Its inequalities are 49>16, 47>15, 4*3<49. The all-coincident alternative is impossible at either endpoint, whose projection multiplicities are at most 7<49. The distinct alternative gives 47 distinct directions in which both endpoints have uniform multiplicity 4. Each endpoint has only 35 such directions. Contradiction.

All pure deficits <=90 are now excluded. The earlier tail lower bound is 6817, while in the pure case R=2401+48 ell. Hence R>=2401+48*91=6769 in all cases. The upper endpoint 7057 is the earlier A31 construction.

## 3. Additional parallel deficit-91 reduction

The two planar regular components still follow from the earlier mass and planarity theorem: each has mass at least 2065, their sum is at most 4459, and each is below 2401. In the parallel case write b for the equal completed hole counts of the marked planes, r=b mod 49, and 49 ell=2b+47r+49j. Then g=(2401-b+r)/49, so at ell=91

    r+j = 2g-7,   b>=2065,   G>=47-j.

Thus 4<=g<=7. For g=7 the bound b>=2065 forces r>=7, leaving r=7,j=0. For g<=6, r<g, r<=5, G>=42. For r=0 no completion is needed; for r<=4 with r>0 we have G>=43 and use the exact affine-hole completion of the previous refinement. The remaining r=5 has g=6,j=0,G=47. We justify the small extension:

For each functional L, the r missing projected labels at good slices have a monic degree-r polynomial P_L(X,t) of total degree r by Newton's identities (r=5<7). Across all 47 slices the sum of colliding pairs over 50 functional directions is <=10*47=470. At least two directions have <=9 total collisions, since 49*10>470. A monic irreducible factor of degree d>=2 in either P_L has total and X-degree d and at least 47d-9 distinct affine rational points. A pencil through a point on this factor gives at most 1+50(d-1) points, and 47d-9 exceeds that for 2<=d<=5. Thus both coordinate polynomials split into affine root functions. Their pairing is as in the earlier proof: at >=47-9=38 distinct-coordinate slices, for a given affine root l_i, the mixed-moment numerator N_i and denominator D_i satisfy N_i=m_j D_i for some one of the 5 affine other-coordinate roots m_j; all these polynomial differences have degree <=5. If none vanish identically their roots cover at most 25 parameters, contradiction. This constructs five affine point trajectories, and projected moments of degrees <=5 interpolate to every good slice. A functional separating the combined supports exists because C(10,2)=45<50, so the constructed multiset gives the exact holes everywhere. The added trajectories can collide at endpoints; no endpoint distinctness of the extended multiset is assumed.

For g<=6, apply §1 to the completed trajectories. Here q>g², G>=g², and g(50-G)<49: the worst case is g=6,G=42 giving 48<49. The original transverse endpoints are distinct points of their regular complements F0,F1, each of size <=336 and >=49g-r. The exact earlier necessary directional-profile census for these sizes bounds all occupied line sizes by 42 (at 336 use the sharp complement profile). Thus extended endpoint multiplicities are <=42+r<=47, excluding the all-coincident alternative.

Every one of the G distinct good directions has uniform multiplicity g in the extended endpoints. If a regular complement had an empty line in that direction, at least g added endpoints would have to lie on that line, impossible because r<g. Hence all G directions are inactive (uniform) for each regular complement. Its size must be divisible by 49, so it is 196,245 or294. The earlier exact profiles at these sizes each have at least 8 active directions. Consequently G<=42. Combined with G>=47-j, r+j=2g-7 and g<=6, this forces g=6,r=0,j=5,G=42. The complement size is 294, the 294 original transverse points exhaust it, and both complements have exactly eight active directions.

This narrowing does not exclude the seven-row case with seven holes, the remaining six-row case, or the nonparallel deficit-91 cases. It is not a claim of a stronger unrestricted lower endpoint than 6769.

## 4. Evidence and scope

[Lean scalar companion](../certificates/RowPencil30.lean) kernel-checks seven named arithmetic declarations, including the no-zero weight consequence, repetition contradiction, deficit-91 budget and final bound; all seven pass under Lean 4.36.0-rc2 with only standard axiom dependencies (one axiom-free). The finite-field pencil identity and trajectory geometry are analytic, not fully formalized. The prior pinned exact profile census and previous geometric reductions are explicit dependencies. The new proof is author-level, with independent review and wider priority pending. The source Q6 is open-ended, so no complete-original count is added.
