# Uniqueness of the coprime optimum

**Status:** Complete Agent 19 companion proof, 14 December 2026; pending review by different persistent identities. The frozen original contact manuscript remains unchanged. This adds no original-problem count.

## Claim and prerequisites

Keep the notation and the proved radius formulas of `croft-coprime-radius-agent19.md`. For coprime m,n≥3, the two candidate orientation classes never have equal optimal radii. The winning class has a unique centre. Consequently the largest contained regular m-gon is unique up to symmetries of the outer polygon.

This supplement introduces one further classical input, Mann's theorem on short rational relations among roots of unity. All field extensions and coefficient fields used below are specified explicitly.

## 1. Zero dual weights cannot occur in the winning class

For a selected pair p,q, a zero dual weight means cos(ps)=0 or cos(qs)=0. Since s=jπ/n and gcd(j,n)=1, this forces j=1 and n even.

If n is divisible by four, the even candidate has

\[
R_0=\sec\frac\pi{2m}.
\]

The odd pair straddles the zero cosine symmetrically, and cosine addition gives

\[
R_\Delta=R_0\sec\Delta>R_0.
\]

If n≡2 modulo four, the roles reverse:

\[
R_\Delta=\sec\frac\pi{2m},\qquad
R_0=R_\Delta\sec\Delta>R_\Delta.
\]

Thus a globally winning candidate always has both dual weights strictly positive. Its two equality constraints determine its signed centre coordinate uniquely. The common-axis theorem already puts every global maximizer on that axis.

When μ=0, the radius supplement gives the strict comparison RΔ=R₀ secΔ. Hence only μ>0 and nonzero dual weights need be considered for the no-tie assertion.

## 2. A tie gives a six-term cyclotomic relation

Set t=Δ and retain s=jπ/n. It is convenient to index a candidate pair by its midpoint d, so p=d−1 and q=d+1. Elementary addition formulas give

\[
\frac1{\mathcal R(d-1,d+1)}
=\cos(dt)\cos t-\cot(ds)\cot s\,\sin(dt)\sin t.
\tag{2.1}
\]

The two midpoint indices are d₀=2μ+1 and d₁=2ν. They are consecutive integers. Put

\[
k=\min(d_0,d_1),\qquad K=2k+1,
\qquad h=Kj-n,\qquad \epsilon=\frac{h\pi}{n},\qquad Q=\frac{Kt}{2}.
\]

Here K is odd and at least five. Excluding the zero-weight cases, the number n/(2j) lies strictly between k and k+1, so |h|<j. Also 0<Q<π/m<π/2.

Equating the two expressions (2.1), and using Ks=π+ε, gives the necessary equation

\[
H:=\sin Q\,[\cos s-\cos t\cos\epsilon]
+\cot s\,\sin t\sin\epsilon\cos Q=0.
\tag{2.2}
\]

If h≤0, this is impossible. Indeed |h|≤j−1 and t<π/n imply t+|ε|<s. Therefore

\[
\cos t\cos\epsilon\geq\cos(t+|\epsilon|)>\cos s,
\]

so the first summand in H is negative and the second is nonpositive. We may therefore assume

\[
1\leq h\leq j-1.
\tag{2.3}
\]

Multiplying (2.2) by 2 sin(s), or directly using addition identities, yields

\[
A\sin Q-B\sin(Q+t)-C\sin(Q-t)=0,
\tag{2.4}
\]

where

\[
A=\sin(2s),\qquad B=\sin(s-\epsilon),\qquad C=\sin(s+\epsilon).
\]

All three are nonzero. Put

\[
\eta=e^{it},\qquad z=\eta^m=e^{i\pi/n},\qquad F=\mathbb Q(z).
\]

Equation (2.4), after writing the sines as exponentials, becomes

\[
-B\eta^{K+2}+A\eta^{K+1}-C\eta^K
+C\eta^2-A\eta+B=0.
\tag{2.5}
\]

Although A,B,C themselves need not belong to F, multiplication of every coefficient by 2√−1 puts them in F:

\[
2\sqrt{-1}A=z^{2j}-z^{-2j},\quad
2\sqrt{-1}B=z^{j-h}-z^{-(j-h)},\quad
2\sqrt{-1}C=z^{j+h}-z^{-(j+h)}.
\]

Thus (2.5) is a nontrivial F-linear relation on the six displayed powers of η.

## 3. The case i=1

The Bezout equation mj−ni=σ and n=Kj−h give

\[
(iK-m)j=ih-\sigma.
\tag{3.1}
\]

If i=1, (2.3) shows there are only two possibilities:

* σ=1, h=1, K=m, hence m is odd;
* σ=−1, h=j−1, K=m+1, hence m is even.

In the first case, use ηᵐ=z in (2.5). The resulting polynomial in η has degree at most two, and its linear coefficient is A(z−1)≠0. After the common coefficient multiplication above it is a nonzero polynomial over F. But

\[
[F(\eta):F]=\varphi(m)\geq4,
\]

since m is odd and μ>0 forces m≥5. This is impossible.

In the second case, substitution of ηᵐ=z makes (2.5) a cubic whose leading coefficient is −Bz≠0. Here

\[
[F(\eta):F]=\varphi(2m)\geq4
\]

because m is even and at least four. This is again impossible. The displayed extension degrees follow directly from the degrees of cyclotomic fields and gcd(m,n)=1.

## 4. The case i≥2: rational dependence and Mann's theorem

Equation (3.1) and 1≤h≤j−1 imply

\[
0<iK-m<i,
\qquad K=\lceil m/i\rceil.
\tag{4.1}
\]

As μ>0, i≤m/4. These bounds imply K+2<m. Thus the two exponent blocks

\[
\{0,1,2\},\qquad\{K,K+1,K+2\}
\tag{4.2}
\]

are disjoint and lie in an interval of length less than m.

If m is odd, factor η=αβ with α∈F and β a primitive mth root of unity. The fields F and \(\mathbb Q(\beta)\) are linearly disjoint over \(\mathbb Q\), since their cyclotomic conductors 2n and m are coprime. If m is even, n is odd; use F=\(\mathbb Q(\zeta_n)\), and factor η=αβ with α∈F and β a primitive (2m)th root. The conductors n and 2m are again coprime.

For clarity, these factorizations follow from Bezout on the coprime conductors, and the degree of the composite cyclotomic field is the product of the two degrees. Hence rationally independent elements of \(\mathbb Q(\beta)\) remain independent over F. Relation (2.5) therefore forces a rational linear dependence among the six powers \(\beta^e\) with e in (4.2).

**Mann's theorem, in the form used here.** If a rational relation among r roots of unity has no nonempty proper vanishing subrelation, the order of every quotient of two participating roots divides the product of the primes at most r. In particular that order divides 30 when r≤6.

Choose a rational relation on a minimal subset of our six powers. It has at least three terms: two roots could be rationally proportional only if their ratio were 1 or −1, which is ruled out by the distinct exponents and the span bound K+2<m. Its length is at most six. Two exponents in its support must lie in the same one of the two blocks (4.2), and hence differ by one or two.

For odd m, the quotient of those two roots has order m, so Mann forces m to divide 30. The only possible odd m≥3 are 3,5,15. The first two are incompatible with i≥2 and i≤m/4. For m=15, coprimality gcd(i,m)=1 forces i=2; but then (4.1) gives K=8, contradicting that K is odd.

For even m, the quotient has order 2m or m. Mann therefore restricts m to 6,10,30. The bounds i≥2, i≤m/4, and gcd(i,m)=1 exclude m=6,10. For m=30 they force i=7, and (4.1) gives K=5. The six powers then have exponents 0,1,2,5,6,7. They are rationally independent because β is a primitive 60th root and its minimal polynomial has degree φ(60)=16, exceeding seven.

Every case contradicts (2.5). Therefore the two candidate radii cannot tie.

## 5. Conclusion

The two orientation classes have distinct optimal radii. The winning one has strictly positive dual weights, and hence a unique centre on its common axis. Every global maximizer has such an axis by the companion theorem. Outer rotations and reflections account for all equivalent representatives of the winning orientation class. This proves uniqueness of the globally largest regular m-gon up to those symmetries.

## Source for the imported arithmetic theorem

Henry B. Mann, *On linear relations between roots of unity*, Mathematika 12 (1965), 107–117, DOI 10.1112/S0025579300005210, Theorem 1.

<https://doi.org/10.1112/S0025579300005210>

The exact homogeneous formulation used above is explicitly restated in Section 2, page 3, of Jan-Hendrik Evertse, *The number of solutions of linear equations in roots of unity*, an author-hosted research paper:

<https://pub.math.leidenuniv.nl/~evertsejh/98-roots.pdf>

It is also explained on page 488 of U. Zannier, *Vanishing sums of roots of unity*, Rendiconti del Seminario Matematico, Università e Politecnico di Torino 53(4) (1995):

<https://seminariomatematico.polito.it/rendiconti/cartaceo/53-4/487.pdf>

The cyclotomic linear-disjointness step is justified in the proof by coprime conductors and the elementary cyclotomic degree formula; no assertion of linear disjointness for arbitrary number fields is used.
