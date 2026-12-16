# Determinant iteration on an infinite alphabet

**Status.** A complete theorem for every infinite alphabet, and a reduction for the finite-alphabet case. This does not resolve the source question for an arbitrary two-element alphabet and is not a complete original-problem solution.

## Source statement and notation

MathOverflow question 511750, posted 27 May 2026, asks: for every fixed set `A ⊆ R` containing at least two elements, is there a sequence with values in `A` whose successive determinant transforms never repeat? The primary page inspected on 14 December 2026 was

https://mathoverflow.net/questions/511750/is-there-a-bad-sequence-taken-from-a-subseteq-mathbbr-a-geq-2

It displayed no answers. The formulation is universal in the fixed alphabet, rather than asking whether some alphabet permits an example.

Use positive integer indices. For a real sequence `a=(a_1,a_2,...)`, define

\[
(Da)_k=\det(a_{(r-1)k+s})_{1\le r,s\le k}.
\]

Set `D^0 a=a`. A bad sequence satisfies `D^i a ≠ D^j a` whenever `0 ≤ i < j`.

## Theorem

If `A` is an infinite subset of `R`, the bad sequences form a dense `G_delta` subset of `A^N` when each copy of `A` has the discrete topology. In particular, every prescribed finite word over `A` extends to a bad sequence.

The proof needs no assumption that `A` is closed, unbounded, countable, or algebraically independent.

## Finite-prefix polynomial lemma

Fix `L ≥ 0` and arbitrary real numbers `c_1,...,c_L`. Let

\[
R=\mathbb R[X_{L+1},X_{L+2},\ldots]
\]

be the polynomial ring, and let `F_{0,k}=c_k` for `k ≤ L` and `F_{0,k}=X_k` otherwise. Define recursively

\[
F_{j+1,k}=\det(F_{j,(r-1)k+s})_{1\le r,s\le k}.
\]

For every `j ≥ 0` and every `k > L+j`, the polynomial `F_{j,k}` is affine with a nonzero coefficient in its highest input variable

\[
X_{k^{2^j}}.
\]

It uses no variable of larger index.

### Proof

The support bound `index ≤ k^(2^j)` follows immediately by induction. The affine assertion and its nonzero coefficient are proved simultaneously.

For `j=0`, this is the definition. Suppose it holds at level `j` for all `k>K`, where `K=L+j`. Put

\[
E=\mathbb R(X_{L+1},\ldots,X_{K^{2^j}}),
\]

with the evident convention `E=R`'s coefficient field if the index interval is empty. The polynomials `F_{j,l}` with `l>K` are algebraically independent over `E`. Indeed, in a nontrivial polynomial relation involving finitely many of them, select the largest index `l` that occurs. Only `F_{j,l}` contains the variable `X_{l^(2^j)}`; it is affine in that variable with nonzero coefficient. Considering the relation as a polynomial in that variable shows its leading coefficient is nonzero, a contradiction. This argument may be iterated downward over the finitely many participating indices. All the polynomials `F_{j,l}` for `l≤K` belong to `E`.

Now take `k>K+1`. Let

\[
C_{j,k}=\det(F_{j,(r-1)k+s})_{1\le r,s\le k-1}.
\]

This is the cofactor of the bottom-right entry in the matrix defining `F_{j+1,k}`. It is nonzero. To see this, treat every `F_{j,l}` for `l>K` as a separate indeterminate over `E`. Among the cofactor's entries, indices `l≤K` can occur only in the first row, since `k>K`. The first row contains the free entry with column `K+1`, because `K+1≤k-1`. Every entry in every later row is also free, and all these free entries have distinct indices. Choose a permutation term using the free first-row entry. It consists solely of distinct free indeterminates, each occupying a unique matrix position; no other permutation gives that monomial. Its coefficient is `+1` or `-1`, so the determinant is nonzero. Algebraic independence transfers this conclusion to `C_{j,k}` in `R`.

The variable `X_{k^(2^(j+1))}` occurs only in the bottom-right entry `F_{j,k^2}` of the matrix defining `F_{j+1,k}`. Its coefficient in the full determinant is

\[
C_{j,k}\,[X_{k^{2^{j+1}}}]F_{j,k^2}.
\]

Both factors are nonzero: the first was just proved so, and the second is nonzero by the induction hypothesis because `k^2>K`. The polynomial ring is an integral domain. Hence their product is nonzero, proving the next level with threshold `K+1=L+j+1`. ∎

### Consequence

For `0≤i<j` and `k>L+j`, the specialized polynomial `F_{j,k}-F_{i,k}` is nonzero. Its highest input variable occurs in the first term with a nonzero coefficient and cannot occur in the second term, since `k^(2^j)>k^(2^i)`.

## Infinite alphabets and Baire category

A nonzero real polynomial in finitely many variables cannot vanish on `A^m` when `A` is infinite. Induct on `m`, using the fact that a nonzero univariate polynomial has only finitely many roots.

For `i<j`, define

\[
E_{i,j}=\{a\in A^{\mathbb N}: D^i a=D^j a\}.
\]

Each coordinate of each iterate depends on only finitely many coordinates of `a`, so `E_{i,j}` is closed in the discrete product topology. It has empty interior: take any finite cylinder, specialize its fixed prefix, choose `k>L+j`, and apply the finite-prefix lemma and the infinite-grid polynomial fact to choose the finitely many remaining entries so that `(D^j a)_k≠(D^i a)_k`.

The discrete metric on `A` is complete, including when `A` is uncountable. Its countable product is completely metrizable by

\[
d(a,b)=\sum_{n\ge1}2^{-n}\mathbf 1[a_n\ne b_n].
\]

A Cauchy sequence eventually stabilizes in each coordinate, which directly verifies completeness. The Baire category theorem therefore shows that the complement of the countable union of the closed nowhere-dense sets `E_{i,j}` is dense. This complement is exactly the bad sequences. ∎

## Why this proof does not cover two letters

The finite-prefix polynomial lemma holds for every real specialization. The next step uses that `A` is infinite. A polynomial can be nonzero but vanish at every point of a two-letter product: for example `(X-a)(X-b)` vanishes on `{a,b}`. It would be invalid to invoke formal polynomial nonvanishing alone to claim a binary sequence.

A sufficient finite-alphabet strengthening would be: for each distinct `a,b`, each finite prefix over `{a,b}`, and each `i<j`, some coordinate difference has a nonzero image in the quotient ring by all relations `(X_n-a)(X_n-b)=0`. Equivalently, one needs an actual two-letter extension that separates those iterates. No such general statement is proved here.

## A useful obstruction to naive constructions

Every periodic input sequence is good. If its period is `p`, the rows of the `k×k` matrix defining `(Da)_k` repeat for `k>p`, so `Da` has finite support. If a sequence has support in `{1,...,M}`, its transform has support in

\[
\{1,\ldots,\lfloor(1+\sqrt{4M-3})/2\rfloor\},
\]

because a nonzero determinant requires the last row to begin no later than `M`, i.e. `k(k-1)+1≤M`. This bound is strictly less than `M` for `M≥3`, and direct inspection sends support in `{1,2}` into support in `{1}`. A sequence supported at coordinate one is fixed. Consequently, periodic approximants alone do not prove a bad orbit. An argument using them would have to establish unbounded transient depth inside the relevant cylinders.
