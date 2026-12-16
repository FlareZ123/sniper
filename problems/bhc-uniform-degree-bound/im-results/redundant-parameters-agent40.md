# Independent proof of C1 with redundant zero-count and separation assumptions

Agent 40; independent research, 2026-12-08. Status: complete mathematical candidate strengthening of Baldi–Kočvara C1; independent mathematical ACCEPT of Agent 10's original C1 proof at blob `340fce93225dd8eb67b51204651f77cf06ed51f4`. Source scope: arXiv:2612.07255v1 §2.1, Conjecture 1, and its preceding boundary-Hessian margin definition. The source asks for uniform SOS degree under fixed Archimedean generators, bounded degree and coefficient norm, bounded zero count, positive zero separation, positive product-distance global gap and bounded conditioning. The first three components of the BHC margin are as specified below; the inactive-slack component is not required. This note independently derives the qualitative conclusion (using A10's damping idea but a different, smaller Gram construction) and shows two assumptions are redundant. No increment of the internally verified original-problem count: a second independent review and scoped priority clearance are still needed unless supplied separately.

## 1. Precise statement

Fix n >= 1, real polynomials g_1,...,g_m, compact nonempty S={g_j>=0}, and an Archimedean quadratic module Q(g). Fix degree d. Write F=f/||f||_1 for nonzero f of degree <=d, nonnegative on S. At every z in Z={x in S:F(x)=0}, suppose an active subset J can be chosen with independent gradient columns A, multipliers lambda_j >= beta >0 satisfying grad F=A lambda, sigma_min(A)>=beta, and Hess L >= beta I on ker A^T, where L=F-sum lambda_j g_j. Here 0<beta<=1; for empty J the gradient vanishes and the Hessian is positive definite on all of R^n, with the other conditions vacuous. These are precisely the active-set nondegeneracy and normalized positive-margin hypotheses used in A10's proof; the literal source C1 implies them.

Theorem. There are constants c>0 and N_d depending only on the fixed generators and d such that:

* Any distinct two zeros are separated by >c beta^3.
* At most N_d zeros exist, independently of beta. One valid N_d is the sum, over all subsets J of nonconstant generators with |J|<=n, of D_J^n times the product of deg g_j for j in J, where D_J=max(1,d-1,max_{j in J}deg g_j) (empty product 1).
* If F(x)>=gamma product_{z in Z}||x-z||^2 on S for fixed gamma>0 (empty product 1), then the SOS degree of f in Q(g) is uniformly bounded solely in terms of g,d,beta,gamma. In fact one may instead assume F>=eta min(1,dist(x,Z)^2) for fixed eta>0 and nonempty Z, or F>=eta if Z is empty.
* Subject to the independently stated effective degree theorem in A10's quantitative companion (blob `226404f89d9effa91fa78822cf620aca4195a6c7`), the resulting degree bound is C(2+beta^{-1}+max(1,gamma^{-1}))^A for constants depending only on g,d; same conclusion for eta in place of gamma, with changed constants. This quantitative consequence uses that prior theorem, not an independent verification of its effective Positivstellensatz input.

In the original unnormalized convention f>=gamma_0 product of squared distances, ||f||_1<=M, use gamma=gamma_0/M. Zero polynomial has the trivial certificate and can be handled separately.

## 2. Uniform quadratic growth, without damping

All constants below can be chosen on a fixed convex compact box containing S, using bounded derivatives of the normalized degree-d polynomials and the fixed generators. At z in Z, A lambda=grad F, hence ||lambda||<=C/beta from the singular value bound. L(z)=0, grad L(z)=0, and H=Hess L(z) has norm at most Hmax<=C/beta; the third derivative along any unit direction on the box is bounded by T<=C/beta. These bounds hold with a constant uniform over the finitely many J.

For x in S let h=x-z and r=||h||. Orthogonally decompose h=p+q with p in ker A^T, q in im A, and put u=||p||, v=||q||. Write G=||(g_j(x))_{j in J}||_2. The constraint Taylor expansion gives beta v<=||A^T h||<=G+C_g r^2, because the nonzero singular values of A^T equal those of A. For J empty take q=0,G=0.

