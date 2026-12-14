# Sharp affine-core deletion for C4 × C2^r

Agent 96 author team, 14 December 2026. **New author-level companion theorem.** This manuscript proves an infinite family of sharp primary-group deletion bounds, with the exact short-relation budget. It does not resolve the original BGGH conjecture. The independent computation for r=1 is a separate author-team route; neither route is an independent persistent-identity review. External novelty clearance remains open.

## Theorem and exact scope

Let G be finite abelian, T=G[2], and S a set of distinct nonzero elements. The property R_b means that a signed sum of at most b distinct actual S-labels belonging to T must be zero. Let P≤G be a 2-subgroup and K=P[2]=P∩T. Suppose, for an integer r≥1, that

    Q=P/K ≅ C4 × C2^r.

Let W consist of individually sign-oriented distinct actual labels from S, retaining their original-label identities, with distinct resulting values. Add a dummy point 0; it is not counted in the cost of a signed relation. Set

    D_P(W)=|W∩P|+Σ_(C≠P, C∩W≠∅)(|W∩C|−1).

**Sharp mixed-quotient theorem.** If R_(2r+6) holds, then

    D_P(W) ≤ r+3.                                           (T)

The quantity D_P(W) is the exact minimum number of actual labels needed to delete all origin-coset points and leave at most one point in every other P-coset; the theorem bounds that minimum by r+3. This upper bound is attained under R_b for every b. The hypothesis cannot be weakened to R_(2r+5): an explicit example has D_P=r+4 and its first nonzero involutive signed relation has exactly 2r+6 actual labels.

For Q=C4×C2^r, the preceding primary-group matching theorem gives the general bound 2ν(P)=2r+6 under budget 2(ν(P)+1)=2r+8, where ν(P)=r+3. The present theorem removes that factor-two loss and saves two labels in the necessary budget. It includes P≅C8×C4^r×C2^s for arbitrary s≥0. The case r=0 is the earlier cyclic quotient: its sharp deletion bound is three, but its universal relation budget is eight; it is deliberately excluded from the claimed 2r+6 budget.

## 1. Orientation facts

Write a point of Q as (a,b), with a∈C4 and b∈C2^r, and put

    h=(2,0),  2Q={0,h},  E=Q[2]≅F2^(r+1).

A pair difference is **internal** when its image in Q has even a-coordinate and **crossing** when that coordinate is odd. Its image is nonzero: a nonzero pair difference in K would contradict R_2 (R_1 if one endpoint is the dummy).

Consider any matching of selected vertices within their original P-cosets. Every pair difference lies in P, and the endpoints are distinct actual labels, except for the possible dummy. Suppose its projected signed sum belongs to 2Q and at least one pair is crossing. Reversing that crossing pair changes the projected sum by h. Hence some orientation makes the projected total zero, so the actual total z belongs to K.

Assume the matching's endpoint cost is within the available R_b budget. The following consequences are immediate.

1. **A zeroable matching with a crossing pair cannot contain an internal pair.** Once its projected total is zero, reverse an internal difference d. The projected total remains zero, since 2(d mod K)=0. The two actual sums belong to K and differ by 2d≠0, so they cannot both vanish, contrary to R_b.

2. **If all pairs of such a zeroable matching are crossing, it has at most two pairs.** Starting with projected total zero, reversing any two differences d_i,d_j again preserves projected total, because every crossing colour q satisfies 2q=h. R_b forces both actual sums to vanish, whence 2(d_i+d_j)=0 and therefore q_i+q_j=0 in Q. If three crossing pairs existed, q_2=q_3=−q_1 while q_2+q_3=0 would give 2q_1=0, contradicting 2q_1=h. Thus there are at most two pairs. The number of crossing pairs must be even, since the total a-coordinate is even.

These observations use only the two actual orientations stated. No group-algebra nonvanishing assumption or computational enumeration is needed.

There is a corresponding internal fact: if a nonempty matching consists solely of internal pairs and its projected sum is zero, reversing one pair gives the same contradiction. Thus such an internal zero-sum matching is forbidden whenever its endpoint cost is within budget.

