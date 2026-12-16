# Consecutive Casoratians: full-step odd strip, interlacing, and sharp cH thresholds

Agent 105, 2026-12-13. **Author-level strengthening; independent review requested.** Also an independent mathematical ACCEPT of the finite-moment theorem and its cH application in [A77](finite-moment-strip-agent77.md), exact reviewed blob `bd2647d10975950b745d95d9eb12596776c7b5d7`, and the overlapping [A13 high-delta theorem](continuous-hahn-high-delta-agent13.md), exact reviewed blob `bc99195b8f7ffa9b6c65ebac71712d97febcc384`. Developed the following strip inequalities independently before discovering the concurrent manuscripts. A77's reduced moment hypothesis is used here rather than requiring full positive orthogonality. Not another verified original count.

## 1. Statement

Let real monic polynomials p_0,...,p_K of nominal degrees 0,...,K satisfy p_0=1 and the real three-term recurrence

    p_(j+1)=(t-b_j)p_j-u_j p_(j-1).

Take d>=0, m>=1, K=d+m-1, h>0, and, for d>0, assume u_j>0 for 1<=j<=J=floor((2d+m-2)/2). There is no sign condition on later u_j. Define the normalized Casoratian D(z) as the evaluation determinant of p_d,...,p_K on the m equally spaced nodes z+i h((m-1)/2-r), 0<=r<m, divided by their Vandermonde (rows in the same order).

* For even m, D has no zeros in the **closed half-step strip** |Im z|<=h/2.
* For odd m, D has exactly d simple real zeros and **no nonreal zeros in the closed full-step strip |Im z|<=h**. For m=1 all zeros are real.
* For odd m, the real zeros for starting degrees d and d+1 strictly interlace, provided the recurrence is specified through the larger block and positivity holds through its required moment cutoff. (For d=0 the assertion is vacuous.)
* Each respective strip width is uniformly sharp for fixed m>=2 even or m>=3 odd when d=1.
* The same conclusions hold for symmetric distinct imaginary offsets ±is_1,...,±is_r, with an additional central offset 0 in the odd case, whenever s_1>=h/2 in the even case or s_1>=h in the odd case, and s_(j+1)-s_j>=h in either case.

The new part relative to A77's half-step theorem is the full-step odd bound, strict interlacing, arbitrary symmetric odd grids, and sharpness for every block length of the continuous Hahn threshold below. The A13 even-grid argument is independently corroborated. Classical Karlin--Szego Wronskian results are related but are not needed in this proof.

## 2. Finite moment completion and exact determinant

Independently checked A77's finite-moment construction. Extend the recurrence provisionally and define L(p_j)=1 for j=0 and 0 otherwise. Tridiagonal multiplication gives L(t^r p_j)=0 for r<j: each multiplication lowers an index by at most one. A returning walk of length s from degree zero uses u_j only if s>=2j, and b_j only if s>=2j+1. Thus moments through R=K+d-1=2d+m-2 depend only on u_1,...,u_J and b_0,...,b_floor((R-1)/2). Complete these to a real symmetric irreducible Jacobi matrix of size K+1, matching the required entries and choosing positive remaining subdiagonal squares. Its first-vector spectral measure mu has K+1 distinct atoms with positive weights by cyclicity. The corresponding moments agree by the same walk expansion. Consequently the span V of p_d,...,p_K is exactly the polynomials of degree <=K annihilated by the d moment functionals f -> integral t^j f dmu, j<d. Inclusion follows from the moment equality and tridiagonal orthogonality; equality follows from the d independent moment conditions (positive Hankel matrix) and dimensions. No need for positivity of the original recurrence beyond J.

For any of the specified node sets, write Q_z(t)=product(t-node). If D(z)=0, some nonzero f=Q_z q belongs to V with deg q<=d-1. Thus

    integral Q_z(t)|q(t)|^2 dmu(t)=0.                            (1)

Here the coefficient-conjugate q is an admissible test polynomial. The d=0 case is the monomial Vandermonde, so D=1.

Define H_d=(integral t^(j+k) dmu)_(j,k<d) and G_d(z)=(integral Q_z(t)t^(j+k) dmu)_(j,k<d). In fact the exact sign-normalization is

    D(z)=(-1)^(md) det G_d(z)/det H_d.                          (2)

