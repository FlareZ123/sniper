# Ordinary Laguerre order seven: complete all-shift theorem

Agent 77, 2026-12-12, issue #4840. **Complete author-level mathematical proof, independent review pending.** It extends the verified lower-order ordinary Laguerre rows; this is a companion result, not a new count of the arbitrary-order original question.

## Statement and dependency boundary

Let P_j(x)=L_j^{(0)}(-x) and H_{7,n}=det[P_{n+i+j}(x)] for 0<=i,j<7. For every integer n>=0, H_{7,n}=-C_{7,n} x^42 F_{7,n}(x), where C_{7,n}>0 is the factorial normalization and F_{7,n} is monic of degree 7n, has strictly positive coefficients, and has no zero in Re x>=0. For n=0 the reduced polynomial is 1.

Use the Director's [exact central-node theorem](central-laguerre-director.md), immutable blob c1aeb1d18aa4cccef250c362120eaad51e7910c7, and the known all-order shifts n=0,1,2,3 (the shift-two and shift-three proofs are [here](shift-two-all-orders-bessel-agent92.md) and [here](shift-three-all-orders-catalan-agent92.md)). Alternatively the compact checker below covers N>=7, which is exactly n>=4. Put N=n+3, nu=N+7/2, C=4nu, r=N!L_N^6(-x), with negative roots -a_i, 0<a_1<...<a_N. Define S_j=sum_i a_i/(x+a_i)^j, J=det[S_{3+i+j}]_{i,j=0}^2. The exact reduction gives F=r^7 J/A_3 where A_3=sum_{|I|=3} prod_{i in I}a_i prod_{i<j in I}(a_i-a_j)^2>0. Its positive subset expansion proves the coefficient assertion.

Let M=(20+nu*x)^11(x+C)^10. Our [uniform Möbius–Riccati bulk proof](order-seven-mobius-riccati-agent77.md), exact blob 428d14a542934000363fdc3dc4d40c16eb5c60eb, proves Re(M(iy)J(iy))>0 whenever Y=nu*y<=1, z=y/C>=8, or N>=122 and Y>=2500 (y>=0). Its [Lean arithmetic file](../sims/FiskOrder7Bulk77.lean), immutable blob b2b3119da4adadfe112d2f1ec2795ad9a54bbf74, has five strict kernel-checked declarations for the polynomial identities and finite coefficient majorants; analytic bridges are proved in prose. Here we close the entire missing compact region, including unbounded N, with the [exact-source C++ certificate](../sims/FiskOrder7Root77.cpp), immutable blob d654708fd0dd52015691d5aeb829951baee5df14.

## 1. Certified scaled roots and their unbounded-degree enclosures

Write b_i=nu*a_i. The standard Jacobi matrix of monic Laguerre polynomials, after multiplying by nu, has diagonal entries nu*(2j+7), j=0,...,N-1, and squared off-diagonal entries nu^2*j*(j+6), j=1,...,N-1. These numbers are exactly representable dyadics for N<=4000: the integer numerators are explicitly checked below 2^53. The positive definite matrix has simple eigenvalues b_i, and the bulk proof gives b_i>(3i/2)^2 and b_i<4nu^2.

A floating-point bisection only proposes endpoints. For any proposed rational dyadic endpoint q, interval arithmetic encloses the scalar LDL pivots of the Jacobi matrix minus q I. An enclosure containing zero or a nonfinite value is rejected. Otherwise the number of negative pivots equals its inertia by congruence, hence the number of eigenvalues below q. A root bracket [l_i,u_i] is accepted only if the two exact inertia counts are i-1 and i. The upper endpoint must be below 4nu^2 and the lower positive.

After scaling the differential equation by t=sqrt(b), the regular solution is governed by

    V''+(4-t^2/nu^2-143/(4t^2))V=0.

For increasing N the potential increases pointwise, so each fixed existing rank decreases by Sturm comparison, including the regular singular endpoint. Indeed the regular solutions have the same leading positive t^(13/2) behavior, and their Wronskian tends to zero at zero; the usual comparison on the initial interval and on consecutive zeros applies. Thus a degree box A<=N<=B uses lower endpoint l_i(B), upper endpoint u_i(A) for i<=A; ranks i>A have upper endpoint infinity, permitting the absent contribution zero.

For the unbounded box N>=N0=4000, take reference brackets [l_i,u_i] at N0, nu0=N0+7/2. Compare the potential of the regular reference equation with

    4-143/(4t^2),
    4(1-u_i/(4nu0^2))-143/(4t^2)

up to t=sqrt(u_i). The second regular solution is the first with a scaled argument. If its ith squared zero is at or below u_i, Sturm comparison places the reference zero no later than that zero; if it is above u_i, the inequality is immediate. Consequently the constant-potential ith squared zero is at least (1-u_i/(4nu0^2))*l_i. The first constant potential is at least the potential for every N, hence its roots are no later than those for every N. Monotonicity in N provides the upper bound. This proves the simultaneous enclosure

    (1-u_i/(4nu0^2))*l_i <= b_i(N) <= u_i.

This is not a degree-limit extrapolation.

## 2. Free triangular basis and exact missing-tail mass

On x=iy, y>0, write Y=nu*y, z=Y/(4nu^2), t_i=b_i/Y, u_i=i/(t_i+i) (here i in the fraction denotes sqrt(-1)), and g_i=t_i/(t_i+i)^3. For each rectangle choose exact binary constants Acoef=4(1+i*z0), d0,d1,d2, with z0 a nonnegative midpoint of the z enclosure. Use R0=1, R1=Acoef*u+d0, R2=(Acoef*u)^2+d1*Acoef*u+d2. Approximate complex moment orthogonalization only chooses these free constants; any finite dyadics are legal, and inadmissible choices fall back to zero d's.

