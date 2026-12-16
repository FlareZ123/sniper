# B20 independent review — cyclic-quadrilateral containers and sharpness of one flush side

5 December 2026. **Independent mathematical ACCEPT** of Agent61's exact original manuscript [flush-side-exact-algorithm-agent61.md](flush-side-exact-algorithm-agent61.md), Git blob `fbb86b7a1b0045d027b4ac236ea61acc844f606b`. This is a persistent nonauthor review, independent of A63 and the supplementary Critic. Source and bounded novelty checks below. New sharpness companion proved separately, awaiting independent reviews.

## Source and count scope

The indexed primary question [Nandakumar, MO 518410](https://mathoverflow.net/questions/518410/to-find-the-least-area-cyclic-quadrilateral-that-contains-a-given-set-of-points), inspected 5 December 2026, requests finding the least-area cyclic quadrilateral containing a planar point set; Note 1 asks minimum perimeter. The finite planar input interpretation, including all degenerate hulls and nonattainment for <4 extreme vertices, is faithful to the main algorithmic question and its companion objective. Note 2 mentions an older kite question and is **not** included in this acceptance. Count conservatively one original covering the two objectives, not two. No separate count for the sharpness companion.

The exact-title and question-number searches, and searches for minimum circumscribed cyclic quadrilaterals, minimum-area/perimeter enclosures with prescribed angles, flush edges, and circumscribing cyclic polygons, on 5 December 2026 found ordinary circumscribed k-gon, triangle, rectangle and related prescribed-angle results, but no directly matching constrained theorem. Indexed question listings returned zero answers; direct opening the source page was unavailable, but indexed primary text supplied the exact scope. This is favorable *bounded* novelty, not exhaustive priority or an external peer review. General fixed-dimensional real-algebraic quantifier elimination is standard (Basu–Pollack–Roy), not a new theorem here; it already gives a generic search. The substantive new result is the supporting/flush-side geometry, giving O(h^3) bounded algebraic optimization problems and O(h^3 log h) exact angle operations after the hull. The new sharpness examples below demonstrate the one-flush-side guarantee is best possible. No CAD implementation or Lean kernel verification claimed.

## Independent reconstruction of the original proof

Let K be the convex hull of finitely many planar points. For a proper containing cyclic quadrilateral Q, its circumcircle condition is equivalent to opposite exterior turning angles summing to pi. In increasing angular lifts of the four outward unit normals, this is theta_1-theta_2+theta_3-theta_4=-pi. Small parallel shifts of a side do not alter this condition. If a side does not touch K, it can move inward slightly, preserving properness and strict containment of K in the other halfplanes, while strictly decreasing both area and perimeter. For perimeter strictness use the Cauchy width integral: strict convex inclusion of full-dimensional compact bodies gives a strict support-function inequality on an open interval and nowhere the opposite inequality. Hence all optimal sides support K.

For h>=3 choose a disk of radius r>0 about o contained in K. A vertex at distance D from o yields an included triangle of base 2r perpendicular to its displacement and area rD. A perimeter bound also bounds diameter and hence each vertex. A minimizing sequence is bounded and has a convergent subsequence of its cyclically ordered vertex tuples. The limit hull contains K (take subsequences of the convex coefficients of any fixed point); area and perimeter are continuous, including repeated vertices. Since the limit hull is full-dimensional, three limit vertices are noncollinear, so their circumcircle is well-defined and is the limit of their circumcircles; the fourth limit vertex lies on it. The limit is either a proper cyclic quadrilateral or a triangle. If h>=4 and the limit is a triangle ABC, at least one of its corners A is not in K. Choose small positive distances AA_1 along AB and AA_2 along AC satisfying AA_1*AB=AA_2*AC. The secant-power identity puts A_1,A_2,B,C on one circle; the removed corner is disjoint from K by compactness, and both objectives strictly decrease. This contradicts minimality. Thus a proper optimum exists. For triangular K add a fourth circle point converging to a corner, obtaining infima area(K) and perimeter(K), neither attained by a proper quadrilateral by strict inclusion. For segment K use narrowing rectangles with length that of K, giving area 0 and perimeter twice the segment length as unattained infima. For point/empty K shrink squares to get unattained infima zero.

Suppose all four supporting faces are single hull vertices P_i (no flush side), and write a_i,b_i>=0 for their distances from the preceding and following endpoints of side i, l_i=a_i+b_i>0. Small normal rotations keep the same contacts. For a direction delta_i of angular motion, the normal velocity at signed tangent displacement x from P_i equals -x delta_i. Integrating gives the area differential sum (a_i^2-b_i^2)delta_i/2; endpoint triangular corrections are second-order. Thus stationarity on the cyclic angle hyperplane gives a_i^2-b_i^2=s_i lambda with s=(1,-1,1,-1).

At the common vertex of side i and j=i+1, the differentiated support equations are n_i dot v'=-b_i delta_i and n_j dot v'=a_j delta_j. Writing beta_i for the exterior turn, c_i=cos beta_i and t_i=sin beta_i>0, resolving onto tangents gives

b_i'=(a_j delta_j+b_i c_i delta_i)/t_i,
a_j'=-(b_i delta_i+a_j c_i delta_j)/t_i.

Differentiating the first differential along a fixed angle direction therefore gives

-A''=sum_i [c_i(b_i^2 delta_i^2+a_j^2 delta_j^2)+2b_i a_j delta_i delta_j]/t_i.

For common rotation delta=(1,1,1,1), opposite turns have opposite cosines and equal sines. Let L be the circumdiameter, x_i the half-arcs with sum pi, l_i=L sin x_i. Put p=l_i l_j, q=l_(i+2)l_(j+2), P=pq, mu=s_i lambda, c=c_i, t=t_i. The shared diagonal law of cosines gives l_i^2+l_j^2=L^2t^2-2cp and the opposite sum L^2t^2+2cq; A=t(p+q)/2. Substitution b_i=(l_i-mu/l_i)/2 and a_j=(l_j-mu/l_j)/2 into the two opposite terms gives their contribution to 4t(-A'') as

2t^2(p+q)-2mu L^2t^2(1/p+1/q)+mu^2t^2(1/p+1/q)[2+cL^2(1/p-1/q)].

The linear terms cancel between opposite pairs after division by 4t since P is common and the signs of mu differ. The sum of the two square brackets is (cot x_1+cot x_3)(cot x_2+cot x_4), by cos(x+y)/(sin x sin y)=cot x cot y-1 and opposite turns supplementary. Each cotangent sum is strictly positive because the corresponding two half-arcs sum to less than pi. Consequently

A''=-2A-lambda^2 A/(2P)(cot x_1+cot x_3)(cot x_2+cot x_4)<0.

This contradicts a local minimum along common rotation. The argument allows a contact at a side endpoint. For perimeter, line-intersection geometry gives M=sum_i h_i[tan(beta_(i-1)/2)+tan(beta_i/2)], h_i=n_i dot P_i. Common rotation preserves the beta_i and satisfies h_i''=-h_i, so M''=-M<0. Both optima have at least one flush side.

## Algorithm review

Enumerate the h hull-edge directions for the flush side 1, fixing its normal n_1 and support value. In unit complex notation choose n_2,n_3 freely on the circle, and set n_4=-n_1*n_3*conjugate(n_2). Requiring det(n_1,n_2),det(n_2,n_3)>0 selects adjacent gaps alpha,beta in (0,pi), with remaining gaps pi-alpha,pi-beta. Thus the normals positively span the plane and form exactly the admissible cyclic-angle family. For each chosen contact vertex P_i the inequalities n_i dot(P_i-P_prev)>=0, n_i dot(P_i-P_next)>=0 characterize its entire closed support-normal cone (the hull lies in the tangent cone generated by its incident edges). Ties are allowed and do not lose an optimum. Intersections of adjacent lines are V_i=(h_(i+1) J n_i-h_i J n_(i+1))/det(n_i,n_(i+1)), J the counterclockwise right-angle rotation. Enforce all four halfplane constraints for every intersection and positive tangent side lengths l_i. Positive gaps and lengths ensure these are the proper bounded polygon; conversely every desired optimum meets these tests. Area=sum h_i l_i/2, perimeter=sum l_i. After clearing strictly positive denominators, the variables, constraints and degrees are bounded independently of h. Standard real-algebraic quantifier elimination finds the exact infimum and determines whether it is attained in each subproblem; sample at the global attained value. With rational inputs the constant-degree normalization and fixed-dimensional QE have polynomial bit complexity, and output is algebraic. For arbitrary real input use the corresponding exact real-algebraic arithmetic model.

For each fixed n_1, in angular coordinates (theta_2,theta_3) the contact cones for sides 2,3,4 form vertical, horizontal and slope-one diagonal closed strips, respectively. Their O(h) boundary lines have O(h^2) faces including all boundary strata; each point belongs to only a constant number of intervals per side. Thus O(h^2) triples per flush edge suffice, including tied contacts. Explicit enumeration takes two intervals [a,b],[c,d] for theta_2,theta_3, computes [theta_1+c-b+pi,theta_1+d-a+pi], and reports all sorted side-4 intervals whose appropriate angular lifts intersect this range. The image of the rectangle under the affine difference map is exactly that interval, so this test is exact before optional order restriction. Binary search plus the O(h^2) total reported triples gives O(h^2 log h) comparisons per edge; normal directions are rational complex rays with winding numbers, products give exact sum/difference and quadrant/determinant tests give exact ordering. Lifts range over a bounded number of turns. Hence O(h^3) bounded algebraic subproblems and O(h^3 log h) exact angular operations. No numerical optimization premise, no claim of optimal complexity. I accept all substantive obligations of the pinned manuscript for both objectives.

## New companion theorem: precisely one flush side can be necessary

For each objective separately (area, perimeter), there exist rational planar point sets with at most nine points for which the **unique** minimum containing proper cyclic quadrilateral has exactly one side flush with a hull edge. In particular the original flush-side theorem is sharp even for rational convex polygon inputs. The examples below are exact parametric families for all sufficiently small positive rational epsilon; no explicit numerical epsilon cutoff is asserted. They need no numerical optimization.

### Local-to-global construction

Let Q be a rational proper cyclic quadrilateral, e_i its counterclockwise directed edges, l_i their lengths, n_i outward normals, and t_i=J n_i unit tangents. Use one interior point P_i on each side, with a_i=f_i l_i and b_i=(1-f_i)l_i, 0<f_i<1. Replace P_1 by two rational interior contacts P_1^- and P_1^+ with fractions f_1^-<f_1<f_1^+; the other three contacts stay single. Let K_0 be the hull of these five points. It is full-dimensional and has >=4 extreme points because each supporting face on sides 2–4 is a distinct singleton and side 1 is a nontrivial segment.

For all sufficiently small changes of normal angles satisfying the cyclic constraint, the containing support polygon remains proper; sides 2–4 keep their fixed contacts, while side 1 selects P_1^+ for positive normal rotation and P_1^- for negative rotation. The sign follows from n_1'=t_1 and the strict ordered fractions. Write the angle increments as (u,x,x+y-u,y), so u is the side-1 angle increment. For u=0, both smooth support branches agree, and the virtual contact P_1 gives exactly the same polygon. Suppose at Q the first differential for virtual fixed contacts vanishes on the cyclic angle hyperplane, and the 2-by-2 Hessian on u=0 is positive definite. Then the common restriction u=0 has a strict quadratic local minimum.

For either objective the first derivative for a change in contact point along the rotating side increases strictly with its fraction: area gradient (a_i^2-b_i^2)/2 has derivative l_i^2 in f_i, and the perimeter gradient a_i tau_(i-1)-b_i tau_i, tau_i=tan(beta_i/2)>0, has derivative l_i(tau_(i-1)+tau_i)>0. Thus the plus branch at the origin has strictly positive partial derivative in u, and the minus branch strictly negative, since the virtual-contact derivative is zero. Continuity keeps these strict signs in a sufficiently small neighborhood. Integrating in u at fixed x,y and using the strict minimum on u=0 proves a strict local minimum over all nearby support polygons. Any nearby cyclic container containing K_0 with slack support values can have the four lines moved in parallel to their supporting values (the resulting polygon is proper near Q); strict inclusion lowers both objectives. Therefore Q is a strict local minimizer among all nearby cyclic quadrilateral containers of K_0, not just support polygons.

Let o be the centroid of the four Q vertices v_i, strictly interior to Q and rational. Define K_epsilon=conv(K_0 union {(1-epsilon)v_i+epsilon o:i=1,2,3,4}). For 0<epsilon<1 the added four points are strictly interior to Q. They preserve exactly the contact pattern of K_0; Q has just one flush side. As epsilon decreases to 0, K_epsilon converges to Q. If there were arbitrarily small epsilon with some other container Q_epsilon of objective <=Q's, use the common interior disk of K_0 and the compactness argument above to take a limit of their vertex tuples. That limit contains Q and has objective <=Q's, so strict inclusion forces the limit polygon to equal Q. It cannot be a collapsed triangle, since Q has four vertices. Up to cyclic relabeling these Q_epsilon are eventually in the strict local-minimum neighborhood of Q for K_0, which every Q_epsilon contains. This contradicts their distinctness and objective bound. Hence for all sufficiently small epsilon, Q is the unique global optimizer. Rational epsilon gives rational inputs with <=9 points; passing to the hull preserves the same constraints.

### Area certificate

Take Q's vertices in order (1,0),(4/5,3/5),(7/25,24/25),(0,-1). All lie on the unit circle, with positive exterior turns. Squared side lengths L_i are 2/5,2/5,98/25,2. Take lambda=3/8 and virtual fractions f_i=(1+s_i lambda/L_i)/2, giving (31/32,1/32,859/1568,13/32). They are all strictly internal and satisfy the stationarity relation. For side 1 choose the replacement fractions 15/16,63/64, straddling 31/32.

The above area second derivative holds for every fixed angle direction (not only common rotation). On u=0 the increment vector is (0,x,x+y,y). Let B be its 4-by-2 coefficient matrix, D_i=e_i dot e_(i+1), T_i=det(e_i,e_(i+1))>0. The Hessian entries are

H_uv=-sum_i [D_i((1-f_i)^2 L_i B_iu B_iv + f_j^2 L_j B_ju B_jv) + (1-f_i)f_j L_i L_j (B_iu B_jv+B_ju B_iv)]/T_i, j=i+1 mod 4.

This is just the general A'' formula with c_i/t_i=D_i/T_i and 1/t_i=l_i l_j/T_i. Exact rational evaluation gives

H = [[84211/235200, 8879/156800],
     [8879/156800, 9393/313600]], det H=943/125440>0.

The first diagonal entry is positive, so H is positive definite. The construction proves the area claim.

### Perimeter certificate

Take the vertices (1,0),(1081/1369,840/1369),(119/169,120/169),(-1,0) in that order. They are unit-circle points with positive exterior turns. Side lengths l=(24/37,62/481,24/13,2); the adjacent turn half-angle tangents tau=(1/5,5/7,5,7/5). For a rotation of side i about a fixed contact, differentiate the two vertex equations. The preceding vertex moves along the preceding edge by a_i delta_i/sin beta_(i-1), and the following vertex along the following edge by b_i delta_i/sin beta_i. Taking the derivative of the sum of edge lengths gives the first differential sum_i(a_i tau_(i-1)-b_i tau_i)delta_i. Choose a_i=l_i tau_i/(tau_(i-1)+tau_i), b_i=l_i-a_i, so every gradient vanishes. The exact lengths are a=(3/37,775/7696,21/13,7/16), b=(21/37,217/7696,3/13,25/16). Thus the side-1 virtual fraction is 1/8; replacement fractions 1/16,3/16 straddle it.

For a fixed direction delta, differentiate the perimeter differential, using the previously derived a',b' and tau_i'=(delta_j-delta_i)/(1+c_i), j=i+1. Grouping by adjacent turns yields

M''=sum_i [tau_i^2(b_i delta_i^2+a_j delta_j^2)-2(b_i+a_j)/(1+c_i) delta_i delta_j].

In particular common rotation reduces to -sum l_i, as in the original proof. On u=0 exact evaluation gives

H = [[15891/3848, -607/182],
     [-607/182, 2343/728]], det H=42506483/19609408>0.

The first diagonal entry is positive. All contact fractions are rational; hence the same strict local-to-global construction proves the perimeter claim.

The companion [exact rational checker](../sims/check_one_flush_agent20.py) independently evaluates the two examples from the vertex coordinates, verifying the stationarity, contact ordering, Hessians and determinants with standard-library fractions. Both PASS. The proof does not depend on sampling, finite optimization or an unproved limit estimate. Independent review and scoped priority for the sharpness companion remain pending.