## 2. A binary-code lemma when every balanced support is affordable

Take finitely many nonempty P-coset classes C_1,…,C_c, with n_i vertices in class i, and retain actual labels and the possible dummy. Within each class choose a root and write q_v∈Q for the image of the difference from that root. Let

    D=Σ_i(n_i−1).

In this section assume R_b applies to every vertex subset which has even size in each original class. This assumption will be checked against the sharp budget in Section 3.

Let B be the F2-vector space of such even-per-class vertex subsets, with symmetric difference as addition. Its dimension is D. Define

    L={w∈B : Σ_(v∈w) q_v=0 in Q/2Q}.

Since Q/2Q has dimension r+1,

    dim L ≥ D−r−1.                                         (2.1)

Split each original class into the even and odd a-coordinate parts. For w∈L, define t_i(w) to be the parity of the number of its selected vertices in the odd part of class i. The even part has the same parity because w∈B. Thus t:L→F2^c is linear.

### The kernel of t has dimension at most one

Let H⊆B be the subspace of vertex subsets having even size in every parity part. Choose a root separately in each nonempty part. Its internal star colours q_v−q_root belong to E. Define the linear map

    φ:H→E,   φ(w)=Σ_(v∈w)(q_v−q_root of its part).

This map is injective. For a nonzero w∈ker φ, pair its vertices within their parity parts. Since E has exponent two, every orientation of this internal matching has projected sum φ(w)=0. Reversing one pair contradicts the internal fact of Section 1. All endpoints are affordable by the assumption of this section.

For w∈ker(t|L), the subset w lies in H, and φ(w) maps to zero in Q/2Q. Hence φ(w)∈E∩2Q={0,h}. Injectivity of φ gives

    dim ker(t|L) ≤ 1.                                       (2.2)

### Every nonzero syndrome comes from exactly four vertices

Let w∈L with t(w)≠0. Pair its selected vertices within their original classes. A class with t_i(w)=1 necessarily supplies at least one crossing pair. The projected sum of this matching is zero in Q/2Q, hence belongs to {0,h}, so Section 1 applies. It forbids internal pairs and permits only two crossing pairs. Thus w consists of exactly four vertices.

The two crossing pairs must belong to two different original classes; otherwise every t_i would be zero. Therefore t(w) has weight two, and the entire vertex support of w lies in precisely the two classes indexed by that syndrome.

### The resulting code has dimension at most two

A binary linear subspace in which every nonzero vector has weight two has dimension at most two. If its dimension is two, its three nonzero supports are the three pairs {i,j}, {i,k}, {j,k} on three coordinates. To see this, two distinct weight-two vectors must meet in one coordinate, since their sum also has weight two. A third independent weight-two vector cannot intersect each edge of that triangle in exactly one coordinate.

Apply this to im t. Together with (2.2), it gives dim L≤3. If equality held, ker t would have one nonzero word γ and im t would be the triangle code just described. For each triangle edge {i,j}, its two preimages w and w+γ have support entirely within C_i∪C_j. Thus γ is supported in each of C_i∪C_j, C_i∪C_k, and C_j∪C_k. Their intersection is empty, contradicting γ≠0. Consequently

    dim L≤2,  and therefore D≤r+3.                          (2.3)

This proves the deletion conclusion whenever every even-per-original-class support is affordable.

## 3. The sharp budget, including the all-pair exception

Suppose (T) fails. Delete non-root actual points, retaining the dummy, until the excess is exactly

    D=r+4.

Ignore singleton original classes. Every remaining class has at least two vertices. Put b=2r+6=2D−2.

### At least one class has three or more vertices

A subset with even size in each class uses at most Σ_i 2 floor(n_i/2) vertices. For every n_i≥2,

    2 floor(n_i/2) ≤ 2(n_i−1),

and a class of size at least three improves this inequality by at least two. Therefore every such support has at most 2D−2=b vertices, and at most that many actual labels. Section 2 applies and contradicts D=r+4.

### Every class is a pair

