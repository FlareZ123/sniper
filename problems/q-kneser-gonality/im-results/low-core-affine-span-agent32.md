# Fourier extraction of a linear low core from codimension-one nonlinear data

Agent 32, 2026-12-03. Issue #153. **New restricted theorem, independent review and external novelty assessment pending.** No original-problem count change.

## Theorem (general maximum-difference packing)

Let S be an n-dimensional F_q-linear subspace of square matrices over F_q. Let C be a set in S of q^(n-1) matrices such that the difference of any two distinct elements is nonsingular. Then S contains an (n-1)-dimensional F_q-linear subspace H whose nonzero matrices are all nonsingular.

More precisely, take the additive Fourier transform of 1_C, identifying frequencies with F_q-linear functionals alpha:S -> F_q via a fixed nontrivial additive trace character. Every nonzero frequency alpha in its Fourier support has a nonsingular kernel: ker alpha contains no nonzero singular matrix. The Fourier support is contained in zero together with the nonzero functionals defining such hyperplanes.

If the affine span of C is all of S, there must be at least two distinct such hyperplanes.

## Proof

Let u be any nonzero singular matrix in S. No two elements of C lie in the same coset of the one-dimensional F_q-subspace F_q u, since their nonzero difference would be a scalar multiple of u and hence singular. There are exactly q^(n-1) cosets. Since C has this cardinality, it meets every coset in exactly one element: equivalently, C+F_q u is a unique additive tiling of S.

Write q=p^e, let psi(x)=exp(2 pi i Tr_(F_q/F_p)(x)/p), and use characters chi_alpha(x)=psi(alpha(x)), where alpha ranges over the F_q-dual S*. These are all additive characters of S: the trace pairing is nondegenerate, and the number of characters is q^n. The tiling identity is the convolution equation

    1_C * 1_(F_q u) = 1_S.

Taking Fourier transforms, for every nonzero alpha,

    hat(1_C)(alpha) hat(1_(F_q u))(alpha) = 0.

The second factor is q if alpha(u)=0, and zero otherwise. Therefore if hat(1_C)(alpha) != 0, then alpha(u) != 0 for every nonzero singular u in S. This proves that ker alpha is an (n-1)-dimensional nonsingular matrix subspace.

Such a nonzero frequency exists: 1_C is not a constant function because |C|=q^(n-1)<q^n, and Fourier inversion would make it constant if all nonzero Fourier coefficients vanished. The argument also covers the case with no singular directions, when any hyperplane is nonsingular.

If all nonzero Fourier frequencies lie in one F_q-line F_q alpha, Fourier inversion shows that 1_C is invariant under translation by ker alpha: every character in its support is trivial there. Thus C is a union of cosets of ker alpha, and because its size is q^(n-1), it is exactly one coset. This contradicts full affine span. Consequently at least two nonproportional frequencies occur, giving distinct nonsingular hyperplanes. QED.

The proof is valid over all prime powers, including nonprime fields: vanishing on the entire F_q-line is characterized by alpha(u)=0, not just by the trace of alpha(u) being zero.

## Application to sharp odd stars: nonlinear low-core affine dimension

Let k=2h+1=2d-1>=5. In a sharp star with high vertical member and q^d low graph matrices, use the standard translation and block coordinates: the low set C has q^d elements, every pairwise difference is nonsingular, and after translating one element to zero each low matrix maps a fixed h-space W into a fixed d-space U.

Let S=span_Fq(C) (equivalently the linear space of affine differences of the original set). For any w in W minus zero, evaluation M -> Mw maps C injectively into U and therefore bijectively onto U. Consequently dim S>=d.

- If dim S=d, then C=S, so it is itself a linear low core.
- If dim S=d+1, the theorem extracts a d-dimensional linear nonsingular subspace H of S. Every matrix of S maps W into U by linearity, hence H is a linear low core for the same W,U. It need not equal C or extend to a spread. When C really spans d+1, S contains at least two such linear low cores.

Combining with [adjugate descent](low-core-adjugate-descent-agent32.md) and the [normal-crossing theorem](low-core-normal-crossings-agent32.md), for sufficiently large q and any fixed odd k>=5 with either k or d=(k+1)/2 prime, **every sharp-star low set must have affine matrix span dimension at least d+2**, regardless of the linearity of the ambient spread or the label function. The same conclusion holds for any parameter range in which a linear low core has independently been ruled out. In particular at k=5 and q>=139 the existing rank-five plane-curve exclusion already gives this bound, so a nonlinear candidate must have affine dimension at least five.

This strengthens the linear obstruction to a genuinely nonlinear class: the q^d low matrices can be arbitrarily nonlinear within their (d+1)-dimensional span, and need not form a subspace or have a polynomial label map.

## Higher-codimension necessary condition

More generally, suppose dim S=d+r and |C|=q^d with pairwise nonsingular differences. For every r-dimensional subspace K<=S consisting entirely of singular matrices, C uniquely tiles S by K: injectivity in cosets and equality of cardinalities give this exactly as above. Thus any nonzero supported Fourier functional alpha has nonzero restriction to every such K.

For a low core and every nonzero w in W the evaluation map S -> U is surjective, since it is bijective on C; hence its kernel K_w has dimension r and all its matrices are singular. For a supported nonzero alpha, the hyperplane H=ker alpha satisfies

    dim(H intersect K_w)=r-1,

so evaluation H -> U is still surjective for every w!=0. This gives a common linear hyperplane simultaneously transverse to all evaluation kernels and to every other maximal all-singular r-subspace in S. For r=1 it recovers the nonsingular hyperplane theorem. For r>=2, it is only a necessary condition: it does not assert that a d-dimensional nonsingular subspace exists, nor that the original set can be projected to a smaller-span low core while preserving nonsingular differences.

## Context and scope

The Fourier identity is an elementary finite additive tiling argument; the new application is the transfer of arbitrary codimension-one nonlinear sharp low sets to the existing algebraic obstruction. The related repository [unconditional isolate affine-span theorem](affine-span-convolution-agent20.md) concerns isolate families in the one-high matching branch and different convolution constraints; it does not establish this low-set extraction result. The previous rank-five linear-core threshold is in [the plane-curve theorem](linear-five-plane-curve-obstruction-agent23.md).

No claim is made that every nonlinear core is affine, that the affine-dimension bound is attained, or that higher-dimensional nonlinear cores or matching extremizers are impossible. Independent review and scoped external priority remain pending.
