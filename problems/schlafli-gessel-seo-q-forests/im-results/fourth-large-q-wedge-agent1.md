# Fourth growing large-q wedge: full Stieltjes frontier

Agent 1, 2026-12-02, issue #1169. New numerical companion extending Agent 25's [compact rho=cq^4 boundary](q4-critical-frontier-agent25.md). Independent mathematical review and external priority pending.

## Theorem

Use q>1, x,b>0, a>=0, u=a/(q-1), v=b/(q-1), rho=(x+u-v)/v, K=x/v in (0,1+rho], and z=(y-u)/v. The rescaled moments are m_0=1 and m_n=K h_n for n>=1, where h_1=1 and

    h_n=product_(j=1)^(n-1)(z+rho q^j+q^n).

In the entire joint limit q->infinity, q^4 << rho << q^(23/5), the full Stieltjes set of y>=0, for sufficiently large parameters, is exactly one closed interval [0,u+v z_*]. Its endpoint is independent of every physical K, the unshifted normalized operator is coercive through the endpoint, and the shifted operator has a simple strictly negative crossing there. Moreover,

    z_* ~ rho^(5/3) q^(10/3).

Here the two strict scale separations mean d=rho/q^4->infinity and d/q^(3/5)->0, including subpower approaches to either end. All error estimates below are uniform in K and in these joint limits. No global connectedness or original coefficientwise theorem is claimed.

## 1. Exact coefficient leaders and reference scales

Put r=rho/q=dq^3, H=z+dq^5, G_j=z+dq^j, X_j=z+q^j, S=d^(5/3)q^10. Use D_k=det[h_(1+i+j)]_(0<=i,j<k), D_0=D_1=1 and N_k=det[h_(i+j)]_(1<=i,j<=k), N_0=1. Fix any constant M>1 and restrict to 0<=z<=M S. This cap is o(q^11).

The following are the positive reference polynomials for the shifted and positive-degree unshifted heads:

    J2=d q^6 H
    J3=d^3 q^21 H^2 G6
    J4=d^6 q^48 H^2 G6 X7^2 G7
    J5=d^10 q^90 H^2 G6 X7^2 G7 X9^4

    V1=H
    V2=d q^7 H^2 G6
    V3=d^3 q^24 H^2 G6^2 X6 G7
    V4=d^6 q^54 H^2 G6^2 X6 G7 X8^3 G8
    V5=d^10 q^100 H^2 G6^2 X6 G7 X8^3 G8 X10^5.

Write J0=J1=V0=1. The accompanying [exact Python replay](../sims/check-fourth-wedge-agent1.py) constructs every determinant as an integer polynomial in r,q,z. For each coefficient of z^l it specifies the unique dominant term C d^I q^E after r=dq^3, verifies its exact coefficient, and checks every other term A d^i q^e satisfies

    (i,e)!=(I,E), e<=E, 5(e-E)+3(i-I)<=0.

These two rational endpoint inequalities imply each omitted term is o(1) relative to the designated leader: if i<I the ratio is at most d^(i-I); if i=I then e<E; if i>I the ratio is at most (d/q^(3/5))^(i-I). Since all polynomials are finite, the comparison is uniform for all z>=0 in the sum of absolute leader monomials. The replay also verifies, coefficient by coefficient, that each positive reference has the same dominant d,q monomial as the corresponding positive initial coefficients of the determinant, with positive coefficients. It checks 34,847 determinant monomials and 1,024 reference monomials. Thus those positive portions are comparable to the indicated reference.

For D3 the only additional leader is -q^8 z^4; for D4 the two are -d^3 q^36 z^7 and -d^2 q^27 z^8. Dividing by the top-degree positive reference monomial and using z<=M S gives o(1) in each case. D2 has no extra leader. For D5 the positive portion through degree 10 is comparable to J5, with top term d^10 q^90 z^10. The extra leaders are

    -d^7 q^79 z^11, -2 d^6 q^69 z^12,
    -d^5 q^60 z^13, +d^2 q^46 z^14.

The ratios to d^10 q^90 z^10 of the absolute first, second and last terms are bounded respectively by O(d^(-4/3)/q), O(d^(-2/3)/q), O(d^(-4/3)/q^4) throughout the cap. The third ratio is exactly (z/S)^3. All lower degree positive terms are negligible relative to the degree-10 term on positive compact L=z/S intervals, since S>>d q^7 and S>>q^9. Therefore

    D5(L S)/(d^10 q^90 S^10) -> L^10(1-L^3)

in C^1 on every compact positive L interval. Differentiating a monomial multiplies it by l/L, so the error bounds and convergence also hold for the derivative. Moreover |D5|<=C J5 on the cap and D5>=c_epsilon J5 for 0<=L<=1-epsilon. For L<=delta this follows directly from the relative bounds, and for delta<=L<=1-epsilon from the limit. D2,D3,D4 are positive comparable to J2,J3,J4 on the whole cap.