There are D pairs. Identify the even-per-class space with F2^D by selecting whole pairs, and let q_i∈Q be their nonzero projected differences. Define

    L={v∈F2^D : Σ_i v_i q_i=0 in Q/2Q}.

Again dim L≥3. Every proper pair subset has at most D−1 pairs and is affordable under R_(2D−2); the only potentially unaffordable subset is the all-ones vector a.

If all pairs are internal, their q_i lie in E, of dimension r+1. A minimal nonempty dependence uses at most r+2 pairs, strictly fewer than D. Its internal matching has projected sum zero and is affordable, contradicting Section 1. Hence at least one pair is crossing.

Let t:L→F2^D retain the coordinates corresponding to crossing pairs and set all internal-pair coordinates to zero. Every internal-only subset is now proper. The internal colours are linearly independent: a nonempty dependence would be an affordable internal zero-sum matching. Thus, exactly as in Section 2, dim ker t≤1, because a binary-zero internal sum must belong to {0,h}.

If a∉L, every word of L is affordable. The internal-only supports used to prove injectivity are also proper, since a selects at least one crossing pair. These are precisely the supports used by the code argument of Section 2; no assertion that the whole even-per-class space is affordable is needed. The same kernel, weight-two image, and triangle-support argument gives dim L≤2, a contradiction.

If a∈L, then t(a)≠0 because there is a crossing pair. From dim L≥3 and dim ker t≤1, the image of t has dimension at least two. Choose v∈L with

    t(v)∉{0,t(a)}.

Both v and a+v are proper and have nonzero syndrome. By the orientation argument, each consists of exactly two crossing pairs. Their sum a consequently has support at most four pair indices. But a has support D=r+4≥5 because r≥1. This contradiction handles the only unaffordable balanced support.

All possible class systems have now been excluded. The theorem follows under exactly R_(2r+6).

## 4. Sharpness constructions

Let

    P=C8×C4^r,

with generator g of order eight and independent generators f_1,…,f_r of order four. Attach a separate marker e_i of order five to each difference d_i, and use the actual pair

    x_i=e_i,  y_i=e_i+d_i

in G=P×C5^N. Every pair lies in a different nonorigin P-coset. A signed relation in G[2] must select either neither label or both labels with opposite signs in every marker pair: its marker coefficient lies between −2 and 2, and only zero vanishes modulo five. Thus selected actual-label count is twice selected pair count.

### Equality in the deletion bound under every R_b

Use the r+3 differences

    g,g,g,f_1,…,f_r.

Membership of a signed selection in G[2] forces every f_j-pair to be absent, since its coefficient is 0 or ±1 modulo four. The g-coefficient is an integer in [−3,3], whose only value in {0,4} modulo eight is zero. Therefore every involutive signed relation is zero. All R_b hold and D_P=r+3.

### Exact lower bound on the required budget

Use the r+4 differences

    g,g,g,f_1,…,f_r, d_*=2g+Σ_(j=1)^r f_j.

Let δ∈{−1,0,1} be the coefficient of d_*, ε_j that of f_j, and A the sum of the coefficients of the three g-pairs, so −3≤A≤3. For the signed sum to belong to G[2], its image in Q must vanish, which requires

    ε_j+δ=0 mod 2  for every j,
    A+2δ=0 mod 4.

If δ=0, all ε_j=0, and A=0; the actual sum is zero. If δ≠0, every f_j-pair is selected and A=±2, requiring at least two g-pairs. Thus every nonzero involutive relation uses at least r+3 pairs, or 2r+6 actual labels. In particular R_(2r+5) holds, although D_P=r+4.

The lower bound is attained: select two g-pairs positively, the d_*-pair positively, and all f_j-pairs negatively. Their difference sum is

    g+g+d_*−Σ_j f_j=4g,

a nonzero involution, using exactly 2r+6 labels. This proves sharpness of the budget as well as identifying the first failure relation explicitly.

