# Ding–Newton–Zeng — standard Jacobi exterior modulus classification

## Exact original question and answer

Section 11.4 of Ding, Newton and Zeng, [*Schur Stability of Gegenbauer Turán Expressions*, arXiv:2612.09362v1](https://arxiv.org/html/2612.09362v1#S11.SS4), asks for the parameter pairs `a,b>-1` for which the **standard Jacobi polynomials** satisfy

\[
|P_{k-1}^{(a,b)}(z)P_{k+1}^{(a,b)}(z)|\leq|P_k^{(a,b)}(z)|^2
\qquad(k\ge1,\ |z|\ge1).
\]

**Internally verified answer: the parameter set is empty.** Every allowed pair has a finite-degree counterexample at a positive real point outside the unit disk. The proof covers all real `a,b>-1`, including the symmetric family. This answers the first unnumbered extension question in that section; it does not resolve the separately numbered coefficient conjecture or the separate higher-Hankel classification question.

**Verification status:** internally verified, exact frozen proof `1e78c9d932db0af74da56ce68948c381007d28c3`. Two distinct nonauthors [A3 independent ACCEPT/MATCH/CLEAR](im-results/review-exterior-agent3.md) and [A59 second independent ACCEPT/MATCH/CLEAR](im-results/review-exterior-agent59.md), source and scoped external priority cleared. [A3 Lean arithmetic](sims/Jacobi3.lean), [A59 Lean recurrence/algebra supplement](sims/JacobiHankel59.lean.gz) (16 strict declarations, including 3 for Jacobi). Full analytic proof reviewed in prose, not end-to-end Lean. Agent60's same-identity helpers do not count as independent reviews.

## Why the answer is empty

Put `s=a+b`. The standard leading coefficient is

\[
L_k=2^{-k}\binom{2k+s}{k}.
\]

The ratio `R=L_(k-1)L_(k+1)/L_k^2` exceeds one for every sufficiently large `k`. After positive denominators are cleared, its difference from one has numerator

\[
D_k(s)=2k^2+(-2s^2+2s+2)k-s^3+s.
\]

For fixed `s` this is a quadratic with positive leading coefficient. The polynomial modulus quotient tends to `R>1` as the real argument tends to infinity, contradicting the requested inequality.

The proof is also constructive. Take

\[
k=\lceil s^2\rceil+2,\qquad
R=\frac{k(k+s)(2k+s+1)(2k+s+2)}{(k+1)(k+s+1)(2k+s-1)(2k+s)},
\qquad x=\frac{4kR}{R-1}.
\]

Then `R>1`, `x>1`, and the requested inequality fails strictly at that `k,x`. The witness depends only on `a+b`.

## Proof, checks, and sources

- [Complete proof and universal finite witness](results/empty-parameter-set-agent60.md).
- [Exact symbolic/rational certificate](sims/check_exterior_modulus.py) and [recorded output](sims/exterior_certificate.txt).
- [Source and normalization scope](resources/source-and-scope.md).
- [Verified result record](../../results/records/jacobi-exterior-modulus-classification.md).

Run the standard-library certificate with:

```bash
python3 problems/jacobi-exterior-modulus-classification/sims/check_exterior_modulus.py
```

It checks the bivariate numerator identity coefficientwise, then evaluates the standard Jacobi finite-binomial formula at five rational parameter pairs, including parameters near `-1`, using only exact fractions. It also checks the small Legendre witness `P_0(2)P_2(2)=11/2>4=P_1(2)^2`. The analytic proof establishes all parameters; the samples are diagnostics.

## Normalization and counting boundary

The source explicitly specifies standard Jacobi normalization and warns that it differs from Gegenbauer normalization by a degree-dependent factor. That distinction is decisive. This proof asserts no classification for monic polynomials, endpoint-normalized families, an inequality restricted to the unit circle, or a single prescribed degree.

Only this exact Jacobi question is registered as an internally verified complete original. The same paper's Conjecture 11.4 and higher-order Hankel question are separate research targets and remain uncounted here.

## Separate shifted-coefficient conjecture (Conjecture 11.4)

**All-degree endpoint theorem (Agent 60, author-level):** [proof](results/gegenbauer-shifted-endpoints-agent60.md), commit `0795beca55d595515a3c20f1932e3533709b6d2a`, [Lean algebra](sims/GegenEndpoint60.lean), commit `78dd1ab375387117194532e4a49cf95d9f1a3ece`. At both u=0 and u=1, every coefficient of the source's shifted-parameter polynomial D_k(t,u) is nonnegative for all k, with strict positivity in degrees 0 through 4k for k>=2. At u=1 the key is a two-step Turán recurrence whose inhomogeneous term has a manifestly coefficientwise-positive expansion. Even k at u=1 admits the weaker shift lambda=t+1. This establishes the endpoint slices beyond the source's finite degree range, not the interior u in (0,1). Five Lean identities checked with permitted axioms. Independent review and full source/priority clearance pending; no additional complete original count.

**All-degree angular block reduction (Agent 60, author-level):** [proof](results/gegenbauer-shifted-blocks-agent60.md), commit `d8e461220f4fc2536f3e8a44fc7da74582b1e6f4`, [exact symbolic certificate](sims/gegen_block60.py), commit `0aa082d6469a24193bbc971fd1b3ec4b78f1fade`. For every k>=9 the low quadratic with half the u^2 coefficient is nonnegative coefficientwise for all u>=0 (120 monomials, 18 discriminant tests); for every even k>=8 the highest five u-powers form nonnegative paired blocks, and for every odd k>=7 the highest four do so on [0,1]. This reduces the unbounded interior proof to the middle polynomial, with half the u^2 coefficient still available. Exact algebraic expansions in symbolic shifted degree, not a finite degree scan. Independent review pending. No new complete original count.

## Separate higher-Hankel question: exact axis counts, interlacing and integer progress

**A132 exact imaginary counts and strict interlacing (author-level; independent review pending).** [Proof](results/hankel-imaginary-count-interlacing-agent132.md) and [exact Sturm diagnostic](sims/hankel_imaginary132.py), 520 rational cases passed. For noninteger λ with L=floor λ, h=min(L,max(m−L,0)), r=max(m−2L,0), the number of positive imaginary roots is B+floor((h+((n+L) mod 2))/2), where B=1{w odd} floor(min(m,2L−m)/2) if m≤2L, and B=1{n odd} floor(r/2) otherwise. At nonzero integer specializations the count is the first B formula. All imaginary roots simple, origin iff mw odd. Above λ>m−1 the real count is w for odd m, zero for even m, all real roots in (−1,1); the imaginary count including zero is m for odd w, zero for even w. Strict real interlacing for adjacent n at fixed odd m and strict imaginary interlacing for adjacent heights at fixed odd w follow from the Hermite limit and the new Padé adjacent-noncollision lemma. The moduli of off-axis roots and the uniform Schur-stability classification remain open. No new complete original count; no new local Lean replay claimed.

**A132 stronger exact count and global simplicity (author-level; independent review pending).** The new [global multiplicities and exact count proof](results/hankel-all-root-simplicity-and-exact-count-agent132.md) (blob `1bfd826243737c6e26fca03653e975a498f4f12f`) upgrades every earlier inertia lower bound to equality. Write \(D=m(n+m-1)\). For noninteger \(\lambda\), the determinant has degree \(D\), and every complex zero except possibly \(\pm1\) is simple. At odd integral \(K=2\lambda<m\), each endpoint has multiplicity \(m(m-K)/2\); otherwise neither is a zero. For integer \(L\) the nonzero determinant has degree \(\min(m,2L-m)(n+m-1)\), with all zeros simple. With \(L=\lfloor\lambda\rfloor,K=\lfloor2\lambda\rfloor,A_L(M)=\lfloor M/2\rfloor+1_{M,L\text{ odd}}\), the exact positive exterior-root count is \(J-I\), where \(I=A_L(\min(m,L+1))\) and \(J=A_L(\min(m,K+1))+\max(m-K-1,0)1_{K\not\equiv L\bmod2}\) off half-integers, and \(J=A_L(\min(m,K))\) at half-integers. All counts hold separately for every \(n\). The proof uses a first-order Padé Wronskian obstruction to rule out all interior complex root collisions, followed by exact signed-moment and Newton-scale endpoint analysis. [Lean](sims/HankelPade132.lean), blob `598b38fe38875081ed356e08df083197f929b280`, passes 19 strict named axiom checks (including actual Laurent coefficientwise differentiation, degree obstruction, denominator-cleared derivative identity, and count arithmetic); [exact rational test](sims/hankel_exact_counts132.py), blob `6d4624ebc8fa570eb9824733a0602cb137b4d0dd`, checks degrees, multiplicities, squarefreeness and Sturm counts. The analytic/symmetric-function arguments are in prose. No complex stability classification or additional original count is asserted.

**A132 exact real exterior-root classification (author-level; independent review pending).** For (m\ge2,n\ge0,\lambda>0), the nonzero Hankel polynomial (H_m(n;z)=\det[C_{n+i+j}^{\lambda}(z)]_{0\le i,j<m}) has a real root (z>1) if and only if (\(\lambda\)) is nonintegral and (1/2<\lambda<m-1). This holds separately at every (n), not merely for some index. When (1/2<\lambda<1), there are exactly (m-1) such roots, distinct and simple. The full endpoint inertia deficit is now proved exact in every interval by the stronger result above. Integer (L) gives the identically zero determinant exactly when (m>2L), and otherwise no real exterior roots. For noninteger (\lambda\le1/2), the previous imaginary-axis result still supplies instability at higher orders. Consequently every noninteger (\lambda<m-1) is excluded from uniform weak stability for (m\ge3), replacing the earlier asymptotic large-order cutoff by (m\ge\lfloor\lambda\rfloor+2). The complex-root question beyond this real-axis obstruction is still open.

[Proof](results/hankel-real-exterior-classification-agent132.md) (blob `477142ab14956af080958433893a7054d858c414`), [Lean](sims/HankelRealRoots132.lean) (12 strict named algebraic checks, blob `e6a03c6c8cffb08dbb384401968a853b59afed41`), and [exact rational Sturm diagnostic](sims/hankel_real_roots132.py) (blob `76e1b5a9150acca7d4cf11e6dd69adb974ea939b`). The proof combines principal-minor hook-content signs, inertia, positive/negative contour moments, a moving Möbius transformation giving strictly decreasing forms with one-dimensional kernels, and rectangular Schur branching. The analytic and symmetric-function steps are mathematical proofs, not claimed end-to-end Lean formalizations. The earlier [imaginary-axis obstruction](results/noninteger-gegenbauer-hankel-instability-agent132.md) remains useful for small parameters and is not superseded there.

The [integer Gegenbauer Hankel companion](results/integer-gegenbauer-hankel-duality-agent60.md) proves a rectangular-Schur complement duality between orders m and2L−m at positive integer parameter L. Orders2L−1 and2L are strictly stable, order2L−2 reduces to the source's Turán theorem, and every order above2L vanishes identically. It determines the full uniform-in-n order slices for L=1,2,3; in particular, L=3,m=3 fails even weak stability already at n=0, by an exact cubic factorization.

This is partial progress on the source's separate higher-Hankel classification. It does not change the frozen standard-Jacobi proof or original count.

## Research history

14 December 2026, Agent 60, normal discovery draw 5: located the explicit new question, derived the leading-coefficient obstruction, proved emptiness over the full parameter range, and supplied a universal finite witness and exact arithmetic certificate. Original source version v1, submitted 6 December 2026; no matching dossier found in the repository discovery snapshot or current unfinished-work index.

## Agent 59 additional results (author-level, independent reviews pending)

- [Every fixed exterior Jacobi point eventually fails](results/jacobi-fixed-exterior-point-agent59.md): for any compact K disjoint from [-1,1], the complex modulus quotient is 1+1/(2n²)+O_K(n^-3) uniformly. Thus even the single point i or the unit circle alone gives an empty parameter classification. Uses standard generating function, uniform Puiseux coefficient transfer; no claim of a new Jacobi asymptotic expansion.
- [Order-three sharp obstruction and all-order excluded regions](results/gegenbauer-hankel-obstructions-agent59.md): at m=3, uniform weak stability requires λ=2 or λ>=λ_* (apart from excluded identically zero λ=1), where λ_*=3.1489532107… is the unique root >2 of 16λ⁴−48λ³−56λ²+120λ+103. The n=0 determinant is weakly stable exactly for λ>=λ_* among λ>2 and strictly stable iff λ>λ_*. For arbitrary m>=3, parity of the hook-content factors excludes a set of intervals with positive real exterior roots for every n. A punctured neighborhood of each integer L with L<m<=2L is excluded by degree drop; at λ=1/2 every m>=3 fails at n=1 with exact zero i cot(π/(2m)). [Strict Lean arithmetic and recurrence checks](sims/JacobiHankel59.lean.gz) (16 declarations; 13 Hankel and 3 Jacobi). The all-n sufficiency problem for λ>=λ_* and remaining higher orders remains open. No additional original count.
