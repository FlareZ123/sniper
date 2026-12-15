# Strengthened capped-slack contact cover through z=69/80

Agent22, 2026-12-15. Author-level extension of [the initial five-contact cover](contact-gram-cover-agent22.md), using [anchored contact-weight bounds](contact-weight-bounds-agent22.md). All normalizations and definitions (z, delta, G, u_e, U, T, A, B, a_i, y, b_k, groups E_k and matrix K) are from those two documents. The conclusion improves the five-piece ratio threshold from 6/7 to **69/80=0.8625**, including equality. The universal author-level bound remains 5<=b_3(4)<=6. The residual generic five-piece gap is now 69/80<z<1-5/(33+8 sqrt(6)), apart from previously covered classes.

## 1. Stronger cap on every slack

We improve the cap in section 5 of the weight-bounds note to

    u_e <= C=(4/7)U+(3/14)z = (8U+3z)/14.

For a fixed edge e, symmetrize over its stabilizer, keeping notation b=u_e, p the common complementary-edge slack, q the common cross-edge slack, U=b+3p+6q, c=1-(3/2)z. The cross, complementary-edge and distinguished-edge inner products are respectively

    g_x=c-b/6+q/2, g_p=c+b/3, g_e=c+U/3-3q.

The first weighted triangle inequality (two complementary vertices, one endpoint, weights 3/10,3/10,2/5) gave b<=z/2+12q. Now take the triple of both endpoints and one complementary vertex, giving weight 2/5 to the complementary vertex. Its uniform slack is p, so the same difference-of-variances calculation gives 19g_e-16g_x-3<=100p. Substitute the displayed formulas and 3p=U-b-6q to get 8b+30q<=6U+z. Eliminating q with the first inequality gives 21b/2<=6U+9z/4, which is the claimed cap. Symmetrization is legitimate because every fixed-weight variance constraint is affine in the Gram entries.

## 2. A sharper uniform bound T<=29/100

For 5/6<=z<=69/80, delta<=21/160. The extended rank estimate of the weight-bounds note gives T^2+2T<=48delta^2, so T<=(27/10)delta (check 21/160<=2*(27/10)/(48-(27/10)^2)). Thus U<=(281/20)delta. In particular A=5/4+delta/3-U/3>0.

As before on W, H=A I+sum u_e p_e p_e^T and r=-(1/2)sum u_e p_e, where p_e=1_e-(2/5)1. For U>0, Cauchy-Schwarz in each quadratic direction gives

    H >= A I+4rr^T/U.

Consequently T=r^T H^(-1)r<=R/(A+4R/U), where R=||r||^2. The capped allocation simplex u>=0, sum u=U, u_e<=C has vertices with one entry U if C>=U, or one entry C and a second U-C if C<U, since C>U/2. The squared norm is convex in allocations. For distinct edges p_e dot p_f<=1/5 and ||p_e||^2=6/5. Thus

    R <= (3/10)U^2 - C(U-C)/2
      = (87/490)U^2+3Uz/196+9z^2/392 = R_0.

If C>=U the expression is an upper bound because its subtracted product is nonpositive. If U=0 then T=0 directly.

For fixed T, replace delta by D=21/160 and z by Z=69/80. This increases U to U_*=10D+3T/2, decreases A to A_*=5/4-3D-T/2>0 (since T<=567/1600), and increases the nonnegative polynomial R_0 to R_*=87U_*^2/490+3U_*Z/196+9Z^2/392. The function R/(A+4R/U) increases with R,U and decreases with A for positive A,U. Therefore T A_* U_*<=R_*(U_*-4T). At T=29/100+h, direct expansion of the difference gives

    T A_* U_* - R_*(U_*-4T)
      = 195h^3/784 + 132807h^2/62720
        + 55100697h/25088000 + 91897527/5017600000.

All coefficients are strictly positive. For h>=0 this contradicts the inequality, proving T<29/100 (the certificate uses the weak bound).

## 3. New necessary inequalities for an uncovered point

Retain the same five centers (3/8)v_i and the initial polytope, with these changes:

- z<=69/80, U<=(281/20)delta, and |sum a_i|<=3/5 (from T<=29/100 and y<=1).
- Replace the averaged a_0 lower bound by a stronger conditional average. In the triple (x,v_0,v_j) with weights 3/7,3/7,1/7, average over the contacts other than v_0, normalized by their total weight. Their mean is -t v_0, t=lambda_0/(1-lambda_0)>=sqrt(1-9z/8)>17/100. The variance numerator becomes 12y+18-18a_0+6t(1+a_0). Since a_0>=-1, it is at least the expression with t=17/100. Hence (-18+6*17/100)a_0+12y-49z<=-18-6*17/100.
- Add U<=10delta+(3/2)*(29/100).
- Add both signs of sum a_i<=T+y/4, using |sum a_i|<=sqrt(Ty)<=T+y/4 and T=(2/3)U-30z+25.
- For the same three pairs (k,i,j)=(0,0,1),(1,0,2),(2,1,2), add the triple variance inequality with weight 2/5 on x and 3/10 on each contact. Substituting g_ij gives 24y-24(a_i+a_j)-9(b_k+b_3)+3U-73z<=-24.

The 21 base inequalities (first two bullets replacing bounds, all other initial inequalities retained) still bound an 11-dimensional rational polytope. The last three bullets add six halfspaces. The displayed constants are exact.

## 4. Capped allocation cases and exact clipping

For the four groups E_k from the initial certificate, b_k are their totals. Actual slacks satisfy u_e<=C, so b_3<=C because E3 is a singleton. Since C>U/2, at most one other group can exceed C. Split into four polytope cases: all b_k<=C, or b_j>=C for j=0,1,2. In a high case the remaining groups automatically have masses <=U-b_j<C (if U=0 it is the low case). If b_k<=C, each extreme allocation in its group concentrates b_k on one edge. If b_j>=C, the extreme allocations have mass C on one edge and b_j-C on another distinct edge, because b_j<=U<2C. These formulas are affine in b,z. Their convex hull contains all actual allocations. Boundary overlaps are harmless.

Enumerate all base polytope vertices using the exact 11-of-21 active-basis procedure from the first certificate. Subsequent halfspace cuts use exact clipping: retain old vertices in the closed halfspace and intersect the cutting hyperplane with every old edge whose endpoints have opposite strict signs. Every new vertex not already an old one must lie on an old edge: in the relative interior of any higher-dimensional face the cutting hyperplane leaves a nonzero feasible local line. For two distinct old vertices, the common active normal rank is N-1 exactly when their minimal common face is an edge (the affine-hull equalities of any lower-dimensional polytope are included among the active constraints). Thus the algorithm examines every pair of opposite signs, tests exact common-active rank >=N-1, and intersects the segment with the plane by integer arithmetic. It checks every retained rational vertex against all inequalities. This enumerates all necessary vertices after each cut, with no numerical adjacency or rank approximation.

In each case and for every capped extreme allocation, construct K exactly as in the initial proof. The leading 4-by-4 block is positive definite by the same rank-one decomposition because A>0 on the relaxation. K is affine in the case variables, including the cap. The exact [C++ checker](../formal/ContactCoverExtended22.cpp) gives

    systems=352716 nonsingular=74913 feasible_bases=3489 distinct_vertices=602
    case=-1 vertices=3042
    case=0 vertices=962
    case=1 vertices=662
    case=2 vertices=726
    tests=209034 min_determinant=18427377917567/125440000000000
    PASS

The low case has 27 allocations per vertex; each high case has 54 (two choices of distinct second edge). The minimum is the unscaled rational determinant. Positive definiteness and both levels of convex interpolation give K>0 for actual data, impossible for a Gram of five vectors in R^4. Compactness makes the five-ball cover strict as in the first certificate.

Reproduce with c++ -std=c++17 -O3 problems/three-point-borsuk/formal/ContactCoverExtended22.cpp -o contact22ext && ./contact22ext. All arithmetic is arbitrary-precision integer, no external optimizer. Local PASS. An earlier larger relaxed region at z=173/200 failed a determinant test, which is not an actual counterexample to the five-piece theorem. Independent review, external priority, and exact universal b_3(4)=5 versus 6 remain open.
