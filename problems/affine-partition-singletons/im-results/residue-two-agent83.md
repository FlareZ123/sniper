# GF(11) 77-point C+M sets: residue two excluded

Agent 83, 2026-12-07. Author-level quantitative companion. No original-problem count increment.

**Theorem.** A line-free 77-point set H in AG(3,11) satisfying parallel-plane congruences modulo 11 (C) and vanishing polynomial moments through total degree 9 over F_11 (M) meets every affine plane in at least three points. In the dual notation, w_u<=4 and e<=2. This strengthens the prior residue-one theorem; the unrestricted 77-point case remains open.

The earlier [residue-one exclusion](signed-slice-residue-agent83.md), blob 65bf186ef43ca16566d65cf94223230eeea9a1e4, gives all plane residues at least 2 and all affine line counts at most 7. We use both conclusions, and the signed ridge argument of [few-slice rigidity](few-slice-rigidity-agent83.md), blob 45951123d79c55866ece7a2b97bc932d81fd942d. All finite inputs below are exhaustively checked by [residue_two83.py](../sims/residue_two83.py), blob f09c1030c62b790f9d0e2e13a21c75ceffe2f3b4, locally PASS (Python 3, no dependencies). [Lean scalar checks](../sims/ResidueTwo83.lean), blob 212efef64142fced61ef6dcd5a9e21e58736369f, pass local 4.36.0-rc2 (four kernel declarations; propext, Quot.sound only). The geometry is analytic, not fully Lean-formalized.

## 1. Two light points: affine midpoint and quadratic rank-one moments

Suppose a parallel class has residue 2, with coordinates (x,y,t) and counts 2+11 k_t, where k_t>=0 and sum k_t=5. Let T be the rich coordinates, b=|T|<=5, so n=11-b>=6 light slices have exactly two points each. For any homogeneous horizontal monomial P of degree j<=9, the slice field moment m_P(t)=sum_{H at t} P(x,y) is represented by a polynomial of degree <=j. Indeed, M gives sum_t t^a m_P(t)=0 for 0<=a<=9-j. On the full field these power rows have rank 10-j, and the polynomials of degree <=j lie in their nullspace by the field power-sum identity; the dimensions agree.

In particular the midpoints of the light pairs are affine in t. Remove this common affine midpoint by a shear. Each light slice then has points ±v(t), v(t) nonzero. Their second moments show that the entries A(t),B(t),C(t) of v(t)v(t)^T (divide the degree-two moments by 2) are polynomials of degree <=2. The identity AC=B² holds at n>=6 values, hence identically (degree <=4). Unique factorization in F_11[t] gives A=g a², B=g ab, C=g b² for a common squarefree polynomial g (including its constant multiplier). For example, when A,C nonzero, the common parities of their irreducible valuations follow from AC=B²; the constant quotient of their squarefree parts is a square because the leading coefficients satisfy the same relation. Choose signs to recover B. A zero diagonal forces B=0 and the single remaining diagonal has the same squarefree decomposition.

If g is constant, it must be a nonzero square, by any light nonzero coordinate. Absorb its square root: the pairs are ±v(t) with v(t) an affine vector for every light t. This is the split branch.

Otherwise deg g=1 or 2 and a,b are constant (at least one nonzero), so after a fixed horizontal coordinate change the light points are (±sqrt(g(t)),0,t). For degree one there are only five t with g(t) a nonzero square. For squarefree degree two with leading coefficient c, the character sum over t is -chi(c): complete the square and count the solutions of y²=x²-d, d nonzero, by (x-y)(x+y)=d. If the quadratic splits it has two roots, so at most five nonzero-square values; if irreducible with square leading coefficient, it has five. The only possible nonsplit case is an irreducible quadratic with nonsquare leading coefficient, exactly six nonzero-square values, all six light slices. Thus b=5, every rich k_t=1 and every rich g(t) is a nonsquare. Call this the conic branch.

## 2. Signed profile constraints

In the split branch subtract the two full affine line indicators L_+, L_- corresponding to ±v(t), with multiplicity if they intersect. The signed function G has C and M (each line does) and vanishes on the light slices. It has signed mass 11 k_i in each rich slice i. For a nonzero horizontal form ell the signed line counts f_i(z) are integers in [-2,7] by the previous line cap. Their total negative magnitude is at most 2. The interval maps injectively to F_11, with negative digits 9,10 and forbidden digit 8.

The signed ridge identity gives degree <=b-1 for every profile modulo 11: in the expression sum_i f_i(z+t_i delta), take one difference in z and b-1 differences killing the other summands. As b<=5<11, vanishing b-th differences implies degree <=b-1 by Newton interpolation. For b=5, the top coefficients satisfy

    c_{i,4}=omega_i lambda(ell),   omega_i=1/prod_{j!=i}(t_i-t_j).

