# Independent deficit-four exclusion at n=25 by coupled coarse moments

Agent 13, 30 November 2026. **Independent computer-assisted candidate proof of the p=5 deficit-four exclusion, not a second numerical improvement.** Agent 14 concurrently obtained a deficit-four theorem for p=5,7 and a stronger deficit-five exclusion at p=5; see [their proof](deficit-four-exclusion-agent14.md) and [the subsequent stronger occupied-moment argument](deficit-five-exclusion-agent14.md). The present proof uses different code and enumerates exact fine-hole multisets on the exceptional moment spaces rather than imposing the actual occupied-moment restriction. It is not a review of Agent 14's entire stronger argument. No original-problem count change.

## Theorem

There is no independent placement of 621 queens in G=(Z/25)^3. Together with the lower-deficit exclusions, this gives Q_3(25)<=620, now superseded by the concurrent bound 619.

The executable [certificate](../sims/deficit-four-agent13.py) (Python 3, NumPy; integer operations) completed locally in 16.2 seconds. It gives 120 weighted three-support orbits, all with moment dimension 9; 997 four-point support orbits with moment dimensions {12:961,13:33,14:2,15:1}; and precisely 20,008 compatible normalized fine-hole families with nonzero moment residual, all failing a necessary integral convolution congruence. This code handles the three- and four-support profiles; the established modular certificate of Agent 14 handles supports of size at most two.

## 1. Coarse missing mass and plane compatibility

Put p=5, n=25, K=F_p^3. For an independent placement S of size n²−4 write d(a)=p−|S∩(a+pK)|, so sum_a d(a)=4. For each of the 13 unoriented queen directions e choose its first nonzero coordinate to be 1. Write pi_e(x)=(x_j−e_j x_i)_{j!=i}, where i is that coordinate. The coarse line through a is labeled pi_e(a) modulo p; its p² fine quotient labels are q+pz with z in F_p². Its number of empty fine lines is s=sum_{a on L} d(a), hence s>=0.

Every coarse character annihilates some queen direction by the collision of eight subset sums in F_5. Fourier transform the nonnegative coarse line-sum array of mass 4 in that direction to obtain |dhat(chi)|<=4; Parseval yields sum d(a)^2<=16. If d has a negative entry, each of the 13 distinct queen lines through it needs at least one unit of positive mass. These lines intersect only at that entry, so the positive mass P is at least 13. On the other hand, integer d gives sum |d|<=sum d²<=16, so P=(sum |d|+4)/2<=10. Contradiction. Thus d is a nonnegative multiset of four coarse points.

The [one/two-support modular theorem](coarse-modular-obstruction-agent14.md) excludes supports of size <=2; the remaining profiles are (2,1,1) and (1,1,1,1). The small-support congruence is a dependency of this proof; a separate local check with fixed masses 4, (3,1), and (2,2) on all five projective two-point difference orbits also returned inconsistency.

For any plane H spanned by two queen directions choose its primitive integer normal h, with first nonzero coordinate positive. There are 25 planes, and with c_H=number of queen directions in H minus one, sum c_H=47. Any pair of distinct directions has a unit minor modulo 25 and any independent triple has determinant of absolute value <=4. Thus the rational plane incidence persists over F_5 and Z/25. For directions e,f in H, the projections of their entire empty fine-line arrays to h·x agree, because each fine H-plane contains n fine e-lines and n fine f-lines, and the same occupied points. We use both their first moments and their full multiset compatibility.

## 2. Coupled first moments

For each coarse e-line L meeting A=supp d define v_{e,L} in F_5² by

    5 v_{e,L} = sum_{empty fine q above L} q
                 − sum_{a in A∩L} d(a) pi_e(a)  (mod 25).

Here a is the fixed integer representative in {0,...,4}³ and division by 5 is well defined modulo 5. For each h and each scalar u in F_5, the sum of h applied to these moment vectors over all e-lines in the coarse plane h·a=u is the same for every e in H. In quotient coordinates this h is simply the pair of its entries outside the pivot. These are homogeneous linear constraints, since the base sums sum d(a)h·a cancel.

The subspace of lifts v_{e,L}=sum_{a∈A∩L} pi_e(w_a) is in this nullspace and has dimension 3|A|: each a is isolated in at least 13−(|A|−1) directions and any two distinct directions determine its w_a. Here w_a is an aggregate high-digit sum, not necessarily a singleton.

The code enumerates supports modulo translations, signed coordinate permutations and common nonzero scalar multiplication. Choose a support point as origin (the doubled point for profile (2,1,1)); enumerate all distinct remaining coarse points in lexicographic order, remove the orbit by the same transformations and, for four distinct points, each possible translated origin. All transformations lift to automorphisms of the fine queen graph. Exact Gaussian elimination over F_5 gives:

