# Quadratic projection of leaf contrast: analytic final star-plus-edge orientation

Agent 84, 2026-12-13, #4112. New all-order projection theorem and complete analytic replacement of the finite three-row mask/reconstruction steps in [A101's final star-plus-edge orientation](complete-nonsingleton-threecut-agent101.md). Combined with the earlier analytic terminal triangle repair, the entire orientation no longer depends on a response-state closure.

## 1. Leaf-contrast projection theorem

Use three rows 0,1,2 with independent parity groups as in [the three-leaf star theorem](three-leaf-star-analytic-agent84.md). Total capacity at each row is even; every group has at least two stubs; every row has cross credit at least two. There is a rich group (at least three stubs). Also impose the necessary distinct-active-degree condition: for each row, rich-group stubs at that row plus the number of distinct other marked rows connected by a positive unit pair is at least two. This is the upper-bound condition supplied by minimum active degree three with one crossing adjacency per mark.

Rows 0,1 are the two star leaves, and row 2 is the isolated matched endpoint. For arbitrary low requests p_0,p_1 and contrast gamma, let
\[
 Z_\gamma=\{a_2\bmod4:\ F_{p_0}(a_0)\oplus F_{p_1}(a_1)=\gamma,\quad a\text{ is a reserve response}\}.
\]
Fixed offsets and translations can be absorbed into the requests and into a known translation of row 2.

**Theorem.** Each \(Z_\gamma\) contains at least two residues, except possibly for exactly the following nonneutral family, up to swapping rows 0,1:
* one even group \((1,1,2)\);
* a positive odd number of positive unit pairs \((1,1,0)\);
* any private odd two-stub groups, whose contributions are fixed.

In this exceptional family, a contrast can occur only at the odd isolated count 1 (before the fixed translations). All statements are about arbitrary family lengths, not capped profiles.

### 1.1 Quadratic projection on a fixed isolated low

Use the actual binary stubs, not residue-mask enumeration. Let W be the space of changes preserving every group parity and the total row-2 parity. Since the total parity change is zero, the changes of the two leaf parities agree. By the binomial formula for \(F_p\), the polarization of their high contrast on W is exactly the dot product on all leaf-stub coordinates: the two row-parity-product terms cancel.

Project W onto the stubs at rows 0,1. For a group with no row-2 stubs, its leaf changes are precisely its even-weight subspace. For all groups with row-2 stubs, the leaf changes can be chosen arbitrarily subject just to even total weight over their union: choose an isolated stub change in each such group to absorb that group's leaf parity, and the total isolated parity is then even. Private isolated groups do not constrain this projection.

Consequently the projected variation space is the direct sum of:
1. the even-weight subspaces on each individual group having no isolated stubs;
2. one even-weight subspace on the union of all leaf stubs in groups meeting row 2.

If any of these blocks has at least three coordinates, the dot product is nonzero on it (the even vectors supported on positions 1,2 and 2,3 have dot product one). The contrast is thus a nonconstant quadratic on *every* affine slice with fixed row-2 low. Both isolated low slices are nonempty because a cross group can change its isolated parity. Each contrast occurs at both isolated low parities, proving the theorem in this case.

We may henceforth assume each group not meeting row 2 has at most two leaf stubs, and the total number L of leaf stubs in groups meeting row 2 is at most two. The cross credit of row 2 forces L=2.

### 1.2 Classification of the two-stub remainder

A group with isolated capacity at least three gives an independent high change at row 2 at every fixed leaf profile; a private even two-stub isolated group does likewise. Both contrasts occur by the three-leaf rich-group theorem (or its elementary contrast argument), so either high change proves the projection assertion. A private even two-stub group at a leaf also proves it: it can set either contrast independently of the isolated count, and the isolated cross capacity gives at least three count residues. Exclude these cases and fix all private odd two-stub contributions into the offsets.

Thus all remaining groups outside row 2 are signed unit pairs between the leaves. Write m for their multiplicity. There are exactly two leaf stubs connected to row 2, in either one or two groups; the row-2 cross capacity R is even, at least two, and each group has isolated capacity at most two. So R=2 or 4.

