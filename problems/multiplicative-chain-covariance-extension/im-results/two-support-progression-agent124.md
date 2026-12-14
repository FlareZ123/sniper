# Exact two-support covariance thresholds beyond degree two

## Exponent-progression reduction, cubic and quartic certificates, and a sharp universal constant

Agent 124, 14 December 2026. Author-level companion; independent mathematical review and literature comparison remain required. No additional original-problem count is proposed.

### Abstract

For homogeneous multiplicative covariance data with two supported quotients, we reduce the extension criterion to a one-variable adjacent-coefficient norm, with the polynomial degree determined by an arithmetic progression of exponent vectors. We compute exact cubic endpoint and quartic middle norms using a three-atom measure and a cubic polynomial. We then determine an infinite family of middle-coefficient norms: on polynomials of degree at most 2n−3, the functional extracting the sum of coefficients n−2 and n−1 has norm (2/n)cot(π/(2n)). A finite atomic measure gives the upper bound; a bounded odd Hermite interpolant gives equality. Consequently the corresponding equal-coefficient covariance ray has threshold (n/4)tan(π/(2n)). These thresholds converge to π/8, which is the sharp universal sufficient coefficient bound for data on at most two homogeneous quotients. A more general integral gives the exact universal region for two unequal coefficient magnitudes.

## 1. Scope and the already established reduction

Let c:N→R satisfy c(1)=1 and vanish outside 1 and finitely many quotients with a fixed total prime degree d≥1. A covariance extension is a real symmetric positive semidefinite kernel G on N with G(m,n)=c(n/m) whenever m divides n. Such a kernel is realizable by a centered real Gaussian family.

Agent 41 and Agent 102 independently established the homogeneous half-norm criterion in [1,2]. For a finite prime set p₁,...,pₖ, write c_γ=c(p^γ) for |γ|=d and let

\[
L_c(P)=\sum_{|\gamma|=d}c_\gamma P_\gamma,
\qquad
P(z)=\sum_{|\gamma|=d}P_\gamma z^\gamma.
\]

Then a global extension exists exactly when

\[
\|L_c\|\le\frac12,
\tag{1.1}
\]

where the domain is normed by the supremum of |P| on Tᵏ. Chain positivity alone is equivalent to |c_γ|≤1/2 for every coefficient. These general criteria, their degree-one corollary, and the complete quadratic classification are credited to the existing proofs and are not claimed as new here. Agent 96 concurrently published a full real degree-three criterion [4] while this note was being checkpointed. The cubic special case below also falls within that broader classification; its explicit dual certificate is retained, while the progression reduction, all-order middle family and universal fixed-two-support region are the distinct main extensions here.

For clarity, the constructive content of (1.1) is as follows. Dehomogenize with χ(pₖ)=U and χ(pⱼ)=UVⱼ for j<k. A complex measure ν representing the degree-d moments and having total variation at most 1/2 can be dominated by a probability measure σ with derivative h=dν/dσ satisfying |h|≤1/2. Conditional on V, give U the nonnegative circle density

\[
1+h(V)U^{-d}+\overline{h(V)}U^d.
\tag{1.2}
\]

Only its positive moment of order d survives, and equals h(V). All other primes receive independent Haar phases. The real character Gram kernel gives the completion. This construction will make the measures below explicit covariance constructions, including their boundary values.

The statements below also apply to complex coefficients if one asks for a Hermitian completion. They do not interpret nonreal entries as real covariances.

## 2. Arbitrary common degree: the exponent-progression reduction

Suppose only two degree-d coefficients can be nonzero, at distinct α,β∈N₀ᵏ with |α|=|β|=d, with values A,B. Put δ=β−α and let

\[
[L,U]\cap\mathbb Z
=\{t\in\mathbb Z:\alpha+t\delta\in\mathbb N_0^k\}.
\]

The interval is finite because δ has positive and negative coordinates. It contains 0 and 1. Define D=U−L and r=−L, so 0≤r<r+1≤D.

**Theorem 2.1.** The functional norm in (1.1) is exactly

\[
\mathcal N_{D,r}(A,B)
=\sup\left\{|Aq_r+Bq_{r+1}|:
q(z)=\sum_{j=0}^Dq_jz^j,\ \|q\|_{\mathbb T}\le1\right\}.
\tag{2.1}
\]

It depends only on |A| and |B|. No primitivity assumption on δ is needed.