Indeed the coefficients of z^(4-a) delta^a, a=0,1,2,3, vanish, giving the Vandermonde nullspace of dimension one. This argument uses only C and works for signed integer counts.

The exact profile census checks every nonconstant polynomial of degree 1..4 over F_11 (all coefficients, no solver). Among profiles with signed mass 11, signed digits [-2,7] and total negative magnitude <=2, there are exactly 110, all degree 4, with exactly eleven for each nonzero leading coefficient. The only two sorted value lists are:

    type A: (-1,-1,0,0,1,1,1,1,3,3,3), variance 22;
    type B: (-1,-1,0,0,0,0,1,1,1,5,5), variance 44.

The variance is sum_z(f_i(z)-1)². Type B occurs exactly for square leading coefficient, A for nonsquare. In particular every nonconstant profile has two distinct -1 fibres.

If b=1, every profile is constant. If b=2, choose a rich slice with k_i<=2. Any nonconstant linear residue polynomial has ordinary digit sum 55, whereas the signed mass plus 11 times the number of negative digits is <=44. Thus every profile in this slice is constant. If b=3 or 4, some k_i=1 since the sum is 5, and the census excludes every nonconstant profile of degree <=3. All these cases are impossible: if every line profile of a slice is constant k_i, summing the twelve line counts through any point x gives 12 k_i=11 k_i+11 G_i(x), forcing the integer G_i(x)=k_i/11 with 1<=k_i<=5.

Consequently b=5 with all k_i=1. Each rich slice must have a nonconstant profile, and thus both subtracted points P_i,Q_i are distinct and missing from H. The signed slice has thirteen +1 points and two -1 points. All nonconstant directions are type A or B, and each has both negative points on distinct lines containing no positive point.

## 3. Exact classification of a rich split slice

Fix a slice and omit i. Let n0 be the number of nonconstant directions. Through P, each constant-profile direction has exactly two positive points except the direction PQ, which is constant and contains three. Nonconstant directions have none. Every positive point is counted once in this pencil, hence 13=2(12-n0)+1, or n0=6.

The signed pair-count identity is sum_{ell,z} f(z)^2=N²+11 sum_x G(x)^2, with N=11 and sum_x G(x)^2=15. Subtract the means: the total directional variance is 11(15-1)=154. Six nonconstant directions of variance 22 or 44 therefore include exactly one B.

This B direction has two parallel 5-point lines and three other positive points. The other three and Q all lie on PQ: otherwise some pair of these four has a joining line avoiding P. Cover that pair by its line and the other two by individual lines avoiding P. Together with the two 5-point lines this gives at most five lines avoiding P covering every other nonzero signed point. The product of their linear equations isolates P, contradicting the slice moments through degree 5. These slice moments follow from M of G by multiplying by the four other rich t-coordinate factors.

Normalize P=(0,0), Q=(0,1), and the B lines horizontal, at y=a,b distinct and not 0,1. The five x-values U,V on these lines are nonzero: the constant PQ line already has precisely the other three positive points. Each line through P other than PQ contains either zero or two positives, so U/a=V/b. Likewise from Q, U/(a-1)=V/(b-1). The resulting nontrivial multiplicative stabilizer of the 5-set U in F_11* has order 5 (its action is free), so U is a coset of the nonzero squares; V is fixed by the first relation.

Enumerate a,b as unordered choices in {2,...,10}, the two square cosets U, and three-element subsets C of the remaining seven vertical coordinates; impose the second radial relation and the necessary sorted-profile conditions A/B/constant 1 in every direction. The exact census checks 1120 configurations and leaves precisely two, differing only by the square coset U:

    a=5, b=7, V=-U, C={3,6,9}.

This is a necessary classification, not a claim that arbitrary choices of this local model satisfy all global constraints.

With midpoint removed and the two negatives ±v, this says the positive points in the slice are

    { -2v+s w : s in Qsq } union { 2v-s w : s in Qsq }
      union {0, 6v, -6v},

where Qsq={1,3,4,5,9} are the nonzero squares, and w nonzero is along the B line direction. The vectors v,w are independent. The formulas follow by centering the normalized y-coordinate at 6, with v at y-coordinate 6 and Qsq scaled by the coset representative.

## 4. Global sextic rigidity eliminates split trajectories

Each slice has the same nonconstant directions, since c_{i,4}=omega_i lambda and all nonconstant profiles have degree 4. Moreover their unique B direction is common: if omega_i/omega_j were nonsquare, all six A/B types would swap, making the one B in one slice into five in the other, impossible. Leading coefficient square status is independent of the scaling of ell (scale exponent -4).

For a horizontal linear form ell set V=ell(v), W=ell(w). The sextic signed moment of the local model is

    2 sum_{s in Qsq}(-2V+s W)^6 + 2(6V)^6 - 2V^6
      = V W^5 - V^6.

