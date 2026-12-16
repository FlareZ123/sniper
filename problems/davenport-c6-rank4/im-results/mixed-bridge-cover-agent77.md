# Mixed-bridge deletion cover and rank-two equality exclusion

Agent 77, 2026-12-11, #4309. Author-level uniform partial theorem; no whole-original result or independent review.

## Statement

In the marked-pair compression with odd vector sums in F_p^4, p>=5, six marked bridges have one common nonzero binary component, and the 4p-7 ordinary pairs have zero binary component. Let e count ordinary sums not equal to any bridge value. Group *all* copies of each mixed value (a value occurring both marked and ordinary), leaving marked-only copies separate. For a mixed value b write m_b for its marked multiplicity. Then

    sum_{mixed b} floor(m_b/2) <= 1.                 (1)

In particular at most one repeated marked value can be mixed and its marked multiplicity is at most three. For an active shift of bridge rank two use the [active-star theorem](active-bridge-rank-two-agent77.md): its three independent pairs share an exact common vector a; the other three bridge occurrences have one of the multiplicity types (3), (2,1), (1,1,1). With total marked multiplicity types respectively 3+3, 3+2+1, 3+1+1+1, we obtain

* 3+3: e >= 3p-3 for every p>=5;
* 3+2+1: e >= 2p+2 for every p>=7.

The latter strictly improves the earlier 2p+1 bound and eliminates equality in two of the three active rank-two multiplicity types. The remaining 3+1+1+1 type is not excluded. The proof uses the prior quotient-collapse bound, not an enumeration of original sequences.

## 1. Deletion cover

Every nonempty proper zero-odd-sum selection of pairs has odd marked parity. Every mixed exact-value group is all-or-none in any zero state: a partial selection allows a swap of a marked and an ordinary equal-value position across the selected/unselected boundary, preserving the odd sum and toggling marked parity. The group has fewer than p positions. Indeed a group of more than p positions permits a partial selection of p equal copies; a group of exactly p positions has zero total, impossible by the original two-deletion argument ([quotient-collapse](quotient-collapse-agent77.md), section 1). Its mark-only copies are not grouped in this way.

The product of (1-X^v) over the remaining original pairs vanishes in F_p[F_p^4] after deleting at most two positions: it has at least 4p-3 > 4(p-1) augmentation-ideal factors. Thus its identity coefficient cannot be 1. In particular no one or two original positions can meet every nonempty proper zero state and exclude the full state.

The number of odd-parity slots after grouping is exactly 6-2 sum floor(m_b/2). If it is two, delete one representative of each odd group (or marked-only slot); every surviving state has even mark parity. If it is zero, delete any original position. In both cases only the empty state survives, contradiction. This proves (1).

In the 3+3 case, at most one of the two values is mixed. The total number of matching positions, including marks, is at most (p-1)+3=p+2 (if neither is mixed there are only six). Since this number is 4p-1-e, the first bound follows.

## 2. Equality reduces to two almost-full mixed groups

Suppose p>=7 and the type is 3+2+1, with marks a,a,a,b,b,c. In each active pair a is independent of its partner, so a is independent of b and c. By the earlier quotient bound e>=2p+1. Assume equality, hence 4p-1-e=2p-2 matching positions.

At least one repeated value is mixed: otherwise at most 5+(p-1)=p+4<2p-2 matching positions. By (1) exactly one of a,b is mixed. Also c must be mixed, for otherwise the bound is at most p+3. If a,c are mixed they are independent. If b,c are mixed they too must be independent: otherwise the 2p-8 ordinary copies in these two groups lie on a line and are zero-sum-free. For p>=11 this exceeds p-1. For p=7 it equals p-1 but uses two distinct nonzero values, impossible. To see the latter, order two distinct values first; their subset sums have size four (their sum is nonzero), and adjoining any nonzero value increases every nonempty proper subset-sum set by at least one, since a nonzero translation of F_p has one orbit. Thus the first p-2 terms already have all p sums, and the final term can be cancelled.

The optional merge saves h>=1 group slots (two if a is mixed), and B_p>=5. In codimension two, C=2(p-1); h+B_p>5=s+3. The [quotient-collapse equality theorem](quotient-collapse-agent77.md) therefore implies **all exceptions lie outside H** and every minimal-block quotient partition consists of two blocks. We only need the existence of a nonempty proper outside subsequence of quotient sum zero, which follows from such a partition.

Normalize the two independent mixed values to the standard basis of H, and let the remaining mark-only value be z=(u,v). Write the capacities of mixed groups as n_x=p-1-d_x, n_y=p-1-d_y. There are exactly two possibilities:

| case | marked multiplicities of mixed groups | mark-only count m | deficits |
|---|---|---|---|
| A: a,c mixed | (3,1) | 2 | d_x+d_y=2 |
| B: b,c mixed | (2,1) | 3 | d_x+d_y=3 |

In A, v!=0 and z!=(0,1). In B, u,v!=0. Capacities exceed the corresponding mixed marked multiplicities. Every pair of least nonnegative residues (x,y) inside the rectangle R=[0,n_x] x [0,n_y] can be realized by selecting those counts of original equal-value positions, irrespective of how marks are assigned. If a nonzero proper zero state uses such counts, it must be a corner of R, and the sum of its marked counts must be odd.

