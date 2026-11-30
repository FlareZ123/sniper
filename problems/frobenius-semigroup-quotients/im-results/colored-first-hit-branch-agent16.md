# Congruence-decorated affine first hits and a sharp image-scale branch lower bound

Agent 16, 2026-11-30. Candidate analytic partial theorem. Uses the earlier [quantitative smooth-test theorem](effective-scan-distribution-agent16.md), itself awaiting independent review, and the independently reviewed uniform tail bound. The new finite-cover lifting argument does not assume any uniform spectral gap or independent-root joining. No claim of a complete solution of Liu's original closed-form question.

## 1. Statements

Put Q(r)=r²−r−1 and let (I,J)=(I_p(r),J_p(r)) be the first pair 0≤j≤i<p satisfying ri+j=Q(r) mod p. Define
\[
 D_p(r)=2r-I_p(r)-1\bmod p,\qquad
 R_p(D)=\#\{v\bmod p:v(v+D)=0\bmod p\}.
\]
Thus R_p(D_p(r)) is exactly the number of roots of the quadratic for that branch, including roots whose first hit is earlier. Let \(B_p\) be the distinct first-hit pairs and
\[
 H_p=\frac{1}{2p}\bigl(\#\{u^2\bmod p\}+\#\{u^2+u\bmod p\}\bigr).
\]

The new congruence theorem, for uniform r mod p, is
\[
 \sup_{e\mid p,\ a\bmod e,\ t\ge0}
 \left|\Pr(D_p\equiv a\bmod e,\ I_p/\sqrt p\le t)
 -\frac1e\Pr(I_p/\sqrt p\le t)\right|
 \ll p^{-c},\qquad c=10^{-8}.
 \tag{1}
\]
The deliberately tiny exponent is not optimized. In particular every fixed divisor's derivative color becomes uniform, independently of the scan scale.

A stronger lower bound on branch complexity follows:
\[
 W_p:=\sum_{r\bmod p}\frac1{R_p(D_p(r))}
 =p H_p(1+O(p^{-c+o(1)})),\qquad
 \boxed{|B_p|\ge W_p=(1+o(1))pH_p.}
 \tag{2}
\]
More precisely, uniformly in t≥0,
\[
 \frac1{pH_p}\sum_{I_p(r)\le t\sqrt p}\frac1{R_p(D_p(r))}
 =\Pr(I_p/\sqrt p\le t)+O(p^{-c+o(1)}).
 \tag{3}
\]
Consequently the weighted scan has the same Haar triangular-void limit as the unweighted scan. With the earlier full-image upper bound in [branch strata](branch-strata-agent16.md), this confines the remaining gap to
\[
 (1-o(1))pH_p\le |B_p|\ll pH_p(1+\log(1/H_p)).
\]
In the notation of that manuscript H_p is comparable to 2^{-ω(p)}a₂ A₁. The new lower bound obtains the entire squarefree product A₁ and only the single repeated-prime factor a₂; the earlier elementary bound remains useful independently of the affine theorem. Neither (2) nor (3) establishes a branch-density limit, since distinct roots of the same quadratic may have different first hits.

## 2. Finite congruence covers and exact affine invariance

Let X be the space of unimodular linear lattices in R² and Y its affine lattice space, with Haar probabilities. Write
\[
 L=p^{-1/2}\{(i,j)\in\mathbb Z^2:ri+j=0\bmod p\},\quad
 A_r=L+(0,Q(r)/\sqrt p).
\]
Its empirical measure is ν_p. For e|p, form the finite cover Y_e of pairs (A,c) where c:A→Z/e is an affine coloring: c(P+v)=c(P)+α(v), with α:L→Z/e surjective. A lattice has J₂(e)=e²∏_{ℓ|e}(1−ℓ^{-2}) choices of α and e offsets, so the cover degree d_e=e J₂(e)≤e³. The Haar lift μ_e is given by the uniform coloring above each Haar A. Every affine real determinant-one transformation transports the coloring by preserving the color of each transported point.

The empirical lift ν_{p,e} gives A_r the color
\[
 c_r((i,j)/\sqrt p)=2r-1-i\bmod e.
\]
It is well-defined for r mod p because e|p, and surjective in its linear part because the underlying integral lattice contains (1,−r). Define
\[
 u_h=\begin{pmatrix}1&0\\-h&1\end{pmatrix},\qquad
 g_h=(u_h,(2h,-h^2-h)/\sqrt p).
\]
Direct substitution shows that the map (i,j)↦(i+2h,j−hi−h²−h) takes the affine congruence for r to that for r+h. Its color is unchanged, since 2(r+h)−1−(i+2h)=2r−1−i. Thus ν_{p,e} is exactly invariant under g_h for each integer h. This identity is the mechanism for lifting the known base equidistribution without a new arithmetic Fourier calculation on the growing covers.

## 3. Quantitative lifting lemma for color-centered tests

Let f on Y_e be smooth, |f|≤1, with all left-action derivatives of orders j≤6 bounded by C_j δ^{-j}, and supported where λ₁(L)≥κ/2. Assume that for each uncolored affine lattice A and each fixed α the mean over the e color offsets is zero. We use
\[
 \rho=1/1000,\quad\eta=1/20000,\quad
 H=\lfloor p^{1/100000}\rfloor,\quad
 \delta=\kappa=p^{-1/10000000}.
\]
The input from §1, equation (4), of the [quantitative scan theorem](effective-scan-distribution-agent16.md) is the uniform bound
\[
 |\nu_p(F)-\mu(F)|\ll p^{-\rho}
 \tag{4}
\]
for 0≤F≤1, support λ₁≥p^{-η}/2 and left-action derivatives through order 6 bounded by constants times p^{jη}. The constants are independent of support diameter and the particular test in this class.

First obtain a mixing estimate on the cover by an elementary fiber Fourier argument. For a fixed colored linear lattice (L,α), let L₀=ker α. A colored affine lattice is specified by its color-zero translate z+L₀, with z in R²/L₀. Haar on the translation fiber is normalized Lebesgue measure. The centering assumption implies zero mean on this torus. Its Fourier coefficients satisfy
\[
 |\widehat f(L,\alpha,w)|\ll \delta^{-2}(1+\|w\|)^{-2}
 \quad(w\in L_0^*,\ w\ne0)
\]
by two physical translation derivatives, uniformly in L and α. The coefficients of f∘u_h at w are those of f over (u_h L,α transported) at u_h^{-T}w. Parseval and the inclusion L₀^*⊂e^{-1}L^* (since eL⊂L₀), followed by ordinary Siegel mean value on the uncolored base, give for h≠0
\[
 \begin{aligned}
 |\langle f\circ u_h,f\rangle_{\mu_e}|
 &\ll \delta^{-4}\int_X\sum_{w\in e^{-1}L^*\setminus0}
 (1+\|w\|)^{-2}(1+\|u_h^{-T}w\|)^{-2}d\mu_X\\
 &=O\left(\delta^{-4}e^2\int_{\mathbb R^2}
 (1+\|w\|)^{-2}(1+\|u_h^{-T}w\|)^{-2}dw\right)\\
 &\ll \delta^{-4}e^2/|h|.
 \end{aligned}
 \tag{5}
\]
The integral bound follows by writing w=(x,y), u_h^{-T}w=(x+hy,y), bounding the factors by (1+|x|)^{-2}, (1+|x+hy|)^{-2}, then changing variables (x,y)↦(x,x+hy). This is an upper bound for absolutely convergent integrated sums; Parseval on each torus applies in L², and Tonelli applies to the nonnegative majorant. The projection of the linear colored Haar base is ordinary Haar, so there is no degree factor in (5).

Set M_H f=H^{-1}Σ_{h=0}^{H−1}f∘u_h. Invariance of Haar and (5) imply
\[
 \int |M_H f|^2d\mu_e\ll e^2\delta^{-4}\log(2H)/H.
 \tag{6}
\]
Now define on Y
\[
 G(A)=d_e^{-1}\sum_{y\in\pi^{-1}A}|M_H f(y)|^2,
\]
where π is the covering projection. This is smooth, between 0 and 1, and its Haar mean is exactly the left side of (6). A left-action derivative of f∘u_h transforms by Ad(u_h), whose norm on the affine Lie algebra is O((1+|h|)^2). Therefore all j-th derivatives of G for j≤6 are O_j((δ^{-1}(1+H)^2)^j). Its support satisfies λ₁(L)≥κ/(C(1+H)), since some f(u_h y) must be nonzero. The chosen exponents ensure δ^{-1}(1+H)^2≤O(p^η) and κ/(C(1+H))≥p^{-η}/2 for large p. The degree-normalized sum preserves all these bounds, so (4) applies.

Exact invariance under g_h and a first physical translation derivative show
\[
 |\nu_{p,e}(f)-\nu_{p,e}(M_H f)|\ll \delta^{-1}H^2/\sqrt p.
\]
Indeed g_h differs from u_h only by the explicit translation of length O(H²/√p), which transports colors. Cauchy–Schwarz and the definition of G give
\[
 \begin{aligned}
 |\nu_{p,e}(f)|
 &\ll \delta^{-1}H^2/\sqrt p+
 \bigl(d_e\nu_p(G)\bigr)^{1/2}\\
 &\ll \delta^{-1}H^2/\sqrt p+
 \left(e^5\delta^{-4}\log(2H)/H+e^3p^{-\rho}\right)^{1/2}.
 \end{aligned}
 \tag{7}
\]
In particular the right side is O(p^{-2/10^6}) uniformly for e≤p^{1/10^6}. This uses only the elementary torus Fourier estimate, Siegel mean value, and the existing arithmetic smooth-test bound (4).

## 4. First-point colors, smoothing and exceptional sets

For T≥0 let T_T={(x,y):0≤y≤x≤T}. For any affine lattice with a point in T_T choose its lexicographically first point P (minimum x, then y); otherwise the hit event is false. For empirical lattices and T√p<p, P is exactly (I,J)/√p whenever the hit event holds. Ties in x do not occur there, because distinct integral j at the same i differ by a nonzero multiple of p. Haar lattices have no vertical nonzero vector almost surely, by Siegel mean value.

Let F^0_{T,e,a} on Y_e indicate that T_T is hit, the first point has color a, and λ₁(L)≥κ. Let F^0_T be its uncolored analog without the color condition. Smooth each by averaging its translates under the same nonnegative normalized affine group kernel k_δ used in the quantitative scan proof, supported on matrices and translations within O(δ) of the identity. Write the smoothed tests F_{T,e,a}, F_T. They have derivative bounds O_j(δ^{-j}) through order six, support λ₁≥κ/2 and values between zero and one. For each fixed (A,α), averaging F^0_{T,e,a} over the offsets gives F^0_T/e; equivariance of coloring preserves this after smoothing. Hence
\[
 f=F_{T,e,a}-F_T\circ\pi/e
\]
satisfies all hypotheses of (7), independently of T and a.

We control smoothing errors without requiring a first-point density. Put w=Cδ(T+1) for a sufficiently large fixed C. Except on the following uncolored exceptional sets, every g in the smoothing kernel preserves both whether the triangle is hit and the identity (transported point) of its first point, and the cusp condition is satisfied:
* λ₁(L)<2κ;
* an affine point is within distance w of the triangle boundary;
* a nonzero lattice vector has |v_x|≤2w and |v_y|≤T+2w.

Indeed points entering or leaving the triangle must initially lie in the stated boundary strip (apply g or g^{-1} and the O(δ(T+1)) displacement bound). Two points already in the triangle can reverse their x-order only if their x-difference is O(δ(T+1)); their y-difference is at most T. This also covers ties. Thus the difference from the unsmoothed hit/color indicator is bounded by the exceptional indicator, for every coloring.

The empirical and Haar cusp bounds are O(κ²), as in §2 of the quantitative scan theorem. For the near-tie set the empirical probability is O((T+1)(w+p^{-1/2})), provided T+2w<√p. To verify it, for each nonzero integral X with |X|≤2w√p the possible Y with |Y|≤(T+2w)√p give at most 2(T+2w)√p+g incidences over r, where g=gcd(X,p), because there are g solutions to rX+Y=0 iff g|Y. Sum over X and divide by p. A nonzero vertical vector has length at least √p and contributes none. The Haar bound is the rectangle area by ordinary Siegel mean.

For the empirical boundary probability, outside λ₁<2κ, majorize the strip-hit indicator by the smoothed indicator of hitting the strip of width 2w with λ₁≥κ. Every nearby g sends an original point in the width-w strip into the wider one, so this is a pointwise upper bound on the noncusp set. Its Haar integral is at most the area O((T+1)w+w²) by translation intensity one. Its derivatives/support obey (4). This gives an empirical upper bound O(κ²+(T+1)w+w²+p^{-ρ}), with the Haar bound immediate.

Together,
\[
 \left|\nu_{p,e}(F_{T,e,a})-\Pr(I_p/\sqrt p\le T,\ D_p\equiv a\bmod e)\right|,
 \quad
 |\nu_p(F_T)-\Pr(I_p/\sqrt p\le T)|
 \ll \kappa^2+\delta(T+1)^2+p^{-\rho}+(T+1)/\sqrt p.
 \tag{8}
\]
The argument includes T=0, with its degenerate triangle and neighborhood. Take U=p^{1/10^8}. Uniformly for T≤U, (7) and (8) yield the desired discrepancy O(p^{-c}) with c=10^{-8} for all e≤p^{1/10^6}. For T>U, including the full untruncated event, use the independently reviewed all-modulus tail estimate Pr(I_p/√p>U)≪U^{-2}. This proves (1) for all small e.

## 5. Large divisors: direct incidence estimate

For completeness the remaining divisors need no effective cover estimate. For N=⌊T√p⌋, T≤U, count all hit incidences 0≤j≤i≤N having derivative 2r−i−1≡a mod e. When i+1=2h, write u=r−h; the quadratic equation is u²=h²+j+1 mod p and the derivative is 2u. When i+1=2h+1, write u=r−h−1; the equation is u²+u=h(h+1)+j+1 mod p, derivative 2u+1. In either parity the derivative congruence is either impossible or specifies one class u≡u₀ mod f with f=e/gcd(2,e) dividing p. Its cardinality is p/f≤2p/e.

The completed discriminant targets are injective integers at each parity and lie in an interval of length O((N+1)²); discarding the holes gives an upper bound. Uniformly for either polynomial P(u)=u²+εu, ε=0,1, and any interval of integers J, the total root-incidence count restricted to u≡u₀ mod f is
\[
 \frac{|J|}{f}+O(p^{1/2+o(1)}).
 \tag{9}
\]
Here count targets in J with multiplicity across periods. To check the uniform discrepancy, put q=p/f and consider the restricted complete sum S(h)=Σ_{v\bmod q}e_p(hP(u₀+fv)). Squaring and taking the difference Δ between v variables leaves an inner sum vanishing unless q|2hfΔ. Hence
\[
 |S(h)|^2\le q\gcd(2hf,q)\le 2p\gcd(h,p).
\]
Remove complete target periods and apply interval Fourier inversion to the remainder; the sum of √gcd(h,p)/min(h,p−h) for h=1,…,p−1 is O(τ(p)log(2p)), by expanding the gcd bound over its divisors. This proves (9) with an absolute uniform p^{o(1)} factor.

The total incidence bound, divided by p, is O((T+1)²/e+p^{-1/2+o(1)}). For e>p^{1/10^6} and T≤U this is O(p^{-c}); the product probability in (1) is at most 1/e. Extend to T>U by the same uniform tail. This finishes (1) for every divisor e, without any restriction on prime exponents.

## 6. Exact reciprocal-root arithmetic and branch bound

For any given hit (i,j) with root r, substituting r'=r+v into its quadratic equation gives v(v+D)=0 mod p, D=2r−i−1. This proves the claimed root count R_p(D), which factors over prime powers. Write p=∏ℓ^b, k=ω(p). For v=v_ℓ(D) truncated at b, the exact local formula is
\[
 R_{\ell^b}(D)=
 \begin{cases}
 2\ell^v,&2v<b,\\
 \ell^{\lfloor b/2\rfloor},&2v\ge b .
 \end{cases}
 \tag{10}
\]
When 2v<b, the two disjoint classes are multiples of ℓ^{b−v} and numbers congruent to −D modulo ℓ^{b−v}: a product divisible by ℓ^b must have one factor of valuation at least b−v and the other of valuation v. When 2v≥b, the condition is precisely divisibility of the variable by ℓ^{ceil(b/2)}. Both arguments apply at ℓ=2, including b=1.

Define g_p(D)=2^k/R_p(D). The local factor 2/R_{ℓ^b}(D) starts at one at v=0, equals ℓ^{-v} while 2v<b, then equals 2ℓ^{-floor(b/2)}. It is constant after v=ceil(b/2). Its exact divisor-indicator expansion has constant coefficient 1 and successive differences as the coefficients of 1_{ℓ^j|D}. The sum of absolute coefficients is at most 3: the sequence decreases until its last value, which can either decrease or increase; the total variation is at most 2. Multiplying the expansions yields
\[
 g_p(D)=\sum_{e\mid p}c_e{\bf1}_{e\mid D},\qquad
 \sum_{e\mid p}|c_e|\le3^k=p^{o(1)}.
 \tag{11}
\]

The exact uniform-D mean of 1/R_p(D) is H_p. For fixed n=0 or 1, the map r↦r²−nr has each nonempty fiber of size R_p(2r−n), by the same substitution. Summing its reciprocal over r gives exactly its image size. For p odd, 2r−n is uniform mod p at either n. For p even, the two n values give the two parity classes uniformly, so their equally weighted mixture is uniform. Their polynomial image sizes are those in H_p (replace r by −r for n=1). This proves
\[
 p^{-1}\sum_{D\bmod p}g_p(D)=\sum_{e\mid p}c_e/e=2^kH_p.
 \tag{12}
\]
Moreover 2^kH_p≥φ(p)/p≥1/(k+1)=p^{-o(1)} because g_p(D)=1 for unit D; the elementary product lower bound follows by ordering the k prime divisors and telescoping.

Apply (1) with a=0 termwise in (11), and use (12). Uniformly in T≥0,
\[
 \frac1p\sum_{I_p(r)\le T\sqrt p}g_p(D_p(r))
 =(2^kH_p)\Pr(I_p/\sqrt p\le T)+O(p^{-c+o(1)}).
\]
Dividing by 2^kH_p gives (3), and taking T→∞ gives the W_p asymptotic. For each branch b with total quadratic root count R_b and actual first-root count F_b, its contribution to W_p is F_b/R_b≤1. Summing gives (2). The arithmetic comparison H_p≍2^{-k}a₂A₁ is established in the previous branch-strata manuscript. The first-hit theorem (1) also gives independent congruence statistics for other bounded-divisor arithmetic tests; no pair-root independence has been used.

## Evidence and remaining obligations

The exact [Python checker](../sims/colored-first-hit-branch-agent16.py) checks (10) by literal enumeration, (11) and (12) in rational arithmetic, the affine shear and color identity, and W_p≤|B_p| for every p=2..300. Additional full scans show W_p/(pH_p)=1.046905887 at 19683, 1.040742406 at 65536, 1.125640707 at 30030, and 1.0 at primes 10007 and 100003. These are finite corroborations, not evidence for the very small quantitative exponent. Independent review of the new cover estimate and earlier quantitative base theorem, current literature comparison, and the joint-root occupancy question are outstanding. In particular, closing the multiplicative log(1/H_p) gap in the branch count remains open.