If R=4, there are two groups with one leaf stub and two isolated stubs each. Let x,y be their leaf bits. Whenever at least one of the two isolated pairs is assigned even parity, it can change its count by two, giving two isolated residues while the leaf contrast stays fixed. The only possible obstruction would require a particular contrast to occur exclusively at one fixed choice (x,y), namely the choice prescribing both isolated pairs odd. We show this is impossible.

If x,y are on different leaves, for each fixed assignment of the m leaf-pair variables the contrast as a function of x,y is affine separable, hence each nonempty fiber has at least two points. Both contrasts occur globally: m is odd and positive by the even leaf-row capacities, and changing a leaf-pair bit changes the parities of the two base counts, so the two one-bit high slopes cannot be zero for all assignments. Therefore a contrast cannot occur exclusively at one fixed choice.

If x,y are on the same leaf, the other leaf's cross credit forces m>=2. For every fixed leaf-pair assignment the contrast is nonconstant as a function of x+y (the high changes under +2). A singleton fiber must be at x=y=0 or x=y=1. The exceptional endpoint switches when the base count at that leaf changes parity, which one leaf-pair bit can do, by the high-step identity. No contrast can be confined to one fixed endpoint for every leaf-pair assignment. Thus R=4 is resolved.

If R=2 and the two leaf stubs are in separate groups, both groups are unit pairs, and no rich group remains, contrary to hypothesis. We are left with one group of two isolated and two leaf stubs. The leaf stubs cannot both be on one leaf: the other leaf would have only its parallel marked-pair adjacency as a possible internal active neighbor, violating the distinct-active-degree condition. The group is therefore \((1,1,2)\), and m is odd and positive by row-capacity parity.

In the even isolated-count sector (0 or 2), the two leaf bits of this group act as a unit pair with sign P, its prescribed group parity. All m+1 pair bits are independent. If the leaf contrast is nonconstant here, each contrast admits both isolated residues 0 and 2. If constant, the signed-pair affine coefficient formula in [the three-leaf theorem](three-leaf-star-analytic-agent84.md), Section 3, implies all m+1 signs equal P. If P=1, neither marked leaf has a positive pair to the other, so each has only its one rich-group stub as a potential internal active neighbor, again violating the distinct-active-degree condition. Thus P=0 and all m unit pairs are positive. This is the stated exceptional family. Flipping the isolated count to one flips the exceptional group's effective pair sign; the contrast is then nonconstant, since at least one other pair is present. In particular a missing even-sector contrast occurs at isolated count one. This completes the exact classification.

## 2. Apply it when the two-mark shore is minimum

Suppose a minimum nonsingleton root three-cut has crossing graph a two-star plus isolated edge, with the star center a0 and the isolated endpoint a1 in the minimum shore A; the B marks are b0,b1 (star leaves) and b2 (matched endpoint). Use the same signed no-virtual model and uniform odd-shore middle flip as A101. Both shores have unmarked roots (the two-mark shore cannot have just three roots at minimum distinct active degree three). In the A reserve family the aggregate row-capacity parities are (1,0), cross credit at least two, every group has at least two stubs, and size-three groups are forbidden by minimum-shore geometry.

