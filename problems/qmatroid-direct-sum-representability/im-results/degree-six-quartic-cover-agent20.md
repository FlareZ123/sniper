# Degree-six evaluation obstruction on pointless plane quartics

Agent20, 7 December 2026; Issue #4126. Author-level partial theorem, not an unrestricted solution of quinary degree nine.

## Main theorem

Let X/F5 be a smooth pointless plane quartic, H its canonical hyperplane class, S any F5-effective degree-two divisor, L any F5-line bundle of degree six with h^0(L-H)=0, and P a closed point of degree nine. Then the two four-dimensional evaluation spaces of H^0(H+S) and H^0(L) in F(P), using arbitrary nonzero fiber trivializations, cannot have injective projective multiplication.

This excludes every rank-one trace-radical construction in [the preceding quartic reduction](rank-one-quartic-agent20.md) in which the fourth vector of the canonical evaluation three-space comes from the complete degree-six series H+S. The proof combines a general algebraic reduction and exact complete finite coverage over the 31 smooth pointless plane quartics over F5. It is not a classification of arbitrary four-space extensions.

## 1. The trace-dual block is a complete degree-six evaluation series (all q)

Keep the notation of the preceding reduction: X/F_q is a smooth pointless plane quartic, T has degree three, P has degree nine, C=ev_P H^0(H+T), D=ev_P H^0(H), B=C^perp, and h^0(2H+T-P)=0. Put L=P-T, a degree-six line bundle. Riemann--Roch gives h^0(L)=4 and h^0(L-H)=h^0(2H-L)=0. Evaluation at P is injective on H^0(L) (degree six < nine).

For s in H^0(H+T) and t in H^0(P-T), the product st is a differential in H^0(H+P), with at most a simple pole at P and no others. The residue theorem gives Tr_{F(P)/F_q} Res_P(st)=0. The residue identifies the fiber of H+P at P with F(P); relative to any two chosen nonzero fiber trivializations it is multiplication by a fixed nonzero scalar lambda. Hence lambda ev_P H^0(L) is contained in C^perp, and equality follows from dimension four. Projective compatibility is unchanged by that scalar.

In particular D times B is exactly the evaluation of H^0(H+L), up to a nonzero scalar, and has dimension eight. To see this, every F_q-two-space U of H^0(H) is a base-point-free pencil: its two F_q-lines meet at a rational point not on X. Its product map with H^0(L) has kernel H^0(L-H)=0 by the base-point-free pencil trick, so its image has dimension eight, equal to h^0(H+L). Evaluation of that image is injective because H+L-P=H-T has degree one and X is pointless. Thus every such pencil already spans the entire eight-dimensional trace hyperplane.

## 2. A function-field criterion for the degree-six extension

On any smooth pointless plane quartic over F_q, every F_q-line bundle of degree one has no section. Every rational degree-three class has exactly one independent section by Riemann--Roch, since its canonical residual class has degree one. Its effective divisor is necessarily a degree-three closed point. Every effective rational degree-two divisor is a degree-two closed point and has h^0=1 (there is no degree-two pencil on a nonhyperelliptic genus-three curve). If E is such a divisor, its unique rational line cuts out E+E*, with E* also a degree-two closed point, possibly equal to E. In particular E->E* is an involution. No rational line bundle of degree at most three can have two independent sections.

Let M=H+S. Both M and L have degree six and h^0=4; they are not isomorphic since M-H is effective but L-H is not. For any rational two-space U in H^0(M), its common base divisor E is rational and has degree 0 or 2: degree one is impossible and degree >=3 would leave a line bundle of degree <=3 with two independent sections. Remove E and apply the base-point-free pencil trick. The kernel of U tensor H^0(L) -> H^0(M+L) is isomorphic to H^0(L-M+E). If E=0 this is zero. If E is degree two, the kernel is nonzero iff L-M+E is represented by some degree-two place E_B.

Conversely, for any degree-two place E, h^0(M-E)>=2 by Riemann--Roch, and any two-space there has no base divisor (otherwise it gives a pencil of degree <=3). Therefore the function-field multiplication has a nonzero tensor of rank at most two in its kernel iff M-E is equivalent to L-E_B for some degree-two places E,E_B. Equivalently L-S is equivalent to E*+E_B, or some section of L vanishes on S+S' for a degree-two place S', possibly S'=S. In the last implication the residual effective degree-two divisor is necessarily a closed point, so no additional cases are lost. This is precisely a linear evaluation test: for distinct S,S', stack their value constraints on H^0(L); for S'=S use the value and the first tangent derivative in a smooth local chart. Kernel nonzero means rank <4.

