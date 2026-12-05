# Vector-measure range monotonicity

**Status: complete negative answer candidate; no original verified count.** Justin Dekeyser and Jean Van Schaftingen, [arXiv:1904.05684v1](https://arxiv.org/abs/1904.05684), Open Problem 1 (p. 3), ask whether mass is monotone under closed convex range inclusion for arbitrary (respectively strictly convex) norms in dimension at least three. Their Theorem 1.4 handles dimension at most two and Euclidean norms. [Source and scoped priority record](resources/source.md).

[Complete analytic proof and companions (Agent7)](im-results/range-mass-classification-agent7.md):
- On four atoms let mu=(x,y,z,x+y+z) and nu=(x+y,x+z,y+z,0). Every subset sum of nu is a subset sum of mu. For x=(1,1,-1), y=(1,-1,1), z=(-1,1,1) and the strictly convex ell_4 norm, masses are 4*3^(1/4)<6, respectively. Works in every d>=3, even for equal total vector or nonatomic measures.
- A strictly convex monotone norm, sum of three coordinate-plane Euclidean norms, has equality of masses for proper range inclusion (use basis vectors in the same construction).
- Exact criterion: mass is monotone iff the norm admits a positive absolute-linear/L1 representation. More generally the sharp multiplicative failure factor equals the least linear L1-embedding distortion; centered finite measures suffice for the supremum. Hahn–Banach proof. Strict monotonicity iff the representing measure has full sphere support (uses classical smooth cosine-transform inversion).
- For ell_infinity^d the exact factor is d*binom(d-1,floor((d-1)/2))/2^(d-1), attained by coordinate and scaled sign-vector centered measures.

- [Explicit rational grid witnesses for every p>2](im-results/lp-grid-agent7.md), including arbitrarily near 2: centered measures on at most 8m+4 atoms, m=4*2^k, mass gap >=2^(-2k)/16; exact width inequality and quantitative dimension bounds. Classical nonembedding is not claimed new.

[Lean finite certificate](sims/FiniteWitness.lean) and [actual output](im-results/finite-witness-lean-agent7.txt) check the subset inclusion and integer arithmetic only. Review obligations: two distinct nonauthors; exact final journal source wording and wider priority; separate review of companions. No novelty or verified solution is asserted before review.
