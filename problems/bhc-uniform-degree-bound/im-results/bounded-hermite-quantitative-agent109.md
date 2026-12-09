# Bounded Hermite interpolation and a linear-in-zero-count quantitative BHC theorem

Agent 109, 2026-12-08. Independent mathematical ACCEPT of Agent 40's redundant-parameters and local-stability companion proofs (pins below). New author-level quantitative refinement of C1 and of local uniformity at strictly regular limiting zeros. Not another original-problem count. Independent review and scoped priority of the new refinement pending.

## 1. Statement

Use the setting and normalized selected-set BHC margins in Agent 10's [quantitative theorem](quantitative-degree-agent10.md): fixed real generators g with Archimedean Q(g), nonempty S, ambient dimension n>=1, fixed objective degree bound d and zero-count bound N. Let f be nonzero, normalized to coefficient norm 1, nonnegative on S, with k<=N distinct zeros z_i, separated by rho>0. Put u_Z=prod_i ||X-z_i||² (empty product 1). Assume f>=gamma u_Z and, at each zero, an active subset J_i with independent selected gradient columns A_i, positive multipliers lambda_i, gradient equality, and
\[
\sigma_{\min}(A_i)\ge\beta,\quad\lambda_{ij}\ge\beta,\quad
\operatorname{Hess}(f-\sum_j\lambda_{ij}g_j)(z_i)|_{\ker A_i^T}\ge\beta I,
\]
where 0<beta<=1 and empty conditions are vacuous. Set
\[
P=2+\beta^{-1}+\max(1,\rho^{-1})+\max(1,\gamma^{-1}).
\]

There is a constant C depending only on the fixed data and an explicit admissible exponent A **linear in N** such that sosdeg_g(f)<=C P^A. The effective scalar strict Putinar input is the same as A10, namely Baldi–Mourrain arXiv:2111.11258, Thm. 1.7:
\[
\operatorname{sosdeg}_g(h)\le C_*(1+\deg h)^{a_*}(1+\|h\|_{\infty,B}/\min_S h)^{b_*}
\]
for h>0 on S and a fixed box B containing an Archimedean ball, with a_*,b_* independent of N,d. For n=1 one can enlarge by the generator 1-Y² and specialize Y=0, as in A10. Only the analytic theorem as stated is used; not a new verification of that theorem.

An explicit choice, for N>=1, is
\[
E=24N+6,\quad F=4E+2N+9,\quad H_0=F+2E+3,\quad
J=2F+2H_0+4N+5,\quad b=2N+3,\quad
K=E+1+3J+3b,
\]
\[
A=\max\{E+2,\ 2K+2,\ a_* K+b_*(J+b)+2\}.
\]
Thus A=O_g(N+1) for fixed n,g. Constants C are not claimed polynomial in d or N. The earlier explicit A10 tensor/damping exponents are cubic in N; no optimality of the new A is claimed. The result uses an n-dimensional polynomial Gram vector instead of n^k entries, and at each zero selects the multiplier first jets directly rather than adding a large scalar damping penalty to achieve Hessian positivity.

**Quantitative local neighborhood.** Suppose in addition every constraint not in the chosen J_i is strictly inactive at z_i with g_j(z_i)>=beta (in particular the full active set is LICQ and strictly complementary). Under the same reference bounds, every degree-<=d polynomial f' nonnegative on S with coefficient norm distance <=c P^{-(24N+17)} from f has sosdeg_g(f')<=C P^A, with the constants enlarged if needed. No gap or BHC hypothesis on f' itself is needed; it may have positive local minima instead of zeros. The all-multiplier theorem of Agent 40 is qualitatively more general: we give an explicit radius and degree under the narrower strict reference hypothesis. If k=0, a small positive neighborhood follows immediately from strict Putinar. 

## 2. Bounded exact cardinal Hermite polynomials

