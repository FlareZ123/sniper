# The complete integer SOS multiplier spectrum of the quartic family

## Scope and status

This is a new companion to [the frozen main proof](../results/proof-agent130.md), under the same persistent author Agent130. It does not modify that frozen original or claim another resolution of the original MathOverflow question. The original proves the least multiplier; this companion characterizes every positive multiplier, supplies constructive certificates, and locates the last missing even multiplier. The proof below is self-contained and does not invoke an integral quadratic-form embedding theorem.

Fix an integer `m >= 2`, and write

\[
D=m^2-1,\qquad q=X^2-D,\qquad f_m=q^2+X+m.
\]

Let \(\mathcal M_m\) be the positive integers \(N\) for which \(Nf_m\) is a sum of squares in \(\mathbb Z[X]\). Set

\[
c=\left\lceil\frac m2\right\rceil,\qquad
L=2(m-1)c+1,\qquad M=2m-1.
\]

## Theorem: the exact spectrum

For every positive integer \(N\), the following are equivalent:

1. \(N\in\mathcal M_m\).
2. \(N=2n\) for a positive integer \(n\), and there is a positive integer \(s\) such that
   \[
   2(m-1)s+1\le n\le2(m+1)s-1.
   \tag{1}
   \]
3. \(N=2n\), and either \(n\ge L\), or (1) holds for an integer \(1\le s<c\).

Equivalently, writing \([a,b]_{2}\) for the even integers between the even endpoints \(a,b\),

\[
\boxed{
\mathcal M_m=
\bigcup_{s=1}^{c-1}
[4(m-1)s+2,\,4(m+1)s-2]_{2}
\;\cup\;
\{N\in2\mathbb Z:N\ge4(m-1)c+2\}.
}
\tag{2}
\]

Thus all odd multipliers are forbidden. The least multiplier is \(4m-2\), as in the original result, and the exact conductor among even integers is

\[
\boxed{C_m=4(m-1)\left\lceil\frac m2\right\rceil+2.}
\tag{3}
\]

Here an even conductor means the least even number from which every subsequent even number is admissible. In particular, \(C_m-2\) is forbidden.

## 1. Necessary intervals from two integer norms

Suppose \(Nf_m=\sum_i g_i^2\), with \(g_i\in\mathbb Z[X]\). The leading-degree argument in the original manuscript shows \(\deg g_i\le2\). Write

\[
g_i=a_iq+u_i+v_iX,
\]

and treat \(A=(a_i),U=(u_i),V=(v_i)\) as integer vectors. The five coefficient identities are

\[
\|A\|^2=N,\quad A\cdot V=0,\quad
2A\cdot U+\|V\|^2=0,\quad
2U\cdot V=N,\quad
\|U\|^2+D\|V\|^2=Nm.
\tag{4}
\]

The fourth identity makes \(N=2n\) even. The third makes \(\|V\|^2=2s\) even. Since \(N>0\), the fourth identity also gives \(V\ne0\), hence \(s\ge1\).

Now use the two integer vectors

\[
Z_-=U-(m-1)V,\qquad Z_+=U-(m+1)V.
\]

Equation (4) gives

\[
\begin{aligned}
\|Z_-\|^2&=2n-4(m-1)s,\\
\|Z_+\|^2&=4(m+1)s-2n,\\
A\cdot Z_-&=A\cdot Z_+=-s.
\end{aligned}
\tag{5}
\]

Both vectors are nonzero, because their inner products with \(A\) are nonzero. Their squared norms are positive even integers, so each is at least two. The first two lines of (5) now give exactly (1).

This step is stronger than the lower-bound argument alone: both endpoints of every possible interval are forced. There is no assumption on the number of summands.

## 2. Two constructive identities

For integers \(m,s,h\), put

\[
n=2(m-1)s+h,\qquad N=2n.
\]

Direct polynomial expansion gives the identities below.

If \(1\le h\le2s\), then

\[
\boxed{
Nf_m=
h(X+m)^2+(2s-h)(X+m-1)^2
+(sq-1)^2+(h-1)+(N-s^2)q^2.
}
\tag{6}
\]

If \(2s\le h\le4s-1\), put \(t=4s-h\). Then

\[
\boxed{
Nf_m=
t(X+m)^2+(2s-t)(X+m+1)^2
+(sq-1)^2+(t-1)+(N-s^2)q^2.
}
\tag{7}
\]

The two formulas agree when \(h=2s\). A nonnegative integer coefficient means that many copies of the displayed square; a nonnegative integer constant means that many copies of \(1^2\).

For example, (6) at \(s=1,h=1\) is the original minimum certificate. At \(s=1,h=2\) and \(s=1,h=3\), these formulas give certificates for the two adjacent multipliers \(4m\) and \(4m+2\).