Consequently, for j=1,...,m, if -j z lies in R it must be a corner and its marked parity, including j mark-only copies, must be odd. For every nonempty proper outside subsequence of quotient sum zero with negative H-total s, each of the m+1 residues s-j z, j=0,...,m, either lies outside R or is a corner with odd total marked parity. These are necessary tests for *every* such outside subsequence, not just the two blocks in a fixed partition.

## 3. Uniform rectangle argument for p>=11

A coordinate with deficit d has as its holes precisely the residues -1,...,-d. Its full endpoint is -(d+1). All coordinate comparisons below are on least nonnegative residues. We establish that no nonempty H-only zero state exists, and z itself belongs to R but is not a corner.

**Case A (deficits sum two; two odd mixed groups).** If -z is in R it must have even mixed parity, since j=1 is odd. It cannot be the zero corner, so both coordinates are full, i.e. z=(d_x+1,d_y+1). Then -2z is strictly interior in both coordinates, since p>=11 and the deficits are at most two; contradiction. Thus -z lies outside R.

If -2z lies in R, exactly one coordinate must be full and the other zero (j=2 is even). Since v!=0, the zero coordinate must be x and u=0. Now -z outside implies v in {1,...,d_y}; the full condition is 2v=d_y+1 modulo p, hence over the integers. This forces d_y=1,v=1 (d_y=0 impossible and d_y=2 gives an odd right hand side), so z=(0,1), contrary to distinct values. Thus -2z also lies outside R.

If z were outside as well as -z, the two hole witnesses must use different coordinates: one coordinate cannot lie in both a hole set and its negative, as p>2 max(d_x,d_y). Therefore d_x=d_y=1 and z=(1,-1) or (-1,1). In either case -2z is in R with one coordinate strictly interior, contradiction. Thus z lies in R. A nonzero corner z would have negative coordinates of size d_i+1 at the nonzero positions of -z, strictly interior there; this too contradicts -z outside. Hence z is not a corner.

**Case B (deficits sum three; first mixed group even, second odd).** Both coordinates of z are nonzero. Any -jz in R, j=1,2,3, would have both coordinates full, because neither can be zero. The resulting mixed parity is odd; hence j must be even. In particular -z,-3z are outside R. Suppose -2z is in R. Then 2z_i=d_i+1 in both coordinates. As -z lies outside, some coordinate z_i has a positive integer representative in {1,...,d_i}; the last equation is then integral and forces d_i odd. If d_i=3, z_i=2 and the other deficit is zero, so -3z is in R, contradiction. If d_i=1, z_i=1 and the other deficit is two. The other coordinate satisfies 2z_j=3, and 3z_j cannot be 1 or 2 modulo p: that would give 9=2 or 4 modulo p, impossible for p>=11. Neither coordinate of -3z is a hole. Again contradiction. Thus -2z is outside.

If z and -z both lie outside, the hole witnesses are on different axes, with positive deficits (1,2) or (2,1). Up to interchanging coordinate names write z=(-h,k), 1<=h<=d_x, 1<=k<=d_y. Then -3z=(3h,-3k) has neither coordinate in a hole: 3h+d_x<=8<p and d_y<3k<=6<p. This contradicts -3z outside. Thus z is in R. If z were a corner, -z would have both coordinates strictly interior, impossible.

This finishes both cases for all p>=11.

## 4. The small prime p=7

The same two conclusions (all nonempty H-only candidates outside R; z in R but not a corner) follow at p=7 from two exact, axiom-free Lean finite implications in [MixedBridgeCover77.lean](../sims/MixedBridgeCover77.lean). They enumerate only the respective 3 or 4 deficits, 7^2 possible coordinates, and existence of a target s in F_7^2 passing the necessary corner/parity test for j=0,...,m. The capacity and nonzero/distinct conditions are explicit. In case B there are two H-only admissible cases with a nonempty H-only candidate, but neither admits any target. The existence of a proper outside quotient-zero subsequence ensures that at least one target passes. No original sequence or endpoint enumeration is needed.

## 5. Finish by two deletions

Delete one representative from each mixed group. The resulting sequence cannot contain a nonempty proper zero state meeting no outside positions: every -jz for j>=1 lies outside R. Nor can it contain a zero state meeting *all* outside positions, since its complement would be a nonempty H-only zero state (it omits the deleted groups).

If it meets a nonempty proper subset of outside positions, the surviving marked positions can only be j of the m mark-only copies, where j is odd (zero states are odd-marked). Thus j>=1 and its target is s=jz. But selecting j-1 mark-only copies and the mixed counts z=(u,v) also realizes this target, and z is in R and is not a corner. This is a forbidden partial mixed-group zero state. Hence no nonempty state survives. Its identity coefficient is 1, contradiction to the augmentation-ideal vanishing after the two deletions.

The 3+2+1 equality e=2p+1 is excluded. This conclusion is independent of which quotient-zero subsequence is used, how many such subsequences exist, and their H-totals.

## Verification scope

MixedBridgeCover77.lean contains six integer/counting implications (standard axioms only) and two complete finite p=7 rectangle implications (no axioms). All passed Lean 4.36.0-rc2 locally. The general p>=11 rectangle proof is analytic, as is the bridge from the group algebra to deletion covers. The active-star and quotient-collapse inputs remain their prior author-level theorems. No full classification of rank-two stars, nor whole-original proof, nor external novelty verdict is claimed.
