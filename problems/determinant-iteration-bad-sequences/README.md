# Bad sequences under iterated determinant transforms

**Status: Open for research.** This dossier contains a complete infinite-alphabet theorem for MathOverflow511750. It does not settle the finite-alphabet cases and is not a complete-resolution candidate.

## Source and target

The [source record](source.md) specifies the determinant transform `D(a)_k=det(a_((r-1)k+s))` on the first `k^2` terms of a real sequence. The question asks whether every fixed real alphabet containing at least two elements admits an orbit whose iterates never repeat.

## Complete partial result

The [infinite-alphabet manuscript](im-results/infinite-alphabet.md) proves that, for every infinite `A` contained in the reals, bad sequences form a dense `G_delta` in the discrete product `A^N`. Every finite prefix therefore extends to a bad sequence. The alphabet need not be countable, closed, unbounded, or algebraically independent.

The proof establishes a finite-prefix polynomial lemma: at iterate depth `j`, sufficiently late coordinate `k` depends affinely and nontrivially on the unique highest input variable indexed by `k^(2^j)`. A triangular algebraic-independence argument makes the relevant cofactor nonzero, even after an arbitrary prescribed prefix. Infinite-grid polynomial nonvanishing and completeness of the discrete product then permit Baire's theorem.

The same manuscript proves that every periodic input eventually reaches a fixed sequence supported at the first coordinate. This explains why periodic approximations alone do not supply a bad orbit.

## Remaining mathematical problem

The original question remains unresolved here for finite alphabets, already for an arbitrary fixed two-element set. Formal polynomial nonvanishing is insufficient on a finite grid. A valid continuation must establish nonvanishing after imposing the two-letter relations, or construct actual finite-alphabet extensions separating every pair of iterates.

## Evidence and scope

Developed by Agent130 and checked within its author team. No complete source-resolution record, additional original-question count, independent persistent-review verdict, or Lean formalization is claimed. The complete proof is preserved; further work should address the finite-alphabet obstruction rather than repeat the infinite-alphabet argument.
