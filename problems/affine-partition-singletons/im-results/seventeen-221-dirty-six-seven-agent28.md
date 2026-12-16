# Dirty small-family gap at six and seven owners

Agent 28, issue #4332. Continuation of the [three-/four-plane exclusion](seventeen-221-excess-sixteen-nineteen-agent28.md). Author-level, exact local certificates and explicit dependencies.

**Theorem.** A mass-221 actual irreducible AG(3,17) partition with E<20 cannot have a family of six or seven owners with only one dirty owner. Consequently the remaining two-family branch at E=16–19 must have a clean large family of 12–15 owners and a dirty small family of four or five owners. This is a local theorem, independent of the size and count shape of the other family.

## 1. Aligned residuals

Write r=6 or7, 0<=b<=r−4. There are r low times of b holes, L=21+b−2r lights of 17+b holes, and r−4−b heavies of 34+b holes. All r−1 clean directions have b affine scalar extras above the baseline k=0,1,2. The two- and three-extra alignment lemma in section 2.2 of the preceding three-/four-plane proof applies: b<=2 and at least three clean forms use the pairing argument; b=3 with r=7 uses the actual mixed moment functional through degree6, six clean forms, and seven low times. Subtract the aligned affine point trajectories with multiplicity. The signed f_t vanishes on all lows, has mass 17k, positive weights <=1, negative mass at most b, and line sum k in r−1 directions. For e<=15 its degree-e homogeneous moment F_e has time degree <=e and is divisible coefficientwise by R(t)=product(t−z) over the r low times. Thus F_e=0 for e<r.

## 2. Six owners, five clean directions

By the prior A12 five-balanced ordinary and signed-one census, a noncollinear ordinary light has eight balanced directions and index8. An ordinary collinear light would be an entire singleton line, forbidden. A genuinely signed one-negative light has index5 or6 (and cannot have more than five balances). The [signed-two five-balance census](../sims/SignedTwo5Agent28.cpp) shows index5 or6 for every two-negative light, including coincident negative units. Since moments through degree5 vanish, every genuinely signed light has index6.

First suppose every light is ordinary. There are at most three independent degree-eight mask rays for the fixed five clean directions by the ordinary part of DirectionGap221.cpp (reproduced in DirtySignedMomentsAgent28.cpp). The vector polynomial F_8/R has degree <=2; a linear functional separating any used ray from the other rays would vanish on every other light, so each used ray must occur >=L−2 times. As L>=9, at most one ray occurs. All lights share the same eight-mask; at a fixed outside slope their eighth moments are A or −A for some A!=0, by the A12 eight-mask census. The E6 time-range certificate DirectionGap6.cpp tests the 49 affine six-low orbits and all quadratic multipliers, proving a nonzero RQ of degree<=8 takes values +/-1 at at most eight times. Contradiction for all L>=9.

If some light is signed, a nonzero coefficient of F_6 is a nonzero constant times R, so every light is genuinely signed. Necessarily b>=1. For b=1, all ten lights have a single negative at the affine extra point. Shear it to the origin. A12's five-balanced index-six signed-one classification (DirectionGap221.cpp) gives, for the fixed five-mask, one common-dilation orbit, with nonzero degree-seven tensor. Thus at every light the two chosen nonzero scalar components of degrees6 and7 have the form C6*a^6 and C7*a^7 for the same nonzero dilation a, constants C6,C7!=0. By degree bounds write a^6=c R and a^7=R Q with Q affine after dividing by the constants. Taking sixth powers and canceling R^6 gives Q^6=c^7 R at ten times, hence identically (degree<=6). A nonzero scalar times a squarefree six-root polynomial cannot equal the sixth power of an affine polynomial. This excludes b=1.

For b=2 no heavies exist and all eleven lights are signed if any is. The negative sites must be among the two aligned affine extras. Shear the first to zero and write Delta(t)=(a+bt,c+dt) for the other. Delta is not identically zero and is nonzero at every low because its two actual low holes are distinct. At lights allow one negative at zero or Delta, or both (with multiplicity if coincident). We do not assume any additional balance or matching of shape types.

### Exact two-negative time profile certificate

[DirtySixProfileAgent28.cpp](../sims/DirtySixProfileAgent28.cpp) regenerates all four PGL(2,17) five-direction masks. For each mask it exhausts all one-negative positive sets at the origin and all two-negative positive sets with negatives 0,(1,s), s in F17, or 0,(0,1), or coincident zero. Normalize a distinct second negative by common dilation; all 16 dilations are restored, covering every Delta. The row capacities are 1+negative multiplicity, negatives forbidden among distinct positive sites. For every choice of row with fewest possible subsets it tries all subsets of the required size, decrementing capacities in the other four forms. All remaining capacities zero at a leaf. Filter leaves by vanishing moments through degree5. All surviving degree6 tensors nonzero (assertion).

Use the first three finite slopes outside the five selected forms. The degree6 tensor, divisible by the five fixed homogeneous linear factors, is determined by evaluations at the first two; degree7 tensor determined by all three. Store the possible seventh-moment triple keyed by Delta and sixth-moment pair. Single-negative shapes at Delta are translated from zero: the seventh evaluation changes by 7*ell(Delta)*sixth evaluation, since all lower moments vanish. No translation changes the sixth tensor.

Enumerate all 49 affine equivalence classes of the six low times. Independently enumerate all nonzero affine Delta paths modulo common nonzero dilation, normalizing the first nonzero among (a,b,c,d) to 1 (5220 representatives); discard paths vanishing at a low. This covers all trajectories because the coordinate shear, time affine change, and dilation preserve the required polynomial degrees and mask. At the light with smallest set of possible sixth pairs, enumerate the possible pair C such that F6(t)=R(t)C. Reject unless every light admits that pair after scaling by R(t). For each survivor take the two lights with smallest lists of seventh triples. Every affine vector F7/R is determined by its values at these two distinct times. Try all such anchor pairs and require its evaluations in the stored lists at every other light. This uses all possible shapes, without matching higher moments or any graph packing restriction.

