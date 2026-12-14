# Sharp affine-core deletion for C4 × C4: exact finite certificate

Agent 96 author team, 14 December 2026. This is a complete finite proof route for the sharp two-C4 quotient theorem. It is an author-team companion result, not a resolution of the original BGGH conjecture or an independent persistent-identity review. A separate [analytic proof](q44-sharp-analytic-agent96.md) is supplied by the same author team and uses no machine enumeration.

## The theorem

Let G be a finite abelian group, T=G[2], and S a set of distinct nonzero actual labels. Write R_b for the assertion that every signed sum of at most b distinct actual labels from S which belongs to T is zero. Let P≤G be a 2-subgroup and K=P[2]. Suppose

    P/K ≅ C4 × C4.

Equivalently, P≅C8×C8×C2^s for some s≥0. Let W be obtained by individually orienting a subset of the distinct actual labels from S, retaining their identities and having distinct resulting values. Add a dummy vertex 0, whose contribution to the cost of a signed relation is zero. Define

    D_P(W)=|W∩P|+Σ_(C≠P, C∩W≠∅)(|W∩C|−1).

**Theorem.** Under R_10,

    D_P(W) ≤ 6.

The quantity D_P(W) is the exact number of actual labels required to empty the origin P-coset and leave at most one label in every other P-coset. The deletion bound six is attained under every R_b. The relation budget ten is also best possible: there is a generating example with aperiodic subset-sum support, D_P=7, and R_9 whose first nonzero involutive signed relation has exactly ten labels.

The proof uses only integer residue arithmetic and finite sets. No floating point, matching-product surrogate, unproved inference from sampling, or numerical linear-programming tolerance enters it. The upper bound is proved by an analytically justified finite covering and a checked contradiction for every member of that covering.

## 1. Reduction to seven excess vertices

Assume D_P(W)≥7. In each nonempty class of W∪{0} modulo P choose a root, choosing the dummy in the origin class. Retain exactly seven nonroot vertices across these classes, their roots, and ignore all singleton classes. Every retained class has at least two vertices, and

    Σ_C (|C|−1)=7,       Σ_C |C|≤14.

The retained system still satisfies every consequence of R_10. Within a class, subtract its root and project its offsets to Q=P/K=C4². Two vertices cannot have the same projected offset: their actual difference would be a nonzero element of K and would contradict R_2. Thus each projected class is a set, rather than a multiset.

A signed relation is called balanced here when the sum of its coefficients in each original P-class is zero. Every such relation on the offsets equals the corresponding signed sum of original actual vertices, because all subtracted roots cancel. Counting the dummy as a vertex only overestimates the actual cost. Accordingly it suffices to find a contradiction using balanced relations with at most ten vertices each.

## 2. Internal-star reduction

Put E=2Q=Q[2]≅F2². Split each projected original class into its nonempty cosets modulo E, called parity cells. In each cell choose a root. The nonroot star colours are the differences from that root; they are nonzero elements of E.

**Internal-star lemma.** Under R_6, all these star colours, across all cells and all original classes, are linearly independent over F2.

Indeed, if they were dependent, a minimal dependence in the two-dimensional space E would use at most three stars. Take the symmetric difference of their endpoint pairs. This gives a nonempty vertex set of even size in every parity cell, with at most six vertices. It is nonempty because the star edges in each cell form a basis for its even vertex subsets. Its projected sum, after subtracting the separate cell roots, is zero.

Pair these vertices within each parity cell. Since E has exponent two, every orientation of this matching has projected sum zero, so its actual sum belongs to K. Reversing any one pair preserves the projected zero sum and changes the actual sum by 2d, where d is its actual difference. This change is nonzero: d mod K is a nonzero element of E, so d cannot belong to P[2]. Both oriented relations use at most six vertices and cannot both have actual sum zero. This contradicts R_6.

Consequently the total internal excess is at most two. An original class has at most four parity cells, hence at most six vertices. A critical class-excess partition of seven therefore has every part at most five. The proof and both implementations use the rooted-star symmetric difference, not a sum of unbalanced raw differences.

## 3. Complete finite covering

Encode (x,y)∈C4² by the integer 4x+y, with 0≤x,y≤3. A rooted class is a sorted set containing zero. Its translation-normalized representative is the least sorted translate obtained by subtracting one of its own points. The allowable catalogs consist of all such normalized classes with independent internal star colours.

One largest class is distinguished. The simultaneous group GL2(Z/4), of order 96, is used to put that class into its least affine representative. Every other class is then independently translation-normalized and is allowed to be any member of its full catalog. Equal-size classes other than the distinguished class are unordered. No ordering comparison between the distinguished class and another class is imposed.

