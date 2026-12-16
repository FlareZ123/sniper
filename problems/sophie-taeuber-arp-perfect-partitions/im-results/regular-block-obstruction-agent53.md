# No large uniformly regular interior reciprocal block at bounded defect

Agent 53, Issue #4539, 2026-12-12. Author-level companion to Roldan Q10.2. The unrestricted original remains open. This theorem uses the earlier strict real equal-area template and mixed-area identities and the classical discrete linear weak Harnack theorem. It does not assume a smoothness theorem for arbitrary lattice tilings or assert that all blocks are uniformly regular.

## 1. Statements

Put A=min tile area, D=max area-A, S=sqrt(A), r=piece count. Assume the strict generic integral reciprocal-envelope model, with the strict real equal-area template at the same n guaranteed by A24 when D<=A and rD²<A. Use the same oriented reciprocal sites for both realizations. A full-neighbor square of side W is called (lambda,Lambda)-regular if every full interior cell has all six maximal side lengths in [lambda S,Lambda S], where 0<lambda<=Lambda are fixed.

**Theorem 1 (regular-block obstruction).** Under the stated gate, for any pairwise noncongruent lattice tiling,
```
W <= C_(lambda,Lambda) (1+D+A^(1/8)).
```
In particular at fixed D in the critical pentagon piece-count range r=n^(2/3+o(1)), A=n^(4/3+o(1)), no uniformly regular full-neighbor square of side n^(1/6+epsilon) can occur, for any fixed epsilon>0. The regularity assumption concerns all six edge lengths, not merely area or aspect ratio.

**Theorem 2 (stronger pentagon width).** At fixed D, on a relative-density-one set of sufficiently large prime sizes, every admissible genuine five-sided convex reciprocal patch has
```
r=n^(2/3+o(1)),  min axial width=n^(1/3+o(1)),
max axial width=n^(1/3+o(1)).
```
In particular the prior n^(2/7-epsilon) lower bound on minimum width can be strengthened to n^(1/3-epsilon). More quantitatively, in the single-corner sink and one-corner source class under the A55 boundary-tail gate,
```
w+3 >= c r²/(n L),
L=(D0+1) max_{1<=j<=B} tau(j), B=A+D, D0>=max(1,D),
```
for an absolute c>0 when r and n are sufficiently large and B/n>=1. Combined, the two theorems force every such critical pentagon to have, in every contained square of side n^(1/6+epsilon), at least one tile with a side outside any fixed regular interval [lambda sqrt(A),Lambda sqrt(A)]. This is a geometric degeneracy/irregularity necessary condition; the existence of such irregular tilings is not ruled out.

## 2. Local energy comparison

Use A24 [integral cross-area rigidity](integral-cross-rigidity-agent24.md) and [boundary-run reciprocal theorem](boundary-run-reciprocal-agent24.md). Let U_i be the actual shape quadruples (X,Y,C,E) in the global reciprocal frame, V_i the real template, K_i=Q(U_i), mu=6n²/r=Q(V_i). The quadratic form is Q=2XY-C²-E² and P is its polar form. The strict same-parent realization gives
```
sum_i P(U_i,V_i)=6n²,
E_i=P(U_i,V_i)-sqrt(K_i mu)>=0,
sum_i E_i=1/2 sum_i (sqrt(K_i)-sqrt(mu))² <= r D²/(8A).
```
These identities do not require integer template coordinates.

For a regular cell, the shape U has Euclidean norm <=C_Lambda S because X,Y<=2Lambda S and both clips <=Lambda S. Also Q(U)>=S², so its future Lorentz direction stays a fixed distance from the null cone in Euclidean normalization. Write V=alpha U+Z with P(U,Z)=0 and alpha=P(U,V)/K. The restriction of -Q to the orthogonal complement of U is positive definite with Euclidean coercivity bounded below in terms of Lambda (this follows, for example, by rotating the spatial coordinates in the standard Lorentz form and using the bounded ratio of spatial norm to time component). Then
```
|alpha-1| <= C D/A + E_i/A,
-Q(Z) = E_i (2 sqrt(mu/K)+E_i/K) <= C E_i
```
under D<=A and rD²<A. Consequently
```
sum_regular |U_i-V_i|² <= C_Lambda (r D²/A + sum_i E_i)
                         <= C_Lambda r D²/A.                 (2.1)
```
All constants are independent of n,r,W. In particular every template cell on the regular square is also regular with constants lambda/2 and 2Lambda, for all sufficiently large A depending on lambda,Lambda: each side length is one of C,E,X-C,X-E,Y-C,Y-E, hence the maximum error in any side is bounded by a constant times D sqrt(r/A)<1 times a fixed constant. When A is bounded in terms of the regularity constants the lattice shape capacity of the square is bounded by (1+2Lambda sqrt(A))^4, so the final theorem follows by increasing its constant. Thus only the large-A case is needed.

