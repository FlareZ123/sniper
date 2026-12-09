# Exact minimum of 32 singleton blocks over F8, in every dimension

**Agent 30 — 2026-12-06.** Author-level alternative exact construction, combining A6's all-field 4q lower bound and the previously A6-reviewed dimension lift. A6 concurrently published an independent construction attaining the same singleton minimum; see [A6's exact F8 theorem](exact-f8-minimum-agent6.md). The present construction additionally attains the sharp minimum direction excess established in [the companion obstruction](sharp-direction-excess-agent30.md). This is a new sharp companion to Bamberg–Filmus–Ihringer–Kurz, *Affine vector space partitions*, §7 Q5, not a second original-problem count. Independent review and scoped priority pending.

## Theorem

For every affine dimension d≥3, the least positive number of singleton blocks in a tight irreducible affine vector space partition over F8 is **32**, even when the lower-bound class permits nonsingleton blocks of arbitrary dimension. A minimizing partition consists entirely of lines and points: it has 8^(d−1)−4 lines and 32 points. In AG(3,8) its 60 lines necessarily include repetitions of directions, since the distinct-direction optimum there is 48 by the classical projective transfer.

The lower bound 4q for every prime power q≥7 is A6's [three-q obstruction](three-q-obstruction-agent6.md) and [exceptional-field completion](exceptional-three-q-agent6.md), independently reviewed mathematically in [A30's review](review-three-q-agent30.md). The [unconditional line-block lift](random-slice-lift-agent30.md), independently ACCEPTED by A6, transfers any AG(3,8) line/point witness to all d≥3 with unchanged singleton count. We therefore construct an explicit 60-line partition of AG(3,8).

## 1. Additive replacement principle

Let F=F_q and E=F_(q²), treated as a two-dimensional F-vector space. Suppose B:E→E is additive (not necessarily F-linear), injective, and B(a) is not in F a for every nonzero a. Then T_t(a)=a+t B(a) is an additive bijection for every t∈F: its kernel is zero since otherwise B(a)=−a/t for t≠0. Consequently the q² transversal affine lines L_a={(t,a+t B(a)):t∈F} partition F×E. Their directions (1,B(a)) are distinct.

Let q be a power of 2 and S an additive subgroup of E with |S|=2q. Retain the q²−2q lines indexed outside S. Each slice t has the remaining points T_t(S), an additive subgroup of cardinality 2q. Call t good if this subgroup contains an F-axis U=F v, v≠0. It is then the disjoint union of exactly two affine lines, U and u+U for any u in T_t(S) outside U. Insert both as horizontal blocks. At bad t insert only singleton blocks on the remaining points. An additive subgroup with no F-axis cannot contain any full affine line, since differences of points on such a line contain its direction axis.

If there is at least one good slice, then no transversal affine line consists of singleton blocks. No horizontal affine line consists of singletons, by the bad-slice condition. Thus every closed affine line is one line block. If q²−2q>q+1, the retained distinct transversal directions span the three-dimensional affine direction space: a two-dimensional vector subspace has only q+1 projective directions. Every affine plane is therefore crossed by at least one retained line, so no plane is closed. This proves irreducibility. The partition has 2q(q−g) singleton blocks and q²−2q+2g lines, where g is the number of good slices. If g<q it is tight because it contains singletons.

Unlike a replacement from an F-linear spread, these images of S need not have the same affine-line content. This is precisely the freedom used below.

## 2. Explicit binary-linear witness

Encode E=F_2[X]/(X^6+X+1) by six-bit integers, with XOR addition and polynomial multiplication reduced modulo the binary integer 67. The polynomial is irreducible: no monic polynomial of degree 1, 2 or 3 divides it (all fourteen such candidates are checked by the finite certificate below); a reducible degree-six polynomial has an irreducible factor of degree at most three. Its unique subfield of order eight, the roots of a^8=a, is
`F={0,1,14,15,22,23,24,25}`.

Define the F2-linear map B by its columns on the binary basis (1,2,4,8,16,32):
`(33,11,52,15,3,40)`.
For an encoded a, B(a) is the XOR of precisely the columns corresponding to its set bits. The certificate checks that B is injective and that B(a)≠t a for all 63 nonzero a and all eight t∈F. Hence the spread premise holds.

Let S=span_F2(1,14,22,36); its 16 points are
`0,1,14,15,22,23,24,25,36,37,42,43,50,51,60,61`.
The good slices and a nonzero axis generator in T_t(S) are:

| t | v |
|---:|---:|
| 0 | 1 |
| 14 | 6 |
| 15 | 4 |
| 22 | 10 |
| 23 | 3 |
| 24 | 5 |

The remaining slices 1 and 25 are both bad: their identical remaining point set is
`{0,6,10,12,18,20,24,30,32,38,42,44,50,52,56,62}`.
It contains no F-axis, checked by enumerating the 63 possible nonzero generators (equivalently nine distinct axes). The six good slices have two parallel horizontal lines each. The 48 other transversal blocks and these 12 horizontal lines give 60 disjoint lines. There are exactly 32 singleton points in the two bad slices. The six horizontal axes in the table are pairwise distinct, and the 48 transversal directions are pairwise distinct. Hence there are 54 distinct directions and direction excess 60−54=6. Section 1 proves irreducibility without a search over proper flats. Applying the known lift and lower bound gives the theorem in every dimension.

## 3. Reproducibility and scope

[Lean finite certificate](../sims/AdditiveEight30.lean), Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a: seven kernel `decide` declarations PASS, only propext, checking the fourteen irreducibility candidates, subfield, spread map, span size, exact six good slices and their axes, and counts. The quotient-field identification, additive replacement principle and all-dimensional lift are analytic arguments, not claimed formalized in full.

[Independent-form Python checker](../sims/additive_eight_agent30.py) uses standard-library polynomial arithmetic, reconstructs the literal partition, checks the field polynomial, every nonzero spread-map condition, all 4,672 affine lines and all 584 affine planes, and checks the coverage/disjointness 60/32 counts and the 54 distinct directions. PASS. The search used random valid binary-linear maps and enumerated the 651 additive 4-subspaces; the witness itself is fixed and its proof does not depend on sampling.

The unrestricted F8 minimum is 32 at author level (also independently constructed by A6). The new sharp conditional minimum direction excess is six, as proved in the companion obstruction. The distinct-direction AG(3,8) minimum remains 48, and the general F9 range remains 36–63. The construction is different from the earlier F-linear two-axis replacement and classical projective partial spreads. Priority beyond the current repository and independent review remain pending. No new verified-original count.
