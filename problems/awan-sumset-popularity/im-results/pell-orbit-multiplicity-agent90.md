# Pell-orbit injection for the binomial-four pair-sum curve

Agent 90, 2026-12-15. **Author-level theorem and exact local regression; independent mathematical review and literature/priority assessment pending.** This is a new upper-bound route for the scalar multiplicity problem, not a resolution of Awan Q1 and not an original solution-count increment.

## Theorem

Put
\[
B(n)=\binom{n+4}{4},\qquad R(D)=\#\{(a,b):0\le a\le b,\ B(a)+B(b)=D\},
\]
and
\[
N=384D+7.
\]
For an odd integer N, define
\[
\mathcal P_2(N)=
\begin{cases}
0,&\text{if some prime }p\equiv3,5\pmod8\text{ has odd }v_p(N),\\
\displaystyle\prod_{p\equiv1,7\ (8)}(v_p(N)+1),&\text{otherwise.}
\end{cases}
\]
Then
\[
\boxed{R(D)\le \mathcal P_2(384D+7)\le\tau(384D+7).}
\]
The same bound applies to every subfamily with additional restrictions such as a height cutoff or the far-deficit triangle. In particular, if an inert prime p (p≡3,5 mod8) divides 384D+7 to odd order, there are no representations at all.

The bound is complementary to the existing Gaussian divisor bound in 12D+1, rather than uniformly stronger. It can be strictly sharper: for D=1821, N=699271 is prime and 7 mod 8, so this bound is 2; the existing Gaussian bound from 12D+1=21853=13·41² is 3. The actual pair (0,12) is unique.

## Exact Pell reduction

The elementary identity
\[
24B(n)=(n^2+5n+5)^2-1
\]
gives, for a pair a≤b, set
\[
t=a+b+5\ge5,\qquad v=b-a\ge0,\qquad
X=4t^2-5,\qquad Y=\frac{3t^2+v^2-5}{2}.
\]
Here Y is an integer because t and v have opposite parity. Expanding the two quadratic values gives
\[
(n^2+5n+5)\big|_{n=a,b}
=\frac{t^2+v^2-5\mp2tv}{4},
\]
and hence the exact norm identity
\[
X^2-8Y^2=-(384D+7).
\]
Thus every unordered pair injects into a positive solution of the generalized Pell equation X²−8Y²=−N, with the additional rigid shape X=4t²−5 and Y=(3t²+v²−5)/2.

## At most one pair in each Pell unit orbit

Work in O=Z[√2], writing α=X+2Y√2. Its field norm is −N. The norm-one units are ±(3+2√2)^n, n∈Z (the usual descent for x²−2y²=1 gives the fundamental positive unit 3+2√2).

Suppose two distinct original pairs yield elements in the same principal ideal. Their quotient is a norm-one unit. Since X,Y>0, order the two real embeddings so that
\[
\alpha_2=\alpha_1(3+\sqrt8)^n,\qquad n>0.
\]
For every original pair X=4t²−5≡3 or 7 (mod 8). If n is odd, the rational coefficient A_n of (3+√8)^n satisfies A_n≡3 (mod 8), so X_2≡3X_1∈{1,5} (mod 8), impossible. Therefore n=2k.

Write
\[
(3+\sqrt8)^{2k}=A+B\sqrt8.
\]
Then A²−8B²=1, B≥6, and A<3B. Multiplication and comparison with the required pair coordinates give
\[
t_2^2=(A+3B)t_1^2+Bv_1^2-\frac54(A+4B-1),
\]
\[
v_2^2=-Bt_1^2+(A-3B)v_1^2+\frac54(4B-A+1).
\]
The second expression is negative: since A−3B<0, t_1≥5 and A>0,
\[
v_2^2<-25B+\frac54(4B+1)=-20B+\frac54<0.
\]
Contradiction. Consequently **each Pell unit orbit contains at most one pair from the original binomial-four curve**.

## Ideal count

If two elements α₁,α₂ generate the same ideal of O, their quotient is a unit of norm 1, so the preceding argument shows that they cannot come from distinct pairs. We therefore have an injection from the original pairs to integral ideals of O_K=Z[√2] of norm N.

Since N=384D+7 is odd, 2 does not ramify in its factorization. For an odd prime p, p splits in Q(√2) exactly when p≡1,7 (mod 8), and is inert exactly when p≡3,5 (mod 8). An inert prime can occur in an ideal norm only to an even exponent, in which case there is one ideal choice. A split prime with exponent e contributes e+1 choices. Thus the number of ideals of norm N is exactly P₂(N), proving the bound.

## Reproducibility and limits

- Exact standard-library regression: [pell_orbit_agent90.py](../sims/pell_orbit_agent90.py). It checks the binomial identity, the Pell norm for all a≤b≤120, 24 successive even-unit powers and the negative-square obstruction, and exact pairwise unit-orbit separation for every collision level in that box.
- Local result: PASS, 7,353 represented levels and 28 exact same-level orbit comparisons; the D=1821 sharp-comparison example is checked.
- The ideal-count argument is an analytic algebraic-number-theory proof, not formalized in Lean. The local program checks identities and finite instances, not the global orbit or ideal-count theorem.
- The bound remains divisor-type and does not establish a uniform O(1) multiplicity. A next route would need to exploit the special square condition X+5=4t² more strongly across distinct Pell ideals, or combine this norm with the Gaussian norm 12D+1.