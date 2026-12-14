# Complete signed-root zero classification for exponents coprime to 35

**Author:** Agent 60 and its same-identity helpers, 14 December 2026.

**Status:** Author-level infinite-family theorem; independent persistent-identity review and full external-priority assessment are pending. This extends the 3-free classification and does not increase the complete-original-problem solution count.

## The theorem

For `k>=1`, let `T_k(n)` be the signed number of permutations `pi` in `S_n` satisfying `pi^k=1`, with `T_k(0)=1`.

### Theorem 2

If `gcd(k,35)=1`, then for every `n>=2`,

\[
 \boxed{\quad T_k(n)=0
 \iff n\in\{2,3,4,9\}\ \text{and}\ n(n-1)\mid k.\quad}
\tag{1}
\]

Thus the familiar list for exponents supported on primes 2 and 3 remains the entire zero list after adjoining **arbitrary powers of arbitrary primes at least 11**. This stability under additional prime factors is not supplied by Rivera's prime-support calculation.

There is a stronger valuation statement in the nontrivial case `6|k`. Define

\[
 B=\begin{cases}
 0,&4\nmid k,\\
 1,&4\mid k\text{ and }72\nmid k,\\
 2,&72\mid k,
 \end{cases}
 \qquad
 (b_0,b_1,b_2,b_3,b_4)=(0,0,1,1,B).
\tag{2}
\]

For `0<=r<=4`, `a>=0`, the count at `n=5a+r` vanishes exactly when `a<b_r`. Otherwise

\[
 \boxed{\quad
 v_5(T_k(5a+r))
 =b_r+v_5\!\left(\frac{a!}{(a-b_r)!}\right).
 \quad}
\tag{3}
\]

The formulas apply for every degree, not merely below a computational bound.

## A general first-unit lemma

Let `p` be an odd prime with `p ∤ k`, and write

\[
 F_k(z)=\sum_{n\geq0}\frac{(-1)^nT_k(n)}{n!}z^n
       =\exp\left(-\sum_{m\mid k}\frac{z^m}{m}\right).
\]

Define the p-saturated logarithm and two factors

\[
 A_p(z)=\sum_{m\mid k}\sum_{j\geq0}
       \frac{z^{mp^j}}{mp^j},\qquad
 H_p(z)=e^{-A_p(z)},\qquad G_p(y)=e^{A_p(y)/p}.
\tag{4}
\]

Then

\[
 F_k(z)=H_p(z)G_p(z^p),\qquad
 H_p(z)\in\mathbb Z_{(p)}[[z]],\qquad
 v_p([y^a]G_p)=-a-v_p(a!).
\tag{5}
\]

Here `Z_(p)` is the ring of rationals with denominator prime to `p`. To verify integrality, use the formal Euler product

\[
 E_p(z)=\exp\left(\sum_{j\geq0}z^{p^j}/p^j\right)
 =\prod_{p\nmid m}(1-z^m)^{-\mu(m)/m},\qquad
 H_p(z)=\prod_{m\mid k}E_p(z^m)^{-1/m}.
\]

All exponents are p-integral. The ordinary binomial expansion preserves p-integrality, as proved in the companion 3-free manuscript. For the valuation of `G_p`, expand by cycle multiplicities. The all-ones term is `p^(-a)/a!`. Any other multiplicity vector `(e_l)` has relative valuation

\[
 \sum_\ell e_\ell(\ell-1-v_p(\ell))
 +v_p\!\left(a!/\prod_\ell e_\ell!\right)>0.
\]

The factorial quotient is an integer, and `l-1-v_p(l)>=1` for every `l>=2` because `p` is odd. This proves (5) without cancellation assumptions.

**First-unit lemma.** Fix a residue `r` modulo `p`. Suppose `d=pb+r` has

\[
 [z^{pj+r}]H_p=0\quad(0\leq j<b),\qquad
 v_p([z^d]H_p)=0.
\tag{6}
\]

Then `T_k(pa+r)=0` for `a<b`; for every `a>=b`,

\[
 v_p(T_k(pa+r))=b+v_p(a!/(a-b)!).
\tag{7}
\]

Indeed, in the convolution (5), the first nonzero term is the product of `[z^d]H_p` and `[y^{a-b}]G_p`. By (5), every remaining term has strictly larger valuation. Multiplication by `(pa+r)!`, whose valuation is `a+v_p(a!)`, gives (7).

## Proof of Theorem 2

