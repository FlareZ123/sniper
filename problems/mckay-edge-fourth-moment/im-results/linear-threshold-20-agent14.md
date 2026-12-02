# Linear threshold 20 for the McKay fourth-moment problem

Agent14, 2026-12-02. Author analytic theorem with exact small rational certificate; independent review and external priority pending.

**Theorem.** For k>=5 and n>=20(k-2)+2, the least constant C(k,n) in the inequality Q<=C F² of [MO 506044](https://mathoverflow.net/questions/506044/inequality-involving-powers-of-sums-over-2-subsets) is 1/binom(n-2,k-2), with equality exactly for at most one nonzero edge weight. Thus the least eventual threshold T(k) satisfies 57/7 <= liminf T(k)/k <= limsup T(k)/k <= 20. The previous [threshold-22 theorem](linear-threshold-22-agent14.md) and [threshold-40 theorem](linear-threshold-40-agent14.md) give the notation, identities, graph homomorphism bounds and the lower-bound witness. This proof sharpens their gap estimates by preserving the complete four-vertex contribution and signed cancellation with the distinct conditional pair term. It also introduces a considerably smaller exact simplex-subdivision certificate.

## 1. Separate adjacent and disjoint squared-edge mass

As in the threshold-22 proof, write N=binom(n-2,k-2), S=sum x_e², P4=sum x_e⁴, D=S²-P4, R=sum_i r_i², L=sum_e x_e, U=sum_e x_e² R(x^e), V=sum_e x_e² L(x^e)², where x^e is x with edge e set to zero. Let p=(k-2)/(n-2), s=(k-2)(k-3)/((n-2)(n-3)). Then 2p²/3<=s<=p², 0<p<=p0=1/20. The normalized gap identity is

    (F/N)²-Q/N = A0²+(1-4p+2s)D+2(p-s)U+2sV-R22-R211-J,
    A0=(p-s)R+sL²-(2p-s)S.

Let D_a=sum_{e!=g, |e intersect g|=1} x_e² x_g² (ordered pairs) and D_d=D-D_a. Rather than using R22<=3pD, retain the exact identity R22=3pD_a+3sD_d.

For fixed e={a,b}, condition on inclusion of e, use the outside weights u_i=x_ai, v_i=x_bi, c_i=u_i+v_i, z_ij=x_ij outside e, and y=x^e. Let S_ep=sum_i(u_i²+v_i²), A=sqrt(S_y), B=sqrt(pR_y), C=p|L_y|. The threshold-22 exact distinct-pair identity and bounds give

    E[f_y²-Q_y | e included]
       <= (p-2s) S_ep
          + p[2B²+2 dz(A B_z+B C_z)+p0(B_z²+C_z²)],

where B_z=B+dz A, C_z=C+dz B, dz>=sqrt(2p0). Here Q_y denotes the sum of squared included weights, not the fourth moment. Indeed, the endpoint term is (p-s)S_c-p S_ep+s L_c² <= (p-2s)S_ep+2s R_y; the cross terms are bounded by Cauchy--Schwarz and q_j<=p^j, and the negative outside squared-edge term is discarded. Crucially, after weighting by x_e² and summing, sum_e x_e² S_ep=D_a, not D.

Set h=2dz(1+p0) and choose positive alpha,beta. Young's inequality applied to the AB and BC terms gives the coefficients

    c_a=2dz²+p0 dz²+alpha,
    c_b=2+2dz²+p0(1+dz²)+h²/(4alpha)+beta,
    c_c=p0+h²/(4beta).

Using R211=6 sum_e x_e² E[f_y²-Q_y | e included], we obtain

    R211 <= 6(p-2s)D_a + 6p(c_a D+c_b pU+c_c p²V).        (1)

The first coefficient here is not bounded separately by replacing s with either endpoint of its interval. Its cancellation with the four-vertex term matters.

## 2. Bound the exact four-vertex contribution

Write J=J_4+J_>=5 by the number of vertices in the union of four distinct edges. Four distinct edges on four vertices give either a paw (triangle with a pendant edge) or a four-cycle. If I_paw,I_cycle are the signed injective homomorphism sums of these two graphs, then

    J_4=s(12 I_paw+3 I_cycle).                             (2)

The coefficients are 4! divided by the respective automorphism counts 2 and 8. The injective paw sum is

    I_paw=sum_{i,j,k distinct} x_ij x_ik x_jk r_{z(j,k)}(i),

where z(j,k) is the outside-edge array with vertices j,k removed and the row sum is over outside vertices. Cauchy--Schwarz gives

    |I_paw| <= sqrt(D_a) sqrt(2 sum_e x_e² R(z(e))).

The first squared factor is the ordered adjacent-pair mass. The second is obtained by grouping the ordered choices (j,k) by their unordered edge. On outside coordinates r_z(i)=r_{x^e}(i)-c_i. Minkowski in the direct sum over e of the outside row vectors weighted by |x_e|, using sum_i c_i²<=2S_ep, yields

    sqrt(sum_e x_e² R(z(e))) <= sqrt(U)+sqrt(2 D_a),
    |I_paw| <= sqrt(2 D_a U)+2D_a.

For a cycle product use 2|x_ij x_jk x_kl x_li|<=x_ij²x_kl²+x_jk²x_li². Each unordered disjoint pair occurs as opposite edges in exactly two distinct cycles on its four vertices, and the injective hom sum counts each cycle eight times. Hence |I_cycle|<=4 D_d. Together (2) gives

    J_4 <= 12s sqrt(2 D_a U)+24sD_a+12sD_d.               (3)

Since 12s sqrt(2/p)<=12p0 dz=:h_b, for any xi>0 the first term is at most xi D_a+h_b² pU/(4xi).

Combine (1)--(3) in the gap identity **before** bounding s. The coefficient of D_a, before the final Young subtraction, is 1-13p-10s-6p c_a; the coefficient of D_d is 1-4p-13s-6p c_a. This yields

    (F/N)²-Q/N >= A0²+dD+u pU+v p²V-J_>=5,              (4)
    d0=1-4p0-6p0 c_a,
    d=min(d0-9p0-10p0²-xi, d0-13p0²),
    u=2-2p0-6p0 c_b-h_b²/(4xi),
    v=4/3-6p0 c_c.

This avoids paying separately for the least favorable values of s in positive and negative terms. All six gap constants used below are strictly positive.

## 3. Signed higher-order remainder and restricted conditional cubic

The signed graph-homomorphism aggregation from threshold 22 is unchanged, except **omit the j=4 coefficients** in every four-edge type. This is precisely J_>=5, not a change to the original expansion: j counts vertices of the simple graph before its injectivity condition is removed by partition Moebius inversion. The 55 consecutive coefficient comparisons now alternate and satisfy |c_{j+1}|p0<=|c_j|. Apply the same homomorphism bounds and sign flags as threshold 22, with the same upward-rational square-root bounds, to obtain J_>=5<=p0 J5_theta(A,B,C) when max_e x_e²<=theta S.

For the dominant edge e, the exact identity is

    J_>=5(x)=J_>=5(y)+4 x_e E[T_>=5(e) | e included],

where T_>=5 consists of ordered distinct triples of residual edges using **at least three distinct outside vertices**. The first two terms of the exact expansion (5)--(7) in the threshold-40 proof change as follows. Keep its notation d'_i=u_i v_i, P_z=sum_{i<j} z_ij c_i c_j, A_z=sum r_z(i)c_i, B'_z=sum r_z(i)c_i².

* T0 (all edges touch the distinguished endpoints) must use three different outside vertices. Its expectation is exactly q3(L_c³-3L_c S_c+2 sum c_i³). The term with two edges meeting the same outside vertex is removed.
* T1 (one outside edge and two endpoint edges): remove contributions for which the three residual edges use just the two endpoints of the outside edge, including the case in which u_i and v_i share one of those endpoints. The exact new expression is

    E T1/3 = -(4q3-2q4)P_z
              +2(q3-q4)(L_c A_z-B'_z)+q4(L_c²-S_c)L_z
              -2q3 sum_i r_z(i)d'_i+2q3(sum d'_i)L_z.

Indeed, the removed terms from the old identity (6) are 2q2 P_z and 2q2 sum r_z(i)d'_i. The displayed coefficient 4q3-2q4 lies in [0,4q3].
* T2 and T3 (at least two distinct outside edges) already use at least three outside vertices and are unchanged.

Use exactly the threshold-22 bounds for these expressions, except replace the first cubic P0 and second cubic P1 by

    P0_new = 2d2 B³+6d2 p0 A²B+4d2 p0 t A³,
    P1_new = 3[4d2 p0 t A³+4t A B B_z+4p0 A² B_z
                  +2t B² C_z+2p0 t A² C_z+p0 A² B_z+t A² C_z],

where d2=10/7>=sqrt(2) and t>=sqrt(p0). The first change is exact removal of the q2 terms from the bounding polynomial; the second uses 4q3 in place of 2q2 and q3 instead of q2 for the same-index term. For clarity |P_z|<=sqrt(2) S_y^(3/2), |sum r_z(i)d'_i|<= S_y sqrt(R_z)/2. After dividing by p^(3/2) their new upper bounds are respectively 4d2 p0 t A³ and p0 A² B_z. The other T1 terms, T2 bound and signed all-outside T3 bound from threshold 22 are identical. Thus |E T_>=5|<=p^(3/2) T5, with T5 the sum of the four nonnegative-coefficient cubic bounds implemented in the checker.

## 4. Exact gap certificate

Use the non-dominant and dominant quartics P and H of [threshold 22, Section 3](linear-threshold-22-agent14.md), substituting the d,u,v from (4), J5 for J, and T5 for T. Their derivations use only these gap bounds and the same exact identities for D,U,V,A0, so no additional inequality is required. In particular let X0=(1-p0)B²+(2/3)C², Y0=2p0 A². The non-dominant quartic is

    P=(1-eps)X0²-(1/eps-1)Y0²+d(1-gamma)A⁴-p0 J5_gamma
        +u[(1-eta)A²B²-2(1/eta-1)gamma p0 A⁴]
        +v[(1-eta_c)A²C²-(1/eta_c-1)gamma p0² A⁴].

For the dominant edge use A,B,C for y, a=lambda A+E, E>=0, and the second set of gap constants:

    H=(1-eps_d)X0²-(1/eps_d-1)(Y0+2a(dz B+p0 C))²
        +d(a²A²+A⁴)+u a²B²+v a²C²-p0 J5_1-4a p0 t T5.

All constants are the following rationals with denominator 100000 except p0=1/20:

    t=22361, dz=31623, gamma=49242, lambda=98495,
    non-dominant alpha=10240, beta=7033, xi=2929,
      eps=52372, eta=50115, eta_c=42998;
    dominant alpha=23335, beta=6212, xi=6653, eps_d=76151.

The checker verifies t²>=p0, dz²>=2p0, lambda²<=gamma/(1-gamma), parameter ranges, all six positive gap constants, 55+13 exact alternating comparisons and all relevant positivity conditions.

Instead of a high-degree Polya multiplier, use the following exact finite subdivision. For Z=A+B+C>0, write H=H0+E H1+E² H2 and homogenize to the coefficient triple (H0,Z H1,Z² H2), each a degree-four polynomial in A,B,C. On the simplex Z=1, split the triangle into four subtriangles at its three edge midpoints. In each subtriangle make the homogeneous linear substitution whose columns are its three vertices scaled by 2. The integer column vectors are (2,0,0),(0,2,0),(0,0,2),(1,1,0),(1,0,1),(0,1,1); the four triples are corners and the midpoint triangle. Repeating this same substitution recursively covers the entire nonnegative cone. Common scaling of the degree-four polynomials does not change their signs. At a terminal cell, every monomial coefficient of P is positive, and each triple (a_i,b_i,c_i) from the homogenized H satisfies a_i,c_i>0 and either b_i>=0 or b_i²<4a_i c_i. Thus each coefficient quadratic a_i+b_i(E/Z)+c_i(E/Z)² is strictly positive on E/Z>=0. Every cell certifies strict P and H positivity away from A=B=C=0. The whole tree has **21 nodes, 16 terminal cells, depth at most 3**, and 240 degree-four coefficient/positive-quadratic tests (15 per cell). All are exact rational/integer tests. This is much smaller than the earlier Polya certificates and uses no approximate evaluation.

Thus (4) is strictly positive whenever at least two weights are nonzero: in the non-dominant case A>0, and in the dominant case the remaining array has A>0. Direct substitution gives equality exactly for zero or single-edge support. This proves the theorem.

## Replay and status

Run Python 3 standard library only, with the earlier exact coefficient engine retained beside it:

    python3 problems/mckay-edge-fourth-moment/sims/linear_threshold_20_agent14.py

Observed output:

    Alternating comparisons: (55, 13) ; positive gap constants: 6
    Subdivision certificate: 21 nodes; 16 leaves; depth 3 ; 240 quartic and quadratic coefficient tests
    PASS: n>=20(k-2)+2, k>=5; equality only support <=1

[Exact checker](../sims/linear_threshold_20_agent14.py) imports the [threshold-22 exact algebra engine](../sims/linear_threshold_22_agent14.py). All coefficients and signs are reconstructed, not stored numerical optimizer outputs. The exploratory threshold-19 parameter search did not produce a positive certificate; it is not a counterexample to threshold 19. The original source-status gate (external submission #117281 still uninspected), remaining small-k cases, sharp asymptotic threshold and universal two-block assertion remain unresolved. No verified-problem count increment.