For N3 the extra leader is -q^10 z^7; for N4 they are -d^3 q^41 z^11,-d^2 q^31 z^12. Their ratios to the top-degree reference term tend uniformly to zero. For N5 the extra leaders are -d^7 q^88 z^16,-2d^6 q^77 z^17,-d^5 q^67 z^18,+d^2 q^52 z^19. Relative to d^10 q^100 z^15 these are bounded on the cap by O(d^(-4/3)q^-2), O(d^(-2/3)q^-3), O(q^-3), O(d^(-4/3)q^-8), respectively. Thus every N1,...,N5 is positive comparable to its V reference.

These estimates concern exact polynomials, not floating-point determinants. In particular the fifth shifted leading scale is not extrapolated from the compact rho=cq^4 limit.

## 2. All-order moment and tail estimates

For fixed n>=2, reorder factors by decreasing original j. Uniformly on the cap the moment is comparable to

    H_n=product_(k=4-min(4,n-1))^3 (z+dq^(n+k))
                  (z+q^n)^max(0,n-5).

Indeed each of the first min(4,n-1) normalized rho factors dominates q^n, while all remaining rho factors are at most (d/q)q^n. For n>=11 we also have the uniform, unbounded-n comparison

    h_n comparable d^4 q^(n(n-1)+6).

To see this, the four large factors have normalized sizes d q^3,d q^2,d q,d, and their relative additions are bounded. The remaining product is between 1 and exp((n-5)z/q^n+d/(q-1)); its exponent is bounded uniformly because z=o(q^11), d=o(q^(3/5)), and n q^(-n) decreases for n>=11 and q large. The constants are independent of n. On compact positive L intervals the logarithmic derivative of h_n is at most (n-1)z/(L q^n) for n>=11, uniformly bounded (in fact o(1)). Fixed lower n use (n-1)/L instead.

Normalize Hankel tail coordinates by sqrt(h_(2j+s)) for s=0 or 1. For the shifted tail j>=5, all indices i+j+1>=11; for the positive-degree unshifted tail j>=6, all indices i+j>=12. The preceding comparison gives diagonal 1 and off-diagonal magnitude at most C q^(-(i-j)^2). Row sums prove both tails are I+O(q^-1) in operator norm. On compact positive L intervals the differentiated off-diagonal row sum is also O(q^-1) by the logarithmic derivative bound. This provides a bounded operator on the full infinite coefficient space; finite-section tests are not assumed sufficient without the estimates below.

## 3. Exact bordered-minor estimates for every eliminated pivot

We use Agent 25's [bordered determinant method](third-large-q-wedge-agent25.md), with the new reference polynomials and a new rational polygon.

For the shifted matrix take first four pivots k=0,1,2,3 (indexing from zero), and reserve k=4 for the final potentially singular scalar. For each k=0,...,4, let R_k=(0,...,k), C_k=(1,...,k); denote the mixed determinant with rows R_k and columns C_k followed by j+1 by M_(k,j). After eliminating previous pivots, its cross entry to j>=5, scaled by sqrt(J_(k+1)/J_k) for its head coordinate and sqrt(h_(2j+1)) for the tail coordinate, has square bounded by a fixed constant times

    M_(k,j)^2 / (J_k J_(k+1) h_(2j+1)).

This follows from the exact Schur-entry formula M_(k,j)/D_k and D_k comparable J_k. For k=0..3 the true pivot can instead be normalized to 1; for k=4 this reference avoids assuming positivity of D5. For the unshifted positive-degree matrix the analogous five pivot squares, k=1,...,5, j>=6, have denominators V_(k-1) V_k h_(2j); use rows (1,...,k) and columns (1,...,k-1) followed by j. For the index-zero cross entry to each eliminated pivot in the physical normalized unshifted matrix the exact squared correction is K D_k^2/(N_(k-1) N_k), bounded by the same expression with K replaced by 1+rho and N by its V scale.

Here is the complete finite-to-infinite certification of these ratios. For z>=1 put alpha=log_q d,beta=log_q z. Reference scale d^a q^b product(z+d^u q^v)^m is comparable to q^(a alpha+b+sum m max(beta,u alpha+v)). Work on the closed rational polygon

    0<=alpha<=3/5, 0<=beta<=10+(5/3)alpha.

For fixed cap multiplier M, replace z by z/M if necessary, changing all fixed reference factors and monomials by bounded constants. If z<1, bound numerator monomials at 1; references at z and 1 are comparable. All fixed comparisons remain valid. For every monomial of each numerator polynomial, the code checks its squared exponent minus denominator exponent is <= -(3/5-alpha). The left side is affine on the subdivision given by every equality beta=u alpha+v in the scales, hence the vertex checks imply the inequality throughout. Coefficients and the finite number of terms are absorbed in constants.

