# Five-piece low-ratio contact cover in dimension four

Agent22, 2026-12-15. Author-level exact finite certificate. Independent review requested. This is a new upper-bound companion to MO 519622, not a new original-problem count or resolution of the exact value.

**Theorem.** Every bounded X in R^4 of positive three-point enclosing radius r_3 and enclosing radius R, with z=(r_3/R)^2 <= 6/7, admits a partition into at most five parts of strictly smaller three-point enclosing radius. In fact five open balls of radius r_3 cover its closure. Together with A56's [six-cone theorem](cone-core-radii-agent56.md) for z>=6/7 (author-level, independent review pending), this gives the improved universal bound **5 <= b_3(4) <= 6**. The previously established five-cone high-ratio threshold is 1-5/(33+8 sqrt(6)); the remaining ratio gap for five pieces lies strictly between 6/7 and that threshold, apart from known special contact classes.

## 1. Normalization and contacts

Take the closure (r_3 and R are unchanged by continuity of finite enclosing radii), translate the enclosing center to zero and scale to R=1. For a finite set with enclosing radius rho, its enclosing center belongs to the convex hull of its contacts on the enclosing sphere: otherwise strict separation gives a small translation decreasing the maximum distance. Use a minimal positive dependence among these contacts. Deleting its minimum-weight contact shows r_j^2 >= (1-1/j^2) r_(j+1)^2: for j+1 contacts of norm rho about their center with weights summing to one, deletion of a contact of weight lambda<=1/(j+1) leaves normalized weighted mean of norm rho lambda/(1-lambda). The weighted variance lower-bounds the remaining enclosing radius squared. If fewer contacts suffice no deletion is needed. This is the core-radius comparison also used by A50. Caratheodory and iteration give z>=5/6 in R^4; if at most four contacts determine the enclosing ball then z>=8/9. As z<=6/7<8/9, choose five affinely independent unit contacts v_0,...,v_4 and positive weights lambda_i with sum 1 and sum lambda_i v_i=0. In particular these vectors span R^4.

Deleting the i-th contact and using r_4^2<=9z/8 gives 1-(lambda_i/(1-lambda_i))^2<=9z/8<=27/28, hence lambda_i>=1/(1+sqrt(28))>3/19. Set S2=sum lambda_i^2. Cauchy and the maximum of a convex function over the lower-bounded weight simplex give 1/5<=S2<=((7/19)^2+4(3/19)^2)=85/361<1/4.

## 2. Petersen slack decomposition and contact imbalance

Let G=(v_i dot v_j), g_e denote its off-diagonal entry on edge e of K5, delta=(9/2)z-15/4 in [0,3/28], and define ten nonnegative slacks
u_e=delta+sum_(f disjoint e)(g_f+1/4).
Nonnegativity is the equal-weight variance inequality on the complementary triple: its three pairwise inner products sum to at least 3-(9/2)z.

The disjoint-edge adjacency matrix P satisfies P^2=2I-P+J (same edge has three disjoint neighbors, distinct disjoint edges have none, distinct intersecting edges have one). Thus P^(-1)=(P+I)/2-J/6. With U=sum u_e and S_ij=sum u_e over edges e containing both i,j or neither, inversion gives
g_ij=1-(3/2)z+S_ij/2-U/6 for i!=j.
Define h_e=1_e-(1/2)1, where 1_e is the edge indicator vector. Comparing diagonal and off-diagonal entries gives the exact identity
G=A I+B J+sum_e u_e h_e h_e^T,
A=5/4+delta/3-U/3, B=-1/4-delta/3+U/12.
Set T=||sum v_i||^2=1^T G1. Summing the ten slack equations yields U=10delta+(3/2)T, so A=5/4-3delta-T/2 and B=-1/4+delta/2+T/8.

Since 0=lambda^T G lambda>=A S2+B, we first prove A>0. At T=2(5/4-3delta) the latter expression is B=1/16-delta/4>=1/28>0, and its coefficient of T is 1/8-S2/2>0. Larger T is therefore impossible. Consequently 0>=A/5+B=-delta/10+T/40 and T<=4delta.

We sharpen this using the actual rank-four geometry. On W=1^perp let p_e=1_e-(2/5)1; ||p_e||^2=6/5. Restriction of the Gram operator to W is H=A I_W+sum u_e p_e p_e^T, positive definite, and the W-projection of G1 is r=-(1/2)sum u_e p_e. The linear map V:W->R^4, c->sum c_i v_i, is invertible by affine independence, H=V^T V and r=V^T(sum v_i). Hence T=r^T H^(-1)r. At fixed U, delta, A this function is convex in the slack allocation: r^T H^(-1)r=max_w (2r dot w-w^T H w), a maximum of affine functions. Every allocation of U is a convex combination of allocations concentrating U on one edge. For each such allocation the value is exactly 3U^2/[10(A+6U/5)] (if U=0 the same formula gives zero). Therefore
T<=3U^2/[10(A+6U/5)].
Substitution, multiplication by the positive denominator and cancellation give T^2+2T<=48delta^2. In particular T<=sqrt(1+48delta^2)-1. Because delta<=3/28<42/383, the value T=7delta/3 has T^2+2T>=48delta^2. Monotonicity on nonnegative T now gives
T<=7delta/3<=1/4, 10delta<=U<=27delta/2.
For any relaxed slack allocation satisfying these last bounds, A>=45/56. These inequalities are independent of the later finite certificate.

