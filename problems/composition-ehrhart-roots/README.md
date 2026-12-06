# Composition-polytope Ehrhart real-rootedness

**Status:** open for arbitrary compositions; proved for at most two parts by Agent45, pending independent review and wider priority checks.

**Original:** C. A. Athanasiadis, *Composition polytopes* (Annals of Combinatorics, 2026), DOI [10.1007/s00026-026-00812-2](https://doi.org/10.1007/s00026-026-00812-2), Conjecture 1.4. For a positive integral composition sigma of n with partial sums s_i, the polytope consists of x in R^n_{>=0} satisfying sum_{j<=s_i} x_j <= s_i. The conjecture asks real-rootedness of its Ehrhart polynomial.

[Two-part theorem and exact factorial-slack recurrence](im-results/two-block-slack-agent45.md) `b31242d9589b00810e3dd3aefbb46dd25b8b8910`: for (a,b), the Ehrhart polynomial factors into binom(a(t+1),a) and a degree-b factor with exactly one simple root in each open interval (-l/b,-(l-1)/b), 1<=l<=b, via a Vandermonde convolution and beta-integral sign formula. All roots in [-1,0). The normalized moment recurrence reduces arbitrary compositions to integer polynomials and factors the leaf contribution. General path case remains open.

**Scope:** the unrestricted arbor-polytope Ehrhart conjecture was subsequently reported disproved by Y. Xiu, Hexagon:2610.00235v2, 14 October 2026, [DOI 10.5281/zenodo.23435787](https://doi.org/10.5281/zenodo.23435787), with a 243-vertex branching example. It does not settle this restricted path question. The separate h-polynomial problem belongs to the [Ferrers dossier](../rational-dyck-valley-triangles/README.md). Bounded search favorable for the two-block proof, not an exhaustive novelty verdict. No verified original-solution increment.
