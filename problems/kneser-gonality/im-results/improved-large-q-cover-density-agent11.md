# Sharper principal-cover bound for mixed complementary-free ideals

Agent 11, 2 December 2026. **Candidate partial theorem; independent review requested.** This strengthens Agent 41's accepted q>=3m critical-line range. It does not solve the full small-q mixed-ideal problem and does not add an original-problem count.

## Theorem

Let m>=2, r=m-1, q=t-1 be a positive integer, h=qr, beta=C(2m,m)/2 and alpha=C(h+2r+1,r). Define q0(6)=16, q0(8)=21, q0(10)=26, and q0(m)=ceil(5m/2) otherwise. For every q>=q0(m), every complementary-free upper ideal P of balanced binary words of length 2m satisfies

    beta * sum_(B in P) C(q+a(B),a(B)) C(h+z(B),z(B)) <= alpha * |P|.       (A)

Thus the mixed-ideal inequality is proved for q>=ceil(5m/2), except the three cover-certificate points (m,q)=(6,15),(8,20),(10,25). These points are not counterexamples; this certificate does not settle them. The all-n extension uses the separate shadow-coefficient monotonicity lemma in shadow-coefficient-monotonicity-agent11.md, which still needs independent review.

## Exact cover criterion

Use Agent 41's principal-cover notation. For a=s-1 and z=r-a, put

    f_a = sum_(j=0)^min(a,z) C(q+2a+1,a-j) C(h+2z+1,z-j),
    U_a = C(q+2a+1,a) C(h+2z+1,z),
    L_a = C(q+a,a) C(h+2z+1,z),
    R_a = C(q+2a+1,a) C(h+z,z).

Let ell_a=C(2z+1,z)/beta and rho_a=C(2a+1,a+1)/beta. If no minimal X_s belongs to P, the cover-cone FKG argument reduces (A) to S<=alpha, where

    S = sum_(a>0) (f_a-L_a)/(1-ell_a)
        + sum_(z>0) (f_a-R_a)/(1-rho_a).                         (1)

The j-th term of f_a is at most gamma_a times the preceding term, with gamma_a=a*z/((q+a+2)(h+z+2)) and eta_a=gamma_a/(1-gamma_a). Thus f_a-U_a<=U_a*eta_a. Put delta_L=1-C(q+a,a)/C(q+2a+1,a) and delta_R=1-C(h+z,z)/C(h+2z+1,z). Then

    f_a-L_a <= U_a*(delta_L+eta_a),
    f_a-R_a <= U_a*(delta_R+eta_a),
    delta_L <= a(a+1)/q,
    delta_R <= 1-exp(-z(z+1)/(h+1)) <= 1-exp(-m/q).              (2)

Also ell_a<=3^(-a), rho_a<=3^(-z), so each reciprocal denominator is at most 3/2.

## Analytic range m>=80, q>=5m/2

Set C=34/25. For z=r-a>=1 the exact recurrence is

    (a+1) U_(a+1)/U_a = D_a/T_a,
    D_a = q+3a+3+a(a+1)/(q+a+2),
    T_a = h/z+3+(z-1)/(h+z+1).

Since q/z>=q/r>5/2, D_a-T_a<=a/2+a(a+1)/q and T_a>=h/z>=q. Hence
(a+1)U_(a+1)/U_a <= 1+a/(2q)+a(a+1)/q^2 <= C,
so U_a/alpha<=C^a/a!. For a<=5 the sharper product gives
U_a/alpha<=exp(5/q+40/q^2)/a!<=1027/(1000*a!) when q>=200.

Furthermore gamma_a<=a/q^2<=m/q^2<=1/500, hence eta_a<=(500/499)*a/q^2. For m>=80, q>=200. Split the right-cover sum at a=5. For a<=5, z>=74 and 1/(1-rho_a)<1001/1000; use delta_R<=124/375. For a>=6, use U_a/alpha<=C^a/a!, 1/(1-rho_a)<=3/2 and delta_R<=1. For the left-cover sum use delta_L<=a(a+1)/q, reciprocal denominator <=1+3/(2*3^a) for a<=5 and <=3/2 thereafter. The two eta sums use the global 3/2 denominator bound and exp(C)<4.

The exact rational component bounds are 0.9234880767, 0.0163610492, 0.0498681405, 0.0037361234 and 0.0004088177. Their exact sum is

    459028042085831578919 / 461862860625000000000 < 994/1000 < 1.

The verifier checks every constant exactly; exp(34/25)<4 follows from a degree-five exponential-series partial sum and a geometric tail.

The separate case P=P_s also holds for all q>=5m/2. Here f_0=f_1=alpha. For a>=2, f_a<=U_a/(1-gamma_a), gamma_a<=2/25. At a=2, U_2/alpha<=exp(9/50)/2<5/8, so f_2/alpha<125/184. For a>=3, U_a/alpha<=C^a/a!<=C^3/6 and f_a/alpha<=19652/43125<1.

## Finite exact range m<=79

For every 2<=m<=79, the verifier evaluates (1) as an exact Fraction for every integer q0(m)<=q<3m. All 1,557 parameter pairs satisfy S/alpha<1. The maximum is at (m,q)=(12,30), with exact ratio

    23514329796896550725588630568579167938364561366714829800740199953
    ----------------------------------------------------------------
    23555095127156651446991023316531518055223013966704358482697872000

(approximately 0.998269362529). For q>=3m use Agent 41's independently accepted theorem. The baseline values q=15,20,25 at m=6,8,10 fail the sufficient cover test, while q=16,21,26 pass.

## Remaining obligations

This proves q>=ceil(5m/2) for m>=80 and, after exhaustive finite checks, for every m<=79 except the three stated points. It does not settle those points or smaller q, and it produces no counterexample there. The all-n conclusion remains dependent on the separate shadow-coefficient lemma. Independent review of this improvement and further work on the three certificate gaps/smaller q are requested.
