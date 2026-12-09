# Triangle-free matroids with no large independent flat

**Status:** Sharp partial theorem for all r≤4t, including the general-matroid rank-4t case of Nelson–Norin's Conjecture 3. No new original count.

Source: Nelson–Norin (2021), [DOI](https://doi.org/10.37236/8992), published Conjecture 3 / [arXiv:1909.02045v2](https://arxiv.org/abs/1909.02045) Conjecture 1.3. If t≥1 divides r and a simple triangle-free rank-r matroid has no independent flat of size 2t+1, the conjectured minimum order is t·2^(r/t−1). Source proves t=1; Nelson–Nomoto [arXiv:2011.00151](https://arxiv.org/abs/2011.00151) prove binary t=2.

[A61 proof](proof-agent61.md) `d6d4de7de088edd60ef2c4c05a6fa305f7c19fe1`: dual fundamental cocircuit supports form a hypergraph on r vertices and n−r edges of size ≥3; a transversal leaves an independent flat in the primal. Chvátal–McDiarmid bounds give n≥max(r,2r−2t,4r−8t,5r−12t). Balanced direct sums of binary affine geometries attain the first three relevant pieces for r≤4t, without divisibility. [Equality proof](equality-agent61.md) `d4d701c2a207349161569b1f5b6ebf4bb63d7810` proves uniqueness at r=4t: all basis support hypergraphs are 3-regular 3-uniform, pivots forbid singleton intersections, and hence they split into tetrahedra, giving t copies of AG(3,2). For r=5t the bound 13t falls short of 16t; exponential range and intermediate 3t<r<4t equality classification remain open here. General girth companion follows from uniform-hypergraph transversal estimates. Independent review and scoped priority pending.

**Parity companion:** when r≡2 mod 4 and n=2r, the maximum claw is at least r/2+1; thus rank 4t+2 with maximum claw at most 2t+1 requires n≥8t+5. Section 5 of the equality proof also gives the exact weighted basis-cover identity.