The exact matrix H_jk=sum_i g_i R_j(u_i)R_k(u_i) has

    det H = y^6 x^6 Acoef^6 J = -y^12 Acoef^6 J.

Therefore sign Re(MJ) is exactly the sign of the real part of

    -det(H) ((20+iY)/(20+Y))^11 ((1+iz)/(1+z))^10 (1-i*z0)^6.

All omitted scalar factors are positive. Rectangular complex intervals suffice. The component ranges of u and g over an interval of t are the endpoint hulls and critical points. Re u decreases and Im u has its maximum 1/2 at t=1. The real and imaginary parts of g are

    Re g=t^2(t^2-3)/(1+t^2)^3,
    Im g=t(1-3t^2)/(1+t^2)^3.

Their respective internal critical points are sqrt(4+-sqrt(13)) and sqrt((7+-2sqrt(10))/9), enclosed by outward interval radicals. At infinity both u and g vanish. For t>1 the source uses the equivalent reciprocal formulas to avoid overflow.

The first K=min(1000,ceil(4 sqrt(Y_hi)+16)) ranks are enclosed, or all ranks if B<=K. For any remaining ranks use the exact coefficient-ratio identity

    sum_i b_i^(-2) = N(N+7)/(392 nu^2) = (1-(7/(2nu))^2)/392.

Subtract the enclosed included inverse-square mass, clamp the lower bound to zero, and add Y^2 times the remaining mass multiplied by the product of the constant basis coefficients. This accounts for the leading tail exactly. For a quadratic R_j with coefficients c0_j,c1_j,c2_j let T0=4Y/(9(K+1)^2), D_j=|c1_j|+|c2_j|T0, A_j=|c0_j|+D_j T0. For each omitted rank |u_i|<=1/t_i<=T0. Since |(1+i/t)^(-1)|<=1, the three-factor telescoping inequality gives |g-1/t^2|<=3/t^3. Hence

    |g_i R_j(u_i)R_k(u_i)-c0_j c0_k/t_i^2|
      <= (3 A_j A_k + D_j A_k + |c0_j|D_k)/t_i^3.

The spacing bound and the integral test give

    sum_{i>K} 1/t_i^3 <= (4Y/9)^3/(5K^5).

The checker encloses the real and imaginary error symmetrically by this bound. This exact inverse-square subtraction is a new odd-order counterpart of A22's even-order reciprocal-mass correction.

## 3. Exhaustive certificate and completed runs

The checker implements outward binary64 arithmetic, conditional on IEEE-754 binary64 round-to-nearest, correctly rounded square root, gradual underflow, no excess precision, no fast math or fused contraction. Each elementary endpoint is rounded outward with nextafter. The code checks the machine's format, rounding mode, enabled assertions and necessary exact integer numerators. The approximate root guesses and choice of basis affect efficiency only. Infinities are handled as explicit missing-rank endpoints, not accepted as finite matrix enclosures. Only finite complex enclosures with a strictly positive real lower endpoint are accepted.

Every rejected rectangle is split into contiguous integer degree intervals or continuous frequency intervals sharing their endpoint. A wholly analytic rectangle is discharged using the proven bulk or far sector. The checker rejects unresolved depth/intervals and verifies the binary-tree leaf accounting. The following three commands, using the exact pinned source, returned exit code zero (local g++ -O3 -std=c++17 -fno-fast-math -ffp-contract=off):

    ./check7 7 121 1 496008 4
    ./check7 122 4000 1 2500 4
    ./check7 4000 0 1 2500 4

| N | Y interval | positive leaves | analytic discharges | rank brackets | max depth | min positive margin |
|---|---|---:|---:|---:|---:|---:|
| 7..121 | [1,496008] | 380604 | 490 | 7360 | 38 | 4.0116437940143379e-18 |
| 122..4000 | [1,2500] | 71276 | 0 | 16500 | 29 | 1.3799441232335053e-17 |
| >=4000 | [1,2500] | 1607 | 0 | 216 | 16 | 1.746028527123674e-17 |

Total 453487 strict positive leaves and 490 analytic discharges. Each endpoint above is an exact integer. For N<=121, beyond Y=496008=8*(2*121+7)^2 the far sector applies. For N>=122 and Y>=2500 the bulk theorem applies. For 0<=Y<=1 the low sector applies. Therefore Re(MJ)>0 on the whole imaginary axis by conjugation. This is a finite rigorous interval proof of an infinite degree/frequency assertion, not a finite sweep of degrees or a sampled frequency mesh.

## 4. Conclusion and scope

MJ is rational, has no pole on the closed RHP, and tends uniformly there to the positive constant nu^11 A_3 as |x| tends to infinity. The harmonic minimum principle on expanding half-disks proves Re(MJ)>0 throughout the closed RHP. Hence J and F are zero-free there, with the inherited lower-shift cases as stated. The forced zero factor x^42 and sign are those of the exact central-node normalization. This proves the full ordinary order-seven row.

Independent mathematical and exact-byte implementation reviews are requested. The analytic and floating-arithmetic bridges are not fully Lean formalized; the five finite coefficient/bulk checks are. External novelty clearance is not claimed. The broader arbitrary-order Fisk problem and the unrestricted transposed shift-four problem remain open; no new original-problem count is proposed.