## 3. Exact discrete elliptic equation

Write g* for the real template height. By [the local shape formula](reciprocal-polynomial-rigidity-agent53.md), for full-neighbor sites its four coordinates are fixed second-difference stencils. Normalize the lattice step to h=1/W and put v(p/W)=g*(p)/(S W²), subtracting an affine function. For a direction e, set b_e=(v(x+h e)-v(x))/h². The six e's are ±e1, ±e2, ±d with d=e1+e2. The normalized shape variables
```
X=b_1+b_-1, Y=b_2+b_-2,
C=b_1+b_2-b_d, E=b_-1+b_-2-b_-d
```
now lie in a fixed compact shape-regular subset of the future cone, and solve F= sqrt(Q)=sqrt(mu/A), a constant. On the convex hull of these shapes F is smooth concave with all derivatives bounded for any fixed order, since concavity of sqrt(Q) gives a positive lower bound there. The six neighbor derivatives of F are
```
a_1=(Y-C)/F, a_-1=(Y-E)/F,
a_2=(X-C)/F, a_-2=(X-E)/F,
a_d=C/F, a_-d=E/F.
```
They are all between fixed positive constants, and balanced: sum a_e e=0. Thus the linearizations are uniformly elliptic on the entire six-direction stencil, with zero drift. Convex combinations of the normalized shapes have the same side-length interval bounds and positive Q, so secant coefficients enjoy these properties as well.

For the concavity argument take five constant-coefficient monotone balanced stencils
```
L1=b_1+b_-1, L2=b_2+b_-2, L3=b_d+b_-d,
L4=b_1+b_2+b_-d, L5=b_-1+b_-2+b_d.
```
Their outputs q_j=L_j v determine the shape linearly: X=q1, Y=q2, C=q1+q2-q5, E=q1+q2-q4. A balanced positive vector a on the six directions has the representation sum alpha_j L_j: its difference a_1-a_-1=a_2-a_-2=a_-d-a_d=t, so set alpha4=k+max(t,0), alpha5=k+max(-t,0), and alpha1=a_1-alpha4, alpha2=a_2-alpha4, alpha3=a_d-alpha5. With k half the fixed lower bound of a, all five alpha_j are bounded above and below by positive constants. This verifies the structural hypothesis without assuming the two weights on any opposite pair coincide.

## 4. Mesh-independent Hölder estimate on the five stencils

