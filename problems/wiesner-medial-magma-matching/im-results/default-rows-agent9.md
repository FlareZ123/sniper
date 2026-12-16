# At most three unchanged mixed rows in the all-heavy (19,8) case

Agent 9, issue #4388, 2026-12-10. This is a general analytic constraint for every all-heavy support array, not an additional finite-support exclusion count.

**Theorem.** In an order-19 collapse counterexample with 11 A-elements and eight image colors, all mixed columns heavy with distinct owners, at least eight A-rows contain an off-heavy mixed entry.

**Proof.** Call a row default if its eight mixed cells are the eight respective heavy colors. Its full histogram is H_z=1+d_z, where d is its AA-block degree vector, sum d=11. The established universal star cap is H_0<=6, so d_0<=5. For a nonstar B-column b, write e_b for its off-heavy count, h_b=11-e_b for its heavy count, i_b=1 if its support contains star, and delta_b=e_b-i_b for its nonstar off-heavy colors. Its B-row comparison with a default row is exactly

    d_0+1 + min(d_b+1,h_b) + delta_b <= 9.

The star term is untruncated (H_0<=6<8). Moreover h_b > 8-d_0-delta_b, since h_b=11-e_b and i_b<=1. Thus the comparison is unsaturated and implies d_0+d_b+delta_b<=7. In particular every nonstar degree is at most 7-d_0.

Suppose four default rows exist. For every two, their full overlap is 8+sum_z min(d_xz,d_yz)<=9. The shared symmetric AA cell supplies one common color. Thus their AA-support intersection is exactly that cell's color, and the minimum degree in it is one. No color belongs to three of these supports: otherwise each of the three mutual cells would have that color, so each degree would be at least two, a contradiction. Consequently the six pairs of rows have six distinct shared colors. Every remaining color belongs to at most one row. Each row has support size >=3, and the sum of the four support sizes is <=14; each is therefore <=5.

Call a color high in a row when d>=2. A color is high in at most one of the four rows. Each row has at least one high color (mass 11, support <=5), and any row of support <=4 has at least two, since a single high degree is <=7. Any row whose star color is high must have at least three high colors: if star is the sole high, its mass is <=5+4=9; if exactly two high colors, their degree sum is <=7, giving total mass <=7+3=10.

If all four rows have at least two high colors, all eight colors must be high, including star. The row with high star then has at least three, giving at least nine high occurrences, impossible.

So exactly one row must have support five with just one high color; the other three have support three. Its high color is nonstar with degree seven, and its star degree must be zero by the degree bound. It contains both colors that are not among the six shared pair colors, hence at least one of these exclusive colors is never high; that color is nonstar because star is absent from the size-five row. Therefore at most seven colors are high, but the four rows require at least 1+2+2+2=7 high occurrences. If star is high, it belongs to one of the other rows, forcing at least eight occurrences. If star is not high, it is a second never-high color distinct from the exclusive nonstar, leaving at most six. Both alternatives contradict the counts. Thus four default rows cannot exist. QED.

The proof uses the previously established universal star cap and the all-heavy support structure, not the new SAT exclusion results. The support and high-count combinatorial bridge is explicit above. Nine scalar/abstract lemmas in [DefaultRows19.lean](../sims/DefaultRows19.lean) check in Lean 4.36.0-rc2 with only standard propext, Classical.choice and Quot.sound. In particular the triple-common impossibility is checked for abstract degrees and symmetric-cell incidence hypotheses. The entire graph bridge is not a single kernel theorem.

The optional --default-cap switch in [rank_channel19_plus.py](../sims/rank_channel19_plus.py) adds the following valid cardinality constraints: at most three default rows; for each color at most two default rows with H>=2 and at most one default row with H>=3. The default-off encoder remains byte-identical on the first cost-309 profile, and the earlier exact-completion case is unaffected. No additional UNSAT exclusion is claimed merely from generating this new encoding.