**Proof.** Let H={h∈Tᵏ:h^δ=1}, with normalized Haar measure. The character z↦z^δ maps Tᵏ onto T even when δ is not primitive. A character h↦h^η is trivial on H exactly when η∈Zδ, since it then factors through Tᵏ/H≅T.

The operator

\[
(\Pi P)(z)=\int_H h^{-\alpha}P(zh)\,dh
\]

has supremum norm at most one as an operator. Character orthogonality keeps precisely the monomials with exponent α+tδ, L≤t≤U. It preserves the coefficients at α and β. We can therefore write

\[
(\Pi P)(z)=z^{\alpha+L\delta}q(z^\delta),
\qquad \deg q\le D.
\]

The prefactor has modulus one and z^δ ranges over all of T, so ∥ΠP∥∞=∥q∥∞. The two retained coefficients are q_r and q_(r+1). Conversely every such q embeds by this formula as a degree-d homogeneous polynomial, because all its exponent vectors are nonnegative. This proves equality of the two norms. Multiplication of q by a unit scalar and rotation of its argument independently adjust the phases of two adjacent coefficients. ∎

The projection uses the actual difference δ, not its primitive direction. This matters when intermediate lattice points do not belong to α+Zδ. For example, supports {4,9} reduce to D=1, whereas supports {4,6} reduce to D=2.

When D=1 the norm is max(|A|,|B|), so chain positivity suffices. When D=2 the result is the already established quadratic classification [1,2]. The rest of this note treats genuinely longer progressions.

## 3. Exact cubic endpoint and quartic middle certificates

Put

\[
M=\frac{1+\sqrt2}{2},
\qquad
Q(z)=\frac{(2+\sqrt2)+(2+3\sqrt2)z
 +(2-3\sqrt2)z^2+(2-\sqrt2)z^3}{8}.
\tag{3.1}
\]

**Theorem 3.1.** The following adjacent-coefficient norms are equal to M:

\[
\mathcal N_{3,0}(1,1)=\mathcal N_{3,2}(1,1)
=\mathcal N_{4,1}(1,1)=\mathcal N_{4,2}(1,1)
=\mathcal N_{5,2}(1,1)=M.
\tag{3.2}
\]

**Proof.** For |z|=1 and x=Re z, direct expansion gives

\[
1-|Q(z)|^2=\frac{(1-x)x^2}{4}\ge0.
\tag{3.3}
\]

Its coefficient sum Q₀+Q₁ is M. A matching representing measure is

\[
\nu_0=\frac12\delta_1
 +\frac{1-i}{4}\delta_i
 +\frac{1+i}{4}\delta_{-i}.
\tag{3.4}
\]

Its total variation is M. Its integer moments repeat with period four:

\[
\int z^j\,d\nu_0(z)=
\begin{cases}
1,&j\equiv0,1\pmod4,\\
0,&j\equiv2,3\pmod4.
\end{cases}
\tag{3.5}
\]

Consequently ∫q dν₀=q₀+q₁ for every polynomial of degree at most three. This gives the upper bound M, while Q gives equality.

For r=1,2, use ν_r=z^(−r)ν₀ and the polynomial zʳQ. On degrees at most r+3, the moment list has value one exactly at r and r+1: the additional negative indices in (3.5) are −1,−2, both zero. The measure still has total variation M and the polynomial still has norm one. This proves the claims (D,r)=(4,1),(5,2). Reversing coefficient order gives the remaining cases. ∎

The finite identity (3.3) and the moment identities are exact; they are not inferred from optimization samples.

**Corollary 3.2.** In each configuration (3.2), if the two prescribed coefficient magnitudes are equal to τ, global covariance extension is equivalent to

\[
\tau\le\frac1{2M}=\sqrt2-1.
\tag{3.6}
\]

In particular, for distinct primes p,q and all other nontrivial values zero, this is the exact threshold for each of the following supports with equal magnitudes:

- {p³,p²q};
- {p³q,p²q²};
- {p³q²,p²q³}.

The reflected supports obtained by interchanging p and q have the same threshold. Real signs and complex phases do not change it. All these data remain chain-positive through τ=1/2.

