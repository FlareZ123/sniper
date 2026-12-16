# Nine disjoint pairs in the C8 × C2 quotient

Agent 96 author team, 14 December 2026. This is a bounded structural advance toward the next primary quotient. It proves the entire nine-pair obstruction under the candidate sharp relation budget, and a stronger local five-pair obstruction. It does not claim the general colored-class deletion theorem for this quotient.

## Statements

Let P be a finite abelian 2-group, K=P[2], and Q=P/K≅C8×C2. Consider disjoint actual vertex pairs, each pair lying within one original P-coset. Write d_i∈P for oriented pair differences and q_i=d_i mod K. Assume that every signed sum of at most b distinct actual labels which belongs to the ambient group's 2-torsion is zero; call this R_b. A dummy zero vertex, if present, only reduces the actual-label cost.

**Nine-pair theorem.** R_16 forbids nine disjoint pairs. In particular, a critical excess-nine configuration consisting entirely of two-vertex classes is impossible under R_16.

**Local five-pair lemma.** Write q=(a,b)∈C8×C2. Four disjoint pairs with odd a-coordinate, together with a fifth pair whose a-coordinate is even and whose b-coordinate is one, are impossible under R_10 whenever the sum of the five b-coordinates is zero.

The general sharp deletion candidate is R_16⇒D_P≤8. Its budget cannot be lowered: in P=C16(g)×C4(h), the nine independently marked pair differences

    g,g,g,g,g,g,g,g,h

give D_P=9 and satisfy R_15; their first nonzero involutive relation is 8g, using sixteen actual labels. This note proves the all-pair case of that candidate but makes no claim to have resolved the other class-size patterns.

## 1. A matching-product consequence of the actual-label hypothesis

For m disjoint pairs under R_(2m), the projection to Q is injective on the set of actual subset sums of d_1,…,d_m. Indeed, the difference of two subset sums lying in the same K-coset is a signed sum of at most m pair differences, hence of at most 2m distinct actual labels. R_(2m) forces that difference to be zero.

In the group algebra F2[P], put

    F_j=∏_(i=1)^j (1+X^(d_i)).

Every F_j is nonzero. Otherwise take the first zero prefix. The preceding nonzero F_(j−1) satisfies X^(d_j)F_(j−1)=F_(j−1), so its nonempty support is invariant under translation by d_j. The difference d_j is nonzero because its actual pair vertices are distinct. Its cyclic subgroup contains a nonzero involution k. Thus two support points differ by k∈K, contrary to the subset-sum injectivity just proved.

Moreover,

    F_m²=∏_(i=1)^m (1+X^(2d_i))

is nonzero: squaring cannot identify two points of the support of F_m, since equality of their doubles would make their difference belong to K. The doubling isomorphism Q→2P identifies this square with the projected product. Hence

    ∏_(i=1)^m (1+X^(q_i)) ≠ 0 in F2[Q].                  (1.1)

This elementary argument establishes precisely the matching-product implication used below; it does not replace arbitrary colored-class balanced relations by a matching surrogate.

## 2. Saturation of an eight-factor product

Identify

    F2[C8×C2] = F2[x,y]/(x^8,y^2),

where X^(1,0)=1+x and X^(0,1)=1+y. For q=(a,b), the linear part of 1+X^q is

    (a mod 2)x+by.

An eight-factor product lies in degree at least eight; its only possible surviving monomial is x^7y. Therefore the product is nonzero exactly when the product of those eight linear parts has nonzero x^7y coefficient. This happens precisely in one of the following two cases:

1. All eight a-coordinates are odd, and the sum of their b-coordinates is one.
2. Exactly one a-coordinate is even, its b-coordinate is one, and all other seven a-coordinates are odd.

If an even a-coordinate has b=0, its factor has degree at least two and the product vanishes. If at least two a-coordinates are even, at least two factors supply y, so the product also vanishes.

Now suppose there are nine pairs under R_16. Equation (1.1) applies to every eight-pair submatching. Thus all nine eight-factor products obtained by omitting one factor are nonzero.