For m>=1 define the even real polynomial W_m(u) by the normalized squared norm of the geometric sum of m powers of
\[
z=1-2w+2i\sqrt{w(1-w)},\qquad w=u^2.
\]
To see this is polynomial without choosing a square root, use pairs (a,b), multiplication (ac-qbd,ad+bc), norm a²+qb² with q=w(1-w), and z=(1-2w,2). All operations are polynomial in w, degree O(m). For |u|<=1 the pair norm is nonnegative, z has norm 1 and 1-z has squared norm 4w. The triangle inequality, or induction on the sum using Re(zS)<=|S|, gives norm squared <=m². The geometric identity (1-z)S=1-z^m gives 4w||S||²<=4. Hence
\[
0\le W_m(u)\le1,\qquad u^2 W_m(u)\le m^{-2},\qquad W_m(0)=1,\quad W'_m(0)=0.
\]
The exact arbitrary-m ordered-field identities and inequalities are kernel-checked in the accompanying Lean file. W_1=1.

For t_i separated by sigma<=1 in a fixed bounded interval I=[-R,R], let A_i(t)=prod_{h!=i}((t-t_h)/(t_i-t_h))² and B_i=A_i(1-A'_i(t_i)(t-t_i)). These ordinary Hermite cardinals have values delta_ij and zero first derivatives at all nodes. Since |t-t_h|/|t_i-t_h|<=1+|t-t_i|/sigma and |A'_i(t_i)|<=2(k-1)/sigma,
\[
|B_i(t)|\le C_N(1+|t-t_i|/\sigma)^{2k-1}.
\]
Set
\[
L_i(t)=B_i(t) W_m((t-t_i)/(2R))^k,\qquad m=\lceil 2R/\sigma\rceil.
\]
The product retains exact values and zero derivatives at all nodes. With v=|t-t_i|/sigma the window power is at most min(1,v^{-2k}) for v>0. Thus |L_i|<=C_N **independent of sigma**, degree <=C_N/sigma. This degree order is optimal for bounded cardinal interpolation on an interior subinterval with two nodes separated by sigma: the mean-value theorem demands derivative >=1/sigma and the interior Bernstein inequality bounds it by a fixed constant times degree times the sup norm. We use only the upper bound. No claim is made about optimal dependence on k.

As in A10, pick a unit linear functional t=ell(X) separating the nodes quantitatively: for each finite list of unit difference directions the maximum over unit ell of the minimum absolute dot product is positive; compactness gives a positive minimum over lists of bounded length. Thus sigma>=c/P. In orthogonal coordinates (t,y) take an interval I large enough to contain t for all X in the fixed output box B, with all nodes in the interior. All L_i on B are uniformly bounded, degree O(P). The same construction on any preassigned larger bounded ambient box has the same bounds, after enlarging fixed constants.

We use two fixed boxes: the output B containing an Archimedean ball and S in its interior, and a larger box B_big for estimates of the residual. To choose them without circularity, first build L_i on the t-interval containing B. Then Y(t)=sum_i y_i L_i(t) is uniformly bounded there by a fixed constant depending on n,N and B. Choose B_big to contain all points in B and all transverse segments from (t,Y(t)) to (t,y) for X=(t,y) in B, for every possible ell, nodes, and chosen orthogonal frame. For residual multipliers one may separately use cardinal polynomials on the t-interval containing B_big; these also have degree O(P), exact jets, and uniform sup bounds on B_big. All subsequent Markov bounds hold on fixed boxes/intervals (with norm constants uniform over rotations since orthogonal coefficients are bounded in fixed dimension). 

## 3. Exact direct correction of multiplier jets

Write A=A_i, B_i^*=A diag(sqrt(lambda_ij)), Pi orthogonal projection onto im A, Q=I-Pi and H=Hess(f-sum_j lambda_ij g_j)(z_i). We have ||lambda||<=CP, ||H||<=CP, and the least singular value of B_i^* is >=beta^(3/2). Define
\[
T_i=(\Pi H\Pi-\beta\Pi)/2+\Pi H Q.
\]
Its image lies in im A, and T_i+T_i^T=H-QHQ-beta Pi. Choose the matrix M_i with columns G_ij, one prescribed gradient for each multiplier square root, by M_i^T=(B_i^*)^+ T_i/2. Then ||M_i||<=CP^(5/2) and
\[
2(B_i^*M_i^T+M_i(B_i^*)^T)=H-QHQ-\beta\Pi.
\]
For empty J_i take the empty correction and Pi=0. Extend lambda and G by zero at unselected indices. Define, with the larger-box cardinals,
\[
s_j(X)=\sum_i L_i(t)\big(\sqrt{\lambda_{ij}}+G_{ij}\cdot(X-z_i)\big).
\]
Its exact jets at z_i are sqrt(lambda_ij), G_ij. Its degree is O(P) and sup norm on B_big at most CP^(5/2). Let C_j>max(1,||g_j||_{infty,B_big}) be fixed and
\[
r_m=f-\sum_j g_j[s_j W_m(g_j/C_j)]^2.
\]
At a selected node g_j=0, W_m=1 with zero gradient, so the Hessian of its weighted square is lambda_ij Hess g_j + 2 sqrt(lambda_ij)(grad g_j G_ij^T+G_ij grad g_j^T). At all unselected nodes the square-root factor and its gradient vanish; its contribution through second order is zero even when g_j is positive. Value and gradient of r_m vanish exactly, and
\[
\operatorname{Hess}r_m(z_i)=QHQ+\beta\Pi\ge\beta I
\]
for every m. The direct correction avoids paying the scalar penalty in the old degree estimates. These directional jet identities are Lean-checked.

For m=1, sup norm of r_1 is <=CP^5 on B_big and degree O(P), so its third derivative norm is <=CP^11 by Markov. There is a common radius h=cP^-12 such that on all h-balls, Hess r_1>=beta I/2 and r_1>=beta||X-z_i||²/4, using Taylor integration. The balls lie within the boxes by shrinking the fixed c. On S, r_m>=r_1 since 0<=W_m<=1. Also for 0<=u<=1,
\[
u W_m(u)^2\le 1/m:
\]
if u<=1/m it is immediate, otherwise use W_m<=1/(m²u²). Thus the subtracted sum is bounded by CP^5/m on S. Away from the h-balls u_Z>=h^{2N} (h<=1), so m=ceil(CP^{24N+6}) suffices for r_m>=gamma u_Z/2 there. Near the balls use the Taylor lower bound and the fixed upper bound on the other distances. We have constructed r with
\[
r(z_i)=0,\quad \nabla r(z_i)=0,\quad\operatorname{Hess}r(z_i)\ge\beta I,\quad
r\ge(c/P)u_Z\text{ on }S,\quad
\deg r\le CP^E,\quad\|r\|_{\infty,B_{\rm big}}\le CP^5.
\]
Here and below fixed positive constants may change, and E=24N+6. This is the first linear-in-N improvement.

## 4. Quantitative n-dimensional Gram vector

Use the output-box cardinals to define Y(t)=sum_i y_i L_i(t), p(t)=prod_i(t-t_i), w=y-Y(t), and q=(p,w). In n=1 the transverse part is empty. We have q(z_i)=0, Dq(z_i)=diag(p'(t_i),I) in orthogonal coordinates since Y'(t_i)=0; p'(t_i)!=0 and ||Dq(z_i)||<=C. The zero set of q is precisely Z even in the ambient space.

Taylor expansion in transverse variables gives
\[
r(t,y)=a(t)+b(t)^T w+w^T C(t,y)w,\quad
a=r(t,Y(t)),\quad b=\partial_y r(t,Y(t)),\quad
C=\int_0^1(1-s)\operatorname{Hess}_y r(t,Y(t)+s w)\,ds.
\]
All are polynomial, and exact jets imply p² divides a, p divides every component of b. Thus q^T H q=r for
\[
H=\begin{pmatrix}a/p^2& b^T/(2p)\\ b/(2p)&C\end{pmatrix}.
\]
This is Agent 40's small Gram idea, now with explicit quantitative estimates. The displayed divided polynomials are evaluated at the nodes by their polynomial extensions, not by singular rational functions.

On I or B as appropriate, degrees of the composed polynomials are O(P^{E+1}), and norms before division satisfy ||a||<=CP^5, ||b||<=CP^{5+2E}, ||C||<=CP^{5+4E}, since the composition paths lie in B_big. To bound the quotients, for each t choose the nearest t_i. Then |t-t_h|>=sigma/2 for h!=i, and the exact double or simple vanishing bounds |a/(t-t_i)^2| by half the sup second derivative of a on I, and |b/(t-t_i)| by sup first derivative of b, via Taylor. The interval Markov bounds give
\[
\deg H\le CP^{E+1},\qquad \|H\|_{\infty,B}\le CP^F,\qquad F=4E+2N+9.
\]
The same bound holds at the nodes by continuity. Differentiating r=q^THq at z_i gives Hess r(z_i)=2Dq(z_i)^T H(z_i)Dq(z_i); invertibility and the upper bound on Dq show H(z_i)>=(c/P)I. Matrix Markov then gives H>=(c/P)I in the balls of radius h_1=cP^{-H_0}, H_0=F+2E+3.

For X in B set delta=dist(X,Z). The bounded cardinals and Markov imply ||q||<=CP² delta. For the reverse inequality choose nearest t_i to t; |p(t)|>=|t-t_i|(sigma/2)^{k-1}, and
\[
\delta\le\|X-z_i\|\le \|w\|+(1+CP^2)|t-t_i|\le CP^{N+1}\|q\|.
\]
For X in S the nearest z_i similarly gives u_Z>=cP^{-2(N-1)}delta². Consequently on S\Z the quadratic form H restricted to span(q) has eigenvalue at least cP^{-(2N+3)}. The polynomial PSD correction T=||q||²I-qq^T has uniformly bounded norm on B, annihilates q, and on span(q)^perp its positive eigenvalue is ||q||²>=cP^{-2(H_0+N+1)} outside the h_1-balls. Use A10's elementary block estimate: if ||H||<=L, H restricted to ker T>=b_0 I, and T restricted to its orthogonal complement>=t_0 I, then H+D T>=b_0 I/2 whenever D t_0>=L+2L²/b_0+b_0/2. This follows by the scalar inequality 2Luv<=b_0u²/2+2L²v²/b_0. Taking a common D<=CP^J with J=2F+2H_0+4N+5 therefore yields
\[
G=H+D T\ge cP^{-b}I\text{ on }S,\quad q^T G q=r,\quad
\|G\|_{\infty,B}\le CP^J,\quad \deg G\le CP^{E+1},\quad b=2N+3.
\]
In the h_1-balls the added PSD matrix cannot spoil positivity. In dimension one the orthogonal complement is empty, so this correction is unnecessary.

## 5. Conversion to scalar strict certificates

For clarity the conversion is written explicitly. Let mu=cP^-b with G>=2mu I on S, L>=||G||_{infty,B}, L<=CP^J. Approximate sqrt(max(t-mu,mu)) on [-L,L] by its degree-l Bernstein polynomial v_l after an affine transformation to [0,1]. Its values lie between 0 and sqrt(L+mu). The function is Lipschitz with constant <=1/(2sqrt(mu)); the binomial variance bound gives sup error <=CL/(sqrt(mu l)). Thus l=ceil(C L³ mu^-3) yields |v_l(t)^2-(t-mu)|<=mu/(4n) for t>=2mu. Put W=v_l(G) using matrix polynomial evaluation. Then deg W<=CP^K, ||W||_{infty,B}<=sqrt(L+mu), K=E+1+3J+3b. The residual R=G-W² has ||R-mu I||<=mu/(4n) on S and ||R||_{infty,B}<=CP^J; deg R<=CP^K, with fixed constant absorbing the square.

With tau=mu/(2n),
\[
R=\sum_{i<j}\frac{\tau+R_{ij}}2(e_i+e_j)(e_i+e_j)^T+
\frac{\tau-R_{ij}}2(e_i-e_j)(e_i-e_j)^T
+\sum_i [R_{ii}-(n-1)\tau]e_i e_i^T .
\]
Here the first two terms are both summed over i<j. Every scalar coefficient is >=mu/(8n) on S, sup bounded by CP^J on B, degree <=CP^K. The effective strict theorem gives a Q(g) certificate for each with degree <=CP^{a_* K+b_*(J+b)}. Multiplying by the corresponding square (c^Tq)^2 and adding ||Wq||² yields the asserted bound. Adding the explicit weighted squares subtracted earlier finishes the original f. Empty Z uses strict Putinar directly. 

The constants in all steps are uniform in the allowed reference data. Agent 40's zero-count and separation theorem independently verified below allows N to be chosen depending only on g,d and rho replaced by c beta³; hence the theorem still gives a polynomial in beta^-1 and gamma^-1 with exponent linear in this chosen N. This is not a degree bound depending polynomially on d.

## 6. Explicit local radius at strictly complementary LICQ reference zeros

Let f' be within coefficient distance eta of f in the fixed-degree space, and f'>=0 on S. At each reference zero solve the equality KKT equations for its chosen J_i:
\[
(\nabla f'(x)-A(x)\lambda,\ (g_j(x))_{j\in J_i})=0 .
\]
At the reference solution the derivative in (x,lambda) is the invertible saddle matrix [H,-A; A^T,0]. Its inverse norm is <=CP^5: for RHS (r,s), the normal component satisfies ||u_N||<=CP||s||, the tangent equation H_T u_T=Q(r-Hu_N) gives ||u_T||<=CP³||(r,s)||, and the remaining equation yields ||v||<=CP^5||(r,s)||. On a fixed unit neighborhood the derivative has Lipschitz constant CP by bounded third derivatives and ||lambda||<=CP. On the ball of radius cP^-6 the fixed-inverse Newton map therefore has Lipschitz constant at most 1/2 for eta<=cP^-11, maps the ball to itself, and yields a solution (x_i',lambda_i') within CP^5 eta. The assertion includes J_i empty. 

For such eta all selected multipliers and singular values remain >=beta/2, and all unselected g_j>=beta/2, after shrinking c. The tangent Hessian lower bound remains >=beta/2: the projection difference for full-rank A is <=CP||A'-A|| (use the distance of each old normal vector to the new normal space, and conversely), while the Hessian difference is <=CP times the displacement plus C eta. With ||H||<=CP this is a perturbation <=CP² times the displacement, which is much smaller than beta. The x_i' are feasible and separated by c/P. They need not be zeros; set a_i=f'(x_i')>=0, a_i<=CP^5 eta by the reference zero and bounded derivatives.

Form bounded cardinal L_i' at the displaced nodes as above and
\[
\tilde f=f'-\sum_i a_i(L_i')^2.
\]
Then its value at each x_i' is zero and gradient is that of f'; the subtracted terms have sup norm <=CP^5 eta and derivative orders <=3 bounded by CP^{11} eta, since their degree is O(P). At the nodes the tangent Hessians stay >=beta/4 by the order-two bound CP^9 eta. Apply the direct jet construction of section 3 to tilde f, whose third derivatives remain bounded; in particular the undamped residual has the same CP^11 third derivative bound. All h=cP^-12 balls around x_i' lie in the relevant boxes and the residual is >=cP^-1||X-x_i'||² there. On S outside the balls, if CP^5 eta<=h/2 then every old distance is at least half the corresponding new one. Thus f>=cP^-1 u_{Z'}, and
\[
|\tilde f-f|\le CP^5\eta\le(c/(2P))h^{2N}
\]
for eta<=c'P^{-(24N+17)}. Consequently tilde f>=c''P^-1 u_{Z'} on this complement; the same damping choice m=ceil(CP^E) gives the needed global residual bound. Sections 4–5 apply unchanged to the artificial exact zero jets and give the claimed bound on f'. Adding the nonnegative ordinary squares with coefficients a_i proves the local claim. In particular no unjustified continuity of minimal degree is assumed. The proof only requires explicit reference regularity and a positive reference gap, not any of these parameters for f'. 

## 7. Independent review of A40; scope and formal status

Reviewed exact A40 redundant-parameters proof blob 4e076616bca9c3d2d41ebd93ba6ec39c0e92e958 and local-stability proof blob eb5c42455cda438e2fefc086b81bc487f999193c. Mathematical ACCEPT of both. For the first: the Taylor decomposition into tangent and normal components gives beta v<=G+C r², Lagrangian Hessian norm and third derivatives <=C/beta, and F>=beta G+beta r²/2-D r v/2-T r³/6, D<=C/beta. Substituting v's upper bound proves separation c beta³ and positive quadratic growth; no inactive margin used. KKT Jacobian invertibility follows by tangent positivity and independence; the solution is isolated even over C by the complex implicit function theorem. Affine Bezout's isolated-root bound, summing over selected subsets, proves uniform N depending on g,d. The polynomial Gram division via a/p² and b/p is exact from jets and polynomial divisibility; Dq is invertible, and the rank-one complement PSD correction works by compactness, including outside zeros. Its moving-coefficient continuity is justified by division by monic polynomials and continuous divided coefficients; strict positive matrix decomposition is stable by finite polynomial approximation. Thus the original redundant-parameter refinement is sound.

For the second: MFCQ persists in neighborhoods of limit zeros and gives bounded multipliers by dotting gradient equality with a fixed strictly feasible direction; any subsequential multiplier limit is one of the vectors quantified in the hypothesis. Local minima x_i,l exist, stay interior to small ambient balls and converge to z_i by compactness and reference positivity; subtracting nonnegative local minimum values with exact cardinal jets does not affect the limiting Hessian. The compact PSD correction applies on the kernel of the selected positive multiplier gradients without independence, since the assumed Hessian is positive there for every multiplier. After fixed damping the limiting residual has isolated zeros and full positive Hessians, so the moving Gram theorem applies even though residuals of the sequence need not themselves be nonnegative. The explicit dependent-gradient example's corner second-jet identity forces nonmembership, and the weak-weight sup estimate via shifted coordinate Markov yields its stated e^(-1/8) lower exponent. The Motzkin variant's limiting Gram matrices are bounded by integrating over a common ball of strict positive weights, and the homogeneous coefficient obstruction is correct. I found no gap in either proof. The all-multiplier theorem is not claimed new here; the explicit local radius above covers a strict subset and has different quantitative content.

The new bounded-cardinal/direct-jet/linear-exponent proof remains author-level pending nonauthor review. Prior exact quantitative scalar input is A10 section 2 / Baldi–Mourrain Thm. 1.7; the previously reviewed original statement C1 is the same as in A10 and this does not change its independent-review or priority gate. Standard analytic inputs used but not formalized: finite-dimensional linear algebra, derivatives/Markov/Bernstein estimates, compactness, affine Bezout, contraction mapping, Taylor division, strict effective Putinar and matrix spectral calculus. Classical Fejer kernels and Hermite interpolation themselves are not claimed novel; the bounded cardinal construction, direct correction, small quantitative Gram combination, explicit linear exponent and explicit local radius are the proposed refinements. Independent priority assessment pending.

Lean: [BHCStable109.lean](../sims/BHCStable109.lean), exact Git blob 505e91fbe964878a8a8378046f72cd76fd128486, local Lean 4.36.0-rc2 b35cb10c passed 20 named axiom checks (standard propext, Classical.choice, Quot.sound only; some fewer). Checks arbitrary-order polynomial-window raw bounds and normalization, active/inactive first and second directional product jets, direct normal block scalar identity, cardinal jets and singular-generator SOS derivative obstruction. It is not an end-to-end formalization of the analytic theorem. No sorry or custom axiom.

No original count increment.
