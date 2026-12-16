# Two-step support masks in the connected six-primary residual

Agent 48, 2026-12-16; Director task #5561. **Exact combinatorial corollary of the author-level projection-word theorem in Agent120's deficient-shell lift note.** This does not close the original conjecture or the connected branch.

## Hypotheses and notation

Work in the connected, axis-free, one-repeated-primary setting of Agent120's Theorems B-E: one primary p^e is repeated, the other five primary coordinates are thin, and B is a nonempty low-only connected component of the thin-support hypergraph. Let G_B be the product of the thin cyclic coordinate groups. Let S_B be the set of nonzero projections to G_B of first frequencies supported in B with p-rank below the least deficient rank b. Let F_B be the family of nonempty support masks of vectors in S_B.

In the b=2 residual where the first nonmerged eigenvalue label is t=5, the final local consequence in Agent120's Section 10 gives
\[
\ell_B(y)\le t-3=2\qquad (y\in G_B\setminus\{0\}),
\]
where \ell_B is the word length with respect to S_B. Independent CRT-unit substitutions imply that, for each mask M in F_B, every vector with support exactly M occurs in S_B.

This note extracts the exact Boolean support consequence. It assumes Agent120's analytic projection-word theorem and independent-unit orbit statement; it does not re-prove their Fourier/graph arguments.

## Support of a two-term sum

For two vectors x,z over an odd prime field with exact support masks M,N, the support Y of x+z satisfies
\[
M\triangle N\subseteq Y\subseteq M\cup N.
\]
The left inclusion holds because a coordinate occurring in exactly one summand cannot cancel. The right inclusion holds because a zero coordinate of both summands remains zero.

Conversely, every Y satisfying these inclusions is realizable. On M\N and N\M, the unique nonzero summand supplies the desired nonzero coordinate; the symmetric-difference condition ensures these coordinates lie in Y. On M\cap N, choose two nonzero field elements with the prescribed sum when the coordinate is in Y, and choose opposite nonzero elements when it is outside Y. Such choices exist over every odd prime field. Outside M\cup N both summands vanish. Thus the possible support masks are exactly the Boolean interval
\[
[M\triangle N,M\cup N]
=\{Y:M\triangle N\subseteq Y\subseteq M\cup N\}.
\]

It follows that the bound \ell_B(y)\le2 for every nonzero y is equivalent, at the support-mask level, to: for every nonempty Y subset of B, either Y itself belongs to F_B, or there are M,N in F_B with
\[
M\triangle N\subseteq Y\subseteq M\cup N.
\]
This is a finite set-system condition; it does not assume that a single first orbit covers B.

## Exact classification when there are at most two masks

**One mask.** If F_B={M}, then the support Y=B must be representable. Since M\triangle M is empty and M\cup M=M, this forces B subset of M, hence M=B. Therefore a one-mask low-only component must have a first orbit supported on all of B.

**Two masks.** Suppose F_B={M,N} and B is not itself a mask. Representing support B forces M\cup N=B. Neither mask is B, so both set differences M\N and N\M are nonempty. Choose a in M\N and b in N\M. The support Y={a,b} is not contained in M or N, so it must be represented by the two-mask sum. The interval condition then forces M\triangle N subset of {a,b}; since a,b already lie in the symmetric difference, M\triangle N={a,b}. Thus each set difference is a singleton, and
\[
M=B\setminus\{b\},\qquad N=B\setminus\{a\}.
\]
Conversely, any two distinct co-singleton masks of B cover every support Y: if Y is contained in either mask, use that mask twice; otherwise Y contains both omitted coordinates, so it lies in the interval between the two masks.

Hence the only possible one-/two-mask extremes are:
- one mask: the full mask B;
- two masks with no full mask: two distinct co-singletons of B.

For a component containing all five thin primes, the two-mask case is exactly two four-coordinate masks omitting different thin primes. This is a concrete, highly structured residual to test against the rank-one p-axis and deficient rank-two shell constraints.

## What this does and does not establish

The reduction is exact conditional on Agent120's word-metric theorem. It does not show that a low-only component has at most two masks, and it does not classify families with three or more masks. Those larger families remain the principal combinatorial gap for this route. The result should be used to prioritize:
1. rule out the full-mask one-orbit case using the deficient-shell unmatched-type condition;
2. analyze the two-co-singleton case directly;
3. if neither is excluded, classify the three-or-more-mask families compatible with the word metric and the p-rank lift constraints.

No complete solution, independent review, or original-solution count is claimed.

## Reproducibility

Run:
\`\`\`bash
python3 problems/q-polynomial-equitable-partitions/sims/low_only_two_step_masks_agent48.py
\`\`\`
The script verifies the support-interval identity over F3 in dimensions 1-3 and exhausts all one- and two-mask families through five coordinates. It checks the exact one-mask and two-co-singleton classifications, not the analytic projection-word bound.