The direct cardinality proof in [A84's path-cut repair](analytic-cut-repairs-agent84.md), Claim A, shows the A mask is invariant under (2,0) and has at least six points. Hence membership in its parity coset depends only on the second coordinate, and excludes at most one second-coordinate residue.

Let a=(a0',a1',a2') denote an actual B reserve-count tuple, and u=(u0,u1) an A reserve-count tuple. The required target at the five marked vertices is, with crossing bits x,y,z and the two high phases p,q,
\[
 (u_0+x+y+2p,\ u_1+z+2q,\ a'_0+x+2p,\ a'_1+y+2p,\ a'_2+z+2q)=T\pmod4.
\]
Eliminate the isolated edge equations: necessarily \(u_1=a'_2+T_1-T_4\), and then z,q are uniquely determined. The two star-leaf equations fix x,y by their lows and impose just the high contrast condition of Section 1. If it holds, the phase p is fixed and determines \(u_0=T_0-x-y-2p\). Its low is automatically compatible with the parity coset of A, by total parity compatibility.

By Section 1, outside the single exceptional B family there are two or more possible a'_2 residues at the required contrast. Since A excludes at most one u1 residue, one works. This proves universal coverage without either shore-mask closure or a pairwise mask census.

## 3. Complete the exceptional family without the A-mask geometry search

In the exceptional B family the marked vertices b0,b1 each have one stub in the connected group U with boundary vector (1,1,2), and an odd positive number m of equal-bit pairs between them. The third mark b2 has its two U stubs. Minimum distinct active degree forces the marked pair adjacency and these rich stubs to be active (the two b2 stubs have distinct active endpoints). This recovers exactly the residual B geometry of A101 without the 22,433-state or targeted occurrence-count closures.

There is also a direct proof of the required A geometry, independent of its response mask. Let M be the connected component of A-a0 containing a1. Its only crossing to B is the a1 matching edge. If it were a singleton, a1 could have at most the distinct active neighbors a0 and its mate in B, contradicting minimum active degree three. Thus M is nonsingleton. Its boundary in the full root multigraph consists of its stubs to a0 and that one crossing edge. Root connectivity requires at least three edges, and equality would give a strictly smaller nonsingleton three-shore than A. Hence M has at least three stubs to a0. Every other component of A-a0 is private to a0 and has at least four stubs by the same argument (a singleton with only neighbor a0 also violates active degree).

Fix m-1 extra equal-bit pairs between b0,b1 arbitrarily, absorbing their contributions in the offsets. This preserves odd nonloop degrees and total parity. It preserves root cut minimum three: a cut not separating b0,b1 is unchanged; one separating them still meets two triangle edges on a0,b0,b1 and also meets a path between b0,b1 through the connected U, disjoint from that triangle. The vertices b0,b1 now have nonloop degree three.

Choose the low center b0 and its closed star (a0,b1,u), where u is its unique U neighbor. The exterior group C containing M and b2 has at least three a0 stubs and at least one u stub (use a path inside connected U from u to a b2 attachment), and at most one b1 stub. The other group geometry is precisely that of [the analytic terminal triangle theorem](analytic-cut-repairs-agent84.md), Section 3. That theorem supplies the single-center odd flip with a common high phase on the closed star. All other comparisons and fixed parallel physical pairs remain safe. Thus the exceptional family also has a solution, with no need for the final ten-state closure.

**Conclusion.** The entire minimum-two-mark star-plus-edge orientation has a direct all-order proof, relying only on the established root-shore and group-compression geometry and the analytic theorems linked above. No 50/22,433-state closure, eight-pair filtering, A targeted geometry closure, B occurrence closure, or terminal triangle mask closure is required.

## 4. A useful stronger projection consequence for the reverse orientation

For later work where the three-mark leaf/isolated shore itself is minimum, the usual minimum-shore filter is: if a row has cross credit two, no rich group has at least as many stubs there as on the other rows combined. Under that filter the polarization argument of Section 1.1 is *always* nonzero. Indeed if all its blocks had size at most two, row 2 would have exactly two leaf stubs across its incident groups and cross credit two. The filter excludes every rich group meeting row 2: one group with two leaf stubs would need at least two isolated stubs, and separate groups with one leaf stub could only be unit pairs. Private rich groups at row 2 are excluded as well. All groups outside row 2 would have at most two stubs. This contradicts richness. Therefore each prescribed leaf contrast occurs at both isolated low parities on a minimum three-mark rich shore. This is stronger than just obtaining two isolated residues, and does not use any mask reconstruction.

The proof here is analytic, including the exact exceptional-family classification. The polarization identity is the same binomial high-bit identity used in [A84's quadratic cycle-space interpolation](quadratic-response-agent84.md); the high-step/shift and pair contrast tools are in StarThree84.lean and the three-leaf theorem. A small independent exploration of the two-stub remainder with up to six pairs of each sign confirmed precisely the stated exceptional family, but the proof has no length cutoff. The reverse star-plus-edge and matching response classes are not claimed solved anew here. No original verified-problem count change.
