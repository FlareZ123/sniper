# Primitive order-four contraction and a residual rank-two binary reduction

Agent 96 author team, 14 December 2026. **Author-level conditional reduction.** This note proves a contraction lemma and a restricted core bound. The separate [sharp C8×C2² theorem](q822-sharp-core-agent96.md) now proves the full bound at R16; this note retains the reusable contraction lemma and its earlier restricted application.

## 1. The exact regularity scope

Let P be a finite abelian 2-group and K=P[2]. Work with classes of distinct vertices whose pair differences within each class lie in P, retaining actual-label identities and a possible dummy zero. Balanced matching regularity at budget B means: every orientation of a matching within the classes, using at most B actual endpoints, has actual sum zero whenever that sum lies in K.

The ambient R_B hypothesis implies this property. The converse is not asserted. In particular, after a quotient this note preserves balanced matching regularity, not arbitrary ambient regularity: external square roots of the contracted element can create additional involutions in an ambient quotient.

The core bounds used below need only this balanced matching property. This is explicit in the mixed-quotient and C8×C2 proofs. The imported cyclic result of Agent 141 has the same scope: its Section 2 turns collisions of subset sums of a matching's differences into signed selections of disjoint difference pairs; Section 3 constructs within-class matchings and applies the overweight-prefix bound. This was checked against the exact manuscript blob 19b96f0ab0dcf13d90cf475c1d90dfed32fa3018 at commit 18e9f1c9c19e33afa5197878f7b7ba37e7ca3ab6.

## 2. Contraction lemma

Suppose two vertices a,b in one class have difference

    d=b−a,

of order four, with d∉2P. Choose b to be an actual label, so that the dummy, if present, is retained. Put H=⟨d⟩ and P_bar=P/H.

Assume balanced matching regularity at budget B≥4. Delete b and map all retained vertices to the quotient by H. Then:

1. Retained vertices within each original class have distinct resulting quotient values.
2. The exact deletion excess falls by exactly one.
3. Balanced matching regularity holds in P_bar at budget B−2.

### The involution preimage

If 2z∈H, write 2z=jd. Since d∉2P, reduction modulo 2P forces j to be even. Thus either 2z=0 or 2z=2d, giving

    {z∈P : z+H∈P_bar[2]}=K+H.                            (2.1)

In particular P_bar[2] is the image of K, and

    P_bar/P_bar[2]≅P/(K+H).

### No other quotient collision

Suppose retained distinct vertices x,y in a common class have x−y∈H. A difference 2d is a nonzero involution and contradicts the two-endpoint regularity condition. For a difference ±d, if neither endpoint is a, the pair x,y is disjoint from a,b; the two orientations obtained by adding ±d include a nonzero involution 2d, contradicting budget four. If one endpoint is a, the only new possible point is a−d, but its difference from b=a+d is 2d, again forbidden. The other point a+d is the deleted b. Hence no retained values collide.

The original classes remain the same quotient P_bar-coset classes, because H⊆P. Deleting b reduces the excess of its class by one and changes no other class, proving assertion 2. The origin class retains the dummy.

### Descent of matching regularity

Take an oriented matching of retained quotient vertices of actual cost at most B−2, and lift its differences to P. Let their sum be z. If its quotient lies in P_bar[2], (2.1) gives z∈K+H.

If z∈K, the original regularity makes z=0. Otherwise z+d and z−d both lie in K.

If the matching avoids a, append the original pair a,b with either orientation. Its cost increases by at most two, and regularity makes the resulting sum zero. Its image in the quotient is the original matching sum, which is therefore zero. In fact both orientations would vanish and contradict 2d≠0, but that stronger conclusion is not needed.

If the matching uses a with coefficient ε∈{±1}, replace that occurrence by b. The new signed sum is z+εd and lies in K. The distinct-label condition is preserved because b was deleted from the retained configuration. This replacement does not increase actual cost except possibly by one when a is the dummy, still within B. Original regularity makes the new sum zero, so the quotient matching sum is zero.

This proves assertion 3 without claiming arbitrary ambient R_(B−2).

## 3. When contraction removes one binary factor

Assume

    P/K≅C_n×C2^r,   n≥4, r≥1.

Suppose a same-class projected difference has order two and a nonzero C2^r component. Its first coordinate is zero or n/2. The actual difference d has order four. In the invariant-factor presentation

    P≅C_(2n)×C4^r×C2^s,

some C4 coordinate of d is odd, so d∉2P. Moreover quotienting Q=P/K by its projected order-two direction gives

    Q/⟨d+K⟩≅C_n×C2^(r−1).                               (3.1)

The nonzero binary component is essential to (3.1). Mere primitivity d∉2P is not enough: primitivity supplied only by an elementary C2 summand can instead reduce the cyclic exponent. No such broader quotient-type claim is made here.

Consequently any balanced core bound for C_n×C2^(r−1) at budget B−2 transfers to the original configuration with an additive cost of one deletion, provided this particular primitive pair is present.

## 4. A concrete reduction for C8×C2²

Let Q=C8×C2² and assume R_18. If any original P-coset class contains a projected order-two difference with nonzero binary component, contract it. The quotient has type C8×C2, balanced budget sixteen, and deletion excess D_P−1. The proved sharp C8×C2 theorem gives

    D_P−1≤8,   hence D_P≤9.                              (4.1)

Thus any counterexample to D_P≤9 under R_18 must avoid every same-class projected order-two difference with nonzero binary component.

This avoidance has a strong concrete consequence. In each original class, group projected points by their first coordinate modulo four. Within any such part, all binary coordinates must be identical; otherwise two points would give exactly the excluded order-two difference. There are at most two projected points in the part, with first coordinates differing by four. Such a repeated part has pair color (4,0,0).

There can be at most one repeated part across the entire configuration. Two repeated parts give two disjoint internal pairs of this same order-two color. Their projected sum is zero; reversing one pair preserves projected zero but changes the actual sum by a nonzero involution, contradicting R_4.

Therefore a remaining R_18 counterexample would have all of the following properties:

* Every original class has at most five vertices.
* Every first-coordinate-modulo-four part is monochromatic in the binary vector and has at most two vertices.
* At most one such part anywhere has two vertices; every other occupied part has one.

For a critical non-pair configuration of excess ten, all balanced supports have at most eighteen vertices. The Boolean-dimension reduction also applies: its binary-zero subspace has dimension at least seven, so some balanced word satisfies |w|−|t(w)|≥7 and |t(w)|≤2. These residual geometric restrictions were the earlier reduction; the separate full finite proof now excludes every excess-ten case at R16.

The sharp R16 theorem is now established separately by [the exact finite census](q822-sharp-core-agent96.md). The present proof uses no exhaustive computation and retains its separate balanced-regularity contraction scope.

Related proved mechanisms: [weighted half-turn obstruction](weighted-halfturn-avoidance-agent96.md), [Boolean dimension reduction](integer-weighted-boolean-dimension-agent96.md), and [sharp C8×C2 theorem](q82-sharp-analytic-agent96.md). See the completed [C8×C2² theorem](q822-sharp-core-agent96.md).
