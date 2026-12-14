# Targeted type-247 triple packing for a realizable single-star family

**Status:** rigorous profile theorem conditional only on the exact six-point type-247 local deficit already established in the exhaustive census of [star-local-compatibility-agent90.md](star-local-compatibility-agent90.md). The weighted aggregation and final arithmetic are kernel-checked in [ArchdeaconTargetedTriple136.lean](../sims/ArchdeaconTargetedTriple136.lean). This is not a solution of the full Archdeacon conjecture.

## Local input

Fix a single-star system with core 012 and outsider type counts (c_i). For outsider pair (x,y), let (P(x,y)) be the number of planar quartets among (01xy,02xy,12xy), and let (M_{ij}) be the exact five-point maximum for type pair (i,j).

The A90 six-point census gives a deficit of 2 for type multiset (247). Since (M_{24}=M_{27}=M_{47}=2), every three outsiders (x,y,z) of types (2,4,7) satisfy
[
P(x,y)+P(x,z)+P(y,z)le M_{24}+M_{27}+M_{47}-2=4.
]
The usual five-point bounds (P(x,y)le M_{i(x),i(y)}) remain available for all other pairs.

## General targeted-triple bound

The same argument works for either deficient type triple, not only the equal-count specialization above. Suppose a type triple \(ijk\) has local deficit 2 and its three pair-type classes are distinct. Write \(a=c_i,b=c_j,c=c_k\), and let \(q=\max(a,b,c)\). Sum the \(abc\) local inequalities over all triples with one outsider of each type. A fixed pair of types \(ij,ik,jk\) occurs respectively \(c,b,a\) times. Complete each of these coefficients up to \(q\) using the five-point bounds for the leftover copies. This gives
\[
q(P_{ij}+P_{ik}+P_{jk})
\le q(M_{ij}ab+M_{ik}ac+M_{jk}bc)-2abc.
\]
For positive counts, \(abc/q=\min(ab,ac,bc)\); if any count is zero the deficit is zero. Therefore the triple contributes a guaranteed deficit
\[
2\min(ab,ac,bc).
\]
The two deficient triples \(035\) and \(247\) use disjoint pair-type classes, so their deficits add. For every single-star type profile,
\[
P_{01}+P_{02}+P_{12}
\le B(c)-2\min(c_0c_3,c_0c_5,c_3c_5)
              -2\min(c_2c_4,c_2c_7,c_4c_7).
\]
This is a targeted packing bound, not the uniform \(D_3/(m-2)\) average. It is the general reusable statement; the family below is one application.

## A weighted packing

Take the realizable profile ray
[
(c_0,ldots,c_7)=(0,0,8s,0,8s,s,4s,8s),qquad sge1.
]
There are (8scdot8scdot8s=512s^3) triples of types (247). Give each corresponding six-point inequality weight (1/(8s)).

A fixed outsider pair of type (24) lies in exactly (8s) such triples (choose its type-7 third vertex); the same is true for each fixed pair of type (27) and (47). Thus the weighted inequalities cover every pair of these three types exactly once and no other pair. Their weighted right side is
[
512s^3cdotrac1{8s}cdot4=256s^2.
]
Consequently,
[
P_{24}+P_{27}+P_{47}le256s^2.
]

For the remaining outsider pairs use the five-point maxima. Directly summing the matrix (M) over the profile gives
[
B(c)=sum_{x<y}M_{i(x),i(y)}=753s^2-29s.
]
The baseline contribution of the three packed type pairs is
[
M_{24}c_2c_4+M_{27}c_2c_7+M_{47}c_4c_7
=3cdot2cdot64s^2=384s^2.
]
The un-packed pair types therefore contribute at most (B(c)-384s^2=369s^2-29s). Combining,
[
P_{01}+P_{02}+P_{12}
le (369s^2-29s)+256s^2
=625s^2-29s.
]

## Clone criterion and conclusion

Here (m=8s+8s+s+4s+8s=29s) outsiders and
[
K=leftlfloorrac{(m+1)^2}{4}ightfloor.
]
Since (4Kge m^2=841s^2),
[
4(P_{01}+P_{02}+P_{12})
le2500s^2-116s
<2523s^2
le12K.
]
Hence (P_{01}+P_{02}+P_{12}<3K), so at least one core-pair planar count is at most (K). The established clone-transfer lemma then replaces the single-star system by an odd-free system with at least as many planar quartets; Salazar's weighted theorem gives the coefficient-one inequality for the original system.

The eight-row seed in A90 has one outsider of each type (2,4,5,6,7). Cloning outsiders (not core vertices) preserves the full odd star and each clone's type. Since every target count above is at least one, this seed realizes the entire ray. Thus every such realizable single-star system, for every (sge1) and order (n=29s+3), satisfies the conjectured coefficient-one bound.

## Scope and next work

This closes a new infinite family of single-star profiles by a targeted packing of one local type triple, improving the uniform (D_3/(m-2)) averaging for this ray. It does not resolve other single-star profiles, two-star supports, or the full conjecture. The six-point type-247 deficit is inherited from the A90 exhaustive local census and should receive independent review; the new weighted count and the floor/clone arithmetic are formalized in Lean.