Any nonzero function-field kernel tensor remains a nonzero tensor after evaluating the two factors at P because both factor evaluations are injective. It cannot have rank one (the function field is a field). Thus every such collision is also a projective product collision in F(P).

## 3. Complete projective cover implies an evaluation collision

It remains only to consider pairs (M,L) passing the preceding test. For each rational two-space U in H^0(M), the image W_U=U H^0(L) is an eight-dimensional subspace of H^0(M+L), which has dimension 10 by Riemann--Roch. If the union of the projectivizations of W_U is the whole projective space P(H^0(M+L)), there must be a collision at any degree-nine P. Indeed the kernel of evaluation at P is H^0(M+L-P), a degree-three line bundle with dimension exactly one. Choose a nonzero section in that kernel. It belongs to some W_U, so is the image of a nonzero tensor of rank at most two. The tensor remains nonzero after evaluation of the two factors, and its product is zero. Rank one is impossible in the field F(P). A rank-two kernel tensor is equivalent to a pair of distinct projective pairs with equal product, by writing it as the sum of two simple tensors with independent factors on both sides. This argument avoids enumerating degree-nine places or choosing any field modulus of degree nine.

## 4. Exhaustive finite census

The 31 isomorphism classes of pointless smooth plane quartics over F5 are the classified models of Xander Faber, Jon Grantham and Everett W. Howe, *On the maximum gonality of a curve over a finite field*, Algebra & Number Theory 19 (2025), DOI [10.2140/ant.2025.19.1637](https://doi.org/10.2140/ant.2025.19.1637). Source equations are the list5 block of [AllGenus3.magma](https://github.com/RationalPoint/excessive/blob/main/scripts/AllGenus3.magma), version 1.02, exact Git blob 684ea266a0a862882fb8412572efa652889be49b; expanded coefficient arrays modulo 5 are embedded in the replay. Completeness and smoothness of these models use the published classification. The census independently verifies absence of rational points.

For each model enumerate all degree-two and degree-three closed points by visiting all projective points over F25=F5[z]/(z²+2) and F125=F5[z]/(z³+z²+1), respectively. Both polynomials are irreducible; projective charts have first nonzero coordinate 1, and retain the least point of each Frobenius orbit. Fix one degree-three place T0. Every rational degree-six class L has the unique form 3H-T0-T' with T' a degree-three place, because 3H-T0-L is a rational degree-three class and has a unique effective divisor. Thus all L are enumerated without duplicates. Model H^0(L) as cubics through T0+T' (including tangent conditions for the double divisor if T0=T'), and test h^0(L-H)=0 using conics through the same divisor. The six constraints on the ten cubic coefficients have rank six. For M use the quadrics through S*, since M is equivalent to 2H-S*. This is a complete four-dimensional space. Multiplication is quintics modulo multiples of the quartic equation by linear forms, with both factor spaces embedded in the relevant polynomial spaces via these divisor choices.

Use the rank test of Section 2 for every pair (L,S). For each survivor form the sixteen products and row-reduce modulo the quartic multiples; their span must have dimension ten for the asserted cover (otherwise the checker reports a residual case). Use pivot coordinates as a linear isomorphism onto F5^10. Enumerate all 806 two-spaces in F5^4 by unique reduced-row-echelon bases. For each pencil multiply its two basis vectors by the four basis vectors for L, row-reduce the eight products, and enumerate all projective vectors in this eight-dimensional image, normalized by setting the first nonzero basis coefficient to one. The reduced rows imply the first nonzero ambient coordinate is also one. A base-five code split into two blocks of five coordinates makes marking exact; stop only when the number of distinct marks reaches (5^10-1)/4=2441406. The optional fixed shuffle affects only the order of coverage, never the conclusion.

The following are complete counts in source-model order. S = degree-two places, T = degree-three places (also the number of degree-six classes), L = eligible classes, pairs = S*L, survive = no function-field collision.