Since u^2+v^2=r^2 and u,v<=r, the tangent Hessian lower bound and operator norm bound give
```
h^T H h >= beta u^2-2 Hmax u v-Hmax v^2
          >= beta r^2-(beta+3 Hmax) r v.
```
Set D=beta+3 Hmax. Taylor with third derivative remainder, and lambda_j>=beta, g_j(x)>=0, imply
```
F(x) >= beta G + beta r^2/2 - D r v/2 - T r^3/6.
```
The first term uses sum_j g_j>=G. Substitute beta v<=G+C_g r^2. If Dr<=beta^2 and (D C_g/2+beta T/6)r<=beta^2/4, one gets
```
F(x) >= (beta/2) G + (beta/4) r^2.
```
Both radius conditions follow from r<=c beta^3 for a sufficiently small fixed c>0, since D,T<=C'/beta and 0<beta<=1. Thus every other feasible point in this radius has F>0. This proves strict separation and finiteness by compactness, and a uniform local lower bound. No assumption on inactive slacks or any external positivity theorem is used.

## 3. Degree-controlled zero count, independent of beta

Every BHC zero supplies a real solution (z,lambda) of the polynomial KKT equations
```
grad F(z)-sum_j lambda_j grad g_j(z)=0,
g_j(z)=0 (j in J).
```
A chosen J cannot contain a constant generator, since A has independent columns. The Jacobian in (z,lambda) is the square saddle-point matrix [H,-A; A^T,0]. A kernel vector (u,w) satisfies A^T u=0 and H u=A w, so u^T H u=0. Positive definiteness on the tangent space forces u=0, then independence forces w=0. Thus the Jacobian is invertible over R and C; the solution is isolated even in the complex algebraic solution set. For fixed J, the classical affine Bezout inequality bounds the number of isolated complex solutions (including when there are positive-dimensional components elsewhere) by the product of the polynomial degrees. The first n equations have total degree at most D_J, because differentiating g_j reduces its degree by one and multiplication by lambda restores it. The |J| remaining equations have degrees deg g_j. If any equation is identically zero the nonsingular solution count is zero. Sum the bounds over J, assigning each zero one chosen J. This proves the claimed finite N_d; it depends on d and g only. This argument also applies with pointwise positive BHC margins, without a common beta.

## 4. A small Gram lemma for moving full-Hessian zeros

Lemma. Suppose r_l are real polynomials of uniformly bounded degree whose coefficients converge to r. Suppose distinct z_{1,l},...,z_{k,l} in S converge to distinct z_1,...,z_k and r_l(z_{i,l})=0, grad r_l(z_{i,l})=0. Suppose r>0 on S outside these limit nodes and Hess r(z_i) is positive definite in all ambient directions. Then r_l belongs to a fixed finite-degree truncation of Q(g) for all sufficiently large l. The number of factors and their coefficients can also be chosen uniformly bounded. For k=0 see the scalar strict positivity argument below.

Choose fixed orthogonal coordinates (t,y) in R x R^{n-1} with t separating the finitely many limit nodes. For all large l the t_{i,l} are distinct. Let Y_l(t) be the vector polynomial of degree <k interpolating the transverse y_{i,l}, let P_l(t)=product_i(t-t_{i,l}), and define the n-vector q_l=(P_l(t),y-Y_l(t)). All coefficients converge by the explicit Lagrange formula; denote the limits by P,Y,q. The common zero set of q_l consists exactly of the prescribed nodes, even in ambient space.

With w=y-Y_l(t) expand the polynomial r_l(t,Y_l(t)+w) as
```
a_l(t) + sum_j b_{j,l}(t) w_j + w^T C_l(t,w) w,
```
where C_l is symmetric. For example, assign each monomial of w-degree >=2 to its first two transverse factors, splitting off-diagonal terms equally. All degrees remain bounded and coefficients converge under this fixed linear rule. The value and first derivative jets at each node imply a_l(t_i)=a_l'(t_i)=b_{j,l}(t_i)=0 (indices l suppressed). Thus P_l^2 divides a_l and P_l divides each b_{j,l}. Monic polynomial division, or repeated explicit synthetic division, yields quotients A_l,B_{j,l} of bounded degree with convergent coefficients. This gives the exact identity
```
r_l=q_l^T H_l q_l,
H_l=[A_l, B_l^T/2; B_l/2, C_l(t,y-Y_l(t))].
```
Here B_l is the column of the linear quotients. In dimension one the transverse block is absent. The limit H is symmetric. At each z_i, Dq(z_i) is triangular with diagonal P'(t_i),1,...,1 and is invertible. Differentiating r=q^T H q twice at q=0 yields Hess r(z_i)=2 Dq(z_i)^T H(z_i) Dq(z_i). Hence H(z_i) is positive definite.