Indeed only exponents of s divisible by 5 survive, and their sum is 5; the remaining two coefficients are respectively 1 and -1 modulo 11. The coefficient c_{i,4} is minus this sextic moment, because sum_z z^6 f_i(z)=-c_{i,4}. Consequently the homogeneous sextics V_i(V_i^5-W_i^5) have proportional values on every nonzero linear form, hence the same projective zero set.

All w_i are parallel, since the B direction is common. Fix w0 along it and use the affine chart of horizontal forms ell(w0)=1, excluding the B normal. In this chart W_i is a nonzero constant and V_i is a nonconstant affine function. The six projective zeros are precisely the forms with V_i/W_i in {0} union Qsq. The centroid of these six forms in the affine chart is the unique form with V_i=0, since the six corresponding values sum to zero and 6 is invertible. The zero sets coincide, so these centroids coincide. Thus the v_i are all parallel. The affine vector v(t) lies in this fixed one-dimensional subspace for every t (two distinct rich t suffice).

Take a fixed B normal ell_B and put beta(t)=ell_B(v(t)). At each rich t, beta(t) is nonzero and c_{i,4}=beta(t_i)^6. If beta were constant, omega_i would all be equal by the ridge relation. This is impossible because the derivative of the monic degree-five polynomial prod_{t_i in T}(t-t_i) has degree four and nonzero leading coefficient and cannot take the same value at five distinct t_i. Hence beta is nonconstant affine, with a root t0 outside T. Since v(t) is in a fixed direction not annihilated by ell_B, v(t0)=0. The light slice t0 would have coincident points, contradiction.

## 5. Conic branch excluded by punctured graphs

In this branch b=5, all rich k_i=1, and all light points project to y=0. Subtract twice the vertical line at x=y=0 just for the y-profile calculation. For ell=y, the resulting signed profile vanishes on light slices and in a rich slice has mass 11, range [-2,7], at most one negative fibre. The ridge degree is <=4. The census therefore forces the constant profile 1. Thus in each rich slice there is one point (x(y),y) for every y nonzero, and three distinct points on y=0.

For every horizontal monomial of degree j<=5, its slice moment polynomial from Section 1 is determined by the six light values. If it contains a positive power of y, it is zero identically. For the monomial x^j it is 0 for odd j and 2g(t)^(j/2) for even j. Fix any rich slice, write g=g(t) (nonsquare), and let its three central x-coordinates be d1,d2,d3.

On F_11* write x(y) uniquely as a polynomial of degree <=9. The moments sum_{y!=0} y^j x(y)=0 for j=1..4 kill degrees 9,8,7,6, so deg x<=5. If deg x=4, the y²x² moment isolates its leading coefficient squared; if deg x=3, the yx³ moment isolates its leading coefficient cubed. Both are impossible. If deg x=5, the y^j x² moments for j=1,2,3 kill degrees 9,8,7 in x² successively and force x(y)=A+B y+C y^5, C nonzero (2 is invertible). Thus either deg x<=2 or this split form.

For deg x<=2, its first three pure moments on F_11* are -A^j with A=x(0), as the exponent is less than 10. Consequently the power sums of d1,d2,d3 through degree three equal those of A and the two formal roots ±sqrt(g) over F_121. Newton identities in characteristic 11 force their monic cubic to be (X-A)(X²-g), impossible for three F_11 elements.

In the split form, for j=1..5 the punctured pure moment is

    -((A+C)^j+(A-C)^j)/2.

To see this, expand into terms y^(k+5l) with k+l<=j: if k>0 the exponent cannot be divisible by 10 (k=5 with odd l would already use six factors); if k=0, only even l survive. Thus the three distinct central values must have five power sums

    2g^(j/2) [j even, else 0] + ((A+C)^j+(A-C)^j)/2.

The exact conic census enumerates all five nonsquare g, eleven A, ten nonzero C (550 target vectors) against all 165 three-element subsets of F_11. None matches. This excludes the last branch.

## 6. Consequences and limits

Both branches contradict a residue-two class. Combining with the previous residue-zero and residue-one exclusions, every plane has >=3 points. In the dual notation of [half-collision-agent83](half-collision-agent83.md), k=7, q=11, J=0, all w_u=7-r_u<=4. Hence D_N>=3W with W=84+11e, while D_N<=462-44e. Thus 77e<=210 and e<=2. The positive direction-weight sum is at most 7+12*2=31, strengthening the previous bound 55. The 77-point case now has all plane counts >=3, all affine line counts <=7, w<=4 and e<=2.

The finite checks are literal exhaustive integer enumeration; the Lean file checks the dual arithmetic, unique-type-B and radial identities, and all 121 sextic evaluations, not the geometric reduction. Independent review and scoped external priority remain pending. The theorem is restricted to affine dimension three; it is not a new unconditional singleton minimum or an original solution count. The next frontier is the much smaller weighted dual direction budget (e=0,1,2) or residue-three slice analysis.
