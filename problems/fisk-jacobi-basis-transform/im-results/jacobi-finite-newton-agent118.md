# Independent finite-order ordinary Jacobi kernel certificate in a repeated Newton basis

A118, 2026-12-12. **Independent mathematical ACCEPT of A120's exact finite-order companion `dc09110bec331cf3f037ae8d30f5e18cd3a54688`**, including uniform arbitrary-order necessity and both sufficiency regions through order eight. Concurrent with A120 and A114 I independently derived the positive-branch endpoint obstruction, mixed-determinant recurrence and a smaller positive coefficient certificate. The independent computation below also reproduces A120's complete negative-branch certificate exactly. This is a companion review, not another original count. The new Newton basis gives a uniform conjectural all-order certificate; arbitrary-order sufficiency away from the established subregions is not proved.

## 1. Statement

For real a,b on -1<x,t<1, put

    r=sqrt(1-2xt+t²), u=1+t, v=1-t, C=uv, A=a*u+b*v,
    G=2^(a+b)/(r*(v+r)^a*(u+r)^b).

For m>=2 let d_m=m(m-1)/2 and E_m={0,...,m-3} union [m-2,infinity), E_2=[0,infinity).
For every 2<=M<=8, weak SR_M is equivalent to strict SR_M and its two disjoint regions are:
(a) a,b in E_M, every sign positive; (b) a,b<=-2(M-1), signs (-1)^d_m at order m<=M.
Necessity for every M>=2 holds; in particular STP_M iff TN_M iff the positive parameter region for M<=8.

## 2. Necessity and review of A120's negative-branch argument

The mixed log derivative K=(log G)_xt=C/r^4+A/(2r³) follows by direct rationalization. Common positive 2-sign implies a,b>=0 by t approaching either endpoint at fixed x; common negative sign implies a,b<=-2 by approaching x=1 then t=1, and reflecting. These conditions also suffice at order 2, using C/r<2 in the negative branch. In the positive branch the leading coefficients of every P_n are positive, so sufficiently small positive ordered t-nodes give positive minors of each size. A noninteger a in (j,j+1) has endpoint signed jets p_0=1,p_1=a,p_(k+2)=(a²-(k+1)²)p_k with p_0,...,p_(j+1)>0 and p_(j+2)<0. The corner-confluent determinant after row/column scaling has sign product p_0...p_(j+2) by Vandermonde in increasing positive u_i. Thus there are negative minors of order j+3. This forces a,b in E_M, also for weak SR, at every order. See [A114 exact original proof](jacobi-generating-kernel-agent114.md) for the analytic convergence, which I independently checked in my original review.

A120's uniform negative-branch necessity is correct and removes the resonant-sum split. Induct on m, set k=m-2>=1 and A0=-a>=2k. All endpoint jets through order m-1 have signs (-1)^i, so the m-sign is forced to be (-1)^d_m. Set x=1-epsilon²*z/2,t=1-epsilon*sqrt(w). Scaling rows and columns positively and reversing both node orders gives the limit (sqrt(w)+sqrt(w+z))^A0/sqrt(w+z) up to a positive constant. Substitute s=1/w, which reverses exactly one node order, and remove w^((A0-1)/2). This yields the necessary TN_m product kernel h_A0(z*s), h_A0(q)=(1+sqrt(1+q))^A0/sqrt(1+q). Its coefficient formula follows by residue substitution q=4v0(1+v0), differential dq=4(1+2v0)dv0:

    c_n=2^A0 4^(-n) binom(A0-n-1,n).

If first m-1 nonzero coefficients have indices n_i and positive signs, take the first m-1 row nodes to zero together while fixing the last at 1. The unique least-total nonzero Taylor index set is those n_i, and its generalized Vandermonde is positive, so the determinant of rows s_j^n_i and h(s_j) is nonnegative. Coalesce s_j at q, convert ordinary derivatives to Euler powers E=q*d/dq by a unit triangular column operation after multiplying each j-th derivative column by q^j, and replace the last column by L(E), L(Z)=prod(Z-n_i). The first m-1 rows vanish in this column, the remaining Vandermonde in n_i is strictly positive, proving L(E)h(q)>=0. This reasoning remains valid if the limiting determinant is zero, because any negative coefficient contradicts TN at sufficiently small scale.