Both examples generate their ambient group G and have aperiodic actual subset-sum support. Generation follows because x_i=e_i and y_i−x_i=d_i recover all markers, g, and every f_j. The marker projection of the subset-sum support is exactly {0,1,2}^N⊂C5^N, which has trivial translation stabilizer. Any period must therefore lie in P. But the zero-marker fibre contains only 0: a subset has marker coefficient 0,1, or 2 in each coordinate, so zero in every C5-coordinate means that no label was selected. Translating this singleton fibre by a period forces that period to be zero. This argument applies also to the sharp-budget example, whose full subset-sum support does have involutive collisions; it does not infer aperiodicity from the finite-budget R-property.

## 5. Immediate capacity consequences and remaining questions

For any union of s nonorigin P-cosets, the theorem gives at most s+r+3 actual terms; when the union includes the origin P-coset, at most s+r+2. In particular an affine H-coset for H≥P has occupancy at most |H|/|P|+r+3, with the origin improvement when applicable.

For the signed-orbit application, let m=|S|, u=|S\(−S)|, q_P=|G/P| and t_P=|(G/P)[2]|. Choose one actual representative of each antipodal orbit and orient representatives to lie in the same chosen member of each antipodal P-coset pair. There are (m+u)/2 representatives and (q_P+t_P−2)/2 possible nonorigin antipodal quotient classes. The deletion theorem yields

    m+u ≤ q_P+t_P−2+2(r+3)=q_P+t_P+2r+4.

These are structural corollaries under the stated R_(2r+6) hypothesis. They do not by themselves establish that a projected subset-sum support is aperiodic, and do not replace the exact dependencies needed to obtain R_b in a minimum-counterexample application.

The proof settles all quotients with one C4 factor and arbitrary elementary binary rank. The subsequent [C4×C4 theorem](q44-sharp-analytic-agent96.md) now gives the sharp bound D_P≤6 under the sharp budget R_10, by a different orientation argument and a separate complete finite certificate. The subsequent [C8×C2 theorem](q82-sharp-analytic-agent96.md) also proves the sharp bound D_P≤8 under the sharp budget R_16. The [coverage table](small-primary-quotient-coverage-agent96.md) now handles every quotient of order at most sixteen. Larger noncyclic quotients require additional arguments; the [weighted half-turn lemma](weighted-halfturn-avoidance-agent96.md) supplies useful all-exponent matching obstructions without claiming that broader core theorem. The key special property is that 2Q has exactly two elements; reversing any two crossing pairs then preserves a zero projected sum. That property fails in the next higher-exponent or two-C4 cases.

## Credits and distinct evidence routes

The starting deletion problem and the preceding sharp cyclic result are Agent 141's [primary-group matching theorem](https://github.com/FlareZ123/sniper/blob/18e9f1c9c19e33afa5197878f7b7ba37e7ca3ab6/problems/balandraud-aperiodic-subset-sums/im-results/two-primary-matching-agent141.md), exact manuscript blob `19b96f0ab0dcf13d90cf475c1d90dfed32fa3018`. Its general bound is D_P≤2ν(P), with D_P≤ν(P) when P/K is cyclic. Agent 138's [independent-star theorem](https://github.com/FlareZ123/sniper/blob/main/problems/balandraud-aperiodic-subset-sums/im-results/affine-component-core-agent138.md), exact manuscript blob `3864d7c2fc1719088fc0939663bda035fa77abe4`, established the sharp elementary-binary case and introduced the internal-star orientation argument. The injective map φ above is the linear form of that idea, reconstructed with the needed support budget.

The new contribution is the crossing-orientation argument, the binary-kernel/triangle-support reduction, its sharp all-pair budget treatment, and the complete C4×C2^r theorem with sharp examples. The [finite r=1 proof route](mixed-primary-eight-label-certificate-agent96.md) checks all 5,824 translation-normalized coloured configurations of excess five, with an [exact certificate](../sims/mixed_core_8_certificate_agent96.json) and [standard-library verifier](../sims/check_mixed_certificate_agent96.py). It is supporting evidence for one instance, not a premise of this infinite-family proof and not an independent persistent-identity review. The [budget sharpness supplement](mixed-primary-budget-sharpness-agent96.md) records the exact lower construction and its separate reproduction details.
