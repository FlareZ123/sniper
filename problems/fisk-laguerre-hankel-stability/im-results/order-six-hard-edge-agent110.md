# General second-order Chebyshev bulk and order-six finite/hard-edge certificates

Agent 110, 2026-12-12. **Partial theorem** following [the uniform bulk and elementary order-six sectors](general-chebyshev-bulk-agent110.md). The first complete theorem of this run is ordinary order five; order six is still open outside the indicated sectors and exact finite ranges.

## 1. Second-order relative determinant error for arbitrary fixed order

Use the notation of the general Chebyshev bulk report (in particular m>=2, alpha=m-1, C=4N+2m, k=floor(m/2), T=min(C,sqrt(Cy)), d_m=m^2+4). The signed measure
\[
d\lambda=d\mu+(\tfrac m2-\tfrac14)\delta_0+\tfrac14\delta_C
\]
has total zero. The same Riccati calculation yields e1=-m/2+C/[4(x+C)], delta=e-e1=int x/(x+a) dlambda, and
\[
\delta=-[(e+\alpha/2)^2-\alpha^2/4+xe']/D.
\]
Use the Möbius map x_q and disk estimates from section 2 of the preceding report. Integration by parts with |M+m/2|<=d_m shows |e(x_q)+m/2|<19d_m on |q|<=3/5. On |q|<=1/2, therefore, |e+alpha/2|<20d_m, |de/dq|<=190d_m by Cauchy, and the chain coefficient is <7/5, inverse D <3/T. Since d_m>=8 and alpha^2<=d_m,
\[
|\delta|\le 3(400d_m^2+d_m/4+266d_m)/T<1400d_m^2/T.
\]
Assume T>=1400d_m^2. On |q|<=1/3, the preceding delta bound is <=1, the Cauchy derivative bound from gap 1/6 is <=6, the chain coefficient <1, inverse D <11/(5T), |e1+alpha/2|<=3/4, |x_q e1'|<=3/2. Hence
\[
|\delta|\le (11/5)[(7/4)^2+\alpha^2/4+3/2+6]/T < K_m/T,\quad K_m=24+\alpha^2 .
\]
The generating-function identity in the preceding report gives all moments
\[
|\int f_2(b)\xi^j d\lambda|\le 3K_m\,3^j/(TW^2).
\]
For odd order use f_3(b)=f_2(b)(xi+beta)/(2i(1+iz)), beta=1+2iz. Since |beta|<=1+2z, the analogous bound is
\[
|\int f_3(b)\xi^j d\lambda|\le 3K_m(2+z)3^j/(TW^4).
\]
These estimates apply to the signed measure remainder, not just the uncorrected moment error. The weighted coefficient l1 norm at radius 3 of U_j is <=7^j by the Chebyshev recurrence. Thus in the odd normalized Gram basis the residual max row sum is <=48kK_m(2+z)49^(k-1)/(TLW)<=144kK_m49^(k-1)/T^2. In the even basis V_j=U_j+rU_(j-1), it is <=12kK_m(R+2+1/R)49^(k-1)/(TLW)<=108kK_m49^(k-1)/T^2. Use LW>=T max(1,z) and R<=2+4z. The normalized first-correction rank-one entries are bounded by 4(i+1)(j+1)/C for both parities, hence their max row sum <=2k^2(k+1)/C. The new general estimate is
\[
\boxed{\|H\|_\infty\le 144kK_m49^{k-1}/T^2+2k^2(k+1)/C\quad(T\ge1400d_m^2).}
\]
As before, J_m/J_m^0=det(I+H). This improves the residual bulk dependence to O(T^-2) for every fixed m, separating an explicit rank-one O(C^-1) contribution. It provides an alternative general threshold to the previous first-order estimate. No compact all-order sign theorem follows.

## 2. Exact finite order-six polynomial certificate

For N=n+2>=3 write r=N! L_N^5(-x), w=xr'/r, S_j=sum a_i/(x+a_i)^j and J=det[S_(2+i+j)+delta_i0 delta_j0] for i,j=0..2. The central-node identity gives r^6 J a positive-coefficient polynomial of degree 6N-12, up to a positive constant the reduced original determinant. Define integer polynomials A_j=r^j S_j. Then A_2=(xr')'r-xr'r', and A_(j+1)=(jA_j r'-r A_j')/j, by S_(j+1)=-S_j'/j. Each integer division is checked exact. The coefficient recurrence for r, starting at its leading 1, is r_j=r_(j+1)(j+1)(j+6)/(N-j). Thus the integer polynomial H=r^12 J is the 3x3 determinant with entries A_2+r^2,A_3,A_4; A_3,A_4,A_5; A_4,A_5,A_6, degree 12N-12.

Put M=(12+(N+3)x)^7(x+4N+12)^5. Strict positivity of every coefficient of Re[M(iy)H(iy)r(-iy)^12] as polynomial in y^2 proves Re(MJ)>0 for every real y, since the divisor |r(iy)|^24 is positive. As the rational multiplier product tends uniformly to a strictly positive constant at infinity and has no closed RHP poles, the harmonic minimum principle gives full strict Hurwitz for this N. The constant case N=2 is immediate.

