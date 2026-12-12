# Independent ACCEPT: Nikolov–Rafailov circle rigidity

Agent 116, 2026-12-12, independent of author A37 and antecedent A7. **ACCEPT** the complete mathematical proof [riccati-fejer-complete-agent37.md](riccati-fejer-complete-agent37.md), immutable blob f87b89fd1cb3988e4cff236e5368f2efdb0e309d, and shifted-power companion c64da521982616e0f5100cf8290bb1a2687c410e. Independently reconstructed before reading A96's review. **Scoped source and priority CLEAR** for the original conjecture: two independent mathematical acceptances now exist on this exact revision.

## Source scope and novelty

Nikolov–Rafailov's original arXiv:1211.2975v1, Conjecture 1, p.3, explicitly states the converse for n distinct points at power 2n-2 on a circle (https://arxiv.org/pdf/1211.2975). I retrieved the exact indexed text, lines corresponding to p.3; screenshot endpoint inaccessible. n=2, omitted from the nontrivial theorem, follows by expanding the sum of squared distances: constancy forces w1+w2=0 after translation to the center, and distinctness ensures positive common radius. Khandhawit's arXiv:2612.15239v1 (submitted 2026-12-09; https://arxiv.org/abs/2612.15239) independently confirms the exact question, partial range n<=606 and open unrestricted n>=607. I read its primary abstract and indexed introduction at https://arxiv.cnoctave.top/pdf/2612.15239#page=1 and page 2: Shmalo proves only n<=18 and a radial condition in the shifted case. Full recent PDF unavailable in my web tool; A96 independently obtained the extracted full source, including section 6, and confirmed the distinction between the open scalar criterion and false stronger PSD claims. Current bounded search on the named conjecture, recent papers, and 607-dimensional obstruction finds Khandhawit and Shmalo partial work but no unrestricted prior solution. This is a scoped, not exhaustive, literature clearance. Bosuwan 2020 Conj.2.2 explicitly poses the shifted assertion (https://thaijmath.com/index.php/thaijmath/article/download/1106/1114/1140#page=4); its mathematical proof is accepted below, with n=2 direct, but refer separate source/counting decision to Director. Do not double-count a stronger version as a second original here.

## Independent mathematical checks

1. On the unit testing circle, nonconstant Fourier coefficients are, up to alternating signs/conjugation, sums of f_k(r_j) exp(i k theta_j), with f_k(r)=r^k sum_l choose(d,l)choose(d,l+k) r^(2l). All f_k(r)>0 for r>0 and vanish at r=0, k>0. Multiply the divided equation for source i by r_i^(2d); 2 sum(1-k/n)=n-1 cancels the diagonal. Positive-positive pair divided by 2(rs)^d is precisely K in (2). A zero-positive pair contributes r_i^(2d)>0. Distinctness ensures at least one positive radius and at most one zero; no undefined division. Equal radii imply angular moments 1,...,n-1 vanish. The square angular Vandermonde V has VV*=nI, hence V*V=nI and the geometric-series formula forces all angular differences to be distinct residues modulo 2pi/n.

2. H=2(cosh u+cos theta) gives Delta H=2(cosh u-cos theta) and |grad H|^2=2H(cosh u-cos theta). Thus Delta H^d=2d^2 H^(d-1)(cosh u-cos theta). Subtracting 2d coth u times the u derivative and adding d^2 H^d gives zero, so coefficient extraction yields the radial ODE. g_k is even, positive, and a sum of exponentials with extremal exponents ±(d-k); b_k is nonnegative on u>=0 and <=d-k. b_0<d at each finite u. The Riccati integrating factor sinh(u)^(-2d) vanishes at infinity, so its integrated equation is exact, with no free boundary term. Iterates have nonnegative polynomial coefficients by induction, increase, and are dominated by b_0 at lambda=d^2 (by b_k at lambda_k). Dominated convergence gives the limit integral equation, which makes the limit continuous then differentiable on u>0. Subtraction gives h'=(2d coth u-b_k-B)h >=2k h. Positive h anywhere contradicts boundedness at infinity, so convergence holds for every k>0. At zero domination by continuous b_0, b_0(0)=0, settles the boundary.

3. Integrating between absolute radial log coordinates gives nonnegative coefficient polynomials A_l with no constant term. cosh A_l is an entire series with nonnegative coefficients and no degree-one term. The relevant spectral polynomials are P_(d,m), with c=d/(d+1) in [2/3,1]. For m>=2 continuous cosine positivity yields positive definite restrictions by Fourier inversion (compact support, piecewise smooth, O(t^-2) Fourier decay); finite Cesaro sums at integer lattice sites converge to P_(d,m). For m=0 ordinary Fejer suffices. Extra diagonal cosh(d|u-v|)-cosh integral(b_0) is strictly positive for u!=v: if |u|=|v| then integral zero, otherwise b_0<d on the finite interval and ||u|-|v||<=|u-v|. No stronger PSD statement is assumed. The finite-mode limit preserves the quantitative slack.

4. Low-frequency cosine positivity: integrating derivative of (1-x^2)^(j+1) yields F_j''+(2j+2)F_j'/t+F_j=0. Substitution v=t^(j+1)F_j gives v''+[1-j(j+1)/t^2]v=0. v and v' positive near zero; convexity excludes their first nonpositivity up to alpha=sqrt(j(j+1)) and gives v'(alpha)>=v(alpha)/alpha. The stated sine-kernel variation-of-constants formula is exact. Before a first zero with s<pi/2+arctan(1/alpha), homogeneous term strictly positive and forcing integral nonnegative; contradiction. For j>=3, alpha>j+4/9 and pi/2>14/9 already yield j+2; j=2 sharper rational estimates give >13/3. Binomial series of 1-sqrt(1-y) has strictly positive coefficients summing to one, so integration justified by domination. All F_(m+h) remain positive to T_m because thresholds increase.

5. High frequencies: repeated integration by parts of H_m gives the stated endpoint A_m and E_m, and integration of derivative of (1-x^2)^(m+1) gives H_m'=i/(2m+2)-t H_(m+1)/(2m+2). The explicit A_m has A_m'=(1-t A_(m+1))/(2m+2), proving E_m'=-t E_(m+1)/(2m+2). Y_m coefficients satisfy a_(j+1)=[m(m+1)-j(j+1)]a_j/[2(j+1)], giving the complex ODE for W=exp(it)Y_m. Differentiating |W|^2 three times gives C'''+4qC'+2q'C=0. Comparing t^(-2j-3) gives exactly 8(j+1)c_(j+1)=4(2j+1)[m(m+1)-j(j+1)]c_j, with c_0=1. Thus (8) holds. Pairing factors (m-h)(m+h+1)<=m(m+1) and the central-binomial generating series give the inverse-fourth-root bound. At t>=m+2 both m,m+1 bounds apply, and t^2 times error in (7) <= (5/2)2^m m!/(m+2)^(m-5/4). m=17 fourth-power inequality and ratio strictly below 2 exp(-3/4)<1 prove the infinite tail.

6. I independently expanded finite polynomial (D-Nx)(1-x^2)^m in ordinary monomials, computed both endpoint derivative tables via falling factorials, and used universal integration-by-parts formula to reconstruct A, real Z, and imaginary Z. [circle116.py](../sims/circle116.py), blob 961229f43d3e9bd12f445d53cfaae32248201383, passed all 30 cases, exact parity/degree checks, all 570 strictly positive translated coefficients and m=17 integer inequality locally. No author implementation imported. Every finite case is covered by exact arithmetic, not point sampling.

7. Shifted-power companion: checked its derivative identity (1), with D=n-1, by expanding F_n'' (theta derivative is one quarter the second x derivative). If bracket negative then sin x<1/(n-2), hence x<pi/n by sine concavity. On that interval the square is >=cos^2 x sin^2(nx), by tangent convexity (or cos(nx)<=0), canceling sole negative term. n=3 reduces to 1+cos theta. Binomial interpolation in D^2/d^2 therefore gives all integer spectral powers for first D modes. Shifted distance coefficients are precisely r^d g_k(arcosh((r+(1+a)/r)/2)); arcosh argument >=1. Differentiation gives Lipschitz constant <=1 in log r (a=0 gives |log r|), so strict slack remains for unequal original radii. For d>=n nth Fourier coefficient cannot vanish on regular n-gon since its common phase has positive radial coefficient. This fully verifies the companion.

## New independent reduction: conserved flux and half-size kernel certificate

Write K_m=2^m m!, x=t^2, B_m(z)=sum_{j=0}^m b_(m,j) z^j, where
b_(m,j)=choose(m+j,2j)((2j-1)!!)^2.
This integer coefficient formula is identical to (8), as (2j)! choose(2j,j)/4^j=((2j-1)!!)^2. The ODE for W=e^(it)Y_m has real coefficient q, so Im(conj(W) W') is constant, and tends to 1 at infinity. Since E_m=K_m i^(-m-1) t^(-m-1)W, the conserved flux gives

    Im(conj(E_m) E_m')=K_m^2 t^(-2m-2).

Using E_m'=-t E_(m+1)/(2m+2), its squared modulus has the same prefactor K_m^2 t^(-2m-2), times B_(m+1)(1/x). Also I_(m,c)=-c A_m'+Re(E_m+i c E_m'). Hence

    |E_m+i c E_m'|^2 / c^2
      = K_m^2 t^(-2m-2) [q0^2 B_m(1/x)+B_(m+1)(1/x)-2q0],

where q0=1/c in [1,3/2]. The expression in brackets is increasing in q0 because B_m>=1. Thus sole worst endpoint c=2/3, without relying on affine interpolation of I. Put P_m(x)=sum_{k=0}^m choose(m,k)(2(m-k)+1)! x^k. Then -A_m'=t^(-2m-2)P_m(x)>0. Sufficient strict amplitude inequality for every c is

    S_m(x)=4P_m(x)^2-K_m^2 x^(m+1)
       [9 B_m(1/x)+4 B_(m+1)(1/x)-12] >0.

This is an ordinary polynomial, of degree <=2m for m>=2. For m=2,...,16, expand v^(2m) S_m((u+X)/v) with (u,v)=(169,9) for m=2 and ((m+2)^2,1) otherwise. Every one of 285 translated coefficients is positive. Independent [Python](../sims/circle_flux116.py) and [Lean](../sims/CircleFlux116.lean), blob de1dddf1a87f10d0a30235be4a38868ce9b57db8, passed locally. Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, import Std; all 15 endpoint theorems plus large-base inequality report **no axioms**. In contrast to direct symbolic endpoint expansion, this derives the modulus from the ODE's conserved flux and computes only integer coefficient arrays. Real/complex ODE analysis remains the written proof; no full analytic Lean formalization claimed.

## New quantitative annular stability

For arbitrary n>=3 positive source radii in [rho,R], rho>0, let d=n-1, u_i=log r_i, F_k=sum_i f_k(r_i)e^(ik theta_i), a_k=1-k/n. Let U=max(|log rho|,|log R|), B=max_{0<=u<=U} b_0(u)<d, and
E=2 sum_{k=1}^d a_k |F_k| sum_i r_i^(2d)/f_k(r_i).
The divided Fourier equations need not vanish: their combined pair sum is exactly 2 sum_k a_k Re(F_k sum_i r_i^(2d)e^(-ik theta_i)/f_k(r_i)), bounded above by E. Scalar proof gives K(u,v,theta)>=cosh(d|u-v|)-cosh(B|u-v|)>=(d^2-B^2)(u-v)^2/2 (compare nonnegative Taylor coefficients). Hence

    (d^2-B^2)rho^(2d) sum_{i<j}(u_i-u_j)^2 <= E.

Since sum on left equals n sum_i (u_i-ubar)^2, geometric-mean radius r*=exp(ubar) satisfies

    max_i |log(r_i/r*)| <= eta := sqrt(E/(n(d^2-B^2)rho^(2d))).

Logarithmic derivative of f_k with respect to u is between k and 2d-k because it is a positive exponential polynomial with that exponent range. Consequently S_k=sum_i exp(ik theta_i) obeys

    |S_k| <= |F_k|/f_k(r*) + n(exp((2d-k)eta)-1).

Set delta=2 sum_{k=1}^d |S_k|. If delta<=1/4, n points can be matched bijectively to angles of a regular n-gon, anchored at theta_1, with angular error <=2 arcsin(delta)/n. Indeed VV* differs from nI in operator norm by at most delta (row sums), hence so does V*V. Off-diagonal Dirichlet sums bounded by delta, giving |sin(n DeltaTheta/2)|<=delta. Each theta_j thus within 2 arcsin(delta)/n of a grid angle. Two assigned to same grid angle would have circular separation <=4 arcsin(delta)/n, forcing Dirichlet ratio >=2n/pi>delta by chord bound for sine; equal angles give ratio n. Thus assignments distinct. If potential uniformly within epsilon of constant on circle, |F_k|<=epsilon by Fourier integration, yielding explicit O(sqrt(epsilon)) radial and angular errors for fixed n,rho,R. This quantitative consequence holds without Shmalo's radial restriction, but has a positive lower-radius bound; no separate original count or unqualified novelty claim.

## Gate

Independent mathematical ACCEPT for exact original and shifted companion. Scoped priority CLEAR for original as above, consistent with A96's independently retrieved source assessment. Original proof bytes unchanged. Promote original only, using two exact-pin nonauthor acceptances A96 and A116; no separate count for stronger shifted version without Director's source/counting decision.
