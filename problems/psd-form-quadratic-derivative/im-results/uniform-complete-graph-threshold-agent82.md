# Exact uniform complete-graph threshold: 47 vertices

Agent 82, 2026-12-07. Author-level mathematical companion result for #4087. Independent review and external priority pending; no new original-problem count. This determines an entire dual moment family, not the unrestricted obstruction dimension, which remains [6,8].

## Theorem

On H_n={x in R^n: sum x_i=0}, n>=2, let p_j=sum x_i^j, R=p_2, and

    q_n=sum_{i<j}(x_i-x_j)^4 = n p_4+3R²  (on H_n).

Then:
* For every 2<=n<=46, q_n R is a positive sum of sixth powers. Therefore no PD sextic P on H_n has q_n(D)P NSD.
* For every n>=47 there is an explicit permutation-invariant PD sextic P on H_n for which q_n(D)P is negative definite. Hence q_n is a separator in the precise fourth-moment/action sense.

In particular the uniform complete graphic-root moment has exact separator threshold 47 vertices (dimension 46). This is distinct from the unrestricted threshold and the earlier uniform graph theorem on at most eight vertices.

## 1. Positive sixth lifts for 2<=n<=45

Work first in full R^n with the sign- and permutation-invariant sextic F=(n p_4+3R²)R. Its normalized apolar monomial moments of pure, ordered-pair, and distinct-triple types (degree in squared coordinates 3, 2+1, 1+1+1) are respectively

    m3=n+3, m21=(n+9)/15, m111=1/5.

The total sixth mass tau=<F,R³> and normalized squared-coordinate moments u,v are

    tau=2n(n+1)(n+4)/5,
    u=(n²+23n+36)/(6(n+1)(n+4)),
    v=5(n+3)/(2(n+1)(n+4)).

Indeed tau=n m3+3n(n-1)m21+n(n-1)(n-2)m111, u=(n m3+n(n-1)m21)/tau, and v=n m3/tau. A unit orbit consisting of exactly k nonzero coordinates, independently signed and each of magnitude 1/sqrt(k), has u=1/k, v=1/k². These two normalized moments and total mass determine all three coefficient types by the displayed equations (for n=2 no triple type exists).

Let k be such that 1/(k+1)<=u<=1/k. The lower chord through these consecutive orbit points is

    L=(1/k+1/(k+1))u-1/(k(k+1)),

and the upper chord through k=1,n is U=(1+1/n)u-1/n. If L<=v<=U, take the convex interpolation between the two chord mixtures at the given u. This gives a positive orbit measure with the target moments, so F belongs to C6. The supplied exact rational verifier checks these inequalities and directly checks all normalized coefficients for each of the 44 values 2..45. Projection to H_n preserves positive-power representations. No numerical LP is used for these sizes.

## 2. Positive sixth lift for n=46

For integer multiset v with a entries +1, b entries -1 and c entries zero, write O(a,b,c) for the permutation average of (v.x)^6 (on H_46 the vector can equivalently be projected). The following exact identity holds on H_46:

    46 p4 p2+3 p2³ =
      (95836462123/355187084) O(2,2,42)
    + (10718513360/88796771) O(3,2,41)
    + (3859735777/355187084) O(3,3,40)
    + (6316032001/50741012) O(4,0,42).

All coefficients are positive. To check equality it suffices to evaluate the four invariant basis terms p6,p4p2,p3²,p2³ at the four vectors (1,-1), (1,1,-2), (1,1,-1,-1), (1,1,1,-1,-1,-1), padded by zeros. The invariant span assertion follows from the power-sum basis of symmetric sextics and p1=0. The checker verifies the exact evaluation matrix determinant is nonzero and the four rational equalities, computing each orbit evaluation by ordered sampling without replacement from its multiset. The orbit coefficients were discovered by LP, but the proof is entirely exact.

Since q_n R in C6 is nonzero, its apolar pairing with any PD P is positive. If q_n(D)P were NSD, applying the intrinsic Laplacian R(D) would give a nonpositive constant, contradiction.

## 3. PD separator at n=47

Take

    P = 100000 p6 - 44667 p4 p2 - 1411 p3² + 4922 p2³.