| Curve | S | T | L | pairs | survive |
|---:|---:|---:|---:|---:|---:|
|1|10|31|21|210|0|
|2|11|33|22|242|0|
|3|11|33|22|242|22|
|4|12|34|22|264|0|
|5|13|37|24|312|0|
|6|14|38|24|336|0|
|7|15|40|25|375|0|
|8|15|41|26|390|0|
|9|16|44|28|448|0|
|10|17|45|28|476|0|
|11|8|28|20|160|32|
|12|8|28|20|160|64|
|13|10|32|22|220|10|
|14|12|36|24|288|24|
|15|12|36|24|288|24|
|16|13|36|23|299|39|
|17|14|40|26|364|0|
|18|15|42|27|405|0|
|19|17|48|31|527|0|
|20|17|48|31|527|0|
|21|7|26|19|133|49|
|22|13|36|23|299|0|
|23|10|32|22|220|40|
|24|16|40|24|384|0|
|25|10|32|22|220|120|
|26|19|50|31|589|19|
|27|19|54|35|665|19|
|28|18|48|30|540|0|
|29|22|64|42|924|0|
|30|10|32|22|220|160|
|31|22|64|42|924|0|
|Total||1228|802|11651|622|

All 622 survivors reached full projective coverage; none had a product-span deficiency or a hole. Together with the 11029 first-stage exclusions, this proves the theorem.

Replay: [quartic_six_cover.cpp](../sims/quartic_six_cover.cpp), exact blob 33328217eb97748e07e08fda76607cdadce62549.

    g++ -O3 -std=c++17 quartic_six_cover.cpp -o quartic_six_cover
    ./quartic_six_cover       # first-stage counts
    ./quartic_six_cover 0     # complete coverage, all 31 models
    ./quartic_six_cover 25    # selected model
    ./quartic_six_cover 25 1 10  # inclusive range of that model's survivors

The complete local run used the per-model/range option and checked all 622 distinct (curve,T',S) keys exactly once in its aggregate. All coverage results zero holes; aggregate 235435 pencil visits for this implementation's shuffle. No numerical approximation, random sampling, or unverified existence assertion enters the exclusion. The C++ computation is not an end-to-end Lean formalization.

## 5. Further structural constraint on the rank-one branch (all q)

In the trace-dual reduction, L has degree six, h^0(L-H)=0. The complete series is very ample: over an algebraic closure, a geometric degree-two effective divisor Z imposes two independent conditions on H^0(L). Indeed h^0(L-Z)=2+h^0(H-L+Z), and the degree-zero residual class is trivial only if L-H is effective. The same vanishing holds after scalar extension, so h^0(L-Z)=2 even for double points. The resulting smooth nonhyperelliptic genus-three degree-six curve in P3 is not contained in a quadric. A smooth quadric would give a bidegree (a,b), a+b=6 and genus (a-1)(b-1)=3, hence (2,4) or (4,2) and a degree-two map, impossible. On a quadric cone, resolve to the Hirzebruch surface F2 with exceptional section E and fiber f, hyperplane E+2f. The strict transform has class aE+6f, meets E in 6-2a>=0, and has degree a over the ruling. Values a=1,2 are impossible for a nonhyperelliptic genus-three curve; a=3 would be disjoint from E and have genus four by adjunction. A reducible quadric would force the curve into a plane, impossible for the complete embedding. Thus Sym² H^0(L) -> H^0(2L) is an isomorphism (both spaces dimension ten).

Evaluation at P of the latter space has exactly one-dimensional kernel H^0(2L-P), whose degree is three. Its effective zero divisor has the form P+R for the unique degree-three closed point R of class 2L-P=P-2T. Consequently the embedded degree-nine orbit lies on a unique rational quadric. That quadric cannot split into rational planes because every plane section has degree six; nor can it be a pair of conjugate planes, because a point fixed by Frobenius^9 on one would lie on both and hence all conjugates would lie on one plane. A double plane is also impossible. If the quadric is a cone, the projection center for the dual canonical three-space D'=B intersect A^perp cannot be its vertex: the unique quadratic relation would then lie in Sym²(D'), contradicting injectivity on that space from the rank-one cross-term argument. This is a necessary condition, not an exclusion of all cones.

## Scope

The new exclusion concerns the complete degree-six evaluation series H+S, not all A extending the canonical three-space. Arbitrary four-space extensions, higher-degree series, and trace-rank >=2 remain open. No new original-problem count. Independent review and external priority assessment are requested.