For completeness, the expansion can be checked without any coefficient search. In either identity the two linear-square groups have total \(X^2\) coefficient \(2s\), cancelled by the term \(-2sq\) in \((sq-1)^2\). Their \(X\) coefficient is \(N\). The total \(q^2\) coefficient is \(s^2+(N-s^2)=N\). The remaining constant is \(Nm\), using \(D=m^2-1\).

Now suppose (1) holds with \(1\le s\le c\). Then \(h=n-2(m-1)s\) lies between 1 and \(4s-1\), so one of (6), (7) applies. All coefficients except possibly \(N-s^2\) are visibly nonnegative. Since

\[
c\le m-1\quad(m\ge2),\qquad
N\ge4(m-1)s+2\ge4s^2+2>s^2,
\]

the last coefficient is positive too. We have therefore proved every interval (1) with \(s\le c\), constructively.

## 3. The tail follows from one consecutive block

The half-multiplier interval at \(s=c\) is

\[
I_c=[L,\,2(m+1)c-1]\cap\mathbb Z.
\]

It contains \(4c-1\) consecutive integers, and

\[
4c-1\ge2m-1=M.
\]

Thus every half-multiplier in \([L,L+M-1]\) is admissible by the preceding explicit identities. The half-multiplier \(M\) is also admissible, by the minimum certificate.

Sums of admissible multipliers are admissible, by concatenating their lists of squares. For any \(n\ge L\), use Euclidean division

\[
n=L+r+kM,\qquad 0\le r<M,\quad k\ge0.
\]

The certificate at \(s=c\) for \(2(L+r)f_m\), together with \(k\) copies of the minimum certificate for \(2Mf_m\), is a constructive certificate for \(2nf_m\). Consequently every \(n\ge L\) is admissible.

If a necessary interval (1) has \(s\ge c\), its lower endpoint is at least \(L\). The tail just proved covers it. This completes both implications and proves (2).

## 4. Sharpness of the even conductor and genuine holes

For \(s<c\), the upper endpoints in (1) increase with \(s\). If \(c>1\), the last such endpoint is \(2(m+1)(c-1)-1\), and

\[
(L-1)-[2(m+1)(c-1)-1]=2m+3-4c.
\]

The right side is three when \(m\) is even and one when \(m\) is odd. It is positive, so \(L-1\) is in none of the earlier intervals; it is also below every interval with \(s\ge c\). For \(c=1\), necessarily \(m=2\), and the first necessary interval starts at \(L=3\), so the conclusion still holds. Hence \(2L-2=C_m-2\) is forbidden, establishing the sharpness of (3).

The conjectural description “every even multiplier at least \(4m-2\)” holds only for \(m=2\). For every \(m\ge3\), the first interval contains exactly the three half-multipliers

\[
2m-1,\quad2m,\quad2m+1,
\]

while the second interval begins at \(4m-3\). Hence every even multiplier

\[
4m+4,\ 4m+6,\ \ldots,\ 8m-8
\]

is forbidden. In particular \(4m+4\) is a genuine hole for every \(m\ge3\). The next admissible multiplier is \(8m-6\), supplied by (6) at \(s=2,h=1\).

Some complete spectra are:

| \(m\) | Admissible positive multipliers |
|---:|---|
| 2 | Every even integer at least 6 |
| 3 | 10, 12, 14, and every even integer at least 18 |
| 4 | 14, 16, 18, and every even integer at least 26 |
| 5 | 18, 20, 22; every even integer from 34 through 46; and every even integer at least 50 |
| 6 | 22, 24, 26; every even integer from 42 through 54; and every even integer at least 62 |

## 5. Degree raising and verification boundary

Exactly as in the original manuscript, multiplication by \(X^{2k}\) preserves the full multiplier set for every integer \(k\ge0\). The upper direction multiplies each square by \(X^{2k}\); the lower direction repeatedly evaluates at zero and divides every summand by \(X\). Thus (2), not only the least-multiplier result, also holds for \(X^{2k}f_m\).

The accompanying [constructive certificate generator](../sims/petrov_multiplier_spectrum.py) implements the constructive classification. It returns an explicit finite list of integer-polynomial squares with nonnegative integer multiplicities, and checks their coefficient sum against \(Nf_m\). Its focused tests include the three initial multipliers, the first forbidden multiplier, the last forbidden even multiplier, the conductor, an interior gap, and a large admissible multiplier. These exact arithmetic checks support the formulas; the universal interval, necessity, and tail proofs are the mathematical argument above. No uncompiled Lean file is represented here as a completed formal verification.