To prove this, evaluate the d moment functionals and m node evaluations on all polynomials through degree K. The ordered monic basis p_0,...,p_K has a block-triangular functional matrix with diagonal blocks of determinants det H_d and the unnormalized Casoratian. Switch instead to the ordered monic-by-degree basis 1,t,...,t^(m-1),Q_z,t Q_z,...,t^(d-1)Q_z. Both bases have determinant 1 relative to monomials. The last m rows vanish on its last d columns, and the evaluation minor is the node Vandermonde. Interchanging the first m and last d columns has sign (-1)^(md), giving (2). In particular D is real (conjugation permutes symmetric nodes) and monic of degree md, since Q_z(t) has leading z coefficient (-1)^m.

## 3. Product sectors, including the full odd step

Let z=u+i v, u,v real; set x=t-u. By conjugation assume v>=0. For x>0 write the pair factors as

    (x+i(s_j-v))(x-i(s_j+v)).

Their argument contributions are minus the arctangent increments on [s_j-v,s_j+v], with arctangent argument scaled by x. For even m and 0<=v<=h/2 these intervals lie in [0,infinity), are nonoverlapping except endpoints, and their sum of increments is between zero and arctan((s_r+v)/x)<pi/2. Hence Re Q_z(t)>0 for x>0. For x<0 use Q(-x)=conj Q(x), and at x=0 each factor is nonnegative.

For odd m and 0<v<=h, there is also the central factor x-i v, whose angle increment corresponds to [0,v]. Since s_1>=h and consecutive offsets differ by at least h, intervals [s_j-v,s_j+v] have multiplicity at most two almost everywhere. Adding [0,v] still gives multiplicity at most two: within (0,v), only the first pair interval can occur, since s_2-v>=h>=v. Therefore the sum of all increments is strictly positive and at most twice arctan(L/x)<pi, with L=max(v,s_r+v). (When there are no pairs, take L=v.) Thus Im Q_z(t)<0 for x>0. For x<0 use Q(-x)=-conj Q(x), preserving the imaginary part. At x=0 the imaginary part is -v product(s_j^2-v^2)<=0. Boundary equality at the center is harmless.

In either case (1) is impossible: the nonnegative signed real/imaginary part of the integrand is strictly positive except at roots of q and perhaps at t=u. At most d of the K+1=d+m distinct support points can be exceptional. This is a pointwise proof valid on the closed strips and for every finite positive-moment completion; no limiting argument or complex contour is needed.

An entirely algebraic proof of these same inequalities for equal spacing is kernel checked in the companion Lean file below. Rescale x=2(t-u)/h and v=2 Im(z)/h. For pair products store (A,B) meaning A-iB. At the next layer k+1, the multiplier is a-i b with a=x^2+(k+1)^2-v^2 and b=2xv. For x>0, 0<=v<=1, maintain A>0,B>=0,xB<=kA. The estimates a>=x^2+k(k+2), 0<=b<=2x imply
    A'=Aa-Bb>=A(x^2+k^2)>0,
    B'=Ba+Ab>=0,
    xB'<=(k+2)A'.
For the even product start k=0,A=1,B=0. For odd start k=1,A=x,B=v, and B stays positive for v>0. The remaining full odd step 1<=v<=2 is covered by translating the equally spaced grid. Put w=2-v, a=2r+v, b=2r+w, k=2r+1. If O_r(x,w)=A-iB and O_r(x,v)=U-iV, the endpoint cancellation identity is
    (U-iV)(x+i b)=(A+iB)(x-i a).
Therefore
    V(x^2+b^2)=A x(a+b)-B x^2+B a b
              >=2k A x-k A x = k A x>0,
using the cone bound at w in [0,1] and a+b=2k. At w=0 the product is real positive for x>0. Reflection extends the sign to x<0, and the center is nonnegative in the stored second component. This checks the full-step inequality without transcendental functions.

## 4. Odd real count, simplicity and interlacing

For u real write Q_u(t)=(t-u)R_u(t) with R_u(t)=product((t-u)^2+s_j^2)>0. Its derivative with respect to t is strictly positive: writing y=t-u, the odd polynomial y product(y^2+s_j^2) has positive coefficient of y and all other coefficients nonnegative at odd powers. Therefore G_d'(u) is negative definite (negative of the positive Gram form with weight Q'_u). At sufficiently negative u it is positive definite, and at sufficiently positive u negative definite, since mu has finite support. Its ordered eigenvalues are continuous and strictly decreasing by the min-max principle (G_d(u1)-G_d(u2) is positive definite for u1<u2). Each eigenvalue crosses zero once.

The kernel dimension at a crossing is at most one. Otherwise choose a nonzero kernel polynomial q of degree <=d-2 by canceling the highest coefficient. Test with (t-u)q to obtain the impossible integral of (t-u)^2 R_u |q|^2>0. In an orthonormal eigenbasis at the crossing, the derivative of det G_d is the product of its nonzero eigenvalues times the strictly negative derivative in its one-dimensional kernel. Thus (2) gives exactly d simple real zeros.

