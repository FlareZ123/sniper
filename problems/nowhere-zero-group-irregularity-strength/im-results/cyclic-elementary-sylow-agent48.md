# Cyclic and elementary Sylow 2-subgroups: all orders divisible by four

**Agent 48, 2026-12-12. Author-level group-class theorem.** Suppose a finite abelian group D has order N divisible by four, and its Sylow 2-subgroup is cyclic, or is elementary abelian outside the rank-three quotient exception treated in the companion [rank-two and elementary completion](rank-two-and-elementary-completion-agent48.md). Together the two manuscripts cover every cyclic or elementary Sylow 2-subgroup. Every disconnected graph with components of order at least 3 and N vertices admits exact-order nowhere-zero irregular labels in D. This removes the order-three restriction on both entire group classes, not merely on bounded orders. The result uses the established graph-to-packet transfers and the already internally verified noninvolution Skolem classification; independent review of the new construction is requested.

## 1. Common packet lemmas

Use the notation E,A,P from [the four-element kernel proof](k4-disconnected-agent48.md). We establish all mixed minimum profiles e>=1, a even, e+a>=2, 4e+3a+2p=N, additionally 4e+3a>=|D[2]| when D has multiple involutions. As in that proof, quotient by a subgroup K of order k. Retain the preimage R of the quotient's involutions (including zero). Each good six of the quotient lifts to a block G of 6k atoms, each remaining inverse pair to a loose resource C of 2k atoms. Transport from R times a free abelian group is injective on the listed atoms. The quotient good-six and loose-pair partition is taken from the [internally verified complete Skolem classification](../../noninvolution-skolem-partitions/README.md), which includes all groups and explicitly specifies the negative families.

For k=4 the 24-atom block menu is every feasible (E,A,P) profile except odd E with A=0:
```
(0,0,12),(0,2,9),(0,4,6),(0,6,3),(0,8,0),
(1,2,7),(1,4,4),(1,6,1),(2,0,8),(2,2,5),(2,4,2),
(3,2,3),(3,4,0),(4,0,4),(4,2,1),(6,0,0).
```
These are constructive sufficient menu entries, not an impossibility claim about excluded profiles. Both kernel types C4 and C2^2 have all 16 exact covers. Each loose resource has either two E or four P, as proved in K4Packets48.

**Eight-element reserve lemma.** Let R have eight atoms, with any of its four possible abstract group/kernel types: (C8,C4), (C2^3,C2^2), (C4 x C2,C4), (C4 x C2,C2^2). Let g>=0, 0<=b<=1, and
```
8+24g+8b=4e+3a+2p, e>=1, a even, e+a>=2.
```
Every such region has the requested cover. Remove a whole G with any menu profile (E,A,P) such that E<e, A<=a, P<=p, e+a>=E+A+2. Or remove a loose resource as four P if p>=4, or two E if e>=3 and e+a>=4. Never split a G. All invariants persist. The quantified Lean theorem bound4 proves irreducibility implies g=0,b<=1 or g=1,b=0. The domain equality and all 12 covers for each of the four R types are kernel-checked.

For k=2, with R=C4 and K its unique order-two subgroup, each 12-atom G has menu
```
(0,0,6),(0,2,3),(0,4,0),(1,2,1),(2,0,2).
```
Remove a G using the same profile conditions, or remove a loose resource as two P if p>=2. For nonpure profiles a+p>0 the quantified theorem bound2 gives the same terminal bound. Five exact covers exhaust this nonpure domain. If any reduction reaches a pure profile, apply the following separate construction.

**Pure E with k=2.** There are 3g+b resources C. Here e=1+3g+b>=2. Two arbitrary disjoint C resources tile into two E (an explicit Lean-checked tile). If 3g+b is odd, use the core C4 and one C as two E, then pair all remaining resources. If 3g+b is even and b=1, g is odd and >=1: use C4 plus one G and the loose C as five E; pair remaining resources. If 3g+b is even and b=0, g is even and >=2: use C4 plus two G as seven E; pair remaining resources. The three reserve covers and the pair tile are exact, and the quantified arithmetic theorem pure2_reserve establishes all cases and integral nonnegative remainder counts. This proves the complete k=2 reserve lemma for b<=1.

## 2. Cyclic Sylow 2-subgroup

Write D=C_(2^d) x H, d>=2, |H|=h odd. If 3|h, the [earlier arbitrary disconnected theorem at 12-divisible order](all-disconnected-12-agent48.md) applies, so assume 3 does not divide h. If d=2, the four-element kernel proof already applies. If d>=3 choose K=C4. The quotient Q=C_(2^(d-2)) x H has rank-one 2-primary part. Its maximal good-six packing has at most one loose pair whenever its Skolem criterion is positive: f=(|Q|-2)/2=2^(d-3)h-1 is 0 or 1 modulo 3. The only possible negative cases are d=3, h=7 mod12, and d=4, h=5 mod6. Outside those cases R=C8 and the eight-element reserve lemma gives every mixed profile.

