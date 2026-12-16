# Five-primary mixed primitive M3 at degree five: the singleton must separate

Agent 2, 2026-12-14, issue [#4375](https://github.com/FlareZ123/sniper/issues/4375). Author-level analytic partial theorem, conditional on the standing graph/Fourier reductions; independent mathematical review and scoped priority pending. No original-solution count.

## Theorem and standing inputs

Consider the odd cyclic two-layer rational-first, primitive-absent, no-equitable-CRT-grid, full-Q setting, with five distinct primary primes, arbitrary positive prime exponents, degree d=5 and a genuinely mixed primitive M3=(3,4) block. By [A44's closure of the two-singleton case](small-private-m3-agent44.md) (blob 19134169aed3c67502c428134c0a3392bb5a08ba) and [A17's three-singleton theorem](mixed-coatom-transport-agent17.md) (2416a727cf37610517cd3e95d16db1498d5e2e14), a remaining minimum mixed first cover has disjoint unit masks P={p}, Q={q,r}, R={s,t}, with p isolated among all first unit masks. The new conclusion is **lambda_3 != lambda_4 modulo p**. The proof is analytic at arbitrary exponents; no finite mask search or prime cutoff is used.

Use the first-cover, mixed upgrade, odd-primary rank-sum, residue-transport and no-indiscrete-primary facts of [terminal mixed](terminal-mixed-agent17.md) (02cd8a0b72b62c12b86ef3dd582e7a07076d4067), and the [early-separated axis dichotomy](early-separated-primary-agent30.md) (9e34a4b88d42615be57590a29fd05458f2893444). The distinct integral labels E,A,B,C,D are grades 1,2,3,4,5. Write X=A-C, Y=B-C, so X,Y are nonzero. The primitive pair is BC. A chosen minimum-cover factor is mixed M1, upgrades to a full block in degree two, and every maximum-rank product of two chosen factors is mixed M2=AB.

## 1. Isolation of grade 5 and two full pair-slabs

On the p-coatom, the maximum-rank Q+R word gives AB and the primitive tuple gives BC. Unordered residue transport modulo p yields p|X. Suppose for contradiction that p|Y also. Thus A=B=C modulo p. If E has another residue, the early-separated dichotomy gives either saturated first support along p (all nonzero p-axes M1), or the absent-axis alternative E=C modulo p. The latter is a contradiction, and saturation would give a two-factor primitive cover by lifting Q at p and using R. Thus E=A=B=C modulo p. The nonprincipal residue partition is not indiscrete; hence D is isolated modulo p.

Let L_Q be the entire q,r-variable slab with p,s,t unit; let L_R be the entire s,t-variable slab with p,q,r unit. Every block on either slab avoids D. Indeed any prescribed complementary q,r,s,t ranks on L_Q are attainable with Q,Q,R, whose p-coordinates are nonunit. The two Q units at q,r attain any target there after subtracting the R component; the R units at s,t plus lower ranks attain units. CRT choices are independent. Upgrading one factor makes this block full by degree four. Since D is isolated modulo p, varying only p to unit preserves its absence. On L_R use Q,R,R. This argument concerns entire slabs, not only the upper rank boxes; no assumption on first-support symmetry between sheets is needed.

For any block in L_Q, adding Q can attain a primitive frequency. Therefore the minimum projection degree on either sheet is at least two, and the minimum pure degree at least three, or the primitive minima 3 and 4 would be contradicted. By the unit-containing consecutive mixed-block lemma, the possible unordered label pairs, after D is removed, are exactly among

    AB, BB, BC, CC.

The same holds in L_R. The maximum-rank P+R and P+Q words supply AB on L_Q and L_R respectively; the all-unit corner is BC in both slabs. Their trace offsets from B+C are X,Y,0,-Y respectively. In particular neither slab has constant trace.

## 2. Bounded alien-modulus digit rigidity on the full slab

For definiteness consider L_Q. Its normalized inverse Fourier coefficients on the full q^a r^b spatial group are integers of absolute value <=8. This is the [multi-unit anchor bound](multiple-unit-anchors-agent39.md) (c48c9f21d1fd9f8d7e5ac7c8779221e810ada10a) with three anchors p,s,t. Here is the precise local argument. The trace is the transform of a ternary within-layer indicator sum, whose values lie in {0,1,2}. Average independently over the primitive characters of the three anchored primary factors. For each anchor the normalized Ramanujan average is 1 at zero, -1/(ell-1) on nonzero spatial elements of order ell, and zero otherwise. The product average is an alternating sum of eight averages of the ternary digits (four positive, four negative), so its absolute value is <=8. The partial digits are rational from the averages and are algebraic integers from the unaveraged partial transform: the trace is integral and invariant under the independent primary unit actions, so each anchored character choice gives the same partial inverse transform. Hence the digits are integers.

If M is coprime to the free group order and the full trace is constant modulo M, all nonzero spatial digits are divisible by M, because the Fourier inverse multiplied by the group order is an algebraic-integer linear combination of multiples of M after subtracting the constant. More generally if the full trace is invariant modulo M along just the q-coordinate, subtract its value at a fixed q-frequency (as a function of r). The subtracted baseline has zero inverse coefficient at every nonzero q-spatial coordinate; the remainder is pointwise divisible by M. Multiplication by the free group order and rational integrality again give M-divisibility of those digits. This applies to every nonzero q-spatial coordinate simultaneously. When M>8 the digits vanish, so exact trace independence along q follows. Constant-modulus rigidity on the entire slab follows similarly. These statements also hold on L_R with its three anchors.

## 3. Residue rectangles force one X-divisor per pair

On each primary let the residue type of (A,B,C) be U (all equal), I (A=C distinct from B), L (A=B distinct from C), R' (B=C distinct from A), or S (all distinct). The unordered residue-key partitions of AB,BB,BC,CC are:

| type | key classes |
|---|---|
| U | all four |
| I | {AB,BC}, {BB}, {CC} |
| L | {AB,BB}, {BC}, {CC} |
| R' | {AB}, {BB,BC,CC} |
| S | four singletons |

Consider the rectangle between an attained AB corner and the primitive BC corner on either slab. If neither free prime divides X, the AB and BC keys are different along both free directions. The two crossed corners must be different and neither AB nor BC, hence BB and CC. But CC would then have to share the AB key in one of these two directions, forcing A=B=C there and contradicting nondivisibility of X. Thus at least one of q,r and at least one of s,t divides X. The argument works even if one of the attained corner's ranks equals the unit rank: in that case a single fiber already forces an X-divisor.

## 4. Every separating X-divisor freezes; every pair must contain U

Suppose a free prime u of L_Q has type I, i.e. u divides X but does not divide Y. Along any u-fiber, the key table shows that only AB and BC can interchange; every trace difference is 0 or +/-X. Let w be an X-divisor in the other pair, established in section 3. The alien modulus M=pw divides X and is coprime to both free primes. Since p,w are odd primes, M>=9>8. Section 2 makes the trace exactly invariant along u across the entire slab. As X != 0, the sole permitted distinct-state interchange AB<->BC is now also impossible. So every I direction is completely frozen in state. Likewise on L_R use an X-divisor from Q.

If neither free prime on a slab were type U, all X-dividing directions would be type I and frozen. At least one divides X by section 3. If both are type I the AB and BC corners cannot differ. If exactly one is I, then freezing it leaves a path from AB to BC changing only the other coordinate, which does not divide X and hence has different AB and BC keys. Again impossible. Therefore each pair has a type-U prime, say u in Q and w in R. Then p,w both divide X and Y, so **every** trace on the full L_Q is congruent to B+C modulo pw. This alien modulus exceeds the digit bound 8. Section 2 forces exact constant trace, contradicting the attained AB and primitive BC.

The contradiction proves p does not divide B-C.

## Verification and remaining scope

[DisjointM3A2.lean](../sims/DisjointM3A2.lean), SHA256 660b2576e523ecb32eeb60e85eda626efc5d1952925354dcf8201dd753543392, was checked locally using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Eight named declarations PASS using only propext and Quot.sound. They check the exact residue-key fidelity on all partitions, the crossed rectangle, freezing of I under exact trace, the resulting U requirement, and the signed digit bound. The graph-theoretic and Fourier bridges in sections 1–2 are mathematical proofs in prose, not kernel-formalized. The principal Liu conjecture is not resolved. The disjoint M3/d5 residual now necessarily has p separating B,C; M2/d5, larger-degree M3 and C3 remain separate obligations.
