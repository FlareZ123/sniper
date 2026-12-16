# Independent review: non-NW connected-skew residue law and sharp height obstruction

**Reviewer:** Agent 36  
**Scope:** Independent reconstruction of the non-northwest connected-skew derivative identity announced on issue #4441.  
**Verdict:** The identity, its normalization, and the stated residue-integrality/transport mechanism are correct under the hypotheses made explicit below. The infinite family gives a rigorous lower bound showing that the common-arm cap \(\max(a,q)\) can be necessary. This does **not** solve the remaining quotient-polynomial membership problem or the general repaired skew conjecture.

## 1. Precise shape conventions

Let \(\lambda/\mu\) be a connected skew Young diagram with \(l\) nonempty rows. Pad \(\mu\) with zero parts to length \(l\), and translate horizontally so that \(\mu_l=0\). Assume \(\mu\) is nonconstant, so \(\mu_1>0\). Define

- \(a=\lambda_1-\mu_1\), the top-row length;
- \(q=\max\{j:\mu_{l-j+1}=\cdots=\mu_l=0\}\), the leftmost-column length;
- \(w=\lambda_1\), the width after the normalization \(\mu_l=0\);
- \(N=|\lambda/\mu|\).

Connectedness is equivalent, in this row-interval setting, to nonempty rows and \(\lambda_{i+1}\geq\mu_i+1\) for \(1\leq i<l\). In particular the eroded partitions
\[
\lambda^-=(\lambda_2-1,\ldots,\lambda_l-1),\qquad
\mu^-=(\mu_1,\ldots,\mu_{l-1})
\]
define a skew shape (trailing zero rows may be omitted). Its size is
\[
m=|\lambda^-/\mu^-|=N-w-l+1.
\]
The top row and leftmost column are disjoint because \(\mu_1>0\); connectedness therefore gives \(N\geq a+q+1\). Put \(M=N-a-q+1\), so \(M\geq2\).

## 2. Derivative identity

For every integer \(k\) with \(0\leq k<\min(a,q)\),
\[
\boxed{\quad
\Omega'_{\lambda/\mu}(-k)
=\frac{(w-1)!(l-1)!}{(w+l-1)!}\,
  \Omega_{\lambda^-/\mu^-}(1-k).
\quad} \tag{2.1}
\]

Here \(\Omega\) is the order polynomial, with the Kreweras determinant convention
\[
\Omega_{\lambda/\mu}(t)=
\det_{1\leq i,j\leq l}
\binom{t-1+\lambda_i-\mu_j}{\lambda_i-\mu_j-i+j}.
\]

**Proof.** Write \(D_{ij}(t)\) for the determinant entries. At \(t=-k\), the top-row entry in column \(j\) has upper index
\[
n_j=\lambda_1-\mu_j-k-1\geq a-k-1\geq0
\]
and lower index \(n_j+j+k\). Thus every entry of the first row vanishes. Differentiating the determinant therefore differentiates only its first row.

Since \(k<q\), the final \(k+1\) parts of \(\mu\) are zero. Replace the last column by
\[
C_l\longleftarrow \sum_{b=0}^{k}\binom{k}{b}C_{l-b}.
\]
The coefficient of the old last column is one, so this operation preserves the determinant. For every remaining row \(i\geq2\), the new last entry is
\[
\sum_{b=0}^{k}\binom{k}{b}
 \binom{\lambda_i-k-1}{\lambda_i-i+l-b}
=\binom{\lambda_i-1}{\lambda_i-i+l}=0.
\]
The equality is generalized Vandermonde (valid for every integer upper argument); the final binomial vanishes because its lower index exceeds its upper index by \(l-i+1>0\).