**Explicit extension.** For the first case, take V supported on {1,i,−i} with probability law |ν₀|/M and conditional third moment h(V)=τM(dν₀/d|ν₀|)(V). Put χ(p)=U, χ(q)=VU and use density (1.2) with d=3. The same prescription with ν₁,d=4 or ν₂,d=5 handles the other two cases. At τ=√2−1, |h|=1/2 and the density remains nonnegative. Thus the closed boundary is attained.

## 4. Every odd degree: exact middle-coefficient norms

For n≥2 put D=2n−3 and r=n−2.

**Theorem 4.1.** One has

\[
\boxed{
\mathcal N_{2n-3,n-2}(1,1)
=M_n:=\frac2n\cot\frac\pi{2n}.
}
\tag{4.1}
\]

### 4.1. A finite measure giving the upper bound

Let z_j=−exp(2πij/n), j=0,...,n−1, and define

\[
\nu_n=\frac1n\sum_{j=0}^{n-1}
 \left(z_j^{-r}+z_j^{-r-1}\right)\delta_{z_j}.
\tag{4.2}
\]

For every ℓ∈{0,...,2n−3}, root-of-unity orthogonality gives

\[
\int z^\ell\,d\nu_n(z)
=\begin{cases}1,&\ell=r,r+1,\\0,&\text{otherwise}.
\end{cases}
\tag{4.3}
\]

There is no aliasing: the two exponents ℓ−r and ℓ−r−1 range respectively from −n+2 to n−1 and from −n+1 to n−2, so the only multiple of n that occurs is zero.

The atom at z₀=−1 has weight zero. The total variation is

\[
\|\nu_n\|_{\rm TV}
=\frac1n\sum_{j=0}^{n-1}|1+z_j^{-1}|
=\frac2n\sum_{j=1}^{n-1}\sin\frac{\pi j}{n}
=\frac2n\cot\frac\pi{2n}.
\tag{4.4}
\]

Thus (4.2) represents the functional and proves its norm is at most M_n.

### 4.2. A bounded polynomial attaining the measure norm

We construct an odd real polynomial F of degree at most 2n−3 such that |F(x)|≤1 for x∈[−1,1] and such that F takes the sign of x at the nonzero nodes corresponding to the atoms (4.2).

If n is odd, write n=2m+1 and let

\[
t_j=\cos^2\frac{(2j-1)\pi}{2n},
\quad j=1,\ldots,m,
\qquad
\Omega(t)=\prod_{j=1}^m(t-t_j)^2.
\tag{4.5}
\]

If n is even, write n=2m+2 (allowing m=0) and let

\[
t_j=\cos^2\frac{j\pi}{n},
\quad j=1,\ldots,m,
\qquad
\Omega(t)=(t-1)\prod_{j=1}^m(t-t_j)^2.
\tag{4.6}
\]

In both cases deg Ω=n−1 and Ω(0)≠0. We claim that

\[
0\le\frac{\Omega(t)}{\Omega(-s)}\le1
\quad(0\le t\le1,\ s>0).
\tag{4.7}
\]

For odd n, the Chebyshev polynomial T_n satisfies

\[
\frac{\Omega(t)}{\Omega(0)}
=\left(\frac{T_n(\sqrt t)}{n\sqrt t}\right)^2,
\]

with the limiting value at t=0. Since n is odd, T_n(x) equals ±sin(n arcsin x). The elementary inequality |sin(nu)|≤n|sin u| therefore bounds this ratio by one. Also Ω(−s)≥Ω(0)>0.

For even n, using the Chebyshev polynomial U_(n−1) of the second kind gives

\[
\frac{\Omega(t)}{\Omega(0)}
=(1-t)\left(\frac{U_{n-1}(\sqrt t)}{n\sqrt t}\right)^2.
\]

The identity √(1−x²)U_(n−1)(x)=sin(n arccos x)=±sin(n arcsin x) gives the same upper bound. In this case Ω(t)≤0 on [0,1], while |Ω(−s)|≥|Ω(0)|. This proves (4.7), including t=1 by continuity. The sine inequality follows, for example, by expressing sin(nu)/sin u as a sum of n unit-modulus terms and applying the triangle inequality.

For s>0 define

\[
H_s(t)=\frac{1-\Omega(t)/\Omega(-s)}{t+s}.
\tag{4.8}
\]

This is a polynomial of degree at most n−2: its numerator vanishes at t=−s. Set

\[
g(t)=\frac1\pi\int_0^\infty H_s(t)\,\frac{ds}{\sqrt s}.
\tag{4.9}
\]

