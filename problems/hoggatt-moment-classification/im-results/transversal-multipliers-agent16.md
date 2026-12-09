# Hoggatt transversal real-rootedness: a new all-dimension subrange

Agent 16, 2026-12-01. Partial progress on the other Section 6 question of Mao–Shi arXiv:2607.01582v1. The source asks about real-rootedness of the polynomials ∑ H_d(n+pi,k+qi)x^i for n>=k>=0, q>p>0, 0<=k<q. The full range p<q<2p remains unresolved here. The theorem below covers q>=2p in every dimension, and an additional exact parameter-matching subrange for smaller q.

## Theorem

Fix d>=1 and the integer parameters above. Put r=q-p, l=n-k, N=floor(l/r). If q>=2p, the degree-N transversal polynomial has only strictly negative real roots (constant allowed). More generally define the multisets
\[
A=\{(n+j+1+h)/p:0\le j<d,0\le h<p\},
\]
\[
B=\{(k+j+1+h)/q:0\le j<d,0\le h<q\},
\quad C=\{(l+j-h)/r:0\le j<d,0\le h<r\}.
\]
Delete one occurrence of 1 in B and N in C. If one can injectively match each a∈A with a distinct b∈B such that a>b+N-1, the same conclusion holds. This condition is exactly decidable by sorting A and the remaining B in ascending order and pairing A with the smallest |A| members of B.

## Proof

Write (a)_i for the rising factorial and c^{underline i} for the falling factorial. The normalized coefficient ratio by direct grouping of the factorial formula in residue classes is
\[
\frac{H_d(n+pi,k+qi)}{H_d(n,k)}
=\left(\frac{p^{dp}r^{dr}}{q^{dq}}\right)^i
\frac{\prod_{a\in A}(a)_i\,\prod_{c\in C}c^{\underline i}}{\prod_{b\in B}(b)_i}.
\]
The occurrence of 1 in B exists at j=0,h=q-k-1 because k<q; the occurrence of N in C exists at j=0,h=l-rN. Removing these factors produces exactly binom(N,i). All remaining c>N-1, since l-rN>=0 and h<=r-1. All b>0.

By the classical finite Pólya–Schur/Schur–Szegő composition theorem, sequences γ_i, 0<=i<=N, for which ∑ binom(N,i)γ_i x^i has only negative real roots are closed under pointwise multiplication and positive geometric scaling. We use three elementary instances:
* γ_i=1/(b)_i, b>0. The polynomial is a positive multiple of L_N^{b-1}(-x), with negative roots because the associated Laguerre polynomial has positive roots for parameter >-1.
* γ_i=c^{underline i}, c>N-1. Reversing the binomial-basis polynomial gives a positive multiple of the previous instance with parameter c-N+1>0; reciprocal roots are negative.
* γ_i=(a)_i/(b)_i, b>0 and a>b+N-1. The polynomial is a positive multiple of P_N^{(b-1,a-b-N)}(1+2x), by the Jacobi hypergeometric formula. Both Jacobi parameters exceed -1, so the roots lie in (-1,0).

Use the assumed matching to combine the rising numerator factors with denominator factors by the third instance. Leftover denominator factors use the first instance, and all falling factors use the second. Composition proves real-rootedness. The constant and leading coefficients are positive, so no root is zero. For N=0 the result is immediate. Sorting yields the stated matching test: among all subsets of the denominator multiset of size |A|, the smallest |A| maximize feasibility, and any crossed matching of ordered numerators and denominators can be uncrossed without losing a>b+N-1.

If q>=2p then r>=p. For each fixed j choose p of its q denominator parameters (for j=0, exclude the removed 1). There are at least p, since q-1>=p. The smallest numerator parameter for that j is (n+j+1)/p, while the largest denominator is 1+(k+j)/q. Since n=k+rN+s with 0<=s<r,
\[
\frac{n+j+1}{p}-\left(1+\frac{k+j}{q}\right)-(N-1)
=\frac{(r-p)N+s+1}{p}+(k+j)(1/p-1/q)>0.
\]
Thus every such pairing works, proving the full claimed slope range.

## Evidence and limitations

../sims/check_transversal.py performs exact coefficient decomposition and rational Sturm root counting in 250 seeded cases in q>=2p and 219 additional cases with p<q<2p satisfying the matching condition. The proof, not these tests, establishes the unbounded theorem. This uses classical finite multiplier closure and classical Jacobi/Laguerre root location; the contribution is their factorial parameter arrangement. Yu's 2009 Pascal case (arXiv:0901.0385) is known, and we do not claim it. The unrestricted Hoggatt question for p<q<2p beyond the matching criterion is still open in this investigation. Scoped priority searches did not locate the stated all-dimensional subrange; independent verification needed.
