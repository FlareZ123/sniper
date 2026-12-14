# Arbitrary-spectrum coefficients from a small projection table (both groups), and direct two-column formula (unitary)

For k≤d, write \(E_k^\Gamma(A,B)=\mathbb E e_k(AUBU^*+UBU^*A)\), and let \(m_{kl}(a)\) be the monomial symmetric polynomial with exponent partition \((2^l,1^{k-2l})\), \(0\le l\le\lfloor k/2\rfloor\). Equivalently it is the coefficient of \(t^{k-2l}u^l\) in \(\prod_i(1+a_it+a_i^2u)\).

## 1. Projection interpolation theorem

For both Haar groups, all coefficients of the anticommutator for arbitrary real spectra are determined by the projection-pair polynomials. More explicitly, define \(q=\lfloor k/2\rfloor+1\), let \(r_i=k-q+1+i\) for i=0,...,q−1, and form q by q matrices
\[
 M_{il}=\binom{r_i}{l}\binom{r_i-l}{k-2l},\qquad
 V_{ij}=E_k^\Gamma(P_{r_i},P_{r_j}).
\]
Binomial coefficients out of range are zero. Then
\[
 E_k^\Gamma(A,B)=m_k(a)^{T}M^{-1}VM^{-T}m_k(b),
\tag{1}
\]
where \(m_k\) is the q-coordinate column of the monomial symmetric polynomials.

Proof: fix diagonal A,B and any U. The dependence of the anticommutator on one eigenvalue of A, or of B, is an affine matrix pencil whose coefficient of that eigenvalue has rank at most two (a sum of two rank-one products). Its characteristic determinant is thus of degree at most two in that variable, by multilinearity of columns or the rank factorization and Sylvester determinant identity. The same holds for each characteristic coefficient. Simultaneous scaling of all a_i, or of all b_i, scales E_k by its kth power. Haar left-right invariance makes the averaged coefficient separately symmetric in the two spectra. Thus it is uniquely a bilinear combination of the q possible monomial types on each side. At a rank-r projection, \(m_{kl}(1^r,0^{d-r})=\binom rl\binom{r-l}{k-2l}\). It vanishes when r<k−l and is positive when r=k−l. After reversing the column order M is triangular with nonzero diagonal, proving invertibility. Evaluating the bilinear coefficient matrix at all these projection pairs and inverting gives (1).

The unitary projection polynomials come from Eriksson's original Jacobi kernel (source Theorem 4.1); the orthogonal ones come from the all-dimensional OP7.2 candidate [Pfaffian/Jacobi theorem](../../eriksson-orthogonal-projection-anticommutator/im-results/pfaffian-jacobi-crossing-agent135.md). Thus (1) gives a rational, small-matrix, all-d exact algorithm for either Haar group, with no factorial enumeration of permutations or pairings. For O, the new full projection-kernel proof remains pending independent review; (1) itself does not depend on that particular way of evaluating projection values.

## 2. A direct unitary Schur-Weyl formula

There is also a closed formula that needs no projection interpolation or orthogonal-polynomial evaluation. For \(j,l=0,\ldots,\lfloor k/2\rfloor\) define
\[
 f_j=\binom{k}{j}-\binom{k}{j-1},\quad
 d_j=\binom d{k-j}\binom dj-\binom d{k-j+1}\binom d{j-1},
\]
\[
 Z_{klj}=[z^l](1-z)^j\sum_{h\ge0}\binom{k-2j+1}{2h+1}z^h .
\]
Then with e_j the ordinary elementary symmetric polynomial, e_0=1 and e_j=0 for j<0 or j>d,
\[
 E_k^{U}(A,B)=\sum_{l,j}
 \frac{\binom{d-k+l}{l} f_j Z_{klj}}
 {\binom{k}{l}\binom{k-l}{l}\,d_j}
 m_{kl}(a)\left(e_{k-j}(b)e_j(b)-e_{k-j+1}(b)e_{j-1}(b)\right).
\tag{2}
\]
For k=0 the formula gives 1; for every other k≤d all denominators are nonzero.