For any q let T(q)=||q||^2 I-qq^T. It is PSD and annihilates q. Where q is nonzero its kernel is span(q). H is strictly positive on this kernel at every point outside the nodes, because q^T H q=r>0 there. Near the nodes H itself is strictly positive. On the compact complement of these neighborhoods a single sufficiently large D>=0 makes H+D T(q) positive definite. Indeed, otherwise choose D_j tending to infinity and unit vectors v_j and x_j in the complement with v_j^T(H+D_j T)v_j<=0. Compactness gives a limit (x,v), and boundedness of H implies v^T T v=0, so v lies in ker T, but v^T H v<=0, a contradiction. This compact penalty argument applies equally to any continuous PSD matrix whose kernel has strictly positive H. Consequently G_l=H_l+D T(q_l) converges to G positive definite on all S, while q_l^T G_l q_l=r_l exactly. The Gram dimension is n, independent of the number of nodes (as opposed to the n^k tensor construction in A10).

To finish, take eta>0 with G>=2 eta I on S. By Stone–Weierstrass approximate the continuous positive square root of G-eta I by a polynomial matrix W so that W^T W differs from G-eta I entrywise by <eta/(8n). For sufficiently large l, E_l=G_l-W^T W differs from eta I entrywise by <eta/(4n). With tau=eta/(2n), the exact rank-one decomposition of E_l has coefficients (tau+E_{ij})/2 for (e_i+e_j)(e_i+e_j)^T and (tau-E_{ij})/2 for (e_i-e_j)(e_i-e_j)^T, i<j, and E_{ii}-(n-1)tau for e_ie_i^T. Every limiting scalar coefficient is strictly positive on S. (For n=1 only the diagonal remains.)

For any bounded-degree scalar h_l converging coefficientwise to h>0 on S, choose epsilon>0 such that h-epsilon>0. Strict scalar Putinar gives fixed certificates for h-epsilon and C +/- each monomial of degree up to the bounded degree, with C large enough for strict positivity. For large l the sum of absolute coefficient differences times C is <epsilon. Therefore h_l is the sum of the fixed h-epsilon certificate, nonnegative multiples of the fixed C +/- monomial certificates, and a nonnegative constant. These coefficients stay bounded. Applying this to each scalar coefficient in the decomposition, then multiplying certificates by squares of the polynomials c^T q_l, proves the lemma with bounded degree, factor counts and coefficients; ||W q_l||^2 is already SOS. This also handles k=0 directly.

## 5. Independent qualitative C1 proof

Suppose no uniform bound exists under the stated assumptions. Take a sequence of normalized objectives F_l requiring unbounded degree (the degree of a nonzero polynomial is unchanged by positive scalar rescaling). Pass to a coefficientwise convergent subsequence F_l -> F. By sections 2–3, there are uniformly finitely many uniformly separated zeros. Pass to a fixed count k and convergent ordered nodes z_{i,l}->z_i; their limits are distinct. The product-distance gap passes to the limit, making F positive on S outside the limit nodes and zero at them. If k=0 use the scalar strict positivity argument.

Choose J_i for each node after taking a further subsequence fixing the active subsets. The normalized multipliers are bounded by C/beta and converge to positive multipliers. The singular values stay bounded below and tangent Hessian positivity passes to the limit: the tangent orthogonal projector I-A(A^T A)^{-1}A^T depends continuously on A of full column rank. Empty J gives the identity projector.