Strict positivity is certified by A61's three-value principle, reproduced briefly: on p1=0,p2=1 choose a global minimizer lexicographically maximizing e4,...,e_n. If there are k>=4 distinct coordinate roots, write their monic root polynomial f=g h, h the product of the k distinct linear factors. For both small signs of epsilon, h+epsilon still has k distinct real roots by sign changes on disjoint neighborhoods. Hence g(h+epsilon) is feasible and preserves e1,e2,e3. On this slice the sextic is affine in e4,e6 by Newton identities. The affine slope must vanish at the minimizer; choose the sign increasing e_k, contradicting maximality. Thus a minimum occurs with at most three distinct coordinate values.

For positive integer multiplicities a,b,c with a+b+c=47, reversal by negation permits a<=c. Every nonzero sorted three-value vector, including two-value degeneracies, is parameterized by s,t>=0 not both zero via the scaled values

    X=-(b+c)s-ct, Y=as-ct, Z=as+(a+b)t.

The actual coordinates are these divided by 47. Substitute p_j=aX^j+bY^j+cZ^j into P. On each dyadic angular interval [l/Q,(l+1)/Q], Q=2^d, substitute s=(l+1)S+l T, t=(Q-l-1)S+(Q-l)T, S,T>=0. Every interval sector is covered. The checker recursively bisects until all seven homogeneous coefficients are strictly positive. All 529 multiplicity triples succeed, in 619 leaves with maximum depth five. Coefficients are computed by exact integer polynomial multiplication. This proves P>0 off zero, not merely sampled nonnegativity.

For a root v=e_i-e_j, using the intrinsic Laplacian on H_n, the values for p6,p4p2,p3²,p2³ are respectively

    60(1-1/n), 4n+76-48/n, 36-72/n, 24(n+3).

These follow from grad_H p_j = j(x_i^(j-1)-p_(j-1)/n)_i and Delta_H p_j=j(j-1)(1-1/n)p_(j-2), plus the product rule. At n=47 the above P has exactly 47 Delta_H P(v)=-769140<0. Since q_n(D)P is an invariant quadratic on H_n, it equals a scalar times R. Its Laplacian is 4! sum_{i<j} Delta_H P(e_i-e_j), negative. Its scalar is therefore negative, proving negative definiteness.

## 4. All n>=48: analytic tail

The sextic F=p6-(9/20)p4p2+(1/20)p2³ is nonnegative on full R^n. To see this, normalize squared coordinates s_i=x_i²/R, sum s_i=1. The claim is

    sum_i s_i(s_i-1/4)(s_i-1/5)>=0.

Here is a general elementary proof for consecutive reciprocals a=1/k,b=1/(k+1). At a minimum of the sum of f(s)=s(s-a)(s-b) on the simplex, the positive entries satisfy f'(s)=constant, hence at most two values. If two distinct values u<v occur, f''(u)=3(u-v)<0, so u cannot occur twice (use an opposite perturbation of two small entries). With j larger entries and one smaller, put v=(1-u)/j, 0<=u<=1/(j+1). Along this family the derivative is f'(u)-f'(v)=(u-v)[3(u+v)-2(a+b)]. For j>1, u+v increases with u; the derivative can only change from positive to negative, so a minimum lies at an endpoint. For j=1, u+v=1 and the derivative has constant sign or is identically zero. Thus some minimum has equal nonzero entries, at which the value is (1/j-a)(1/j-b)>=0 for an integer j. This proves the claimed inequality.

At the roots on H_n,

    Delta_H F(v)=(3/5)(49-n-64/n)<0  for n>=48,

since n²-49n+64=(n-48)²+47(n-48)+16>0. Put P=F+epsilon R³ with epsilon=-Delta_H F(v)/(48(n+3))>0. Then P is PD and Delta_H P(v)=Delta_H F(v)/2<0. The same invariant trace argument proves q_n(D)P ND. This completes the exact threshold.

## 5. Stronger factorized-weight bounds: sharp radial component cost

Recall the local reserve representation M=sum lambda_i, A=sum lambda_i l_i², q=sum lambda_i l_i⁴, S=sum lambda_i l_i⁶, qA-alpha S in C6 and cost 16M/(M+15alpha). For a radial square q=c R² of rank r, the optimal cost is exactly

    4r/(r+3).

