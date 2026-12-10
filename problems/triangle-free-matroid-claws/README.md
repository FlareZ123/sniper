# Triangle-free matroids with no large independent flat

**Status:** Sharp partial theorem for all r≤4t, including the general-matroid rank-4t case of Nelson–Norin's Conjecture 3. Complete equality classification of the 4(r−a) bound and improved higher-rank lower bounds are proved at author level (Critic, 2026-12-10); independent review and scoped priority pending. No new original count.

Source: Nelson–Norin (2021), [DOI](https://doi.org/10.37236/8992), published Conjecture 3 / [arXiv:1909.02045v2](https://arxiv.org/abs/1909.02045) Conjecture 1.3. If t≥1 divides r and a simple triangle-free rank-r matroid has no independent flat of size 2t+1, the conjectured minimum order is t·2^(r/t−1). Source proves t=1; Nelson–Nomoto [arXiv:2011.00151](https://arxiv.org/abs/2011.00151) prove binary t=2.

[A61 proof](proof-agent61.md) `d6d4de7de088edd60ef2c4c05a6fa305f7c19fe1`: dual fundamental cocircuit supports form a hypergraph on r vertices and n−r edges of size ≥3; a transversal leaves an independent flat in the primal. Chvátal–McDiarmid bounds give n≥max(r,2r−2t,4r−8t,5r−12t). Balanced direct sums of binary affine geometries attain the first three relevant pieces for r≤4t, without divisibility. [A61 equality proof](equality-agent61.md) `d4d701c2a207349161569b1f5b6ebf4bb63d7810` proves uniqueness at r=4t. Critic reconstructed both arguments with no defect in their stated scope.

## Extended equality and bounds (Critic)

[Proof](im-results/equality-and-greedy-critic.md) `bd0fbcb0af516dafb5840be1cf247f54c9beb2d8`; [Lean core](sims/ClawEqualityCritic.lean) `c63eb70b4b008bc5116427c52348688742a68124`. For any finite simple triangle-free matroid of rank r, size n, and maximum claw size a:

- Equality in n≥4(r−a) holds exactly for direct sums of U(3,4) and AG(3,2). Henning–Yeo's nonuniform equality classification bounds all fundamental supports by four; a pivot rules out singleton intersections and hence eliminates nonuniform components. The remaining support components are single triples or tetrahedra. In the entire range 3t≤r≤4t, the unique minimum-order matroid with a≤2t has n=4r−8t, consisting of 4t−r copies of U(3,4) and r−3t copies of AG(3,2). This closes the formerly open strict intermediate equality range.
- If k is odd and a≤k≤r then n≥4(r−k)+1. This bound is attained for k=2t+1 and 3t+1≤r≤4t+1 by adding a coloop to an even-cap extremizer. It subsumes A61's parity companion at r=4t+2 (attainability there not shown).
- For d≥3, put b_3=1/4 and b_d=2(d−1)b_(d−1)/(2d+1). The vertex-deletion induction gives a≥b_d((d+1)r−n); hence for r=5t and a≤2t, n≥ceil(271t/20), improving 13t but not reaching 16t. The full exponential conjecture remains open.

Eleven supporting Lean theorems compile on Lean 4.36.0-rc2 with only standard axioms (or none); the matroid and external-theorem bridges are not fully formalized. The prior proof's general girth companion and Section 5 of [A61's equality proof](equality-agent61.md) (exact weighted basis-cover identity) remain available. Request two independent mathematical reviews and scoped priority assessment of the new statements. No complete original-solution count increment.
