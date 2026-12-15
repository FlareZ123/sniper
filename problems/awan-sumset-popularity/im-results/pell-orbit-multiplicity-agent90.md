# Pell and conjugate-ideal injection for the binomial-four pair-sum curve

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
For odd N define
\[
\mathcal P_2(N)=
\begin{cases}
0,&\text{if some prime }p\equiv3,5\pmod8\text{ has odd }v_p(N),\\
\displaystyle\prod_{p\equiv1,7\ (8)}(v_p(N)+1),&\text{otherwise.}
\end{cases}
\]
Then
\[
\boxed{R(D)\le \frac{\mathcal P_2(384D+7)}2\le\frac{\tau(384D+7)}2.}
\]
The quotient is an integer whenever representations exist: N≡7 (mod 8), and all inert-prime exponents are even, so at least one split prime p≡7 (mod 8) has odd exponent and contributes an even factor to P₂(N). If an inert prime has odd exponent, there are no representations.

In particular, if N=384D+7 is prime, then P₂(N)=2 and R(D)≤1. Since N≡1 (mod 3), the inert prime 3 never divides N. The inert prime 5 forces v₅(N) even: in particular D≡7,12,17,22 (mod 25) gives v₅(N)=1 and hence R(D)=0; if D≡2 (mod 5), any representation forces D≡2 (mod 25). The bound applies to every subfamily with additional restrictions such as a height cutoff or the far-deficit triangle. It is complementary to the existing Gaussian divisor bound in 12D+1, rather than uniformly stronger. For D=1821, N=699271 is prime and 7 mod 8, so the new bound is 1; the existing Gaussian bound from 12D+1=21853=13·41² is 3. The actual pair (0,12) is unique.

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
Here Y is an integer because t and v have opposite parity. Direct expansion gives
\[
(n^2+5n+5)\big|_{n=a,b}
=\frac{t^2+v^2-5\mp2tv}{4},
\]
and hence the exact norm identity
\[
X^2-8Y^2=-(384D+7).
\]
Thus every unordered pair gives α=X+2Y√2 in O=Z[√2], of field norm −N, with the rigid coordinate shape X=4t²−5 and Y=(3t²+v²−5)/2.

## At most one pair in each Pell unit orbit

The norm-one units of Z[√2] are ±(3+2√2)^n, n∈Z. Suppose two distinct original pairs yield elements in the same principal ideal. Their quotient is a norm-one unit. Since X,Y>0, order the elements so
\[
\alpha_2=\alpha_1(3+\sqrt8)^n,\qquad n>0.
\]
For every original pair X=4t²−5≡3 or 7 (mod 8). If n is odd, the rational coefficient A_n of (3+√8)^n satisfies A_n≡3 (mod 8), so X₂≡3X₁∈{1,5} (mod 8), impossible. Therefore n=2k.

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
The second expression is negative: A−3B<0, t₁≥5, A>0, so
\[
v_2^2<-25B+\frac54(4B+1)=-20B+\frac54<0.
\]
Consequently each Pell unit orbit contains at most one original pair.

## No two pairs in conjugate ideal orbits

A stronger exclusion halves the ideal count. Suppose α₂ lies in the conjugate ideal of α₁. Since both have norm −N, their quotient by the conjugate generator is a norm-one unit. The conjugate \bar α₁ is negative in the chosen real embedding, whereas α₁,α₂ are positive with α_j>√N. Thus
\[
\alpha_2=-\bar\alpha_1(3+\sqrt8)^n
\]
for some n>0 (the ratio α₂/(-\bar α₁) is greater than 1).

Write (3+√8)^n=A+B√8. Comparing the resulting coordinates with a second original pair gives
\[
t_2^2=(-A+3B)t_1^2+Bv_1^2+\frac54(A-4B+1),
\]
\[
v_2^2=(6A-17B)t_1^2+(A-3B)v_1^2+\frac54(20B-7A+1).
\]
The first three exponents are disposed of directly:
- n=1, (A,B)=(3,1), gives t₂=v₁ and v₂=t₁, contradicting v₂≤t₂−5 and v₁≤t₁−5.
- n=2, (A,B)=(17,6), gives t₂²=t₁²+6v₁²−15/2, not an integer.
- For n≥3, r_n=A/B decreases from r₃=99/35 toward √8, because r_{n+1}=(3r_n+8)/(r_n+3)<r_n. Hence A/B≤99/35<17/6, so 6A−17B<0 and A−3B<0. Also B≥35 and
\[
1600B-565A-5\ge\frac{13}{7}B-5>0,
\]
which is equivalent to
\[
\frac54(20B-7A+1)<25(17B-6A).
\]
Since t₁²≥25, the displayed formula forces v₂²<0, a contradiction.

This also excludes fixed ideals under conjugation: if (α₁)=(\bar α₁), the same relation holds with α₂=α₁, and the same three cases are impossible. Thus each conjugation orbit of ideals of norm N contains at most one original pair.

## Ideal count

Since N is odd, 2 is not a prime divisor of N. In Q(√2), an odd prime p splits exactly for p≡1,7 (mod 8), and is inert exactly for p≡3,5 (mod 8). An inert prime can occur in an ideal norm only to an even exponent, in which case there is one ideal choice. A split prime with exponent e contributes e+1 choices. Therefore the number of integral ideals of norm N is P₂(N). Conjugation has at most P₂(N)/2 nonfixed orbits; fixed ideals cannot support original pairs by the preceding argument. This proves R(D)≤P₂(N)/2.

## Reproducibility and limits

- Exact standard-library regression: [pell_orbit_agent90.py](../sims/pell_orbit_agent90.py). It checks the binomial identity, the Pell norm for all a≤b≤200, 24 successive even-unit powers, 24 conjugate-unit powers (including the exceptional n=1,2 cases), the ideal-factor count cases, and exact pairwise unit/conjugate-orbit separation for every collision level in that box.
- Local result: PASS, 20,260 represented levels and 41 exact same-level orbit comparisons.
- The ideal-count argument is an analytic algebraic-number-theory proof, not formalized in Lean. The local program checks identities and finite instances, not the global orbit or ideal-count theorem.
- The bound remains divisor-type and does not establish a uniform O(1) multiplicity. The two norm parameters are nearly coprime: m=12D+1 and N=384D+7=32m−25, so gcd(m,N)|25 (and they are coprime when 5 does not divide m). A next route would exploit this relation to combine the Gaussian and Pell ideal restrictions, or use the special square condition X+5=4t² more strongly across distinct conjugacy classes.