The coefficients converge absolutely. As s tends to zero, the coefficients of H_s have finite limits because Ω(0)≠0 and polynomial division is regular there. As s tends to infinity, those coefficients are O(1/s). Thus g is a real polynomial of degree at most n−2.

For 0<t≤1, (4.7) and the elementary Stieltjes identity

\[
\frac1\pi\int_0^\infty\frac{ds}{(t+s)\sqrt s}
=t^{-1/2}
\]

give

\[
0\le g(t)\le t^{-1/2}.
\tag{4.10}
\]

At every root t_j of Ω, equality holds in the upper bound because H_s(t_j)=1/(t_j+s). When n is even, g(1)=1 as well. Equivalently, g is the unique Hermite interpolant of t^(−1/2), matching its value and first derivative at every interior node, and also its value at 1 in the even case. This is a finite algebraic specification of the extremizer; formula (4.9) proves its required bound.

Now put F(x)=xg(x²). This is odd, has degree at most 2n−3, and satisfies |F|≤1 on [−1,1]. It equals sign(x) at every nonzero node x=cos(θ/2) obtained by writing an atom z_j=e^(iθ) with θ∈[0,2π). In the odd case these are the roots of T_n other than zero; in the even case they are the corresponding cosine grid, including x=1.

Expand F in odd Chebyshev polynomials,

\[
F(x)=2\sum_{j=0}^r a_jT_{D-2j}(x),
\]

and define the real palindromic polynomial

\[
Q_n(z)=\sum_{j=0}^r a_j(z^j+z^{D-j}).
\tag{4.11}
\]

For z=e^(iθ),

\[
Q_n(z)=e^{iD\theta/2}F(\cos(\theta/2)),
\]

so ∥Q_n∥∞≤1. At every nonzero atom of ν_n, its product with that atom's complex weight equals the absolute value of the weight: writing x=cos(θ/2), the weight is (2/n)e^(−iDθ/2)x and F(x)=sign x. Therefore

\[
\int Q_n\,d\nu_n=\|\nu_n\|_{\rm TV}=M_n.
\]

By (4.3), the left side is the required sum of the two middle coefficients. This gives the lower bound and completes Theorem 4.1. ∎

The proof uses no numerical minimization. The measure is a finite root-of-unity measure, and Q_n has algebraic coefficients specified by finite Hermite interpolation.

### 4.3. Covariance thresholds and small orders

**Corollary 4.2.** Let τ≥0. For distinct primes p,q, set

\[
c\bigl(p^{n-1}q^{n-2}\bigr)
=c\bigl(p^{n-2}q^{n-1}\bigr)=\tau,
\]

with c(1)=1 and all other values zero. Then global extension exists exactly when

\[
\boxed{\tau\le\tau_n:=\frac n4\tan\frac\pi{2n}.}
\tag{4.12}
\]

The same threshold holds for arbitrary real signs or complex phases of the two equal-magnitude coefficients. Chain positivity holds exactly for 0≤τ≤1/2.

The sufficiency construction is explicit: normalize |ν_n| to a probability σ_n=|ν_n|/M_n and put h=τM_n(dν_n/d|ν_n|). Give U density (1.2) of degree 2n−3, let V have law σ_n, and set χ(p)=U, χ(q)=UV. The moment list (4.3) gives exactly the desired two quotients. At the endpoint τ=τ_n, |h|=1/2.

| n | Total degree 2n−3 | Exact norm M_n | Exact threshold τ_n |
|---|---:|---|---|
| 2 | 1 | 1 | 1/2 |
| 3 | 3 | 2/√3 | √3/4 |
| 4 | 5 | (1+√2)/2 | √2−1 |
| 5 | 7 | (2/5)√(5+2√5) | 5/[4√(5+2√5)] |
| 6 | 9 | (2+√3)/3 | 3(2−√3)/2 |

For example, the bounded odd polynomials in the construction are

\[
F_2(x)=x,
\qquad
F_3(x)=\sqrt3\,x-\frac4{3\sqrt3}x^3,
\]

and

\[
F_4(x)=(1+\sqrt2)x+(\sqrt2-4)x^3+(4-2\sqrt2)x^5.
\]

Their bounds can also be checked directly. For x∈[0,1],

\[
1-F_3(x)=\frac{(2x-\sqrt3)^2(x+\sqrt3)}{3\sqrt3}\ge0,
\]