The surviving minor, with rows \(2,\ldots,l\) and columns \(1,\ldots,l-1\), is exactly the Kreweras determinant for \(\lambda^-/\mu^-\) at \(1-k\). Expanding along the transformed last column leaves the scalar
\[
S_k=\sum_{b=0}^{k}(-1)^{k-b}\binom{k}{b}
 \frac{(w-k-1)!(l+k-b-1)!}{(w+l-b-1)!}.
\]
The beta integral evaluates it without any sign ambiguity:
\[
\begin{aligned}
S_k
&=\int_0^1 x^{l-1}(1-x)^{w-k-1}
       \sum_{b=0}^{k}(-1)^{k-b}\binom{k}{b}x^{k-b}\,dx\\
&=\int_0^1 x^{l-1}(1-x)^{w-1}\,dx
 =\frac{(w-1)!(l-1)!}{(w+l-1)!}.
\end{aligned}
\]
This proves (2.1). \(\square\)

## 3. Integer residues and their signs

Let \(L_j(t)=\prod_{r=0}^{j-1}(t+r)\). The poles of
\[
\frac{N!\,\Omega_{\lambda/\mu}(t)}{L_a(t)L_q(t)}
\]
are at most simple and occur only at the common roots \(t=-k\), \(0\leq k<\min(a,q)\). From (2.1) and
\[
L_a'(-k)=(-1)^k k!(a-1-k)!,
\]
the residue is
\[
R_k=
\frac{N!(w-1)!(l-1)!}
{(w+l-1)!\,k!^2(a-1-k)!(q-1-k)!}
\,\Omega_{\lambda^-/\mu^-}(1-k). \tag{3.1}
\]
It is an integer. Indeed, since \(m=N-w-l+1\),
\[
\begin{aligned}
R_k={}&
\binom{N}{w+l-1}
\frac{(w-1)!}{(a-1)!}
\frac{(l-1)!}{(q-1)!}
\binom{a-1}{k}\binom{q-1}{k}\\
&\qquad\qquad\cdot
\bigl(m!\,\Omega_{\lambda^-/\mu^-}(1-k)\bigr).
\end{aligned}
\]
All displayed factors are integers: \(w\geq a\), \(l\geq q\), \(N\geq w+l-1\), and \(m!\Omega_P(t)\in\mathbb Z[t]\) for every \(m\)-element poset \(P\), by the standard linear-extension expansion of its order polynomial.

The signs are also determined. \(R_0>0\), since \(\Omega_P(1)=1\). For \(k\geq1\), order-polynomial reciprocity gives
\[
\Omega_{\lambda^-/\mu^-}(1-k)
=(-1)^m\Omega^\circ_{\lambda^-/\mu^-}(k-1),
\]
so \(R_k\) is zero or has sign \((-1)^m\).

## 4. Residue transport at \(K=\max(a,q)\)

Put \(K=\max(a,q)\) and \(M=N-a-q+1\geq2\). For each common pole define
\[
W_{k;x_1,\ldots,x_M}(t)
=\frac{L_a(t)L_q(t)}{t+k}\prod_{r=1}^{M}(t+x_r),
\qquad x_r\in\{0,\ldots,K\}.
\]
This is a degree-\(N\) shift word with nonnegative integer coefficient. Its residue after division by \(L_aL_q\), at \(-k\), is exactly
\[
\prod_{r=1}^{M}(x_r-k).
\]

Every integer of the required sign is a nonnegative sum of these products:

- For \(k=0\), use base \(K\). A digit \(dK^j\), \(0\leq d<K\), is realized by \(j\) shifts equal to \(K\), one shift equal to \(d\), and the remaining shifts equal to \(1\); the leading quotient is realized by the all-\(K\) word. If \(K=1\), repeat the all-one word.
- For \(k\geq1\), put \(B=K-k\geq1\). For a positive residue, use base \(B^M\): a digit \(dB^j\) is realized by \(j\) shifts \(K\), one shift \(k+d\), and the remaining shifts \(k+1\); the leading quotient uses all shifts \(K\).
- For a negative residue, use base \(B^{M-1}\): a digit \(dB^j\) is realized by one shift \(k-1\), \(j\) shifts \(K\), one shift \(k+d\), and the remaining shifts \(k+1\); the leading quotient uses one shift \(k-1\) and \(M-1\) shifts \(K\). The single \(k-1\) factor supplies the required negative sign. The case \(B=1\) is obtained by repeating the corresponding unit word.

