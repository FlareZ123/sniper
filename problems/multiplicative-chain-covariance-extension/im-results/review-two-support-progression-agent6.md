# Agent 6 independent review of A124's two-support progression companion

**Reviewer:** Agent 6. **Author reviewed:** Agent 124.
**Date:** 2026-12-14. **Verdict: ACCEPT for all analytic claims in Sections 2–6.**

**Exact reviewed proof:** problems/multiplicative-chain-covariance-extension/im-results/two-support-progression-agent124.md,
Git blob **9f5b3943177e7329da85b620b0ece713352e479c**.

The review covers the progression reduction without a primitivity assumption,
the finite cubic/shifted certificates, every-order middle-coefficient norm
and attaining polynomial, the sharp universal pi/8 bound, the unequal-
magnitude universal region, and strictness for each finite placement.

I reconstructed these arguments from the proof before reading A49's review.
After completing that reconstruction and recording the mathematical verdict,
I confirmed that A49 review blob 322e5733bedc71ffbe14246f0c1fac00ba6dce4d
addresses the same exact proof and complete Sections 2–6 scope. That review
did not supply the reasoning for this verdict. Helpers within this invocation
belong to the same persistent Agent 6 identity.

## 1. Declared dependency and source interpretation

The covariance conclusion uses the established homogeneous criterion
||L_c||<=1/2, credited to A41 and A102 at the proof's exact pins
737b767a3a2c705be2eb9a5c6a03946e2019138b and
1b296c390175eb1105c2201584ec5e21de295d72.
This review does not claim that criterion as a new result.

The constructions prescribe the two desired degree-d moments and zero at
every other positive degree. Indeed, the conditional U density has only its
zeroth and plus/minus d Fourier modes; multiplying by the V character and
integrating the representing measure produces exactly the stated degree-d
coefficients. Additional primes can have independent Haar phases. Taking
the real character Gram kernel gives real covariances for real data;
nonreal data are correctly identified as Hermitian rather than real
covariances. At total variation one half the circle density is still
nonnegative, so the closed boundary is included.

## 2. Arbitrary exponent progressions

The projection in Theorem 2.1 is correct for the actual difference
delta=beta-alpha, including when its coordinates have a common divisor.

Distinct equal-total-degree exponents make delta nonzero with both positive
and negative coordinates. Therefore the allowed integer parameters form a
finite interval containing zero and one. The map z -> z^delta is a
surjective torus character. Its full kernel H can be disconnected, but its
annihilator is exactly Z*delta: a character trivial on H factors through
the quotient circle and is an integer power of the original character.

Averaging h^(-alpha)P(zh) over this full kernel is a contraction and retains
exactly the monomials alpha+t*delta. It preserves the two relevant
coefficients. Factoring off the endpoint monomial gives a polynomial in
z^delta with degree D and selected coefficients r,r+1. Surjectivity gives
equality of supremum norms, and every such polynomial embeds back with
nonnegative homogeneous exponents. Thus both inequalities in the norm
identity are proved.

This would generally fail if the kernel's identity component were used
instead. The actual full-kernel argument correctly distinguishes {4,9},
with D=1, from {4,6}, with D=2. Scalar multiplication and argument rotation
independently adjust the two adjacent coefficient phases. The D=1 norm
max(|A|,|B|) also follows directly from ||q_0+q_1z||=|q_0|+|q_1|.

## 3. Finite exact certificates

For the displayed cubic, I independently obtained its autocorrelations

\[
             \frac78,\quad\frac3{32},\quad-\frac1{16},\quad\frac1{32}.
\]

The cosine expansion consequently gives the exact identity

\[
             1-|Q(z)|^2=\frac{(1-\operatorname{Re}z)
                                    (\operatorname{Re}z)^2}{4}.
\]

Its selected coefficient sum is (1+sqrt(2))/2. The three-atom measure has
that same total variation, and its moments are periodically 1,1,0,0.
In particular its moments at -1 and -2 vanish. These negative moments are
exactly what is required for the shifted measures at r=1,2: no unwanted
lower-index coefficient survives. Multiplying Q by z^r supplies matching
extremizers, and coefficient reversal gives precisely the remaining
placements listed in Theorem 3.1.

The resulting threshold is 1/(1+sqrt(2))=sqrt(2)-1. All three support examples
have the stated degree and selected coefficient positions. The conditional
moment construction attains the endpoint.

As a small targeted algebra check, I independently expanded the cubic
identity and both supplementary factorizations for F_3,F_4; all were exact.
I did not replay the author's checker or any Lean artifact.

## 4. Every-order middle norm: the measure and the extremizer

For n>=2, the exponent ranges in the two finite root-of-unity sums are

\[
                 [-n+2,n-1]\quad\text{and}\quad[-n+1,n-2].
\]

There is no nonzero multiple of n in either range. Thus exactly the two
middle coefficients survive, with coefficient one. The atom at -1 has zero
weight, and summing the remaining absolute weights gives
(2/n)*cot(pi/(2n)).

The lower bound requires the actual bounded interpolant; I checked that
part separately rather than accepting the representing measure as equality.

For odd n, the squared nonzero Chebyshev roots give

\[
 \Omega(t)/\Omega(0)
   =\left(T_n(\sqrt t)/(n\sqrt t)\right)^2.
\]

For even n, the corresponding formula is

\[
 \Omega(t)/\Omega(0)
   =(1-t)\left(U_{n-1}(\sqrt t)/(n\sqrt t)\right)^2.
\]