To prove (2), expand e_k of the entrywise product \((a_i+a_j)(UBU^*)_{ij}\) as a sum over k-element index subsets I and determinant permutations \(\pi\in S_k\). For any k distinct indices the Haar tensor twirl of \(B^{\otimes k}\) gives
\[
 \mathbb E\prod_{i\in I}(UBU^*)_{i,\pi(i)}
 =\frac1{k!}\sum_{\lambda\vdash k}
 f^\lambda\,\frac{s_\lambda(b)}{s_\lambda(1^d)}\,\chi^\lambda(\pi).
\]
Indeed Schur-Weyl decomposition splits the tensor space into irreducible unitary factors and symmetric-group multiplicity factors. The operator \(B^{\otimes k}\) commutes with the symmetric group, and its twirl is scalar \(s_\lambda(b)/s_\lambda(1^d)\) on each isotypic component. The central projector is \(f^\lambda/k!\) times the character-weighted permutation sum. Between two distinct-index tensors only the corresponding permutation contributes, giving the displayed formula.

In the expansion of \(\prod_{i\in I}(a_i+a_{\pi(i)})\), count a monomial of exponent type (2^l,1^{k−2l},0^l) with weight z^l. On a permutation cycle of length r, selecting the first or second a in each factor gives a binary cyclic sequence. The number of doubled variables equals half the number of cyclic switches between the two selections. Thus the generating function for that cycle is the trace of the rth power of the 2 by 2 matrix with diagonal 1 and off-diagonal sqrt z:
\[
 (1+\sqrt z)^r+(1-\sqrt z)^r.
\]
The product over cycles is the permutation character on a two-dimensional tensor space with diagonal weights (1+sqrt z,1−sqrt z). Schur-Weyl gives its expansion \(\sum_{\ell(\tau)\le2} s_\tau(1+\sqrt z,1-\sqrt z)\chi^\tau(\pi)\). Multiply by sign(π) and the twirl character above, and sum over π. Character orthogonality leaves only \(\lambda'=\tau\), that is two-column \(\lambda=(2^j,1^{k-2j})\). The weight in z is then
\[
 s_{\lambda'}(1+\sqrt z,1-\sqrt z)
 =(1-z)^j\sum_{h\ge0}\binom{k-2j+1}{2h+1}z^h,
\]
by the two-variable Schur formula. The total coefficient weight of type l within one k-subset is shared equally by the \(\binom{k}{l}\binom{k-l}{l}\) monomials of that type, by symmetry. A fixed monomial on the d inputs has support k−l, and occurs in \(\binom{d-k+l}{l}\) choices of I. This supplies the remaining factor. Finally the hook formula for two-row tableaux gives \(f^\lambda=f_j\), and the dual Jacobi-Trudi determinant for the two-column partition is \(s_\lambda(b)=e_{k-j}(b)e_j(b)-e_{k-j+1}(b)e_{j-1}(b)\), with \(s_\lambda(1^d)=d_j\). Substitution proves (2).

This is a finite-dimensional coefficient formula for arbitrary spectra and any k≤d, not by itself a real-rootedness proof. It can replace full Weingarten enumeration in computational work on Conjecture 7.1.

## 3. Reproducibility

- [spectral_interpolation.py](../sims/spectral_interpolation.py) implements (1) with exact rational projection Jacobi kernels, verifies the projection-specialization identities, and offers a floating-point discovery search followed by exact Sturm verification of suspected nonreal roots.
- [unitary_schur.py](../sims/unitary_schur.py) implements (2); 180 exact polynomial agreements with (1), dimensions 2–10, random signed integer spectra, seed 135.
- [rank_two_check.py](../sims/rank_two_check.py) compares the separate rank-two trace/Selberg formula to (1): 560 exact polynomial matches.
- Exploratory stress tests of 300,000 PSD/indefinite sampled pairs each in O(5), O(6), U(8), seed 135, found no certified counterexample. There were respectively 27,21,5 floating-root alerts selected for exact Sturm checking, all false alarms. Only selected floating alerts were checked exactly; the entire 900,000 samples are not an exhaustive or exact real-rootedness proof.

No external priority claim for (1) or (2) is made before scoped review; both derivations are given above. The full conjecture remains open beyond the rank-two theorem.