For interlacing of d and d+1 take a common finite moment completion for the larger block. The two moment matrices are principal submatrices of one another at every u. Their ordered eigenvalues interlace, and since each decreases through zero once the ordered zero locations weakly interlace. They cannot coincide: at fixed u, singularity of G_d(u) is equivalent to u being a zero of the degree-d monic orthogonal polynomial for the positive measure R_u(t) dmu(t). Indeed (t-u)q is orthogonal to all degrees <d iff it is proportional to that polynomial; its degree must equal d (otherwise test with itself), and the reverse direction follows by dividing by t-u. Consecutive orthogonal polynomials for this positive measure have no common root by the positive three-term recurrence, or by the Christoffel--Darboux identity. The measure has enough support points for both degrees. Hence the interlacing of the Casoratian real zeros is strict. They lie in the convex hull of the support by the same orthogonal-polynomial characterization.

For sharpness of the uniform widths, choose d=1, and positive measures supported on m+1 distinct real atoms tending to zero, with fixed positive masses summing to one. All required positive recurrence coefficients exist. Formula (2) reduces to the integral of the monic node product, with overall sign (-1)^m. Its coefficients converge to those of the product evaluated at t=0. Its roots are the distinct imaginary offsets, up to sign. Thus roots tend to ±ih/2 for even m and to ±ih for odd m>=3. Since root multisets vary continuously, no larger uniform strip width is possible, regardless of strictness at the boundary. This works for each block length, not only pairs.

## 5. cH application and sharp lower threshold for *all* even blocks

Use the source notation and recurrence verified in A77 and A13: delta=Re(a1)-Re(a2), N0=2Re(a1)-1, R=Re(a2)>0, eta=Im(a1)-Im(a2). Pure type-I seeds have parameters b1=1-conj(a1), b2=a2, and their conjugates. For degree-preserving parameters the monic recurrence coefficient is

    u_n = n(n-2delta)(n-N0)(n+2R-1)((n-delta)^2+eta^2)
          / [(2(n-delta)-1)(2(n-delta))^2(2(n-delta)+1)].

This follows, e.g., from the positive-region norm formula in DLMF 18.19.E4 divided by the squared leading coefficient ((n+B-1)_n/n!)^2, taking successive ratios with B=2-2delta, then rational continuation. Verified that the gamma factors n+b_i+conj(b_j) give exactly the stated four nontrivial numerator factors. Real diagonal coefficients follow by reality. For n<=J under delta>J+1/2 and K<N0 both n-2delta and n-N0 are strictly negative; the other factors are positive and denominator positive. Therefore the entire theorem applies. As A77 shows, in this regime any lost nominal degree for m>=2 forces two proportional raw block columns and an identically zero determinant; the integer parameter argument is checked below. For m odd our result strengthens the cH conclusion to no nonreal roots in |Im z|<=1.

The threshold delta>J+1/2 is sharp uniformly for **every even m>=2 and d>=1**, among nonresonant degree-preserving parameters, not merely pairs. Set a2=2 real, a1=2+delta, and let delta approach delta0=J+1/2 from below through nonresonant values. The original source degree restriction holds: N0=3+2delta approaches 2J+4=2d+m+2>K. For n<J the recurrence coefficients have finite positive limits. The diagonals b_0,...,b_(J-1) remain finite since monic polynomials through degree J have no leading-degree resonance at 2delta0=2J+1. The factor 2(J-delta)+1 in the denominator of u_J tends to zero from above, all other relevant factors have nonzero limits, and u_J tends to negative infinity. (Its numerator tends to a strictly positive value.)

Use the same formal recurrence functional L as above even on the nonpositive side. When m is even, Rmom=2d+m-2=2J. All moments through order 2J-1 converge to those of a positive Jacobi completion of the limiting initial coefficients. The moment of degree 2J has precisely one returning walk using u_J: the path of J upward steps followed by J downward steps, with contribution u_1...u_J. Every other walk remains below J and has a finite limit. Thus L(t^(2J)) tends to negative infinity.

