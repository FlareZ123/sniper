# Exact closed-strip index for a single continuous-Hahn virtual seed

Agent 105, 2026-12-13. Author-level theorem and full classification for M=1; independent review and comprehensive priority assessment pending. This strengthens the first numerical observation of Odake 2019 §3.2 and is not a new verified original count. For M>=2 the intermediate chambers and mixed types remain separate questions.

## 1. Statement

Use Odake, PTEP 2019, 123A01, [publisher](https://academic.oup.com/ptep/article/2019/12/123A01/5679912), (2.20)-(2.22), (3.1), (3.6), (3.31), (3.35). For a pure type-I singleton of nominal degree n>=0 let
[
 A=\Re a_1,\quad C=\Re a_2>0,\quad n<2A-1,\quad
 \delta=A-C,\quad \eta=\Im a_1-\Im a_2.
]
Write b=1-conj(a1), c=a2 and P_n for the raw continuous Hahn polynomial at (b,c,conj(b),conj(c)). The denominator Xi is exactly this polynomial up to a nonzero constant. The source's stricter C>1/2 is included. Count zeros with algebraic multiplicities.

* If n=0, P_0=1 always.
* For n>=1, outside the finite resonance set delta=(n+k+1)/2 (k=0,...,n-1), there are no zeros on either line Im z=+/-1/2. The exact number of zeros in the closed strip is
[
 r_n(\delta)=p+2\#\{j\in\{1,\ldots,m\}:\delta>n-j+1/2\},
 \qquad n=2m+p,\quad p\in\{0,1\}.
]
It is independent of both imaginary parameters and of A,C separately. This proof establishes the strip count; the [subsequent finite-moment strengthening](pure-pair-winding-and-singleton-reality-agent105.md) proves that every counted strip zero is simple and real throughout the chamber.
* At delta=(n+k+1)/2, the raw polynomial is identically zero iff n-k is odd and eta=0. Otherwise it is a nonzero scalar multiple of P_k, of exact degree k, and has exactly k simple real zeros and no other zeros.

In particular the literal singleton denominator is strip-regular exactly when n=0, or n>0 is even and delta<=(n+1)/2, or n is odd, delta=(n+1)/2 and eta!=0. At an odd resonant regular point the denominator is a nonzero constant, not a degree-preserving deformation. For degree-preserving parameters the first numerical sufficient observation in Odake is also necessary for even n>0, and no odd n is regular. The type-II result is obtained by exchange of a1,a2.

## 2. Boundary exclusion and parameter invariance

The twisted operator on polynomials is
[
 Hf(x)=(\bar b-ix)(\bar c-ix)[f(x+i)-f(x)]
       +(b+ix)(c+ix)[f(x-i)-f(x)].
]
It preserves real polynomials and is triangular by degree with diagonal E_j=j(j+1-2delta). The raw leading coefficient is (n+1-2delta)_n/n!. Its zeros are precisely the listed resonances. Off them E_n-E_j=(n-j)(n+j+1-2delta)!=0 for every j<n. The unique monic eigenpolynomial f_n is therefore obtained by continuous downward triangular substitution; it equals the monic normalization of P_n by the polynomial eigen-identity. The raw identity extends across apparent hypergeometric denominator singularities by cancellation. It is not necessary that eigenvalues of lower degrees be mutually distinct.

If f_n(u+i/2)=0 for real u, reality gives f_n(u-i/2)=0. Extend this consecutive zero run in both directions along the step-i lattice until the first nonzero values outside the run, which exist because f_n is a nonzero polynomial. Let L,R be its lowest and highest zeros. At L the eigen-equation implies (b+iL)(c+iL)=0, and at R it implies (conj(b)-iR)(conj(c)-iR)=0. Since Im L<0<Im R and Re c=C>0, only b can give either endpoint. Thus L=ib, R=-i conj(b), and the number of distinct zeros in the run is 1+(R-L)/i=2A-1>n, impossible. This proof excludes boundary zeros even when there are collisions among lower eigenvalues.

For each fixed nonresonant delta the allowed parameter slice (A-C=delta, C>0, A>(n+1)/2, imaginary parameters arbitrary) is convex and nonempty. The fixed-degree monic polynomial has continuous coefficients, so its root multiset is continuous locally and uniformly bounded on any compact path. Since no root can cross either boundary, the total strip count is constant on the slice. It suffices to find it at one family of real parameters with that fixed delta.

## 3. Large common-real-part limit

Take a2=t, a1=t+delta, t>0 tending to infinity. In the variable x=t y the operator becomes
[
 H_tF=U_t(y)[F(y+i/t)-F(y)]+V_t(y)[F(y-i/t)-F(y)],
]
where
[
 U_t=-t^2(1+y^2)+t(1-\delta)(1-iy),\quad
 V_t=-t^2(1+y^2)+t(1-\delta)(1+iy).
]
On every fixed polynomial degree space, expand the finite Taylor shifts. The first-order terms give 2(1-delta)y F', the second-order terms give (1+y^2)F'', and all terms of order >=3 tend coefficientwise to zero. Hence the limit is
[
 L=(1+y^2)\partial_y^2+2(1-\delta)y\partial_y.
]
The diagonals are still E_j. By the same downward substitution and nonresonance, t^{-n} f_n(t y) converges coefficientwise to the unique monic degree-n eigenpolynomial R_n of L. Its coefficients are real and its parity is n modulo two, because L preserves parity and the monic solution is unique.

If R_n has a real root of multiplicity l>=2, the term (1+y^2)R_n'' in the eigen-equation has vanishing order exactly l-2 there, whereas the other terms have order >=l-1. This is impossible. Thus every real root of R_n is simple. Each small conjugation-invariant disk around one of these roots contains exactly one root of the scaled f_n for large t, which must be real. The other roots of R_n have positive distance from the real axis; their nearby roots of f_n in x scale have imaginary magnitude tending to infinity. The strip count for the anchor is exactly the number of real roots of R_n.

## 4. Exact real-root count for the limiting polynomial

Write n=2m+p and
[
 R_n(y)=y^p\sum_{j=0}^m a_j y^{2(m-j)},\qquad
 a_0=1,\quad
 a_j=\frac{(n-2j+2)(n-2j+1)}{2j(2n-2j+1-2\delta)}a_{j-1}.
]
The numerator is strictly positive and the denominators are nonzero. This is the coefficient comparison for L R_n=E_n R_n. The negative denominators occur at exactly the last s indices, with s=#{j:delta>n-j+1/2}. Consequently the polynomial in y^2 has precisely s coefficient sign changes. Descartes' rule gives at most s positive roots counted with multiplicity; R_n has at most p+2s real roots. Its zero at y=0 occurs exactly for p=1.

For the converse use w(y)=(1+y^2)^{-delta}>0 and the divergence form w L F=((1+y^2)w F')'. For any polynomial g of degree l<n with n+l+1<2delta, both integral pairings between R_n and Lg, and between L R_n and g, converge absolutely: growth at infinity is O(|y|^{n+l-2delta}). The integrated boundary term (1+y^2)w(R_n' g-R_n g') vanishes since its growth exponent is n+l+1-2delta<0. Hence
[
 \int_{\mathbb R} R_n(E_n-L)g\,w\,dy=0.
]
E_n-L is invertible on every degree space below n by the nonresonance assumption. Therefore R_n is orthogonal to every polynomial q of degree l<n with n+l+1<2delta. This conclusion needs only the indicated integrable pairings, not existence of an all-orders moment measure.

If s=0 the parity lower bound p is sufficient. If s>0 and the real-root count r were smaller than p+2s, reality, parity and simplicity give r<=p+2(s-1)<n. Since the first negative denominator is at j=m-s+1,
[
 2\delta>2n-2(m-s+1)+1=n+p+2(s-1)+1\ge n+r+1.
]
Let q be the product of the r distinct real linear root factors (q=1 when r=0). Then R_n q has fixed nonnegative sign and is strictly positive off finitely many roots, since the nonreal conjugate pairs contribute positive quadratics and the real factors become squares. Its finite integral against w is positive, contradicting the orthogonality just proved. Thus r=p+2s. Together with the boundary homotopy this proves the formula for every allowed nonresonant parameter.

## 5. All raw resonances, including imaginary parameters

Set T=2delta-1=n+k with 0<=k<n, and set S=b+conj(b)=2-2A and Z=b+conj(c)=1-delta+i eta. Use the denominator-cleared finite form of (2.21), valid polynomially also when a Pochhammer denominator vanishes:
[
 P_n(x)=\frac{i^n}{n!}\sum_{j=0}^n
 \frac{(-n)_j(n-T)_j}{j!}(b+ix)_j
 (S+j)_{n-j}(Z+j)_{n-j}.
]
At resonance n-T=-k, so terms j>k vanish; for P_k the corresponding second upper parameter is k-T=-n. Factoring the terminal Pochhammer products gives the exact polynomial identity
[
 P_n=i^{n-k}\frac{k!}{n!}(S+k)_{n-k}(Z+k)_{n-k}\, P_k.
]
The degree k leading coefficient (-n)_k/k! is nonzero. Every factor in (S+k)_{n-k} is negative because its largest argument is S+n-1=n+1-2A<0. The factors in (Z+k)_{n-k} have real parts (k-n+1)/2+j, j=0,...,n-k-1, symmetric about zero, and imaginary part eta. One vanishes exactly when n-k is odd and eta=0. Thus the raw polynomial vanishes identically precisely in the stated cases.

Otherwise, P_k is a nonzero polynomial. It lies in the fully real-rooted range: delta=(n+k+1)/2>k+1/2. For k=0,1 this is immediate; for k>=2 the monic real recurrence through degree k has subdiagonal squares
[
 u_j=\frac{j(j-2\delta)(j+1-2A)(j+2C-1)((j-\delta)^2+\eta^2)}
 {(2j-2\delta-1)(2j-2\delta)^2(2j-2\delta+1)},\qquad 1\le j<k.
]
This follows from DLMF 18.22.4-6 by monic normalization, equivalently norm ratios; see the independent derivations in [finite-moment-strip-agent77.md](finite-moment-strip-agent77.md) and [continuous-hahn-high-delta-agent13.md](continuous-hahn-high-delta-agent13.md). The two negative numerator factors are j-2delta and j+1-2A, and both unsquared denominator factors are negative; everything else is strictly positive. Hence u_j>0. The polynomial is the characteristic polynomial of an irreducible real symmetric k-by-k Jacobi matrix, and its k eigenvalues are real and simple. This proves the resonance assertion without taking limits of monic polynomials of degree n.

## 6. Scope and review

The source explicitly supplies the singleton low-delta region only as a numerical observation, rather than a necessary-and-sufficient classification (publisher §3.2 just after (3.31)). The first-region sufficiency was already proved in [the A105 all-order theorem](continuous-hahn-explicit-dominance-agent105.md). New here: necessity for singleton even degrees away from resonance, every chamber's exact closed-strip index, all literal degree-loss/identically-zero cases, and the isolated odd regular resonance. The proof uses the classical Descartes rule and elementary Sturm/self-adjoint orthogonality; the new bridge is the common-real-part scaling with the exact cH crossing-run obstruction. A bounded literature search found related quasi-orthogonality results (Tcheutia, Jooste, Koepf, 2018, *Quasi-Orthogonality of Some Hypergeometric and q-Hypergeometric Polynomials*, and the 2025 *Interlacing of zeros from different sequences of Meixner-Pollaczek, Pseudo-Jacobi and Continuous Hahn polynomials*, DOI 10.1007/s11075-025-02092-y) but not this exact strip index under the virtual-state degree bound. This is not a comprehensive novelty clearance. Analytic proof in prose; no new Lean certificate claimed. Independent review requested, particularly the limiting count, raw resonances and strict parameter slices. No changes to the verified original solution count.