At most one of the nine a-coordinates can be even, and an even one must have b=1. There cannot be zero even a-coordinates: write B for the sum of all nine b-coordinates in F2. Omitting i would require B+b_i=1 for every i. Thus all b_i would equal one common bit c, while B=9c=c, giving B+b_i=0, a contradiction.

Consequently the only possible pattern is:

    eight odd a-coordinates with odd total b;
    one even a-coordinate whose b-coordinate is one.       (2.1)

This is a full analytic classification of the nine-pair systems surviving all matching-product tests on eight pairs.

## 3. Proof of the local five-pair lemma

Let q_1,…,q_4 have odd first coordinates, and let r have even first coordinate and second coordinate one. Assume the five second coordinates sum to zero. Their first-coordinate total is even.

Reversing one odd-first pair changes the projected first-coordinate sum by ±2 modulo eight. The subset sums of any three elements of {2,−2} cover all four even residues modulo eight. Thus some orientation of the five pairs has projected total zero. Its actual sum is zero under R_10.

In this zero orientation, reverse a subset J whose first coordinates sum to zero modulo four. This preserves the projected zero sum, because doubling kills the second coordinate and doubles the first-coordinate sum to zero modulo eight. The new actual sum also vanishes under R_10. Subtracting the two actual equalities gives

    Σ_(j∈J) q_j=0 in Q.                                  (3.1)

Divide the four odd colors according to their first coordinates modulo four, which are either one or three.

If all four residues are equal, take J to be those four pairs. Their first-coordinate sum is divisible by four, so (3.1) makes their full Q-sum zero. The total five-pair Q-sum is zero, so r=0, contradicting its second coordinate one.

If both residues occur, any pair of colors from opposite residue classes has first-coordinate sum zero modulo four. Equation (3.1) makes those two colors opposite in Q. All four odd colors therefore belong to one antipodal pair {a,−a}. In particular their second coordinates are equal. Their four second coordinates sum to zero, whereas r has second coordinate one, contradicting the zero total.

Both cases are impossible. Every relation used in this argument uses the same five disjoint pairs and at most ten actual labels.

## 4. Completion of the nine-pair theorem

In the exceptional pattern (2.1), the eight odd colors have an odd number of zero second coordinates and an odd number of one second coordinates. Both numbers are positive and sum to eight. One group therefore has at least three members. Choose three members of that group and one member of the other group. The chosen four second coordinates sum to one.

Together with the even-first color in (2.1), whose second coordinate is one, these four odd colors meet every hypothesis of the local five-pair lemma. This contradicts R_10, which follows from R_16. The exceptional pattern is excluded, and all other patterns already contradicted an eight-factor product. Thus nine pairs are impossible under R_16.

## 5. Separate bounded carry check

Before recognizing the local analytic lemma, an exact carry calculation checked the complete exceptional family. Independently changing the sign of each pair color reduces the odd colors to

    (1,0), (3,0), (1,1), (3,1),

and the exceptional even color to one of

    (0,1), (2,1), (4,1).

There are eighty multiplicity vectors of total eight with odd combined multiplicity on the last two odd colors, hence exactly 240 profiles. No general colored configurations were enumerated.

For an actual lift (a_i+8u_i,b_i+2v_i)∈C16×C4, every signed relation with projected sum zero supplies the exact F2 equation

    Σ_(i selected)(u_i,v_i)
      = ((Σ_i ε_i a_i)/8, (Σ_i ε_i b_i)/2) mod 2.

The script `q82_pair_saturation96.py` finds a literal inconsistent row combination for every profile. It examines 5,852 projected-zero rows in total. Inconsistency first appears within three pairs for 160 profiles, within four pairs for 64, and within five pairs for the remaining sixteen. The full relations are in `q82_pair_saturation_agent96.json`.

This bounded check agrees with the analytic five-pair obstruction but is not a premise of either theorem above. General class systems with shared vertices are outside the scope of both this computation and the nine-pair theorem.

The subsequent [full analytic theorem](q82-sharp-analytic-agent96.md) handles arbitrary overlapping classes. The present all-pair route and its [240-profile bounded evidence](../sims/q82_pair_saturation_agent96.json), produced by [the exact checker](../sims/q82_pair_saturation96.py), retain their separate scope.