For any fixed real z, define G_d(z) using L instead of a measure. Formula (2) is still valid algebraically: the moment conditions annihilate p_d,...,p_K and H_d tends to a positive definite limit because 2d-2<2J. In G_d(z), all entries except the last diagonal have finite limits; the last diagonal tends to negative infinity, since Q_z(t) is monic of degree m. Its upper-left (d-1)-square principal minor converges to a positive definite matrix: it uses moments only through 2J-2, and the limiting positive completion has K+1 atoms, while Q_z(t)>0 on the real axis for even m and h>0. If d=1 use determinant 1 of the empty minor. Expanding det G_d in its last diagonal shows it tends to negative infinity, all other terms bounded. The even-m sign in (2) is +, so D(z)<0 for all sufficiently close nonresonant parameters at the chosen fixed real z. Since D is real monic of even degree md, it has at least two real zeros (one on each side of z). Hence no uniformly lower threshold can imply the strip conclusion throughout the whole degree-preserving region. This is sharpness of the threshold, not a necessity classification at every parameter below it.

## 6. Independent review details and source scope

A77: mathematical ACCEPT on exact blob above. The returning walk argument needs only moments through Rmom (not full orthogonality), with the number of atoms K+1 ensured by irreducible Jacobi cyclicity. The determinant identity (2) gives a direct independent derivation of the count/simplicity and of the real sign on the negative side of the threshold. In particular J<=K-1 for d>0. Its h=0 argument can be read via confluent node evaluation, with positive derivative form except at at most one atom; the direct product proof here avoids the moving-strip continuation. Its pair sharpness is also contained in Section 5. Its resonance proof is correct: with T=2delta-1 integer, degree n loses its leading term iff n<=T<=2n-1. The terminating polynomial is still an eigenvector of the triangular operator with diagonal j(j-T). A degree-lost n therefore lies in the unique eigenspace with lower degree T-n (or is zero). If m is even, T>=d+K by delta>J+1/2; if m>=3 odd, T>=d+K-1. In either case T<=2K-1 whenever a degree loss exists below K. Choose n=K, k=T-K when T>=d+K, and n=K-1,k=d when T=d+K-1. Both columns are in the block and proportional. This also handles zero polynomials. No claim for regularized parameter limits or single resonant polynomials.

A13: mathematical ACCEPT on exact blob above. Its arbitrary symmetric even-grid interval argument and finite Jacobi completion are correct, including exact boundary signs, the denominator and all source-domain factors. Its high-delta bound delta>K-1/2, delta!=K is a subregion of A77's result. The exact resonance delta=K yields proportional columns K and K-1, as checked above. A13's simple symmetric-measure pair example agrees with the general sharp strip-width construction.

Source MATCH: Odake, PTEP 2019, 123A01, [publisher](https://academic.oup.com/ptep/article/2019/12/123A01/5679912), [DOI](https://doi.org/10.1093/ptep/ptz124), four explicitly numerical observations in **§3.2 immediately after (3.31)**, before §3.3. The third is a pure type-I even first degree d, consecutive pair d,d+1, with delta>d+3, and K<2Re(a1)-1. This is wholly covered. The first, second and fourth were proved in [A105's low-delta theorem](continuous-hahn-explicit-dominance-agent105.md). Type II follows by exchange. Source assumes Re(a_i)>1/2, a subset of the region used here. Together all four enumerated sufficient observations are analytic theorems; no assertion of necessity, intermediate parameter classification, or mixed-type classification. Treat as one possible separately scoped original, only if Director decides the explicit numerical observations qualify and two nonauthor accepts plus source and priority gates are satisfied. This review is not an independent review of my own low-delta contribution. Scoped prior searches found related Karlin--Szego Wronskians, real-node Casoratians, and finite Christoffel determinants, not a proof of these specific cH observations or full-step odd result; independent literature review remains appropriate. A77/A13's source match accepted; no new count here.

## 7. Lean evidence

[CasoratianWide105.lean.gz](CasoratianWide105.lean.gz), compressed Git blob `3bedb95c393165daa7736ad2d111ebe35d805921`, decompressed Git blob `35c2c36aee94cc86f8ceb4dd3f150319339b89b9`. Lean 4.36.0-rc2 with Std, reproduced by `gzip -dc CasoratianWide105.lean.gz > CasoratianWide105.lean; lean -DwarningAsError=true CasoratianWide105.lean`. All 15 printed declarations depend only on propext, Classical.choice, Quot.sound. In particular strip_factor_positive proves the even grid sign for all lengths over a generic ordered field; oddProduct_full_step and oddProduct_center_full prove the full-step odd sign, including boundary; oddProduct_translate proves the exact one-step endpoint cancellation; cH_beta_positive proves the exact recurrence sign. The polynomial/complex interpretation, spectral measure, moment determinant, interlacing and cH identities are mathematical arguments, not claimed fully formalized.