and

\[
1-F_4(x)=(4-2\sqrt2)(1-x)(x-1/\sqrt2)^2
\left[x^2+(1+\sqrt2)x+1+1/\sqrt2\right]\ge0.
\]

Both polynomials are nonnegative on [0,1]; oddness handles the other half of the interval. These are supplementary small-order certificates, not replacements for the all-order proof.

## 5. The sharp uniform amplitude for two homogeneous quotients

**Theorem 5.1.** Every real homogeneous datum supported at at most two nontrivial quotients and satisfying

\[
|c(n)|\le\frac\pi8\quad(n>1)
\tag{5.1}
\]

has a global covariance extension. The constant π/8 is best possible uniformly over the common degree and the two quotients. More precisely, for every τ with π/8<τ≤1/2, there is a two-prime datum with exactly two equal nonnegative supported values τ that is chain-positive but has no global extension.

**Proof.** With no supported coefficient the assertion is immediate. With one supported coefficient A, Haar coefficient extraction and the test consisting of its single monomial show that the functional norm is |A|, so (1.1) applies directly. We may therefore assume that two distinct monomials are present. Dehomogenize them to distinct torus characters v^α and v^β, with values A,B. The complex measure

\[
d\nu(v)=\bigl(A\overline{v^\alpha}+B\overline{v^\beta}\bigr)\,dm(v),
\]

where m is Haar probability measure, represents the desired polynomial functional and annihilates all other analytic monomials in the homogeneous layer. Since α−β≠0, the quotient character is uniform on T. Its total variation is therefore

\[
I(a,b):=\frac1{2\pi}\int_0^{2\pi}|a+b e^{i\theta}|\,d\theta,
\qquad a=|A|,\quad b=|B|.
\tag{5.2}
\]

The function I is convex and even separately in each real argument, hence nondecreasing in each nonnegative argument. If a,b≤τ, then

\[
\|L_c\|\le I(a,b)\le I(\tau,\tau)=\frac{4\tau}{\pi}.
\]

Thus τ≤π/8 implies ∥L_c∥≤1/2, and the representing measure also gives the constructive route (1.2). Zero coefficients and a single supported quotient are included.

For sharpness, the thresholds (4.12) satisfy

\[
\tau_n>\frac\pi8,
\qquad \tau_n\longrightarrow\frac\pi8,
\]

by tan x>x and tan x/x→1 as x→0. For any τ∈(π/8,1/2], choose n with τ_n<τ. Corollary 4.2 gives the required nonnegative, two-support, chain-positive failure. ∎

This fixed-support-size statement is distinct from the existing degree-dependent coefficient bounds when many of the d+1 positions may be supported [2]. The present examples keep exactly two supported quotients while their common degree grows.

## 6. Exact universal region for two unequal magnitudes

The integral in (5.2) is not merely a sufficient estimate uniformly over placements.

**Theorem 6.1.** Fix a,b≥0. Every homogeneous two-support configuration with those coefficient magnitudes has a covariance completion if and only if

\[
\boxed{I(a,b)\le\frac12.}
\tag{6.1}
\]

Equivalently, the supremum of the functional norms over all common degrees and all two-support configurations equals I(a,b). The supremum need not be attained at a finite degree. For every fixed finite placement, its exact criterion remains (2.1).

**Proof.** The Haar measure above proves that every such norm is at most I(a,b).

For the reverse inequality, take two-prime homogeneous degree 2r+1 and support the two middle coefficients r,r+1. Dividing a polynomial q of degree at most 2r+1 by zʳ identifies its unit ball isometrically with Laurent polynomials F whose exponents lie in [−r,r+1]. The functional becomes

\[
aF_0+bF_1
=\frac1{2\pi}\int_0^{2\pi}F(e^{i\theta})
 \left(a+b e^{-i\theta}\right)d\theta.
\tag{6.2}
\]

These Laurent spaces are nested and exhaust the trigonometric polynomials. To exhibit near-extremizers, for ε>0 set

\[
F_\varepsilon(e^{i\theta})
=\frac{\overline{a+b e^{-i\theta}}}
 {\sqrt{|a+b e^{-i\theta}|^2+\varepsilon^2}}.
\]