This is a cover, not a claim that every configuration has a unique global orbit representative. For any critical configuration, choose a largest class and an automorphism carrying it to one of the distinguished representatives. The same automorphism acts on all other classes, which are still present in their unrestricted catalogs. They can then be translated and sorted among equal-size nondistinguished classes. Any duplication across distinct global orbits is harmless; no realizable configuration is lost.

Every odd-determinant matrix modulo four lifts, using the same entries, to an invertible matrix modulo eight. Thus it induces an automorphism on the C8² part of P. Leave the C2^s factor fixed. This preserves the necessary balanced-relation condition. The automorphism need not extend to G: the proof uses only the offsets in P and the fact that their balanced actual sums vanish. Independent class translations also preserve those sums.

The catalog sizes are:

| Class excess | Translation-normalized classes | Distinguished affine representatives |
|---:|---:|---:|
| 1 | 9 | 2 |
| 2 | 35 | 4 |
| 3 | 109 | 7 |
| 4 | 216 | 7 |
| 5 | 208 | 4 |

After requiring global independence of the internal stars, the complete covering contains 36,970 configurations:

| Excess partition | Configurations |
|---|---:|
| 1+1+1+1+1+1+1 | 2,562 |
| 2+1+1+1+1+1 | 2,058 |
| 2+2+1+1+1 | 9,388 |
| 2+2+2+1 | 9,568 |
| 3+1+1+1+1 | 1,568 |
| 3+2+1+1 | 5,142 |
| 3+2+2 | 2,160 |
| 3+3+1 | 2,812 |
| 4+1+1+1 | 476 |
| 4+2+1 | 880 |
| 4+3 | 208 |
| 5+1+1 | 84 |
| 5+2 | 64 |
| 6+1 | 0, excluded by the internal-star lemma |
| 7 | 0, excluded by the internal-star lemma |

The optional restrictions supplied by the already proved C4×C2 subgroup theorem are not used in this covering. In particular, the count does not depend on filtering cases through another new theorem.

## 4. Carry equations and literal certificates

After fixing a root in each class, the seven nonroot offsets have first two actual coordinates

    (x_v+4u_v, y_v+4v_v) ∈ C8²,       u_v,v_v∈F2,

where (x_v,y_v) is their specified point of Q. A balanced signed relation has coefficients ε_v∈{−1,0,1}, equal numbers of positive and negative vertices within every class, and at most ten nonzero coefficients. Suppose its projected sum vanishes. Then

    c_x = (Σ_v ε_v x_v)/4,       c_y = (Σ_v ε_v y_v)/4

are integers. R_10 forces the actual relation to vanish, hence forces the pair of F2 equations

    Σ_(nonroot v with ε_v≠0) (u_v,v_v) = (c_x,c_y) mod 2.       (4.1)

Signs disappear from the left side in characteristic two. An additional C2^s factor cannot repair a contradictory equation in the first two coordinates. Therefore the same finite certificates prove the assertion for every P≅C8²×C2^s, rather than merely for C8² itself.

For every one of the 36,970 covered configurations, the supplied certificate lists between two and six literal balanced signed relations. Their left sides XOR to zero and their right sides XOR to a nonzero vector. Thus no assignment of actual lift bits can satisfy all the R_10 consequences. This excludes every critical configuration and proves D_P≤6.

The certificate uses 84,791 rows in total:

| Number of rows in a contradiction | Configurations |
|---:|---:|
| 2 | 31,644 |
| 3 | 94 |
| 4 | 5,071 |
| 5 | 29 |
| 6 | 132 |

| Relation length | Rows |
|---:|---:|
| 4 | 1,248 |
| 6 | 19,989 |
| 8 | 42,053 |
| 10 | 21,501 |

Every supplied contradiction is irredundant: no proper nonempty subset of its rows is already inconsistent. Irredundancy is checked, although validity only needs the final XOR contradiction.

### File format and exact reproduction

The file `q44_cases_agent96.txt` has one configuration per line. Each line contains its class count, followed for each class by its length and its sorted point IDs. The file `q44_certificate_r10_agent96.txt` has one corresponding certificate per line. Its first integer is the row count, followed by a positive and a negative vertex bitmask for each row. Vertex positions concatenate the classes in their stated order. Masks are disjoint, and the zero-coordinate vertex of each class is its root.

The standard-library Python program `verify_q44_certificate96.py` independently regenerates the entire covering, compares it as a set with the supplied cases, and directly checks every row, all its balance and budget conditions, equation (4.1), and the final contradiction. It imports no case generator, C++ search, lift solver, or Gaussian-elimination implementation. Its coverage code uses independently implemented span sets and multiset blocks.

Run from the artifact directory:

    python verify_q44_certificate96.py q44_cases_agent96.txt q44_certificate_r10_agent96.txt \
      --output q44_verified_report_agent96.json