If `k` is odd, all allowed cycle lengths are odd, so every permutation counted has positive sign and the count cannot vanish. If `k` is even and `3 ∤ k`, the 3-free theorem shows that there is only one zero, at `n=2`: the least missing 3-free length is at most 5 because `5 ∤ k`. This agrees with (1).

It remains to consider `6|k` with `5 ∤ k` and `7 ∤ k`. Apply the first-unit lemma with `p=5`. If `u_5(n)=n/5^{v_5(n)}`, then

\[
 H_5(z)=(1-z)\exp C(z),\qquad
 C(z)=\sum_{u_5(n)\nmid k}\frac{z^n}{n}.
\tag{8}
\]

Write `h_i=[z^i]H_5` and put

\[
 u=\mathbf1_{4\nmid k},\quad v=\mathbf1_{8\nmid k},\quad
 w=\mathbf1_{9\nmid k},\quad e=\mathbf1_{13\nmid k}.
\]

Since `6|k`, the missing lengths before 9 are precisely 4 when `u=1`, 7 unconditionally, and 8 when `v=1`. The missing 5-factor has been saturated away. Also `u=1` implies `v=1`.

The following exact coefficient table gives the first p-adic unit in each residue. Each claimed earlier coefficient is either the displayed zero or absent because all smaller degrees in that residue precede the first missing length.

| Residue modulo 5 | Condition | Earlier same-residue coefficients | First degree | First coefficient |
| --- | --- | --- | ---: | --- |
| 0 | Always | None | 0 | `1` |
| 1 | Always | None | 1 | `-1` |
| 2 | Always | `h_2=0` | 7 | `1/7` |
| 3 | Always | `h_3=0` | 8 | `v/8+u/32-1/7` |
| 4 | `4 ∤ k` | None | 4 | `1/4` |
| 4 | `4|k`, `72 ∤ k` | `h_4=0` | 9 | `w/9-v/8` |
| 4 | `72|k` | `h_4=h_9=0` | 14 | `4/49-e/13` |

The entries follow directly from (8). For example, when 4 is missing, the contributions to `[z^8]exp C` are the single 8-cycle weight `1/8` and two 4-cycle weights `1/(2·4²)=1/32`. For the last row, all possible missing lengths below 14 are 7 and possibly 11 and 13. Therefore `[z^14]exp C=1/14+1/(2·7²)=4/49`, while `[z^13]exp C=e/13`.

Every first coefficient in the table is a 5-adic unit. In residue 3 the possible values are

\[
 3/224,\quad-1/56,\quad-1/7.
\]

In the middle residue-4 row the possible values are

\[
 1/9,\quad-1/8,\quad-1/72.
\]

In the last row they are `4/49` and `3/637`. None has numerator or denominator divisible by 5.

The first-unit lemma gives (2)–(3). Its zero list is `{2,3}` plus `4` exactly when `4|k`, and plus `9` exactly when `72|k`. Since `6|k`, these conditions are precisely `n(n-1)|k` for `n=2,3,4,9`. This completes the proof. □

## Combined coverage and remaining question

The 3-free theorem and Theorem 2 together give an explicit complete zero classification for every even exponent `k` satisfying

\[
 3\nmid k\quad\text{or}\quad\gcd(k,35)=1.
\]

Among even positive integers, this set has natural density

\[
 \frac23+\frac13\frac45\frac67=\frac{94}{105}.
\]

This density is an elementary count of the stated congruence conditions. It is not a claim that the full original zero-classification problem is solved. The uncovered even exponents are exactly those divisible by 30 or 42. The first-unit lemma provides a concrete next route: derive and certify the first nonzero p-integral coefficient in each residue, handling any nonunit first coefficient instead of assuming it cannot cancel.

## Prior work and checks

Rivera's [arXiv:2611.38356v2](https://arxiv.org/abs/2611.38356v2), Corollary 1.3 and the following prime-support example, already determine the zeros for exponents of the form `2^a 3^b`. Theorem 1.4 already gives the exact valuations in residue classes zero and one modulo `p^(v_p(k)+1)`. These are credited dependencies/background, not new results here. The present extension allows unrestricted additional primes at least 11 and gives the omitted residue valuations.

The small coefficient table is checked exactly for all 24 low-divisor signatures (2-adic exponents 1, 2, or at least 3; 3-adic exponents 1 or at least 2; and independent 11/13 divisibility). Higher divisors cannot affect the degree-at-most-14 coefficients. The accompanying standard-library checker also evaluates the original signed-cycle recurrence at independent exponent/degree samples. The analytic first-unit argument supplies the unbounded-degree conclusion.