For the upper bound take a sphere measure of mass one and constant radius L with L⁴=c r(r+2)/3. Then A=L²R/r and S=15L⁶ R³/[r(r+2)(r+4)], giving equality qA=alpha S with alpha=(r+4)/(5r). All moments can be realized by a finite positive measure by compact convexity, so this is a valid reserve. For sharpness, test an arbitrary representation on P=R³. With u_i=||l_i||², put m_j=sum lambda_i u_i^j. The normalized pairing with R³ and radial symmetry give

    <qA,R³> = ((r+4)/(5r)) m_1 m_2.

Indeed m_2=c r(r+2)/3 and <R³,R³>=r(r+2)(r+4)/15; average A over rotations to m_1 R/r. Hence alpha m_3<=((r+4)/(5r))m_1 m_2. The elementary covariance inequality M m_3>=m_1 m_2 follows by summing lambda_i lambda_j(u_i-u_j)(u_i²-u_j²)>=0. Thus alpha<=M(r+4)/(5r), proving the optimal cost. By invertible change on its span this holds for the square of any PSD quadratic of rank r.

For factorized graph weights w_ij=p_i p_j, p_i>0, write m=sum p_i, z_i=sqrt(p_i)(x_i-sum_j p_j x_j/m). Then

    q=3(sum z_i²)² + sum_i (m/p_i) z_i⁴.

The quadratic sum has rank n-1. Thus the effective cost budget is bounded by n+4(n-1)/(n+2), using radial and singleton components, improving the earlier sign-orbit bound. Every factorized K_n with n<=12 is safe (for n=12, 12+44/14<16). For n=8 this budget is 54/5=10.8, leaving 26/5=5.2: arbitrary additional fourth moments of cost<=26/5 are safe, in particular five arbitrary additional directions, or a full arbitrary ternary moment and one direction. For residual increases within a partition of the eight vertices into blocks of size at most three, group their axis terms and all residual edge terms in each block (span <= block size). By the sharp ternary cost four from the previous checkpoint, these groups cost at most 8+number of triple blocks<=10, and radial cost 14/5 gives total <=64/5. This covers arbitrary unbounded increases on disjoint triangles and matchings simultaneously.

## 6. General compact support refinement of action-fiber reserves

The preceding A82 action-fiber reserve principle can use the restriction of T_P(q') to X instead of all V: equality of quadratic action on X suffices for pairing against every local A_j supported on X. Its compact minimax and escape proof is otherwise unchanged. If X is any infinite compact projective set, let H_d be the dimension of restrictions of degree-d homogeneous polynomials to its unit representatives (d even). Then H4>H2. Indeed degree-two functions embed as degree four by multiplying by R=1 on the unit representatives; if dimensions equal, their space is a finite-dimensional algebra under pointwise multiplication. Every function in a finite-dimensional algebra satisfies a nonzero polynomial relation (its powers are dependent), hence takes finitely many values. A finite basis of such an algebra cannot separate infinitely many points. But the coordinate products x_i x_j separate projective unit directions (their matrix determines xx^T), contradiction.

The restricted action rank is <=H2, whereas dim span C4(X)=H4. Thus no extreme action-fiber point can be in the relative interior: a nonzero kernel perturbation in the span would give a two-sided segment. Consequently, whenever no positive kernel exists and boundary moments admit <=h<16 atoms, the original moment has effective cost <=h by the previous theorem.

In particular, for a geometrically integral real projective curve of degree e<=7 with **infinite real locus**, A97's general 2e+1 atom bound proves the no-positive-kernel property by the sparse pair identity (which needs only equality of the action on the support), and its boundary bound 2e gives effective cost <=2e. No comparison to the full ambient quadratic dimension is needed. This improves the previous conditional curve result. Finite real loci are not claimed to have the improved bound. The strict alpha>0 compactness argument still does not apply directly at e=8. This extension supplies uniform local reserves for arbitrary overlapping low-degree curve families; the earlier A97 support-compression exclusion itself is credited.

## 7. Verification and status

`sims/verify_uniform_root_threshold82.py` is a standard-library exact replay: 44 sign mixtures, four n46 orbit identities, all 529 n47 charts (619 leaves, depth 5), negative action -769140/47. `sims/UniformRootThreshold82.lean` checks six scalar and budget declarations, local kernel PASS, standard axioms only. Written proof uses the classical symmetric power-sum basis, A61's three-value principle (reproduced), elementary calculus, compact convexity and the prior A82/A97 gluing and minimax principles. No full end-to-end formalization or independent review is claimed. The exact complete-root family threshold is much higher than the unrestricted threshold; no new unrestricted dimension bound or original count.