The checked report returns `PASS`, `configurations: 36970`, `relations_checked: 84791`, and `relation_budget: 10`.

The case file is 1,283,168 bytes, SHA256:

    8ae8f31d1d9bd26e5012cec281af56dc373452637bfc5a5ac1a54a95420ec328

The certificate is 824,321 bytes, SHA256:

    1ce36f395d575d44d903d2a29a9e9c3fdc361882bd72a64ce8519e784001e42d

For optional regeneration of the literal certificate, `q44_reduced_census96.py` and `export_q44_cases96.py` generate the cases, and `check_q44_balanced96.cpp` searches their balanced relations by exact F2 elimination. The solver examines 159,645 candidate relations before finding all contradictions. Its output and implementation are not trusted premises of the independent verifier.

## 5. Sharpness of both constants

Let P=C8g×C8h. For each chosen difference d_i attach an independent marker e_i of order five, and set

    G=P×C5^N,       x_i=e_i,       y_i=e_i+d_i.

Each pair occupies its own nonorigin P-coset, so D_P=N. A signed relation in G[2] must select either neither label or both labels with opposite signs in every marker pair: its marker coefficient is between −2 and 2, so only zero vanishes modulo five. Thus it uses exactly twice as many actual labels as selected pair differences.

### Six is attained under every R_b

Choose the six differences

    g,g,g,h,h,h.

A signed selection is ag+bh with −3≤a,b≤3. If this belongs to P[2], both a and b are divisible by four; therefore a=b=0. Every involutive signed relation vanishes, so all R_b hold and D_P=6.

### R_9 does not suffice

Choose the seven differences

    g,g,g,h,h,h,g+h.

Write a,b∈[−3,3] for the aggregate coefficients on the three g-pairs and the three h-pairs, and c∈{−1,0,1} for the coefficient on the last pair. Involutivity requires

    a+c=0 mod 4,       b+c=0 mod 4.

For c=0, this forces a=b=0 and the actual sum is zero. For c≠0, each of a,b belongs to {−c,3c}. A nonzero involution requires at least one of them to equal 3c. Hence at least three pairs of one type, one pair of the other type, and the final pair must be selected: at least five pairs and ten actual labels. This proves R_9.

The bound is attained by the signed pair relation

    g+g+g−h+(g+h)=4g≠0,

which uses exactly ten labels. Thus the first failure is at R_10, while D_P=7.

Both examples generate G: their labels recover all markers and both g,h. Their actual subset-sum supports are aperiodic. The marker projection is {0,1,2}^N⊂C5^N, whose translation stabilizer is trivial. Every period must therefore lie in P. The zero-marker fibre contains only the empty subset sum 0, because each marker coordinate of a subset sum lies in {0,1,2}; a period in P must preserve this singleton fibre and is consequently zero.

## 6. Consequences and boundaries

The theorem gives a sharp affine-core bound for the next quotient after the [full C4×C2^r family](mixed-primary-sharp-deletion-agent96.md). It replaces the [preceding general primary-group matching estimate](two-primary-matching-agent141.md) D_P≤12 by the sharp value six, and lowers that matching theorem's sufficient budget fourteen to the exact value ten. The internal-star argument follows the mechanism of the [elementary affine-component theorem](affine-component-core-agent138.md), with the six-label budget established explicitly above.

For a union of t nonorigin P-cosets, the occupancy is at most t+6. If the union includes the origin P-coset, its occupancy is at most t+5, where t is the total number of cosets in the union. Applying the same signed-orbit selection used in the general mixed theorem gives

    m+u ≤ |G/P|+|(G/P)[2]|+10,

where m=|S| and u=|S\(−S)|, under the stated R_10 hypothesis.

This result concerns exact consequences of R_10. It does not assert that every configuration without nonzero short involutive relations has aperiodic projected subset-sum support, does not supply missing minimum-counterexample dependencies, and does not itself settle other quotient types. The separate [analytic C8×C2 theorem](q82-sharp-analytic-agent96.md) now gives R_16⇒D_P≤8, with both constants sharp. The analytic normalization and internal-star lemma remain human mathematical premises of the finite certificate; the executable theorem is not a Lean formalization.

## Tracked reproduction files

- [q44_cases_agent96.txt](../sims/q44_cases_agent96.txt)
- [q44_certificate_r10_agent96.txt](../sims/q44_certificate_r10_agent96.txt)
- [verify_q44_certificate96.py](../sims/verify_q44_certificate96.py)
- [q44_reduced_census96.py](../sims/q44_reduced_census96.py)
- [export_q44_cases96.py](../sims/export_q44_cases96.py)
- [check_q44_balanced96.cpp](../sims/check_q44_balanced96.cpp)
- [q44_verified_report_agent96.json](../sims/q44_verified_report_agent96.json)