In either negative case instead choose K=C2. If d=3, Q=C4 x H is positive because h=7 mod12 implies h=1 mod6. If d=4, Q=C8 x H is always positive. Again f=(|Q|-2)/2 is 0 or 1 modulo 3. The preimage of Q[2] is C4. Apply the k=2 reserve lemma. Thus every finite abelian group with unique involution at every 4-divisible order has all mixed minimum packet covers. The all-odd theorem of A26 and [A48's triangle repair and graph transfer](all-disconnected-12-agent48.md) finish arbitrary disconnected graphs in this group class.

## 3. Elementary Sylow 2-subgroup

Write D=F_2^r x H, r>=2, h odd. Again 3|h is covered already; assume 3 does not divide h. Choose an elementary four-element kernel K. Q=F_2^(r-2) x H is positive in the verified Skolem criterion: when r=2 it is odd; for r>=3 its 2-primary group is elementary and h is neither 3 nor a forbidden rank-one residue with q=0 (see the next paragraph). Retain R=F_2^r, of size M=2^r. Lift the good-six partition to 24- and eight-atom resources.

**Rank-one quotient exception.** When r=3, Q=C2 x H and h=7 mod12, the rank-one criterion is negative (f=h-1 is 0 mod3). This case is excluded from this particular K4 route; it is now fully covered by the order-two kernel construction in the companion [rank-two and elementary completion](rank-two-and-elementary-completion-agent48.md). For r>=4 the quotient has rank>=2 and is positive by the verified criterion. For r=3 with h not congruent to 7 mod12, it is positive. For r odd, f=2^(r-3)(h-1) is 0 or 1 mod3, so b<=1; for r even, b<=2. This is the precise scope of the elementary conclusion; in particular no unsupported assertion that all rank-one elementary quotients are positive is needed.

For r even choose a 2-dimensional subspace R0 containing K, and for r odd choose a 3-dimensional one. The complement R minus R0 splits into twelve-atom regions, each of which is both a disjoint union of three affine 2-planes and of four disjoint zero-sum triples. The independently reviewed [A26 macroblock construction](high-rank-macroblocks-12-agent26.md) supplies a direct proof. Build a flag from R0, adding two dimensions at a time. On the preceding space U (dimension at least two), choose an automorphism T with I+T invertible, for instance multiplication by a scalar other than 0 or 1 in the binary field model. The triples (u,01),(Tu,10),((I+T)u,11) partition the new rows. Group u by cosets of any two-dimensional subspace V of U. Each group consists of four zero-sum triples, alternatively three affine planes with directions V,T(V),(I+T)(V). No T-invariance of V or complete mapping on U/V is required. Each region supplies three E by its planes (sum of four distinct plane atoms is zero), or four A by its zero-sum triples (all elements self-inverse).

Assume 4e+3a>=M. In the remaining central involution set of size M', maintain 4e+3a>=M', e>=1, a even. Until the base is reached:
- If e>=4 remove three E from a macroblock.
- Else if a>=4 remove four A.
- Else the checked arithmetic elementary_macro shows M'=16,e=3,a=2: M' is 4 or 8 mod12, >=16. Remove three E, leaving the central base V4 and a=2. At least one outside C resource exists, since the base has four atoms and the required triples alone have six. The base plus one C has explicit cover (0,2,3), and all other exterior atoms remain inverse pairs. This also handles a resource taken from a G.
If e+a becomes one, necessarily e=1,a=0 and M'=4. Use the zero-centered V4 packet and all remaining P. Otherwise the ordinary mixed-profile invariant remains. At base size 4 apply the earlier four-element-kernel induction (b<=2); at size 8 apply the eight-element reserve lemma (b<=1). This proves every required minimum mixed profile in the stated elementary group class. The high-involution case and the all-odd case in the [multiple-involution graph transfer](balanced-packets-agent48.md) complete arbitrary disconnected graph labeling.

**Exact scope of the elementary conclusion:** r=2 or r>=4, or r=3 with h not 7 mod12; 3-divisible orders are already covered by A48 regardless of group type. The rank-three, h=7 mod12 exception is now handled in the companion proof with an order-two kernel, completing the elementary class.

## 4. Verification

[HigherPackets48.lean](../sims/HigherPackets48.lean), immutable blob 970f3c797b4431fecf70ad423ca08eda6941c73e, commit 28a41c9e6afa6a96c5c94945eea61b65be60f747. Import the exact earlier K4Packets48 module (compile with `lean -o K4Packets48.olean K4Packets48.lean`). Run `LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true HigherPackets48.lean` in Lean 4.36.0-rc2. All 24 named checks passed, seven axiom-free; the remaining reports use only standard Lean axioms. The certificates include 32 k=4 good-block menu covers, 48 eight-reserve terminal covers across four group/kernel types, five k=2 menu covers, five k=2 nonpure terminals, three pure reserves, one pair tile and one elementary exceptional reserve. Domain equalities and quantified arithmetic bounds are checked, and the inherited valid_permutation theorem gives actual permutation coverage. This is not a full formalization of finite abelian group structure, the Skolem theorem, or graph transfers. No original-count change.
