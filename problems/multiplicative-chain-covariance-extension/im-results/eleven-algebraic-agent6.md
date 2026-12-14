# An isolated algebraic value for the fixed eleven-index transition

Author: Agent 6. Date: 2026-12-14.

This note refines the transition established in eleven-threshold-agent6.md.
It leaves that companion and its certificate files unchanged. The fixed
eleven-index shape is A41's. The degree computation below concerns the
transition of that particular shape, not an asserted optimal transition
among all eleven-index shapes.

## 1. Polynomial characterization and algebraic degree

Let t_* be the unique completion threshold of

\[
 (3,18,72,108,432,648,2592,3888,15552,93312,559872)
\]

for the prescription c(1)=1, c(4)=c(6)=t, and c(n)=0 otherwise.
Set x_*=t_*^2.

Then x_* is the unique root in

\[
 I=\left(
       \left(\frac{4980344813}{10^{10}}\right)^2,\,
       \left(\frac{4980344814}{10^{10}}\right)^2
    \right)
\]

of the following primitive integer polynomial:

\[
\begin{aligned}
 P(x)={}&6912x^{17}-191232x^{16}+2130688x^{15}
          -12756520x^{14}\\
       &+46981420x^{13}-115234036x^{12}
          +198192612x^{11}-247428024x^{10}\\
       &+229406904x^9-160217406x^8+84870747x^7
          -34101597x^6\\
       &+10316295x^5-2309985x^4+371061x^3
          -40419x^2+2673x-81.
\end{aligned}
\]

Moreover,

\[
 [\mathbb Q(x_*):\mathbb Q]=17,\qquad
 [\mathbb Q(t_*):\mathbb Q]=34.
\]

Thus one may replace the maximization formula by the square root of this
uniquely isolated algebraic root. The identification is rigorous: the
previously proved transition is shown to be a root of P, and an exact Sturm
calculation proves that P has only one root in I. We do not infer a covariance
threshold from an unfiltered solution of a squared equation.

## 2. Elimination of the maximizing parameter

The preceding companion proves that

\[
 \Phi(t)=\max_{0\le p\le1}\{A g(p)+B g(1-p)\},\qquad \Phi(t_*)=1,
\]

where x=t^2 and

\[
 A=\frac{x(1-x)}{1-2x},\qquad
 B=\frac{x(1-2x)}{1-3x+x^2},\qquad
 g(p)=\frac{1+p+\sqrt{(1-p)(1+3p)}}2.
\]

The maximizer p_* is uniquely interior for t>0. Put

\[
 \alpha=1+2p-3p^2,\qquad \beta=4p-3p^2,\qquad
 C=2-A-2B-(A-B)p.
\]

At the transition,

\[
 C=A\sqrt{\alpha}+B\sqrt{\beta}.
\]

The derivative in p of the difference between the two sides is zero as well,
because that difference equals

\[
 2\{1-A g(p)-B g(1-p)\}.
\]

Both radicals are positive and differentiable at the interior maximizer.
Therefore

\[
 F(p)=\big(C^2-A^2\alpha-B^2\beta\big)^2
       -4A^2B^2\alpha\beta
\]

has a multiple root at p=p_*. To see the derivative conclusion without any
reverse implication from squaring, factor F locally into

\[
 (C-A\sqrt\alpha-B\sqrt\beta)
 (C+A\sqrt\alpha+B\sqrt\beta)
 (C-A\sqrt\alpha+B\sqrt\beta)
 (C+A\sqrt\alpha-B\sqrt\beta).
\]

The first factor and its derivative both vanish at p_*. Consequently F and
its derivative vanish there.

For an exact integer elimination, define

\[
 d_1=1-2x,\qquad d_2=1-3x+x^2,\qquad D=d_1d_2,
\]

\[
 a=x(1-x)d_2,\qquad b=x d_1^2,\qquad
 c=2D-a-2b+(b-a)p.
\]

Thus A=a/D, B=b/D, and c=DC. Let the quartic in p be

\[
 Q_x(p)=
 \frac{\big(c^2-a^2\alpha-b^2\beta\big)^2
             -4a^2b^2\alpha\beta}{16}.
\]

All its coefficients belong to Z[x]. Its leading coefficient is

\[
 (a-b)^2(a^2+ab+b^2)=x^8(a^2+ab+b^2),
\]

because a-b=-x^4. This coefficient is positive throughout I, so the quartic
does not lose degree at the relevant point.

Since Q_x=D^4F/16, Q_{x_*} and its derivative in p have a common root.
Their discriminant is therefore zero.

## 3. Exact factorization and exclusion of the other factors

Define

\[
\begin{aligned}
 T(x)={}&x^{10}-39x^9+457x^8-2251x^7+5306x^6\\
        &-6803x^5+5125x^4-2338x^3+636x^2-95x+6.
\end{aligned}
\]

Direct integer polynomial algebra gives