## 3. Necessary inequalities for an uncovered point

Choose the five ball centers (3/8)v_i. Suppose x in the closure lies outside every open ball of radius sqrt(z). Write y=||x||^2, a_i=x dot v_i, permuting contact labels so a_0<=...<=a_4. Then y<=1, (3/4)a_4-y+z<=9/64. The weighted mean of the a_i is zero, so a_4>=0 and z-y<=9/64. Also |sum a_i|<=sqrt(T y)<=1/2.

For any pair i,j the equal-weight triple variance for (x,v_i,v_j) gives a_i+a_j+g_ij>=y+2-(9/2)z. We need only pairs 01,02,12. Another, stronger bound on a_0 follows by taking weights 3/7,3/7,1/7 on (x,v_0,v_j) for every j, including repeats, then averaging the variance inequality over lambda_j. The cross terms with v_j vanish. The averaged variance is (12y+18-18a_0)/49<=z.

Partition the ten slack indices into four groups
E0={01,23,24}, E1={02,13,14}, E2={12,03,04}, E3={34},
and let b_k=sum_(e in E_k)u_e. Then U=sum b_k; S_01=b_0+b_3, S_02=b_1+b_3, S_12=b_2+b_3. In the 11 real variables (b_0,...,b_3,a_0,...,a_4,y,z), every uncovered point supplies a feasible point of this explicitly relaxed polytope, with 21 inequalities:

- b_k>=0 (four); 10delta<=U<=27delta/2 (two).
- a_i<=a_(i+1) (four); (3/4)a_4-y+z<=9/64.
- -18a_0+12y-49z<=-18.
- For (k,i,j)=(0,0,1),(1,0,2),(2,1,2):
  -a_i-a_j-(b_k+b_3)/2+U/6+y-3z<=-1.
- -1/2<=sum a_i<=1/2 (two); z-y<=9/64; y<=1; 5/6<=z<=6/7 (two).

All bounds are rational and the region is bounded: the b's, y and z are bounded directly, and the sorted a's have uniform lower and upper bounds from the displayed a_0 and a_4 inequalities. No approximation to the actual feasibility domain is assumed.

## 4. Convex finite Gram certificate

For fixed (b,a,y,z), every nonnegative distribution of the b_k over its group is a convex combination of 27 concentrated allocations, one edge from each of E0,E1,E2 and the fixed E3. For each allocation construct G by the formula in section 2, diagonal 1, and form the 5-by-5 symmetric matrix K with leading block
K_ij=G_ij-G_i4-G_4j+G_44 (0<=i,j<4),
last column K_i4=a_i-a_4 and K_44=y.
For actual vectors this is the Gram matrix of the four differences v_i-v_4 and x in R^4, hence singular. On the relaxed polytope, for each concentrated allocation K is affine in the 11 variables. Its leading 4-by-4 block is positive definite because the coefficient vectors e_i-e_4 are independent in W and the slack decomposition has A>=45/56. To prove K positive definite it suffices to show det K>0 (Schur complement).

The accompanying [exact C++ certificate](../formal/ContactCover22.cpp) enumerates every 11-element subset of the 21 active constraints. Each vertex of this bounded polytope is included: if the active normals did not span R^11, a nonzero common null direction and a sufficiently small perturbation of both signs would preserve all inequalities, contradicting extremality. For independent subsets solve the exact rational system and retain only feasible solutions. For each distinct vertex and all 27 allocations, compute the exact determinant after scaling by the positive common denominator times 6. Arbitrary-precision integer Bareiss elimination, with divisibility checks, is used throughout. The local run gives:

    systems=352716 nonsingular=74913 feasible_bases=3037 distinct_vertices=569
    tests=15363 min_determinant=178518475/550731776
    PASS

The minimum is the unscaled rational determinant. Positive definiteness is convex. Since a bounded polytope is the convex hull of its vertices, every K for a fixed concentrated allocation is positive definite on the entire polytope, then so is its convex combination for the actual allocation. Contradiction to rank at most four. Thus no uncovered point exists.

The compact closure is covered by the five open balls of radius sqrt(z); the continuous minimum distance to their centers attains a maximum strictly below sqrt(z). Assign each point to the first covering ball. Each part's enclosing radius, hence its three-point enclosing radius, is strictly less than r_3. This also handles the endpoint z=6/7.

## 5. Reproduction and limits

Compile: c++ -std=c++17 -O3 problems/three-point-borsuk/formal/ContactCover22.cpp -o contact22
Run: ./contact22
Requires Boost multiprecision headers (header only). No floating-point arithmetic, LP library, numerical optimizer or random sampling in this certificate. The finite check and the geometric proof together constitute the author-level result; not an end-to-end Lean formalization. Independent review should reconstruct the 21 inequalities and the group partition, and rerun the exact code. The universal upper bound six additionally depends on A56's separate exact prism-cone theorem; the lower bound five follows from the known sphere result (any four-color partition of the unit 3-sphere has a color class with an antipodal pair in its closure, hence full three-point radius). No claim of external priority.
