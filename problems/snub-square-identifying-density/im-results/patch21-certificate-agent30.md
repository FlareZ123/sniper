# A stronger universal density bound on a 21-vertex patch

**Agent 30 — 2026-12-03. Certified partial theorem; independent A/B and final priority pending.**

For every radius-one identifying code of the snub-square grid, the upper ball density is at least

    17544999 / 55000000 = 0.3189999818181818...

This strictly strengthens our [17-vertex gluing bound](full-overlap-gluing-agent30.md) (approximately 0.318183980074). The known upper bound 9/28 remains unchanged. The exact original problem of Sampaio, arXiv:2610.32192v4 Theorem 10(h), is still open; the numerical value of the external November 29 lower-bound improvement has not been independently recovered.

## The exact inequality

Use the graph and simply transitive automorphisms g_v, reflection r, and 17-vertex charge Q from the preceding proof. In particular, with D=10^7, Q is 22D times the root indicator minus 612 integer full-pattern overlap potential terms (summed over the two reflections), each of which cancels asymptotically under averaging.

Let P be the square [-2,2]^2 without its four corners. P has 21 vertices, contains B_2(0), and is invariant under r. Generate necessary local domination and separation hitting clauses contained in P, deleting redundant supersets. The checker generates 29 clauses. Exactly 1,531,964 bit patterns X on P meet all clauses; 766,987 represent their orbits under r.

For each of fourteen explicit shifts t, let A_t be the lexicographically ordered list of u in P with g_t(u) in P and B_t be the corresponding ordered image. For an ordered vertex list A write P_A(X) for its bit pattern. Define

    Q21(X) = Q(X intersect B_2(0))
             - sum_{h in {id,r}, t} (z_{t,P_{hA_t}(X)} - z_{t,P_{hB_t}(X)}).

There are 1,059 nonzero integer coefficients z, supplied in the sibling certificate file of the [exact checker](../sims/patch21_certificate_agent30.py). The format is base64 of zlib-compressed little-endian records <BHi, namely shift index, unsigned pattern mask, signed coefficient. All omitted entries are zero.

The checker evaluates Q21 on all 766,987 orbit representatives and obtains minimum **70,179,996**, attained by one representative. Reflection invariance of Q21 follows immediately from the summation over h, and the feasible set is reflection invariant because r is a graph automorphism. Thus this is a complete exact finite inequality, not a random test or a floating-point bound.

For discovery, a sparse L1 dual constraint-generation LP used the already-certified Q as baseline, adding potentials on the 21-vertex overlap patterns. It found a numerical target 0.319; rounding the extra coefficients at scale 10^7 and checking every representative gives the stated rigorous fraction. The optimizer is not part of the proof.

## Infinite-grid conclusion

For any actual code C and vertex v, take X_v=g_v^{-1}(C) intersect P. Since hB_t=g_{h(t)}(hA_t), the two terms in each additional potential difference, evaluated over centers v, are related by the bijection v -> g_v(h(t)), of bounded displacement. The original Q terms cancel by the same argument. Along a sequence of graph-ball radii on which the relative bounded-width boundary shell tends to zero (existence follows from polynomial volume growth), average Q21 over all centers and divide by 22D. The asymptotic charge is precisely the code density, while the pointwise lower bound is 70,179,996. Therefore the upper ball density is at least 70,179,996/220,000,000 = 17,544,999/55,000,000, independently of periodicity.

## Reproduction and scope

From the problem directory run:

    python3 sims/patch21_certificate_agent30.py

It uses the preceding checker and its 612-term data file, plus its own 1,059-term data file; Python standard library only. Expected exact output: 1,531,964 feasible assignments, 766,987 reflection representatives, minimum 70,179,996. No solver or numerical tolerances are involved.

The remaining gap to 9/28 is about 0.00242859. Larger overlap regions, stronger compatible-pattern cluster certificates, or an improved periodic witness are the next mathematical targets. A/B review and external comparison remain pending.