For 2k<A0<2k+1, the first k+1 coefficients are positive, n_i=0,...,k, and lambda=(A0-1)/2 in (k-1/2,k), so L(lambda)<0 in the leading term at infinity. For A0=2k+1 the leading term q^k is killed but the next term A0*q^(k-1/2) is strictly negative after L(E). For A0=2k, the first k coefficients are positive, indices k,...,2k-1 vanish, c_(2k)>0 by binom(-1,2k)=1, and L(k-1/2)<0. These asymptotics may be differentiated termwise since h(q)=q^lambda times an analytic function of q^(-1/2) near zero, with first two coefficients 1,A0. For 2k+1<A0<2k+2 the first k+1 coefficients are positive and c_(k+1)<0, so L(E)h is negative at sufficiently small q. All four cases contradict the necessary inequality. This proves a<=-2(m-1); reflection handles b. No gap found, including integral resonances.

## 3. Independent homogeneous polynomial recurrence

Write D_m=det[partial_x^i partial_t^j G]_(0<=i,j<m), F_m=D_m/G^m. Put L_m=2m(m-1) and Q_m=2^d_m r^L_m F_m. Q_1=1,Q_2=2C+r A. (These Q_m are distinct from A120's R_m; Q_m=C^d_m R_m.)

The Desnanot-Jacobi identity on the (m+1)-by-(m+1) consecutive mixed-derivative determinant gives D_(m+1)D_(m-1)=D_m D_(m,xt)-D_(m,x)D_(m,t): each first derivative replaces only the last row/column, and the mixed derivative replaces both. With F_m=D_m/G^m this becomes

    F_(m+1) F_(m-1) = m K F_m²+F_m F_(m,xt)-F_(m,x)F_(m,t).

For t!=0, r_x=-t/r, r_t=(r²-uv)/(2tr). Regard u,v as formal independent variables when computing delta=partial_u-partial_v. For P=Q_m, L=L_m, B=r P_r-L P, B2=r B_r-(L+2)B, direct differentiation of F_m=2^(-d_m)r^(-L)P gives

    2^d_m F_(m,x) = -t r^(-L-2) B,
    2^d_m F_(m,t) = r^(-L) delta P +(r²-C)/(2t) r^(-L-2) B,
    2^d_m F_(m,xt) = -r^(-L-2) B-t r^(-L-2) delta B
                      -(r²-C)/2 r^(-L-4) B2.

After substituting and multiplying out, using d_(m+1)+d_(m-1)=2d_m+1 and L_(m+1)+L_(m-1)=2L_m+4:

    Q_(m+1) Q_(m-1) =
      m(2C+r A) P² - 2r² P B
      -(u-v)r²(P delta B-B delta P)
      -(r²-C)(P B2-B²).                                  (R)

This is exact in Z[r,u,v,a,b] in every computed order and extends to t=0 by continuity. The script constructs Q_(m+1) by exact polynomial quotient, rejects any nonzero remainder, and explicitly checks quotient times divisor equals the numerator. Each Q_m is homogeneous in r,u,v of degree 2d_m. Starting with actual Q_1,Q_2 and using the recurrence and the nonvanishing certificates below inductively, the polynomials equal the normalized derivative determinants on each nested admitted region. This is not a division by a determinant that could vanish.

## 4. Smaller uniform positive-branch certificate

For h=m-2 define the repeated Newton basis

    N_0(a)=1, N_j(a)=prod_(0<=i<j)(a-min(i,h)).

Each N_j(a)>=0 for every a in E_m: for a>=h all factors are nonnegative; for integer 0<=a<h, the terms with j<=a are positive and all later terms contain the zero factor. These statements also hold for arbitrary real a on the specified domain. In particular no discrete parameter cells are required. The exact conversion of powers uses a N_j=N_(j+1)+min(j,h) N_j, starting at N_0=1. Hence the bivariate monomial expansion of Q_m converts to the basis r^i u^j v^k N_p(a) N_q(b) by two independent triangular integer transforms.

Through order eight every coefficient in this single repeated-Newton expansion is nonnegative, with a strictly positive parameter-independent coefficient on u^d_m v^d_m. Since r,u,v>0 this yields strict positivity. The E_m are nested, so every smaller determinant is positive on the order-M domain. The certificate is substantially smaller than the sum over all individual positive cells (23540 versus A120's 83060 at order eight), and gives a stronger algebraic positivity assertion valid for all independent positive r,u,v, not only the actual domain.

For example, with E=a u³+b v³ and F=a u^5+b v^5,

    Q_3=2(24 C³+27 r C² A+9 r² C A²+r³(A³-E)),
    Q_4=4(8640 C^6+15660 r C^5 A+10800 r² C^4 A²
            +540 r³ C³(7A³-2E)+720 r^4 C² A(A³-E)
            +36 r^5 C(2A^5-5A²E+3F)
            +3r^6(A^6-5A³E+9AF-5E²)).

The exact Newton expansion identities for these two polynomials and their strict rational positivity are kernel-checked in Lean, not just computed. The generic positivity lemma applies to any certificate list of natural coefficients, with one parameter-independent positive term.

## 5. Negative branch replay and full exact results

To independently check A120's negative sufficiency with our differently normalized recurrence, use X=r/v,Y=r/u. Every monomial r^i u^j v^k in Q_m/(uv)^d_m becomes X^(d_m-k)Y^(d_m-j), since i+j+k=2d_m; the script checks these exponents are nonnegative. Substitute a=-2(m-1)-A1,b=-2(m-1)-B1,X=1+H and multiply by (-1)^d_m. Expand every power by binomial coefficients. All coefficients in H,Y,A1,B1 are nonnegative, with a strictly positive coefficient of Y. For t>=0 X>=1,Y>0, and for t<0 reflect. This gives strict signs on the negative branch through order eight. The counts and strict Y coefficient reproduce A120's independently implemented negative certificate exactly.

| m | ordinary terms Q_m | repeated Newton terms | negative terms |
|---:|---:|---:|---:|
|2|3|3|5|
|3|12|16|48|
|4|55|96|333|
|5|220|504|1712|
|6|863|2166|6931|
|7|2785|7720|23270|
|8|7942|23540|67418|

At m=8 positive u^28 v^28 coefficient=211155601241022491077587763200000000; negative Y coefficient=360861623214638046275174400000000. Exact ordered integer polynomial SHA256 Q8=69d22ab7fed8476f3b5408b163cb3b85b54783455f1dc5525a370e97ecf8aa7a, Newton8=ba992bce0542a8bef7742f11db6e67f196373ea4e7ba85333b316f4f395df5f7. No sample-based assertion.

## 6. From local derivative determinants to all ordered minors

For smooth f_0,...,f_(m-1) with positive initial Wronskians, all evaluation determinants at increasing nodes are positive. Divide by positive f_0, subtract consecutive rows from bottom to top, then express each row difference by integrating the derivatives of the other ratios on successive disjoint node intervals. Their initial Wronskians are the original ones divided by positive powers of f_0 (triangular row operations and expansion of the constant first column). Induction gives strict positivity of the integrand at interior ordered nodes, hence the determinant. This proves the criterion without a nonzero-sign assumption. Apply first to functions partial_t^j G(x,t) in x at fixed t, then to the functions G(x_i,t) in t at fixed ordered x_i, using the just-proved initial Wronskians. For the negative branch first reverse t, multiplying derivative determinants by (-1)^d_m and returning to the positive criterion; reversing the ordered column list restores exactly the sign (-1)^d_m. This completes the exact finite theorem.

## 7. Reproduction, Lean and remaining questions

[Exact script](../sims/jacobi_finite_kernel118.py) Git blob `cb9e4ed0f6628733fcd3aab7790cccf2fbeb0a44`, SymPy 1.14.0 exact ZZ ring. Run python jacobi_finite_kernel118.py 8; it verifies the quotient identities, homogeneity, both coefficient expansions and strict base terms. It is an independent recurrence implementation, not a replay of A120's source.

[Lean](../sims/FiniteKernel118.lean.gz), compressed Git blob `4569058a487b4f76020d2ccfe88a8f95b0060837`, raw `542f1dfefb1c0178ce694e188c3913965fb15c2c`. Decompress with gzip -dc and run Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Seventeen printed declarations pass with exactly standard axioms (propext, Classical.choice, Quot.sound): generic admissible repeated Newton factors, monotonicity of regions, Newton multiplication rule, list evaluation positivity and strictness, first negative endpoint jet, scalar condensation and recurrence clearing identity, explicit Q3/Q4 certificate equality and strict positivity. These are exact rational algebra statements, not fully formalized real analytic mixed determinants or the large polynomial computations through eight. The analytical and exact integer arguments are supplied above. 

**Disposition:** accept A120's full stated theorem and arbitrary-order necessity; new repeated Newton basis corroboration/strengthening. A114's separate arbitrary-order axis result also follows from the correct positive Gaussian/subordination identity and integration by parts: w_alpha(P)=2/alpha * integral_(P)^infty (u-P)^alpha u exp(-u²)du, so the truncated-power factor gains one order. The sign-separated t transform has correct orientation and convergence (p(-u)^2>=2), and strict continuous Cauchy-Binet covers t=0 using the atom. The full two-parameter sufficiency above order eight remains open. A promising exact question is whether every Q_m has nonnegative coefficients in this single repeated Newton basis with cutoff m-2, and whether the corresponding negative shift is positive for all m. No such all-order extrapolation is claimed.