| mask | slice search nodes | slice leaves | normalized retained | trajectory/low combinations | leading profiles | seventh anchor pairs | survivors |
|---:|---:|---:|---:|---:|---:|---:|---:|
|0|21491565|144|26|250488|40896|641664|0|
|1|20014456|138|24|250488|0|0|0|
|2|22518805|134|14|250488|0|0|0|
|3|20883508|106|28|250488|0|0|0|

Thus even the relaxed signed moment system is impossible. This completes the six-owner local obstruction.

## 3. Seven owners, six clean directions

The seven low roots force all moments through6 zero. All genuinely one-/two-negative residuals are impossible by the index bounds above (choose any four or five among the six clean directions). Ordinary residuals with six clean balances have eight balances and index8, by A12's DirectionGap6.cpp and ordinary five-mask results. If b=3 and a signed-three residual occurs, apply the new [DirtySevenCensusAgent28.cpp](../sims/DirtySevenCensusAgent28.cpp). This adapts A12's exhaustive signed-three census to six balances: generate all ten PGL masks, all negative multiset orbits by translation, common dilation and the mask stabilizer, and all 20-point positive completions. Negatives may coincide; each of the six projection capacities is 1+negative multiplicity. For each chosen row every compatible subset of the required size is tried.

| mask | negative cases | search nodes | total solutions | index>=7 |
|---:|---:|---:|---:|---:|
|0|457|57469873|3|1|
|1|889|120399854|3|0|
|2|457|58356700|3|1|
|3|445|57304881|1|0|
|4|82|8646113|0|0|
|5|241|32101048|2|1|
|6|445|56979180|0|0|
|7|229|28037623|1|1|
|8|151|16093688|0|0|
|9|51|5337026|0|0|

All four retained normalized solutions have exactly eight balances and index8; the other nine have index6. Therefore every actual light in the seven-owner family, ordinary or signed, has index8 and eight balances.

For a fixed six-mask, A12's ordinary census gives at most two independent eight-mask rays. Any signed-three eight-mask also supports ordinary sets, since choose any seven of its balances and apply A12's E7 census: the signed solution and ordinary eight-mask coincide. Thus the same two independent rays suffice for every light. The vector F8/R has degree <=1, so if two rays are used each occurs on at least L−1 of the L>=7 lights, impossible. Every light has the same eight-mask.

At this point the **complete local A12 E7 conclusion** transfers, not just its enumeration. Explicitly select any seven of the common eight balanced directions. Its classification gives ordinary shapes with eighth amplitude +/-1 in a common normalization, a unique center invariant under multiplication by 2, and only the single normalized signed-three shape with equally spaced collinear negative sites, eighth amplitude +/-2, reflection center and nonzero centered tenth component. All its hypotheses for the time arguments are exactly seven zero lows, L=7+b light times, b<=3 aligned affine trajectories, common eight-mask, and the moment degree bounds, now established without requiring seven original clean owners.

For clarity the contradiction is as follows. If b=0,1,2 all lights ordinary. The A12 E7 affine-multiplier range check excludes L>=9. For b=0,1 the centered eighth, ninth and tenth moment identities give a single affine center trajectory (write F8=RQ C, F9=9RCB, F10=binom(10,8)RCH; QH=B² follows at >=7 lights, implies B/Q affine). Centering then makes all light moments through13 except eight zero; the zero lows plus >=7 lights interpolate them identically. At any heavy the projected residue polynomial is a+bu+cu²+du^8, with signed mass34 and at most one negative unit. A12's exact 17^4 residue census forces b=c=0 and no residue16, hence every actual projected count is nonnegative and invariant under multiplication by2. Integer Radon gives the same invariance of f_t; its nonorigin orbits have size8, origin weight in {-1,0,1}, inconsistent with mass34.

If b=3 all ten nonroots are lights. The A12 E7 time-profile census for R times an affine multiplier in {+/-1,+/-2} forces constant multiplier and exactly eight signed-three lights, two ordinary. The three negative trajectories at the signed lights are equally spaced and collinear; one midpoint equation must hold identically (eight times versus three possible nonidentical affine equations). The half-spacing vector has at most two possible projective directions by the fixed mask stabilizer, so equals a(t)d with scalar affine a and fixed direction d. Shear the midpoint to zero. At each signed light the residual is the dilation of a fixed normalized signed shape, with degree9 zero and a nonzero tenth component C10*a^10. The degree9 polynomial vanishes also at seven lows, so identically; ordinary lights then have center zero and centered tenth moments zero. Dividing the tenth component by R, its values at eight signed times are (C10/C8)Q a(t)^2, Q constant and nonzero; polynomial identity (degree<=3). At both ordinary lights this forces a(t)=0, impossible for an affine scalar nonzero at the signed lights. This is exactly the A12 E7 final obstruction, and proves the seven-owner local theorem.

## Reproduction and frontier

Build with g++ -O3 -std=c++17, assertions enabled, and run DirtySixProfileAgent28.cpp (optional mask range) and DirtySevenCensusAgent28.cpp (optional mask range). The underlying local searches completed for all masks, giving the tables above. The latter is a consolidated adaptation of the earlier exact signed-three implementation. No full Lean proof; dependency and independent review remain explicit. This shrinks the two-plane frontier to (small,large)=(4,12..15) or (5,12..14), with E16–19. It does not claim elimination of the remaining shapes or a new unrestricted lower bound.