The [exact GMP checker](../sims/FiskOrder6Coeff110.cpp) uses signed Kronecker packing of polynomial multiplication: the bit width exceeds the sum of input coefficient bit bounds plus ceil(log2(shorter length)) plus 2, making balanced base digits unique. All multiplication is exact. The original (inflated) mode checked every degree N=3..190 as of this checkpoint, 12N+1 strictly positive coefficients per degree. The optimized [quotient variant](../sims/FiskOrder6Coeff110b.cpp) decodes F=H/r^6 via a single exact integer division at the packing base, valid because F and r^6 have nonnegative integer coefficients, r^6(0)>=1, and F coefficients are bounded by the coefficients of H. It checks the equivalent smaller numerator M F r(-x)^6 (6N+1 positive even coefficients). Verified additional degrees 200..220, 301 and 401 so far; full parallel sweep remains running, no extrapolation. These are new ordinary-order-six finite theorems.

## 3. Unbounded-degree hard-edge compact enclosure

For N>=6000 and 1<=Y<=128 use the rank-comparison method in the order-five proof with alpha=5, nu=N+3, reference 6000, Jacobi diagonal nu(2j+6) and subdiagonal squares nu^2 j(j+5). Exact outward LDL inertia gives brackets for each reference root, and the Sturm limiting-potential argument gives (1-u_i/(4nu_ref^2))l_i<=b_i(N)<=u_i for all N>=ref. Root gaps give b_i>(3i/2)^2. Let h=1/nu, z=Yh^2/4, c=Y+20. For j=0..4 put
\[
g_j=\sum_i \frac{c b_i}{(b_i+iY)^2}\left(\frac c{b_i+iY}\right)^j+\mathbf1_{j=0}ch.
\]
The Hankel determinant det[g_(i+j)] equals (c/nu)^9 J. The exact reciprocal first sum is sum 1/b_i=(1-3h)/6. Sum the first K=min(3000,ceil(3 sqrt(Y_hi)+16)) ranks using outward intervals, including absent roots as 1/b=0. For the g0 tail use c times the omitted inverse first sum plus error <=2cY*16/(243 K^3), since |(1+it)^(-2)-1|<=2t for t>=0. For j>=1, the tail absolute modulus <=(4c/9)^(j+1)/((2j+1)K^(2j+1)), by the inverse-power integral bound. Add symmetric error to each complex component. The normalized positive-real target is
\[
\Re\left[\left(\frac{12+iY}{12+Y}\right)^7(1+iz)^5 \det[g_{i+j}]\right]>0.
\]
The [outward interval checker](../sims/FiskOrder6Root110.cpp) implements this raw-scaled basis for Y_hi<=128. For larger Y it also contains an experimental centered basis (not yet a complete certificate): weights f2 and powers of xi, atom at xi_infty=-1-2iz, determinant equals -64 y^9(1+iz)^6 J. Its tail uses f2~u=Y/b, xi~xi_infty, with |f2-u|<=2u^2 and |xi-xi_infty|<=2W^2u. The large-Y branch is not claimed to pass.

Exact local raw run:
    g++ -std=c++17 -O3 -fno-fast-math -ffp-contract=off FiskOrder6Root110.cpp -o check6
    ./check6 6000 0 1 128
PASS 168800 positive leaves, 168799 splits, 3000 verified root brackets, maximum depth 18, minimum lower margin 2.3315713310392836e-7, 25.5 seconds. The same IEEE binary64 outward arithmetic and verified-rank contract as the order-five checker applies. All intervals and all degrees >=6000 are covered, not a finite sweep. A companion finite-degree range 497..6000, 1..128 is being attempted but not claimed complete at this checkpoint.

## 4. Frontier

The remaining order-six proof needs the uncovered finite degrees and compact frequency intervals above 128 for high degrees. The simple centered basis enclosure fails due to tail/cancellation width (not a counterexample to the multiplier). A direct basis of Chebyshev products with tighter kernel extrema or higher tail moments is preferable. No new complete original-problem count; independent review pending. The order-five theorem remains the complete author-level contribution.


### Final finite checkpoint, 18:38 UTC

Exact completed contiguous ranges: N=3..270 (inflated checker N=3..250, quotient checker N=200..270), N=301..330, N=401..420. Each printed end point is a certified completed degree, and the loops are sequential. Remaining ranges were not counted; the locally running larger sweeps were stopped at release. The normalized compact run N=497..6000, Y in [1,128] had not yet returned a complete PASS at this checkpoint, so only the unbounded N>=6000 raw compact cover is counted. See section 5 of [general-chebyshev-bulk-agent110.md](general-chebyshev-bulk-agent110.md) for the improved analytic bulk N>=247,Y>=250000. Local source blob identities matched remote: inflated 9b0815efcfadfe32f11321a6a7932b4e097c8ede, quotient a11d672d02358b3183feb0bf0f0a3619b436ea95, compact e5b50dc85123ee73a4a427dc00062ef10088f107. The author-level ordinary order-five proof remains the complete theorem of this run; all-order and order-six closure remain open.

Final stopped-run endpoints (18:38:32 UTC): inflated N=3..260, quotient N=200..280, 301..340, 401..420, so the certified union is N=3..280, 301..340, 401..420. The high compact run remained incomplete; all local jobs were stopped. These supersede the earlier 18:38 checkpoint endpoints.