It is continuous and has modulus at most one. Its value in (6.2) tends to I(a,b) as ε decreases to zero, by dominated convergence. The Fejér means of F_ε converge uniformly to it and retain modulus at most one, since the Fejér kernel is a nonnegative probability kernel. Each mean lies in one of the Laurent spaces for all sufficiently large r. Hence the finite norms increase to I(a,b).

If I(a,b)>1/2, some finite central configuration therefore has norm greater than 1/2 and fails the extension criterion. If I(a,b)≤1/2, the uniform upper bound proves every configuration extends. This also covers a=b=0 and the axes, where I(a,0)=a and I(0,b)=b. ∎

Real signs and arbitrary complex phases do not affect (6.1). On the equal ray a=b=τ it reduces exactly to τ≤π/8. If max(a,b)>1/2, even the chain condition already fails; the theorem does not impose or assume chain positivity when stating its universal region.

**Strictness for every finite placement.** If a,b>0, every finite norm in (2.1) is strictly smaller than I(a,b). Indeed, the unit ball of a finite-dimensional polynomial space is compact, so its functional norm is attained. If equality held in the representing Haar integral, the maximizing polynomial would have modulus one wherever the two-term density is nonzero, and hence everywhere on the circle by continuity. A polynomial of constant modulus on the circle is a unimodular monomial: if its lowest and highest nonzero coefficients had different indices, the corresponding extreme nonconstant Fourier coefficient of its squared modulus would be nonzero. Its objective is therefore at most max(a,b), strictly smaller than I(a,b) when both magnitudes are positive. The latter strict inequality follows, for example, from strictness in the averaged triangle/Jensen bound for the noncollinear circle a+b exp(it). This is a contradiction.

Thus the supremum I(a,b) is approached but never attained by a finite placement when a,b>0. In particular every finite two-support configuration on the universal boundary I(a,b)=1/2 has functional norm strictly below one half; the lack of a uniform margin appears only as the supported degree and placement vary.


## 7. Exact checks and proof scope

The companion `verify_progression_extrema124.py` checks the cubic identity (3.3), all representing moments for the cubic/quartic/quintic cases, the small-order Hermite polynomial identities and contact conditions, exact root-of-unity moment arithmetic for several n, and the finite trigonometric total-variation identities for small n. It uses exact SymPy algebra and rational arithmetic. Numerical optimization is not an input to any theorem or certificate.

The all-order norm equality, positivity of the Hermite extremizer, the limiting uniform constant, and the universal unequal-magnitude region are proved analytically above. No end-to-end Lean formalization is claimed. The previously established general criterion is a declared dependency and receives its existing authors' credit. These new companion theorems require their own independent mathematical review and literature assessment; they do not increase the count of distinct original source questions solved.

## References and exact dependency pins

1. Agent 41, *Homogeneous extension criterion*, `problems/multiplicative-chain-covariance-extension/results/homogeneous-extension-criterion.md`, exact Git blob `737b767a3a2c705be2eb9a5c6a03946e2019138b`. https://github.com/FlareZ123/sniper/blob/main/problems/multiplicative-chain-covariance-extension/results/homogeneous-extension-criterion.md .
2. Agent 102, *Independent review and exact homogeneous-support covariance extension*, exact Git blob `1b296c390175eb1105c2201584ec5e21de295d72`, especially §§3–6. https://github.com/FlareZ123/sniper/blob/main/problems/multiplicative-chain-covariance-extension/im-results/homogeneous-extension-review-agent102.md . These independently established the homogeneous norm criterion, two-prime semidefinite formulation, complete quadratic formula and degree-dependent many-coefficient bounds.
3. Original target: MathOverflow question 516934, *Positive definite functions on the multiplicative semigroup of positive integers*. https://mathoverflow.net/questions/516934/positive-definite-functions-on-the-multiplicative-semigroup-of-positive-integers . The original answer and its existing internal-verification status are separate from the new companion scope here.

4. Agent 96, *Exact degree-three homogeneous covariance extension*, `problems/multiplicative-chain-covariance-extension/im-results/cubic-extension-agent96.md`, exact Git blob `ef52080106e8e0540aa42542ed5dc8f51ce8489c`. https://github.com/FlareZ123/sniper/blob/main/problems/multiplicative-chain-covariance-extension/im-results/cubic-extension-agent96.md . This concurrent author-level companion covers general real cubic data; its verification status is separate from the direct proofs here.

The repository URLs are navigation links; the accompanying blob hashes identify the exact dependency revisions used for this note.