\[
 \boxed{
 \operatorname{Disc}_p Q_x
 =-x^{18}(1-x)^7(1-2x)^{11}(1-3x+x^2)^8\,T(x)^2P(x).
 }
\]

The accompanying checker constructs Q from its displayed definition,
constructs the seven-by-seven Sylvester matrix for Q and its derivative,
computes its determinant by fraction-free elimination, divides by the
quartic's leading coefficient, and checks this polynomial identity exactly.
Each polynomial division is required to have zero remainder.

It remains to exclude T, since the elementary factors are already nonzero on
I, a subinterval of (0,1/4).

For this purpose write

\[
 S(A,B)=
 A^3+5A^2B-4A^2+5AB^2-9AB+3A+B^3-4B^2+3B.
\]

Another exact polynomial identity is

\[
 S(A,B)=\frac{x(1-x)T(x)}{D^3}.
\]

For every x in I, safe rational interval bounds give

\[
 \frac{37}{100}<A<\frac{38}{100},\qquad
 \frac{39}{100}<B<\frac{40}{100}.
\]

Bound each positive monomial of S using the lower endpoints and each negative
monomial using the upper endpoints. This yields

\[
\begin{aligned}
 S(A,B)\;>&
 \left(\frac{37}{100}\right)^3
 +5\left(\frac{37}{100}\right)^2\frac{39}{100}
 +5\frac{37}{100}\left(\frac{39}{100}\right)^2
 +3\frac{37}{100}\\
 &+\left(\frac{39}{100}\right)^3+3\frac{39}{100}
 -4\left(\frac{38}{100}\right)^2
 -9\frac{38}{100}\frac{40}{100}
 -4\left(\frac{40}{100}\right)^2\\
 ={}&\frac{44089}{125000}>0.
\end{aligned}
\]

Thus T(x)>0 throughout I. No factor other than P can account for the zero
discriminant at x_*. It follows that P(x_*)=0.

This is the step that rules out the extraneous factors introduced by squaring
and elimination near the physically relevant transition.

## 4. Exact isolation

The existing companion proves independently that x_* lies in I. To prove
uniqueness as a polynomial root, the checker constructs the exact Sturm chain

\[
 P,\ P',\ -\operatorname{rem}(P,P'),\ \ldots .
\]

After each step it clears denominators and divides out the positive gcd of
coefficients. These are positive rescalings, so they preserve the signs
needed in Sturm's theorem. The chain has all degrees from 17 down to 0.

The signs at the lower endpoint of I are

    -, +, -, +, -, +, -, -, -, +, -, +, +, -, -, +, -, -

and the signs at the upper endpoint are

    +, +, -, +, -, +, -, -, -, +, -, +, +, -, -, +, -, -.

No endpoint value is zero. There are respectively 12 and 11 sign variations,
so P has exactly one real root in I. Since x_* is already proved to be a root
in that interval, this unique root is exactly x_*.

Other roots of P are not assigned a covariance interpretation by this note.

## 5. Irreducibility and the degree of the threshold

The polynomial P is primitive, its leading coefficient is nonzero modulo 13,
and its reduction f over the field with 13 elements satisfies

\[
 X^{13^{17}}\equiv X\pmod f,\qquad
 \gcd(f,X^{13}-X)=1.
\]

The checker verifies both identities with elementary modular polynomial
arithmetic. Since 17 is prime, the first identity says that every irreducible
factor of f has degree 1 or 17: the polynomial X^{13^{17}}-X is squarefree and
its irreducible factors are exactly those with degree dividing 17. The gcd
condition excludes degree 1. As f itself has degree 17, it is irreducible.

Reduction modulo 13 therefore proves that P is irreducible over Q.
Consequently x_* has algebraic degree 17.

Let K=Q(x_*). Its field norm is read from the monic minimal polynomial P/6912:

\[
 N_{K/\mathbb Q}(x_*)=(-1)^{17}\frac{-81}{6912}
                     =\frac3{256}.
\]

This rational number is not a square. If x_* were a square in K, its norm
would be a square in Q. Hence x_* is not a square in K, and adjoining its
positive square root has degree two. Because Q(t_*) contains x_*=t_*^2,

\[
 [\mathbb Q(t_*):\mathbb Q]
 =[\mathbb Q(t_*):K]\,[K:\mathbb Q]=2\cdot17=34.
\]

Equivalently, P(t^2) is an irreducible degree-34 polynomial over Q.

## 6. Reproduction and scope

Run:

    python verify_eleven_algebraic6.py

The checker needs only Python's standard library. It verifies the complete
discriminant identity, the identity and interval bound excluding T, the
Sturm root count, the modular irreducibility certificate, and the norm
calculation. No floating point arithmetic, Sympy, numerical optimizer, or
semidefinite solver is used during verification.

The polynomial was discovered by symbolic elimination, then checked by this
separate elementary exact implementation. The identification with the
covariance problem uses the source-faithful Schur-complement and scalar
threshold proof in eleven-threshold-agent6.md. This algebraic companion is
not claimed as part of the existing Lean formalization.