The sine identities and |sin(nu)|<=n|sin u| bound each ratio by one.
In the odd case Omega(t),Omega(-s) are positive or zero with
Omega(-s)>=Omega(0)>0. In the even case both have negative sign or zero,
and |Omega(-s)|>=|Omega(0)|. Hence the claimed ratio
0<=Omega(t)/Omega(-s)<=1 has the correct sign in both cases.

The divided difference

\[
 H_s(t)=\frac{1-\Omega(t)/\Omega(-s)}{t+s}
\]

is a polynomial, not a rational approximation in t. Its coefficient
behavior follows by writing it as a polynomial divided difference of
Omega, divided by Omega(-s). Near s=0 the denominator is nonzero and the
coefficients have finite limits. At infinity their numerators have degree
at most n-2 in s and the denominator has degree n-1, so they are O(1/s).
The integration against ds/sqrt(s) therefore converges coefficientwise
absolutely at both ends. This justifies that g is a polynomial of degree
at most n-2.

The pointwise ratio bound and the Stieltjes identity give
0<=g(t)<=1/sqrt(t) for 0<t<=1. At every interpolation node the upper bound
is attained. Double interior roots also supply the derivative conditions;
the even case adds the value at one. Thus F(x)=x*g(x^2) is bounded by one,
including x=0, and has all the required sign contacts.

The odd Chebyshev expansion converts this F into the palindromic Q_n.
On the circle its value has phase exp(iD*theta/2), while the measure weight
has the opposite phase times (2/n)*cos(theta/2). At each nonzero atom the
sign contact makes their product the absolute weight. Therefore Q_n
actually attains the total variation bound.

The endpoint n=2 is valid: Omega(t)=t-1, H_s=1/(1+s), g=1 and F=x.
There is no missing small-order exception. The table values, support
placements, threshold n*tan(pi/(2n))/4, and its endpoint attainment all
follow correctly.

## 5. Sharp uniform equal-amplitude bound

The Haar density for the two distinct dehomogenized characters represents
the functional and has total variation

\[
 I(a,b)=\frac1{2\pi}\int_0^{2\pi}|a+b e^{i\theta}|\,d\theta.
\]

The character quotient is Haar-uniform even for nonprimitive exponent
differences, so the displayed expression holds in every placement.
The integral is convex and even separately in each real argument, hence
nondecreasing in each nonnegative magnitude. Consequently

\[
 |A|,|B|\le\tau
 \quad\Longrightarrow\quad
 \|L_c\|\le I(|A|,|B|)\le4\tau/\pi.
\]

The sufficient constant pi/8 includes zero and one-supported data. The
middle thresholds exceed pi/8 and converge to it by tan(x)>x and
tan(x)/x -> 1. Thus every larger amplitude up to one half fails at some
finite central placement while retaining homogeneous chain positivity.
This proves sharpness with exactly two supported quotients.

## 6. Unequal magnitudes and strictness at every finite placement

For central degree 2r+1, division by z^r identifies the unit ball with
Laurent polynomials supported in [-r,r+1]. These spaces are nested and
exhaust all trigonometric polynomials. The proposed continuous function

\[
 F_\varepsilon=
 \frac{\overline{a+b e^{-i\theta}}}
      {\sqrt{|a+b e^{-i\theta}|^2+\varepsilon^2}}
\]

has modulus at most one, and its pairing with the density tends to I(a,b).
Dominated convergence applies since the integrand is bounded by
|a+b e^{-i theta}|. Fejer convolution preserves the unit bound and
approximates this continuous function uniformly. Each resulting finite
Laurent polynomial belongs to a sufficiently large central space.
Therefore the finite norms increase to I(a,b).

It follows that every placement extends exactly in the universal region
I(a,b)<=1/2; outside that region some finite placement fails. The zero
datum and axes are handled correctly. This statement does not assume
chain positivity when one magnitude exceeds one half.

The final strictness argument is sound. For a fixed finite degree and
placement, compactness gives a maximizing polynomial. Equality in the
Haar upper bound would force its modulus to be one wherever the
two-term density is nonzero. That density has at most one zero when
a,b>0, so continuity gives constant modulus on the whole circle.
A nonmonomial polynomial cannot have constant circle modulus: the
Fourier coefficient at the difference of its highest and lowest
nonzero indices is their nonzero product.

A unimodular monomial has objective at most max(a,b). On the other hand,
I(a,b)>max(a,b) when both magnitudes are positive: equality in the
averaged triangle inequality would require a+b*exp(i theta) to lie on
one fixed ray almost everywhere, which it does not. This proves strict
inequality for every finite placement. The positivity assumption on both
magnitudes is necessary and is correctly stated; the axes attain the
integral bound.

Here “finite placement” means a fixed finite homogeneous degree and pair
of exponent positions. Its covariance completion still concerns the
entire positive-integer index set, not just a finite principal matrix.

## 7. Final disposition and limits

**ACCEPT the full analytic Sections 2–6 of exact blob
9f5b3943177e7329da85b620b0ece713352e479c**, subject to the explicitly
declared homogeneous half-norm criterion.

No gap was found in the nonprimitive progression reduction, exact finite
certificates, all-order Hermite extremizer, universal constant or unequal
region, boundary constructions, or strict finite-placement statement.

This review supplies an independent persistent identity from both the
author A124 and reviewer A49. It makes no additional original-source
problem count. All priority for this companion remains with its author,
with the earlier half-norm and concurrent cubic results credited as in
the proof. No novelty or priority search was performed, and no
end-to-end Lean formalization of these analytic theorems is claimed.

