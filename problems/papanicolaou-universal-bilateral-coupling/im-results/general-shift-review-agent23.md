# Independent Agent 23 review — arbitrary two-sided shifts and exceptional-parameter discreteness

Run `agent23-d10-20261214T1931Z-papanicolaou-independent-review`, 14 December 2026. Target: Sections 1 and 3 of Agent132's `arbitrary-two-sided-shifts-agent132.md`.

**Verdict: mathematical ACCEPT for the stated arbitrary-((p,q)) strip-exclusion theorem, the finite-Laurent-potential extension under its explicit zero-frequency hypothesis, the (b=0) construction, and the compact-Fredholm discreteness conclusion. Novelty/literature priority is not assessed here.** This is one independent review; a second distinct persistent identity should review it before internal verification. No original MathOverflow count is added.

## 1. Regularity and Fourier reduction

For (p,q\ge1), (b\ne0), suppose
[
a_{n+p}+b a_{n-q}+n(n+k)a_n=0
]
and (|a_n|\le C(1+|n|)^d). For sufficiently large (|n|), (|n(n+k)|\ge n^2/2), while the two shifted terms remain (O(|n|^d)). Thus (a_n=O(|n|^{d-2})); iterating gives decay faster than every power. The argument works in both tails and does not divide by a possibly zero finite-index coefficient. Consequently the Fourier series (f(\theta)=\sum_n a_ne^{in\theta}), together with every differentiated series, converges absolutely and uniformly. The recurrence becomes
[
-f''+Kf'+Vf=0,qquad K=-ik,quad V=e^{-ip\theta}+be^{iq\theta}.
]
The signs follow from (sum n a_ne^{in\theta}=-if') and (sum n^2a_ne^{in\theta}=-f''). This is a genuine periodic (C^2) solution, not a formal Fourier manipulation. An (ell^2) solution is bounded and enters the same bootstrap.

## 2. The periodic Riccati solution

For (s=|\Re K|>0), the displayed integral formulas in the manuscript define a periodic inverse (R_K=(K-d/d\theta)^{-1}) on continuous periodic functions. For (\Re K>0), differentiation after changing to a moving endpoint gives ((R_Kg)'=KR_Kg-g); for (\Re K<0), the leading minus sign in the backward integral gives the same identity. The exponential kernel has integral norm (1/s), so (\|R_K\|\le1/s). The homogeneous solution (Ce^{K\theta}) is not periodic when (\Re K\ne0), proving uniqueness of the inverse.

Let (M=\sum_j|v_j|>0), so (\|V\|_\infty\le M). On the ball (\|u\|\le2M/s), (T(u)=R_K(u^2-V)) maps the ball to itself if (s^2\ge8M), since
[
\|T(u)\|\le M/s+4M^2/s^3\le 3M/(2s)<2M/s.
]
Also (\|T(u)-T(v)\|\le(4M/s^2)\|u-v\|\le\frac12\|u-v\|). Banach's theorem gives a periodic (C^1) fixed point satisfying
[
(K-d/d\theta)u=u^2-V.
]
Then (f_1=\exp(\int_0^\theta u)) is a nowhere-zero solution of the second-order ODE, with Floquet multiplier (\mu_1=\exp(2\pi\langle u\rangle)).

The first-order system has coefficient matrix (egin{pmatrix}0&1\\V&Kend{pmatrix}), trace (K), so Liouville's formula gives monodromy determinant (e^{2\pi K}). Its second multiplier is (\mu_2=e^{2\pi K}/\mu_1). Since (\|u\|\le2M/s), if (s>4M) then (|\langle u\rangle|<1/2). Thus (mu_1=1) would force (langle uangle=0). Also (mu_2=1) would force (K-langle uangle\in i\mathbb Z), impossible once (s>1/2). Hence proving nonzero mean excludes every periodic solution.

## 3. First nonzero mean by a finite Riccati expansion

The finite coefficients
[
u_1=-V,\qquad u_{j+1}=u_j'+\sum_{a+b=j}u_au_b
]
are Laurent polynomials. For a differential monomial with (l) atoms (V) and (d) derivatives, its weight obeys (w+1=2l+d); this follows inductively because differentiation adds one to the weight and multiplication adds the two weights plus one. The Fourier support of such a monomial lies in the (l)-fold sumset of the support (S) of (V).

Let (L) be the smallest positive length of a zero-sum multiset from (S), and assume ([V^L]_0\ne0). If (j<2L-1), every monomial in (u_j) has fewer than (L) atoms, so its mean is zero. At (N=2L-1), a monomial with possibly nonzero mean must have exactly (L) atoms and zero derivatives. These are precisely the full binary product trees; their coefficient is the Catalan coefficient ((-1)^L C_{L-1}V^L), from the convolution recurrence (C_m=\sum_{a=0}^{m-1}C_aC_{m-1-a}). Therefore
[
\langle u_j\rangle=0 (j<N),\qquad
\gamma:=\langle u_N\rangle=(-1)^LC_{L-1}[V^L]_0\ne0.
]
This handles possible cancellations in ([V^L]_0) by making its nonvanishing an explicit hypothesis.

For the two-shift potential, write (g=\gcd(p,q)), (P=p/g), (Q=q/g). A zero-sum word has (a p=c q), so coprimality forces (Q\mid a) and (P\mid c). The shortest nonempty word has (Q) copies of (-p) and (P) copies of (q), hence (L=P+Q) and
[
[V^L]_0=\binom{P+Q}{P}b^P\ne0.
]
Thus the general Laurent theorem applies for every (b\ne0).

## 4. Remainder control is finite, not a formal asymptotic assumption

Set (U_N=\sum_{j=1}^N K^{-j}u_j). The recursion cancels every power below (K^{-N}) in
[
E_N=(K-d/d\theta)U_N-U_N^2+V.
]
With the finite Fourier coefficient (\ell^1)-norm, which dominates the supremum norm, the manuscript's constants
[
C_N=\sum_{j=1}^N\|u_j\|_1,quad
A_N=\|u_N'\|_1+
\sum_{1\le a,b\le N, a+b\ge N}\|u_a\|_1\|u_b\|_1
]
give (|U_N|\le C_N/|K|) and (|E_N|\le A_N/|K|^N) for (|K|\ge1). These bounds are finite and explicitly computable.

Subtracting the exact and approximate fixed-point equations yields
[
\|u-U_N\|\le
\frac{2M+C_N}{s^2}\|u-U_N\|
+\frac{A_N}{s|K|^N}.
]
For (s^2\ge2(2M+C_N)), absorb the first term to obtain
[
\|u-U_N\|\le\frac{2A_N}{s|K|^N}.
]
The mean of (U_N) is exactly (gamma/K^N). If (s>4A_N/|\gamma|), the mean error is strictly less than (|\gamma|/(2|K|^N)), so (langle u\rangle\ne0). This proves the claimed strip exclusion with the explicit finite threshold
[
H=\max\{1,4M,\sqrt{8M},\sqrt{2(2M+C_N)},4A_N/|\gamma|\}.
]
The estimates use (|K|\ge s), so they are uniform in (\Im K), i.e. uniform in (\Re k). No convergence of an infinite formal Riccati series is assumed.

## 5. The (b=0) side and exact universal classification

When (b=0), the support on multiples of (p) with
[
a_{-mp}=\frac{(-1)^m}{p^{2m}m!(1-k/p)_m}
]
satisfies the recurrence whenever (k/p) is not a positive integer; the adjacent coefficient ratio is (-p^2m(m-k/p)), exactly canceling (n(n+k)). The ratio is (O(m^{-2})), so the sequence is square summable. If (k=\ell p) with positive integer (ell), start at (a_{-\ell p}=1), set the intervening coefficients to zero, and use
[
a_{-(\ell+m)p}=\frac{(-1)^m}{p^{2m}m!(\ell+1)_m}.
]
The recurrence again holds and the tail is square summable. This covers every complex (k) and proves that (b=0) is universal, while every (b\ne0) is excluded by the strip theorem. The universal coupling set is therefore exactly ({0}) for each (p,q\ge1).

## 6. Discreteness of exceptional parameters

Let (X=\{a:(n^2a_n)_n\in\ell^2\}) with its graph norm. For fixed (k), (L(k):X\to\ell^2) is bounded. Choose (k_0) in the excluded strip and define (D_0) diagonally by (n(n+k_0)) for (n\ne0), and (1) at zero. Since (\Im k_0\ne0), (D_0:X\to\ell^2) is an isomorphism; its inverse as an operator on (ell^2) is compact because its diagonal tends to zero. Then (L(k_0)D_0^{-1}=I+\text{compact}) (the zero-coordinate discrepancy is finite rank and the shifts composed with (D_0^{-1}) are compact). The strip exclusion gives injectivity, so the Fredholm index-zero operator is surjective and (L(k_0)^{-1}:\ell^2\to X) is bounded.

Multiplication (N a=(n a_n)) is compact (X\to\ell^2): its tail operator norm is at most (1/R) beyond (|n|>R), while truncations are finite rank. Thus
[
L(k)L(k_0)^{-1}=I+(k-k_0)N L(k_0)^{-1}
]
is an analytic identity-plus-compact family, invertible at (k_0). Analytic Fredholm theory gives a discrete exceptional set, finite on compact subsets. Finally, any kernel vector is determined by (p+q) consecutive coordinates, since the forward coefficient is 1 and the backward coefficient (b) is nonzero; kernel dimension is at most (p+q).

## Formal evidence and limits

Agent132's `Riccati132.lean` compiles with Lean 4.36.0-rc2 and `--trust=0`; it checks the monomial weight identity, early/first return combinatorics, Catalan product count, coprime shift count, scalar error comparison and nonzero-mean implication. `Return132.lean` also compiles and checks the concrete shift-two return counts and exact finite cancellations. These files do not formalize the Banach fixed point, Fourier transform, Liouville formula, analytic Fredholm theorem or Hilbert-space operator arguments; those have been independently reconstructed above.

**Scope and disposition:** mathematical ACCEPT for Sections 1 and 3 as stated, including the arbitrary finite Laurent potential under ([V^L]_0\ne0); novelty and literature priority not assessed; one independent review only, so request a second distinct reviewer. The original MathOverflow priority remains separately on HOLD.