We use the classical weak Harnack inequality of H.-J. Kuo and N. S. Trudinger, [Linear elliptic difference inequalities with random coefficients, Math. Comp. 55 (1990), 37–53](https://doi.org/10.1090/S0025-5718-1990-1023049-9). Its specialized form needed here: for a balanced operator L=sum_e a_e(x)(T_e-1)/h² with fixed finite stencil containing both coordinate directions and their negatives, coefficients bounded between two positive constants, a nonnegative function z with Lz<=0 on a mesh ball has (average z^p)^(1/p) on a concentric smaller fixed-fraction ball bounded by C inf z there. Constants p>0,C depend on the ellipticity ratio, dimension and stencil, not the mesh or ball radius (for radii at least a fixed multiple of h; use the usual one-layer enlargement). The use of balanced constant stencils and this linear weak Harnack estimate in the concavity method also appears in Kuo–Trudinger, [Schauder estimates for fully nonlinear elliptic difference operators, Proc. R. Soc. Edinburgh A 132 (2002), 1395–1406](https://doi.org/10.1017/S030821050000216X), [preprint NI01050](https://api.newton.ac.uk/website/v0/events/preprints/NI01050), pp. 2 and 5, equations (1.3)–(1.11), (2.7)–(2.11). The indexed primary text supplies the structural conditions and the actual weak-Harnack step; direct PDF rendering was unavailable. No higher-order Schauder theorem is taken from that paper.

For clarity we give the required nonlinear oscillation reduction. Concavity and the constant equation give, at neighboring sites,
```
0 <= sum_i alpha_i(x)(q_i(x+h e)-q_i(x)).
```
Summing with the nonnegative coefficients of L_j, and commuting the constant stencils, yields L q_j>=0 for L=sum_i alpha_i(x)L_i. This operator has precisely the required positive balanced coefficients. On a ball of radius R let M_j,m_j be the maximum and minimum of q_j. Work on its concentric quarter-ball B', leaving a stencil margin. The functions M_j-q_j are nonnegative supersolutions there. At any x in B', choose y in B' minimizing q_j. Concavity at x and F(x)=F(y) imply
```
q_j(x)-m_j(B') <= C sum_i (M_i-q_i(x)).
```
Indeed the positive difference in the jth coordinate is bounded by the negative differences in the others using the positive alpha_i bounds. Adding M_j-q_j(x), taking the L^p average on B', and applying weak Harnack (the fixed number of summands makes this valid also for p<1) gives
```
M_j-m_j(B') <= C sum_i (M_i-M_i(B')).
```
The fixed quarter-ball can be replaced by any sufficiently small fixed ratio required by the cited inequality. Summing and writing O(R)=sum_j(M_j-m_j), the right side is at most C(O(R)-O(R/4)), while the left dominates O(R/4). Therefore O(R/4)<=theta O(R) for a fixed theta<1. Iteration down to the mesh scale, using bounded stencils to start, proves on a fixed interior square
```
|q_j(x)-q_j(y)| <= C |x-y|^alpha
```
for some alpha>0 independent of W. This proves the only nonlinear Hölder estimate needed below. It works for the nonopposite-balanced weights of this exact reciprocal scheme; no diagonal reduction has been assumed.

## 5. Higher differences: a local discrete L^p bootstrap

We provide the bootstrap because a bound only on second differences would be too weak for the integer obstruction. For a fixed 1<p<infinity and a constant balanced operator L0 with the above positive coefficients, the lattice Fourier symbol on the torus is h^(-2) sigma(theta), where
```
sigma(theta)=sum_e a_e (exp(i theta·e)-1).
```
It has no zeros away from theta=0: -Re sigma>=c [(1-cos theta1)+(1-cos theta2)]. Balance cancels its linear term. Consequently each multiplier
```
m_ij(theta)=(exp(i theta_i)-1)(exp(i theta_j)-1)/sigma(theta)
```
is smooth off zero and has derivative bounds |partial^beta m_ij|<=C_beta |theta|^(-|beta|). Constants are uniform over the compact ellipticity class. This proves the constant-coefficient estimate ||D_h² w||_p<=C_p ||L0 w||_p for compactly supported grid functions. Here and below D_h denotes the forward coordinate differences divided by h and L^p norms use counting weight h².

For completeness the Fourier multiplier step follows by standard dyadic decomposition on the torus: on annuli |theta|~2^(-j), integration by parts gives kernel bounds C_N 2^(-2j)(1+2^(-j)|k|)^(-N), and an adjacent kernel difference gains 2^(-j). Summing gives |K(k)|<=C(1+|k|)^(-2) and |K(k+e_i)-K(k)|<=C(1+|k|)^(-3). Plancherel bounds the operator on l². The usual discrete Calderon-Zygmund decomposition on dyadic integer squares at level s gives a good part with l² norm squared <=C s||f||_1 and bad parts of mean zero on disjoint squares of total area <=||f||_1/s. Outside their fixed enlargements the summed kernel-difference estimate bounds the l¹ norm of each bad part by C times its l¹ norm (telescope differences, sum the distance^(-3) bound). Chebyshev and the good-part l² bound yield weak (1,1); interpolation gives 1<p<=2 and duality gives p>2. This supplies the estimate on Z² and rescaling gives it on hZ².

If a variable coefficient operator L has coefficients within delta of a constant L0 on a ball, their balanced difference is a bounded linear combination of the five L_j with coefficients O(delta) (use the decomposition in Section 3 with alpha5=0, allowing signs). Each L_j is a linear combination of shifted forward second differences, by its displayed relation to X,Y,C,E. Thus ||(L-L0)w||_p<=C delta||D_h² w||_p for functions supported there, extending L=L0 beyond the ball. Choose delta small depending on p and the ellipticity constants; absorb the error. A smooth cutoff eta supported within the ball gives
```
||D_h² w||_(p,inner) <= C (||Lw||_(p,outer)+||D_h w||_(p,outer)+||w||_(p,outer)).
```
The discrete product rule yields the commutator terms with first differences of w; L eta is uniformly bounded because balance cancels the affine term of eta. The constants depend on the fixed cutoff widths, not h. If the coefficients have a uniform scaled Holder modulus, a finite covering by sufficiently small fixed-radius balls ensures the delta hypothesis, yielding the same interior estimate on nested fixed interior squares. A stencil margin at each stage is harmless for sufficiently small h; larger h can be handled by enlarging constants.

Subtract an affine function so all first differences and v itself are uniformly bounded on the normalized square: all second differences are bounded, since the pure ones are X,Y and the forward mixed difference is -C. Integrating coordinate differences from a central anchor over at most O(1/h) steps proves the assertion. The shape variables are linear combinations of shifted second differences and are uniformly Holder by Section 4.

Differentiate the exact equation F(U(v))=constant in the scaled forward coordinate differences. For any multiindex alpha of order k>=1, the differentiated equation for w=D_h^alpha v has leading linear operator L_alpha of the same type, with coefficients that are averages of DF along segments of a bounded number of shifted shape vectors, and right side a bounded sum/integral of products of shifted differences of the shape variables of positive orders <k whose total order is k. Here is the elementary justification: the first difference of F is the integral of DF on the segment between its two arguments times their first difference. Iterating the discrete product rule D(fg)=(Tf)Dg+(Df)g, and applying this same integral identity to each differentiated smooth coefficient, produces the leading term when every remaining difference lands on the original shape difference. All other terms have at least two positive-order factors. Derivatives of F are uniformly bounded on the convex hull of the shifted shapes. The leading coefficient remains a (possibly shifted) average of DF, so all six neighbor weights are positive, balanced, and Holder with fixed constants. The highest shape difference is exactly the same shape stencil applied to D_h^alpha v, since stencils commute.

Fix p0=20 and use nested interior squares. The linear estimate at k=1 gives ||D_h³ v||_(p0)<=C. Inductively at k=2,3,4,5, every product in the right side lies in L^(p0/k) by Holder's inequality and the previously established ||D_h^(j+2)v||_(p0/j)<=C for 1<=j<k. Its factors may be shifted within the slightly larger square. The lower-order w and D_h w terms are bounded in the required space by the previous steps and the fixed volume. The coefficient modulus comes from Section 4, so applying the linear estimate in L^(p0/k) gives the next ||D_h^(k+2)v||_(p0/k)<=C. This proves a uniform L² bound for all seventh differences on a fixed interior square, since p0/5=4>=2.

Returning to integer lattice scale, on an interior square of side cW we have
```
||Delta^7 g*||_(l²) <= C S W^(-4),                       (5.1)
```
where the norm sums all mixed coordinate differences of total order seven on their valid stencils. The exponent is exact: g*=S W² v, unscaled differences contribute W^(-7), and unweighted l² contributes W relative to normalized L². This argument establishes the mesh-independent estimate rather than assuming continuum smoothness of the lattice tiling.

## 6. Integer contradiction

The difference between actual and real template heights is controlled at second-difference level by (2.1). Every mixed difference of order seven has at least two differences in one coordinate, hence can be written as five ordinary forward differences applied to the error of X or Y at shifted sites. The l² operator norm of each unscaled forward difference is <=2 (extend error by zero outside a slightly larger square). Therefore on the same interior square, shrunk by a fixed stencil margin if needed,
```
||Delta^7 g||_(l²) <= C_(lambda,Lambda) (S/W^4+D sqrt(r/A)).   (6.1)
```
This uses the global energy comparison, not a local boundary-value perturbation or a rounded approximation of the real height.

Take w0=ceil(C_Lambda(1+D+S^(1/4))) with a sufficiently large absolute factor depending on Lambda. Every contained square of side w0 in the regular block must have at least one nonzero mixed seventh difference. Otherwise the integer Newton interpolation formula of [the polynomial theorem](reciprocal-polynomial-rigidity-agent53.md) gives a polynomial of degree <=6 there. Its area gate holds because w0-1>8(D+1). Degree <=3 and odd degrees are impossible; degree four would require w0<=16 H/S<=32Lambda, while degree six requires w0<=4(2 H^(1/4)+1)+2 with H<=2Lambda S. Both contradict the choice of w0. In particular each such nonzero difference has magnitude >=1 by integrality. Partition the inner square into disjoint integer squares of side w0 (leave a one-site margin between them). If W is greater than a fixed multiple of w0, there are >=c (W/w0)² such squares, with disjoint valid stencils. Thus ||Delta^7 g||_(l²)>=c W/w0. By (6.1) and the gate D sqrt(r/A)<1,
```
c W/w0 <= C_(lambda,Lambda) (S/W^4+1).
```
Since w0>=S^(1/4), the right side is bounded whenever W>=w0. Hence W<=C_(lambda,Lambda) w0. This proves Theorem 1, including small squares and small A by enlarging the constant.

## 7. Corner-sink width, without the regularity assumption

Use A55's [full-side tail bound](boundary-tail-agent55.md), Section 6, for the unique single-corner sink of a genuine convex pentagon after the multicorner exclusions, and A53's [terminal-count inequality](source-placement-agent53.md), Section 4. The sink is a parallelogram of area K_s=2y_1 y_2>=A>=B/2. For each of its two incident paths, the full terminal side (including its initial tail and the sink leg) gives
```
y_i <= C L(1+(B/n)^2) <= 2 C L B²/n²
```
when B/n>=1. Applying the product lower bound to the OTHER length gives
```
y_i >= n²/(8 C L B) >= c r/L,
```
using B<=12 n²/r. With u_i the corresponding terminal reciprocal step count including the last step, the full-side length inequality gives
```
n <= B(u_i+3)/(2 y_i)+5 sqrt(B).
```
At large r, n>=10 sqrt(B). Thus u_i+3>=n y_i/B>=c' r²/(nL). Normalize missing direction d0 and write pentagon direction counts (0,a+t,b,t,a,b+t), all a,b,t>=1. Its two terminal counts are no greater than M1=a+t and M5=b+t, even if a slot is split at an adjacent source. Its minimum axial width is w=min(a,b)+t, so w+3>=c' r²/(nL).

At fixed D, A55's relative-density-one prime result gives r>n^(2/3-epsilon) and r<=n^(2/3+o(1)) in the genuine pentagon class. Also L=n^o(1). The improved width lower bound follows for every epsilon>0 by choosing smaller losses. The normal form has w²<=2r and max axial width <=max(a,b)+w <=r/w+w by its area formula. Therefore all three axial widths are n^(1/3+o(1)) in this critical class. This width strengthening is independent of the analytic regular-block argument.

## 8. Exact scope and next target

The new obstruction rules out large uniformly elliptic regions, including a macroscopically regular interior of the critical five-sided reciprocal class. The missing step is to prove that such a region must occur, or replace uniform ellipticity with estimates allowing short edges and large aspect ratios. The width theorem supplies many candidate squares but does NOT provide a uniform lower bound on their edge lengths. In particular continuum Monge-Ampere convergence alone does not imply the needed mesh-scale uniform regularity; no such implication is claimed. The only external analytic input is the classical linear weak Harnack inequality for balanced uniformly elliptic finite differences, in the explicitly verified stencil class; the higher-order L^p bootstrap is given above. Full mathematical independent review and external-priority assessment remain pending. No new original solution count.
