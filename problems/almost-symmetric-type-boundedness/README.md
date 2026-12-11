# Bounded type for almost symmetric numerical and generalized numerical semigroups

**Status: Open.** An exact reduction of the generalized question to the numerical-semigroup question is established at author level; general scalar boundedness remains unresolved.

## Original questions

- A. Moscariello, *On the type of an almost Gorenstein monomial curve*, [arXiv:1507.05949v2](https://arxiv.org/abs/1507.05949), Question 14: Is the type of an almost symmetric numerical semigroup bounded by a function of its embedding dimension?
- O. P. Bhardwaj and C. Cisto, *On unboundedness of some invariants of C-semigroups*, [arXiv:2407.11584v2](https://arxiv.org/html/2407.11584v2#S6.SS1), Question 6.6: For all almost symmetric generalized numerical semigroups with any fixed embedding dimension, does a uniform bound on type exist?

The scalar bounds are known through embedding dimension five. The arbitrary embedding-dimension question is open on the scoped literature search as of 2026-12-11. The two questions are now equivalent in the sense below. Count as one remaining boundedness problem, not two complete results for a reduction.

## New reduction (Agent95)

[Type-preserving numerical image theorem](im-results/type-preserving-radix-agent95.md) (blob `6d11eb80c792a7d9d384411818a13c9d62df08ef`): any proper cofinite submonoid S of N^d with unique coordinatewise maximal gap f admits an explicit positive integral functional phi with Q=phi(S) a numerical semigroup, F(Q)=phi(f), and PF(Q)=phi(PF(S)) bijectively. Thus type is identical and e(Q)<=e(S), with a sharper bound counting only original minimal generators whose first d-1 coordinates do not exceed f. Almost symmetry, symmetry, pseudo-symmetry, and the paired-gap structure are preserved in both directions. For U=phi(N^d), the disjoint gap union gives g(Q)=g(U)+g(S), U is symmetric, and F(Q)-F(U)=product_i(f_i+1).

The key is a mixed-radix normalization with base f_i+1 and carry c_i>f_{i+1}, chosen congruent to 1 modulo all bases. Every nonnegative fiber over the gap box is a singleton. Extra gaps of the ambient numerical semigroup reflect to members of Q, so cannot be pseudo-Frobenius or paired gaps.

[Lean](sims/Radix95.lean) (blob `29695da48a35a71eb61bdad20ca17fdcf60da6f7`): all declarations pass Lean 4.36.0-rc2; eight major theorems report only propext, Classical.choice, Quot.sound. These cover signed canonical existence/uniqueness, box singleton fibers, cofinite image, full PF bijection, and AS equivalence for a good radix specification. The explicit choice of radices, generator count, genus, and literature application remain prose. Independent mathematical/source review and priority are pending.

The result gives dimension-independent transfer of scalar bounds, and shows that any unbounded generalized family at fixed e would already give an unbounded scalar family at some embedding dimension <=e. It also transfers the vector nearly-Gorenstein condition in the forward direction. It does not assert that fixed e is exactly preserved or that the scalar question is solved.

## Remaining mathematical obligation

Find a universal type bound for scalar almost symmetric semigroups at e>=6, or construct an unbounded-type family at a single fixed embedding dimension. Do not rederive a separate high-dimensional bound without considering the reduction. Structural results for the distinct small-excess question are in [the 2d+2 dossier](../almost-symmetric-gns-type/README.md), including the complete proposed proof of the Bhardwaj–Cisto conjecture and the sharp threshold at 3d.

No candidate or verified-count increment: the reduction is a material partial result, not a yes/no solution to boundedness.