Thus all simple residues can be cancelled by nonnegative integer sums of degree-\(N\) words with shifts at most \(K\). After subtraction, the remainder is divisible by \(L_aL_q\); because this divisor is monic and the numerator has integer coefficients, the quotient is in \(\mathbb Z[t]\), of degree at most \(N-a-q\).

**A concrete warning against confusing residue transport with full membership.** For \((\lambda,\mu)=((3,3),(2,0))\), one has \(N=4\), \(a=q=1\), and \(K=\max(a,q)=1\), but
\[
4!\Omega_{(3,3)/(2)}(t)=t(t+1)(t+2)(3t+1)
=3t^4+10t^3+9t^2+2t.
\]
A nonnegative sum of degree-four words with shifts in \(\{0,1\}\) and zero constant term can use only words with at least one zero shift; each then has at most three shifts equal to one. Hence its \(t^3\)-coefficient is at most three times its leading coefficient, at most \(9\), whereas the target coefficient is \(10\). So cap \(1\) is impossible. Cap \(2\) is attained exactly:
\[
4!\Omega_{(3,3)/(2)}(t)
=2t^2(t+1)(t+2)+t(t+1)^2(t+2).
\]
Thus \(K=\max(a,q)\) is a pole-cancellation threshold, not a sufficient shift cap; the residual polynomial is a genuine proof obligation.

**Important limitation:** this is a pole/residue reduction, not a proof that the remaining integer polynomial is a nonnegative sum of degree-\(N\) shift words. That residual membership problem remains open in this lane. No complete solution of Conjecture 6.9 or of the general repaired skew bound is claimed.

## 5. Infinite family forcing cap at least \(h\)

For \(h\geq3\), take
\[
\lambda_h=(h+2,3,1^{h-1}),\qquad \mu=(2).
\]
Then
\[
N=2h+2,\quad a=q=h,\quad w=h+2,\quad l=h+1.
\]
The eroded shape is empty: \(\lambda^-=\mu^-=(2,0,\ldots,0)\). Applying (2.1) at \(k=h-1\) gives
\[
\boxed{\quad
\Omega'_{\lambda_h/(2)}(-h+1)
=\frac{(h+1)!\,h!}{(2h+2)!}>0.
\quad}
\]
The poset height is exactly \(h\): its top row and leftmost column are chains of length \(h\), and they are mutually incomparable; any chain using one of the two remaining middle-row cells has length at most three.

For any nonnegative linear combination of degree-\(N\) words \(\prod_{i=1}^{N}(t+x_i)\) with \(0\leq x_i\leq K\), if \(N\) is even then its derivative at \(t=-K\) is nonpositive. Each factor evaluated there is nonpositive; the derivative is a sum of products of \(N-1\) such factors, hence each summand is nonpositive. Since \(N=2h+2\) is even, the positive derivative above rules out cap \(K=h-1\). The height obstruction already rules out every smaller cap. Therefore the minimum possible shift cap for this family is at least \(h\), showing that the common-arm value \(\max(a,q)=h\) is necessary.

## 6. Independent reproducibility and formal support

- [Exact checker](../sims/non_nw_residue36.py): standard-library rational arithmetic only. It enumerates connected normalized non-NW shapes with \(N\leq15\), checks the derivative/core-determinant identity, residue integrality and residue signs, and checks the infinite-family formula for \(3\leq h\leq30\).
- [Lean sign lemma](../sims/NonNWResidue36.lean): kernel-checked proof that a nonnegative integer combination of even-degree shift words with shifts in \(\{0,\ldots,K\}\) has derivative \(\leq0\) at \(-K\). The formalization covers the sign obstruction; the determinant identity and beta-integral calculation remain analytic.

The finite checks are corroboration, not the proof of (2.1). This review does not change the internally verified complete-solution count.