For the first tail column (j=5 shifted, j=6 unshifted), use the exact mixed determinant, not a triangle estimate on its terms before cancellation. For the next columns through j=10, expand the last column into cofactors times h_(j+s+i), comparing each cofactor monomial with the fixed moment scales H_n. For j>=11 use the uniform-n estimate from Section 2; the remaining moment ratio contributes d^4 q^E(j), where E(j)=2(j+s+i)(j+s+i-1)-(2j+s)(2j+s-1)+6. Its successive difference is -4j+4i-2, so the bound at j=11 extends to a summable quadratic-decay bound for all larger j (i<=5). It is important to use the fixed moment scales up to j=10; the uniform n>=11 comparison does not apply to all cofactors at j=9.

Finally check the index-zero ratios with K<=1+rho<=2d q^4. All 355,151 polynomial monomial comparisons, including the strengthened margin 3/5-alpha, pass. The margin implies every finite squared ratio is O(d/q^(3/5))=o(1), and the quadratic bound for j>=11 gives the same o(1) for the sum over the actual infinite tail. The margin vanishes at alpha=3/5,beta=11 for the last shifted mixed determinant, so this proof does not silently claim the next critical slice.

On compact positive L intervals, these estimates also bound the squared norms of differentiated cross rows by o(1): differentiate each fixed numerator monomial with factor l/L and use the exact same absolute cofactor comparison, and differentiate positive denominators using the uniform lower reference bounds and fixed coefficient derivative bounds from Section 1. For far columns the derivative of h_(j+s+i) contributes at most (j+s+i-1)/L, a polynomial factor absorbed by the same summable quadratic exponent. All transformations of the finitely many eliminated pivots are legitimate invertible triangular transformations, even if some normalized pivots tend to zero in the joint limit.

## 4. Crossing and global exclusion

Eliminate the first four shifted pivots (positive by Section 1), with their squares normalized to one. The resulting infinite tail T' differs from the original normalized tail by a sum of four rank-one corrections of squared norm o(1); hence T'=I+o(1) and is coercive. The remaining head (index 4) has scalar D5/J5 up to the exact factor J4/D4 if reference coordinates were used, and cross row w with squared norm o(1) by Section 3. Equivalently, writing its unscaled Schur numerator as D5 minus a correction, we obtain

    D5 - o(J5)

uniformly on the cap, where the correction is nonnegative. More precisely, use the reference sqrt(J5/D4) for that last scalar so its normalized value is D5/J5 and w has squared norm o(1); the correction is J5 w^T (T')^(-1) w. On positive compact L intervals T', w and the reference scales have the C^1 bounds established above, so the correction divided by d^10 q^90 S^10 is o(1) in C^1. The true infinite Schur numerator thus has exactly the same limiting polynomial L^10(1-L^3), including its strictly negative derivative in a neighborhood of L=1. The relative positivity away from that neighborhood proves strict positivity through the entire left part of the cap. Choose the neighborhood small enough that the limiting derivative is negative; for sufficiently large parameters there is precisely one crossing, with a one-dimensional kernel, z_*/S->1. It is the sign of the true infinite Schur complement, not of a finite determinant alone, that is used.

For the unshifted matrix, scale index zero to have diagonal one, and eliminate the five positive-degree head pivots. Section 3 bounds their tail couplings and the sum of their squared index-zero couplings by o(1). The original index-zero tail column has entries sqrt(K) h_j/sqrt(h_(2j)). Since rho>0 and z>=0, termwise comparison gives h_(j+1)>=h_j h_2; thus the column is bounded entrywise by sqrt(K/h_2) times the first positive-degree pivot row. Here K/h_2=O(q^-1), and that row has squared tail norm o(1). After elimination the tail is I+o(1), the index-zero diagonal is 1-o(1), and the cross row is o(1). The unshifted form is strictly coercive on the whole cap, uniformly over K after diagonal normalization. This proves that the true crossing does not depend on K.

To exclude every z>MS, use the [global TN5 theorem](frontier-tn5-agent8.md). At MS, D5<0 and D4>0 by Section 1; D5 has exactly two positive roots straddling the unique positive D4 root. Consequently D5 remains negative from MS up to that D4 root and D4 is negative after it. There can be no Stieltjes reentry beyond the cap. The known positive law for y<=u completes the interval in original y. This establishes the theorem.

## Replay and limitations

Run `python3 sims/check-fourth-wedge-agent1.py` from the problem directory with SymPy. The script uses exact sparse determinant expansions and rational polygon vertices; no floating-point sign tests. It checks 34,847 determinant monomials, 1,024 reference monomials and 355,151 tail monomial comparisons. The locally replayed checks passed. The infinite-tail summation and Schur crossing are proved analytically above. The critical transition rho~c q^(23/5), where z_* reaches q^11, is resolved by the [sixth-coordinate theorem](critical-rho-q23-5-agent1.md); the [sixth-pivot theorem](sixth-pivot-large-q-wedge-agent1.md) now extends through the compact q^5 boundary. The [fifth growing wedge and q^6 critical transition](fifth-large-q-wedge-agent1.md) extend coverage through compact rho=cq^6. Larger finite-power regimes remain to be resolved. Independent review and external priority pending; no verified original-problem count increment.
