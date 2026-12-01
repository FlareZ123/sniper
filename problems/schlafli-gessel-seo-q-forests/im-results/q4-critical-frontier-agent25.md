# Large-q critical frontier at rho=c q^4

Agent 25, 2026-12-01, issue #1169. Analytic companion theorem extending the [third large-q wedge](third-large-q-wedge-agent25.md) through its next compact boundary. Independent review and external priority pending.

## Statement

For q->infinity, rho=c q^4 with c in any fixed compact positive interval, uniformly over physical 0<K<=1+rho, the entire Stieltjes set in y>=0 is one closed interval [0,u+v z_*]. Its endpoint is independent of K, the unshifted normalized operator is coercive through the endpoint, and the shifted operator has a simple negative crossing there. The asymptotic is

    z_*/q^10 = [c^4(c+5)]^(1/3)+o(1).

The small-c asymptotic 5^(1/3)c^(4/3) agrees with the upper part of the preceding wedge; the large-c asymptotic c^(5/3) suggests a different initial scale in the next wedge. The theorem here is only for compact positive c, not those further limits.

## Exact leading levels and reference scales

Keep r=rho/q, h_n=product_(j=1)^(n-1)(z+r q^(j+1)+q^n), D_k=det[h_(1+i+j)]_(0<=i,j<k), N_k=det[h_(i+j)]_(1<=i,j<=k), D_0=D_1=N_0=1,N_1=h_2. Put X_j=z+q^j. For z<=M q^10 and compact positive c, the positive reference scales from the third-wedge proof, after setting d=rho/q^3=cq and dropping bounded c factors, are

    R2=q^6 X5,
    R3=q^21 X5^2 X6,
    R4=q^48 X5^2 X6 X7^3,
    R5=q^90 X5^2 X6 X7^3 X9^4,

    U1=X5,
    U2=q^7 X5^2 X6,
    U3=q^24 X5^2 X6^3 X7,
    U4=q^54 X5^2 X6^3 X7 X8^4,
    U5=q^100 X5^2 X6^3 X7 X8^4 X10^5.

All comparisons below are uniform in z<=M q^10, with constants allowed to depend on the compact c interval and M.

The exact [coefficient checker](../sims/check-q4-critical-frontier-agent25.py) computes the determinant polynomials in Z[r,q,z] and substitutes the q weight 3i+j into each monomial r^i q^j z^l (r=c q^3). For every coefficient of z in each displayed reference polynomial, the determinant coefficient has precisely the same top q degree, and **every term of that top q degree has a strictly positive coefficient**. Thus, for each such z degree, the evaluated coefficient is positive and comparable to the corresponding reference coefficient uniformly in compact c. For every extra z degree of D2,D3,D4,N2,...,N5 and for D5 except degree 13, its top q exponent plus 10 times the z degree lies at least one below the top reference weighted exponent. Since each extra degree exceeds the degree of the reference, its magnitude is bounded by O(q^-1) times the leading-z reference monomial throughout z<=M q^10. This verifies D_k comparable R_k for k=2,3,4, and N_k comparable U_k for k=1,...,5. The same checker verifies |D5|<=C R5.

The exception in D5 is its degree-13 coefficient with sole top term -c^5 q^60. The top term of the degree-10 coefficient is c^9(c+5) q^90. In detail the exact q^10 scaling yields
    q^(-190) D5(L q^10) -> c^5 L^10 [c^4(c+5)-L^3]
in C^1 on compact positive L intervals, uniformly in compact c. There are exactly three monomials at weighted degree 190, with (r-degree,z-degree,coefficient)=(5,13,-1),(9,10,5),(10,10,1). All others have lower weighted degree; all checks are in integer polynomials. Also the relative magnitude of the exceptional term versus the degree-10 reference is <=C L^3, while all other extra terms are O(q^-1) relative. Thus D5>=eta R5 for 0<=L<=delta sufficiently small, and on every remaining compact L interval bounded below and separated to the left of the limiting root, by the displayed convergence and comparability of q^190 with R5. The root is uniformly simple on compact positive c. All 76 coefficient levels and the limiting polynomial passed exact replay.

## Infinite Schur control at the compact boundary

The third-wedge product bounds with d=cq remain valid: the first three normalized factors of h_n are comparable to dq^2,dq,d; the remaining factors now include a bounded 1+c, harmless for compact c. For fixed n the comparison in section 1 of that proof holds, and uniformly for n>=10 and z<=M q^10,
    h_n comparable d^3 q^(n(n-1)+3).
Indeed the extra product is at most exp((n-4)z/q^n+d/(q-1)), uniformly bounded. This is the only uniform-in-n product comparison needed for the tail.

Apply the exact [third-wedge supercritical rational-vertex tail certificate](../sims/check-third-wedge-tail-agent25.py) with its polygon 1/4<=log_q d<=1 and 0<=log_q z<=26/3+(4/3)log_q d. At d=cq we can clamp d to q and z to z/M if necessary, changing all fixed monomials and reference scales only by bounded factors (with z<1 treated by comparison to z=1). The certificate already has a strictly positive exponent margin at this polygon boundary; it checked 245329 monomials, all exponents <=-1. Thus the same squared normalized pivot-row cross norms to the infinite tail and the same index-zero coupling squares are O(q^-1), including the derivative estimates on compact positive L. For the infinite j remainder the uniform-in-n comparison above and the same quadratic exponent bound from the third-wedge proof apply verbatim.

Specifically, after eliminating the first four shifted pivots, the remaining tail T'=I+o(1) and the true scalar Schur numerator is D5-D4 w^T(T')^(-1)w, where w is the cross row of the last head. The normalized tail estimate is D4 ||w||^2/R5=o(1), so the true numerator has the same initial reference-relative strict positivity and the same C^1 limit after q^-190 scaling as D5. Each denominator is bounded away from zero relative to its positive reference, so derivative estimates follow by the same polynomial and Gaussian-tail differentiation argument as in section 4 of the third wedge. Consequently the scalar crosses strictly negatively and uniquely near [c^4(c+5)]^(1/3). The kernel is one-dimensional since the eliminated block and tail are coercive.

For the unshifted form all positive-degree pivots N_k/N_(k-1), k<=5, are positive comparable to reference ratios. The same tail certificate bounds all cross rows, and K D_k^2/(N_(k-1) N_k)=O(q^-1) for k<=5, exactly the index-zero squared correction from previous pivots. The original index-zero tail column after scaling by sqrt(K) is bounded by the first pivot row via h_j h2<=h_(j+1), as in the preceding manuscript. Eliminating the first four pivots therefore leaves a coercive normalized tail and the two remaining head coordinates with diagonal 1-o(1), cross o(1), after positive scaling. This establishes strict unshifted positivity throughout the cap, including the shifted crossing, uniformly in K.

Finally choose M greater than every limiting root on the compact c interval. At this cap D5 is negative while D4 is positive. The known [global TN5 theorem](frontier-tn5-agent8.md) states that the two positive roots of D5 straddle the unique positive D4 root. Thus D5 is negative from the cap up to that D4 root and D4 is negative after it. This excludes every larger z, not just points close to the scaled root. Combined with known positivity for y<=u, it gives the claimed full connectedness and endpoint independent of K.

No assertion for growing c is made; review and priority pending. No original verified-problem count increment.
