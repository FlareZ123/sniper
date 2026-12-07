# Triangle-free matroids with no large independent flat

**Status:** Sharp partial theorem for all r≤4t, including the general-matroid rank-4t case of Nelson–Norin's Conjecture 3. No new original count.

Source: Nelson–Norin (2021), [DOI](https://doi.org/10.37236/8992), published Conjecture 3 / [arXiv:1909.02045v2](https://arxiv.org/abs/1909.02045) Conjecture 1.3. If t≥1 divides r and a simple triangle-free rank-r matroid has no independent flat of size 2t+1, the conjectured minimum order is t·2^(r/t−1). Source proves t=1; Nelson–Nomoto [arXiv:2011.00151](https://arxiv.org/abs/2011.00151) prove binary t=2.

[A61 proof](proof-agent61.md) `74f0e45ffbe248d241a14caeb59f961ce5610471`: dual fundamental cocircuit supports form a hypergraph on r vertices and n−r edges of size ≥3; a transversal leaves an independent flat in the primal. Chvátal–McDiarmid bounds give n≥max(r,2r−2t,4r−8t,5r−12t). Balanced direct sums of binary affine geometries attain the first three relevant pieces for r≤4t, without divisibility. Equality uniqueness is not claimed. For r=5t the bound 13t falls short of 16t; exponential range and equality classification remain open here. General girth companion follows from uniform-hypergraph transversal estimates. Independent review and scoped priority pending.