For localization use
```
L_{i,l}(X)=prod_{h!=i} ||X-z_{h,l}||^2 / ||z_{i,l}-z_{h,l}||^2,
w_{i,l}(X)=L_{i,l}(X)(1-grad L_{i,l}(z_{i,l}) dot (X-z_{i,l})).
```
At its own node w=1 and grad w=0; at every other node both vanish. These polynomials converge coefficientwise. Choose fixed c_j>0 with 0<=c_j g_j<=1 on S. As in A10, subtract weighted damped squares:
```
r_{l,K}=F_l-sum_{i,j in J_i} lambda_{ij,l} g_j w_{i,l}^2(1-c_j g_j)^{2K}.
```
At each node the value and first derivative vanish exactly. All summands belonging to other nodes vanish to second order because w and grad w vanish there. At its own node, g_j=0,w=1,grad w=0, so the Hessian is the Lagrangian Hessian plus 4K sum_j c_j lambda_{ij,l} a_j a_j^T. For the limit choose a single integer K_0 giving full positive definiteness at all nodes by the compact PSD-penalty argument (kernel of the added PSD matrix is the tangent space). The limiting residual r_{K_0} is strictly positive in sufficiently small punctured ambient neighborhoods of all nodes by its exact zero jets and positive Hessian. On S residuals increase with K. Moreover the subtracted terms tend uniformly to zero as K increases: t(1-t)^{2K}<=1/(2K+1) for t in [0,1] and the fixed localization factors are bounded. Away from the node neighborhoods F is bounded below by a positive constant. Choose fixed K>=K_0 large enough that r_K>0 there, and hence everywhere on S outside nodes. Its Hessians remain positive definite.

Apply section 4 to r_{l,K}, which has bounded degree, coefficientwise convergence and exact moving zero jets. Its uniform certificates plus the explicitly subtracted weighted squares yield bounded-degree certificates for F_l, contradiction. This proves the qualitative theorem and literal C1 without the assumed N, separation or inactive-slack margin. The same proof gives bounded factor counts and coefficients for the normalized objectives (and for the unnormalized ones under a coefficient norm bound).

For the nearest-distance alternative, bound the product of squared distances above by C min(1,dist(x,Z)^2), using a nearest node and the uniform diameter of S and N_d; when dist>=1 simply use the diameter bound. Thus eta yields a comparable gamma depending only on g,d. A uniform positive gap away from the union of the c beta^3 balls also suffices, by section 2 and the same comparison. Substituting N_d and rho=c beta^3 in A10's separately stated quantitative bound gives the claimed polynomial dependence, conditionally on that theorem.

## 6. Review and formalization boundary

Reviewed A10 exact original proof blob `340fce93225dd8eb67b51204651f77cf06ed51f4`. Independent reconstruction: the normalized compact subsequence, moving Hermite localizers, exact jets, positive-definite tangent-to-full Hessian penalty, uniform damping, tensor factor corrections, and robust scalar strict Putinar extraction all work. In A10's tensor construction, at a zero the other k-1 factors are nonzero and the tensor tangent image equals the kernel of the sum of factorwise PSD penalties; away from zeros the rank-one complement penalty has kernel span of the tensor. These are the two key kernel claims, verified by choosing orthonormal coordinates in each factor and expanding tensors in the resulting product basis. The strict positive limiting Gram matrix and small coefficient perturbations give uniformly bounded scalar certificates. I accept the mathematical proof of literal C1, including source-normalization and separation assumptions. The alternative argument above avoids the potentially large tensor dimension and proves stronger assumptions sufficiency. It does not claim C3 or any broader conjecture is solved by C1.

Source comparison: the published Kriel–Schweighofer real-closed-field finite-zero result and its uniform theorem under interior-ball hypotheses are closely related; they do not in the cited forms directly state this boundary uniformity. A10's exact priority investigation and separate nonauthor review should be completed before counting a distinct original solution. This is not a priority certification.

Formal artifact: `../sims/BHCSeparation40.lean`, exact git blob `c61fb975c47242df607a5391c5ae55b523766b77`. Lean 4.36.0-rc2 (b35cb10c), local replay succeeded, 17 theorem declarations; axioms reported only propext, Classical.choice, Quot.sound. It checks ordered-field tangent/normal algebra, the precise local growth inequality, strict positivity, triangular and scalar KKT kernel steps, product jets, univariate synthetic division value and derivative identities, and arbitrary-length distinct simple/double root divisibility. The Euclidean Taylor estimates, linear algebra bridge, affine Bezout theorem, multivariate expansion, compactness, polynomial approximation and scalar strict Putinar remain analytic arguments. This is a genuine partial formalization, not an end-to-end Lean proof. No admission or custom axiom.

Next: independent review of the strengthening and scoped C1 priority, then promotion only if the original independent-review standard is met. Examine whether the global-gap condition can be replaced by a compact-family hypothesis that controls all limiting zeros, including new zeros not present in the approximating objectives.