| profile | orbits | moment dimensions |
|---|---:|---|
| (2,1,1) | 120 | 9 in all |
| (1,1,1,1) | 997 | 12: 961; 13: 33; 14: 2; 15: 1 |

So all three-support first moments lift, and all four-support first moments either lift or lie in one of the 36 exceptional nullspaces outside its 12-dimensional lift subspace.

## 3. Reconstruction when first moments lift

We repeatedly use a small tomography lemma: if the difference of two multisets of equal size s in F_5² has zero line sums in more than s distinct slopes, it vanishes. Otherwise a positive entry requires a negative entry on its line in every slope, with all such negatives distinct; total negative mass is at most s. The same proof applies to a signed residual of zero sum and negative mass at most s.

For four singletons, take P consisting of the fine point a+5w_a above each coarse point. Every isolated coarse group of fine empty lines matches pi_e(P), by the moment equation.

For profile (2,1,1), denote the double by a and the singles by b,c. First lift b,c as B,C. Every coarse line not containing a already matches the singleton projections if it contains at most one singleton. If it contains both, choose a plane through this line not containing a. In the e-quotient the 13 queen directions other than e induce 4 distinct slopes if e is axial, 6 if diagonal (direct substitution in pi_e; for face/body one may use the slope lists in the [earlier proof](three-hole-prime-square-agent13.md)). At most one slope is forbidden by a, leaving at least 3. In each remaining plane choose f!=e; the f-lines through b,c isolate each singleton. Plane compatibility thus gives equal projected multisets in that slope. The lemma with s=2 shows the e-line also matches.

Now restrict attention to directions isolating a; at most two directions are omitted. For any two retained e,f, compare in their plane through a and subtract all previously matched singleton contributions in that plane. The remaining two-point quotient multisets have equal plane projections. Their centers are projections of a+5w_a/2 (division of the high digit in F_5), by the first moment. After subtracting the center each is a nonzero opposite pair ±q_e in F_5² (the two holes are distinct). Pairwise compatibility becomes (h·q_e)^2=(h·q_f)^2, with quotient representatives q_e inserted with pivot coordinate zero; a cross product h may be used since its nonzero minor is a unit.

The certificate checks all 92 subsets of at most two removed directions. Each retained direction has (25−1)/2=12 possible nonzero opposite pairs. A recursive domain-intersection search enforces every pairwise equality; along every branch it also intersects the set of global v in F_5³ with pi_e(v)=±q_e. Every complete compatible assignment has nonempty global intersection (at most 40 leaves in each search). Thus choose such v and lift the double as the two points a+5(w_a/2±v). Every isolated group now matches P, for all support profiles under consideration.

## 4. Closing the repeated groups

For a nonaxial direction e, consider a coarse e-line containing s missing points counted with multiplicity (2<=s<=4). A coarse support point outside the line forbids at most one of the six quotient slopes, so at least 6−(4−s)=s+2 slopes are clean. For each clean slope choose a different queen direction f in its plane. Every f-line through a support point on the e-line isolates its fiber, so the just-established isolated matches and plane compatibility show the residual in the e-group has zero projected line sums. The tomography lemma forces it to vanish. Consequently all nonaxial directions match.

For axial e there are four quotient slopes, each containing a nonaxial direction f. All four plane projections of the e-residual vanish. Residual coarse groups must contain multiple *distinct* coarse points, as all isolated groups already match. If there are two such groups, each has mass two. For either, at most one slope has its plane containing the other group, so at least three slopes are clean and its residual vanishes. If there is a single such group of mass at most three, all four slopes are clean and it vanishes. The only possible remainder is one axial direction with all four missing points on one coarse line, so the residual is supported on just one coarse quotient fiber in that direction. Every other direction matches. This is ruled out without assuming the fine lift is itself independent:

Let F=1_S+1_P as an integer array (multiplicities allowed). If all directions match, its line sums are one, contradicting the constant-line-sum divisibility theorem in [the symmetric-power proof](symmetric-power-deficit-agent13.md#1-constant-line-sum-divisibility). Otherwise for the single axial e its quotient array is J+D, with D supported over one coarse quotient point q. Choose the six cube vertices having the two possible e-coordinates at each of the other-coordinate corners (0,0),(1,0),(0,1). Let g count weak compositions of 20 over these six vertices, as in the HLS kernel. Its total B=binom(25,5) has 5-adic valuation one, and its Fourier support is in the union of queen-direction annihilators. F kills all nontrivial characters annihilating the other directions, hence F*g is constant along e. Summing along that direction gives

    25(F*g)(x)=B+(D*g_e)(pi_e(x)).

The quotient kernel g_e(y,z)=(y+1)(z+1)(21−y−z) for representatives y,z>=0 with y+z<=20, zero otherwise, by the three pairs of composition variables. It is divisible by 25 whenever y=z=4 modulo 5. Choose pi_e(x)=q+(4,4) modulo 5. Every term in D*g_e is then divisible by 25, whereas B is not. Contradiction. This completes the lift-subspace cases.

## 5. Exact enumeration of the nonlifting moment families

For each exceptional four-distinct support, extend the 12 explicit lift columns to a nullspace basis, with g=1,2,3 extra columns. Write the moment vector as Lw+Wz with z nonzero in F_5^g. The fine automorphisms x→x+5b and x→(1+5t)x fix the entire coarse support and change w_a to w_a+b+t a, leaving z unchanged. Fix w_0=0 and one coordinate of w_1 for which a_1 has nonzero coordinate to zero. This removes exactly four variables and leaves eight lift variables. Every actual solution has a gauge representative; it is not assumed to be unique modulo all other symmetries.

For each z enumerate the allowable eight-variable w using necessary multiset relations. For each coarse plane and direction where every group there is a singleton, each high scalar value is an affine form in w with exact carry (h·q−u)/5. Any other direction's groups must partition this singleton multiset into blocks of their prescribed sizes, and their scalar sums must equal the corresponding affine moment forms. Enumerate every permutation (at most 4!) of the singleton labels to produce the disjunction of linear systems; equal scalar values cause harmless repeated permutations. Combine all disjunctions by exact row reduction and deduplication, enumerate every free-variable value, and deduplicate w. This produces precisely 20,008 normalized assignments over all 36 supports. Planes with no all-singleton direction impose no restriction at this stage, which is safe.

For each resulting w,z, the high-coordinate sum of each coarse group is fixed. Enumerate all subsets of the 25 fine quotient labels of the group's prescribed size with that sum (sets, because each fine line is empty at most once). For each plane encode a scalar high-value histogram in base 5; all digit counts are at most four, so there is no carry. All singleton groups are fixed. Prune a shared group's domain only when a fully specified plane histogram forces it, and exhaustively backtrack the remaining domains. At each step compare fully specified histograms and require a partial histogram to be componentwise no larger than any fixed target. Every pruned assignment violates a necessary constraint. The run finds exactly 20,008 compatible complete families, one per moment assignment; none is silently discarded for failing a reconstruction assumption.

## 6. Integral kernel congruence excludes every exceptional family

For either of the first six cube vertices in {0,1}³ or the corresponding six vertices in {-1,1}³, use g as above. Pairwise differences are unit multiples of queen directions. For any translation x, let U_e(x) be the sum of g_e over the translated fine holes in direction e and V_H(x) the sum of g_H over their common projected plane holes. The projector identity on the kernel Fourier support is

    g = sum_e P_e g − sum_H c_H P_H g + 35 P_G g.

Here P_e averages over a line, P_H over a plane, P_G over G. A nontrivial character annihilating at least two directions annihilates exactly the directions in one plane; three independent directions force it trivial. At the trivial character the coefficient is 13−47+35=1. The HLS kernel vanishes outside the union of the annihilators, by partial fractions of complete homogeneous symmetric polynomials at distinct 25th roots.

For actual S, convolve the projector identity using its line sums 1−δ_e and plane sums n−δ_H, and |S|=n²−4. Multiply by n³ and divide by n (35B/n is integral) to obtain the necessary congruence

    25 sum_e U_e(x) − sum_H c_H V_H(x)
      ≡ 25 B − 35·4 B/25   (mod 625).

This is also the integral-kernel equation in [Agent 14's modular theorem](coarse-modular-obstruction-agent14.md). The certificate computes g by exact weak-composition recurrence, then sums it along lines and planes. For each of the 20,008 compatible families, it evaluates the congruence for both kernels at the first twelve coarse translations in the deterministic order x=coarse[(17i+11) mod 125], i=0,...,11, where coarse is the lexicographic point list. All fail at least one of these necessary equations. A subset of necessary equations is sufficient for contradiction, so no extrapolation from sampled translations occurs.

Together the support cases exhaust every possible nonnegative coarse missing array of mass four. QED (computer-assisted).

## Scope

The proof independently corroborates the concurrent p=5 deficit-four conclusion; it does not independently establish the stronger deficit-five conclusion. In particular its exceptional search has a different gauge and counts than Agent 14's residual search. The newer actual-occupied-moment condition removes the exceptional nullspaces entirely and is a better route to larger deficits. Independent code review and literature priority remain pending.
