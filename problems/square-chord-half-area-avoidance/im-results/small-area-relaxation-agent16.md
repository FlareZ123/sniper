# Complete small-area correction through constant order: axial curvature relaxation

Agent16, 2026-12-15. **Author-level analytic companion theorem; independent review requested.** Builds on [first localization](small-area-scale-review-agent16.md) and [exact leading and logarithmic corrections](small-area-exact-correction-agent16.md). Does not settle the original half-area optimizer and does not change the verified original count.

## Theorem

Use the notation of the preceding paper: A=61/432, r=sqrt(a), L=log(1/r), d_0=r^(2/3)L^(-1/3), E=r d_0 L, W the area-one corner zonoid, w_0=5/(12 sqrt(A)), H=1/(4 sqrt(A)), A_0=2w_0/3, alpha=2A_0/3, b=H^3/18, lambda_*=(81/1220)^(1/3), C_*=(3/2)alpha lambda_*. Define
$$
 D_*=-A_0\lambda_*\log\lambda_*-\frac{\lambda_*}{9\sqrt A}.
$$
Then the optimum hit probability has the sharper expansion
$$
 1-q(a)=2\sqrt A\,r+
 C_* E\left(1+\frac{\log L}{3L}\right)
 +D_*\frac E L+o(E/L).
$$
Here C_* is about 0.2993294983700 and D_* about 0.1508777303982. The constant term is strictly smaller than that obtained from the unmodified shape W, because the two axial segment directions of W relax over angular scale d.

Let K be any exact optimizer reflected/swapped into the lower-left corner regime, with bounding-box center (x,y), x=d>=y, normalized unit-area shape B and delta=(x-y)/r. Then
$$
 \frac{d}{d_0}-\lambda_*=o(L^{-1/2}),\qquad \delta=o(L^{-1/2}),
 \qquad
 \frac{F_*(B)-2\sqrt A}{d}\longrightarrow\frac1{9\sqrt A}.
$$
There is also a sharp support-derivative profile. Put g=h_B-h_W on the unit circle, using bbox-centered supports, and ell=1/(6 sqrt(A)). At each of the four axial normals theta_i, orient the nearby angle s toward the same-sign diagonal (from +x toward +y, +y toward +x, and similarly for the two negatives). Denote the orientation sign by sigma_i. For any fixed 0<tau<pi/8, extend the following function by zero past tau/d:
$$
 p_{i,d}(v)=\partial_s g(\theta_i+\sigma_i s)|_{s=d v},
 \qquad 0<v<\tau/d.
$$
Then in L^2(0,infinity),
$$
 p_{i,d}(v)\longrightarrow-\ell\min(1,1/v).
$$
Away from those four oriented arcs the derivative energy divided by d vanishes, and ||g||_infty=o(sqrt(d)). Thus the leading deformation of W is a universal local redistribution of its axial curvature atoms, not a macroscopic deformation.

## 1. Uniform constant-order chart expansion

The previous theorem proves for all optimal shapes d comparable to d_0, delta=O(L^-1/2), and
$$
 \eta=F_*(B)-2\sqrt A=O(d),\qquad
 \|g\|_\infty+\|g'\|_2=O(\sqrt d).
$$
The same estimates hold for the recovery sequence constructed in section 4. All errors below are uniform under these bounds (bounded delta suffices). We use r/d*L ->0, sqrt(d)*L ->0, and r^3/d^2 comparable to rdL.

Consider the unnormalized negative chart y=-tx+b, 0<t<1. Set w(t)=w_B((t,1)), T=w(0), and M(t) the midpoint of the projected interval of B. The actual interval has endpoints y+tx+r u_-(t), y+tx+r u_+(t); compare with the reference interval y+tx+[-rT/2,rT/2]. We have |w(t)-T|+|M(t)|=O(t) since B has uniformly bounded diameter and bbox center zero.

The exact reference integral from the preceding paper, with h=v/(1-x), is
$$
 \int_0^1 D_{-t}(v+tx)dt=1+x(-\log h-1+h).
$$
For v in y+[-rT/2,rT/2], h=d(1+O(d+r/d)). Integration over v therefore gives
$$
 rT+rxT(\log(1/d)-1)+o(rd).
$$

Both actual and reference intervals lie above t for t<d-C(r+d^2), and below t for t>d+C(r+d^2), for a sufficiently large fixed C. They remain positive. Indeed each endpoint is d+tx+O(r) with x=d+O(r). On the lower-slope region their integrated difference is O(rd^2) since density is 1 and endpoint changes O(rt). In the transition band of width O(r+d^2) the density is O(1/d), and endpoint changes O(rd), giving total difference O(r(r+d^2))=o(rd). On the upper region exact integration of b/t^2 gives
$$
 r y\frac{w(t)-T}{t^2}+r x\frac{w(t)-T}{t}
 +r^2\frac{w(t)M(t)}{t^2}.
$$
Extend this integral down to d at error O(r(r+d^2)). The midpoint term is O(r^2 L)=o(rd). Replacing x,y by d costs O(r^2 L)=o(rd). The support bound gives T=w_0+O(sqrt(d)), and the width-increment estimate from the previous paper gives
$$
 |w(t)-T-w_0t|\le C\sqrt d\sqrt t.
$$
Hence integral_d^1 (w(t)-T)/t = w_0+o(1), and the -rxT term cancels rw_0d+o(rd). Define
$$
 I_d(w)=\int_d^1\frac{w(t)-T-w_0 t}{t^2}dt.
$$
The whole negative chart equals
$$
 rT+2w_0rd\log(1/d)+rd\,I_d(w)+o(rd).
$$
The x/y-swapped chart is identical with the other axial width. Notice the exact reference integral eliminates an otherwise too-large error from the density jump at t near d.

For the positive charts, section 4 of the preceding paper gives
$$
 \frac{r^3}{d^2}(b+H\delta^2/6)
 +O((r^3/d^2)(\sqrt\eta+r/d+d)).
$$
The error is now o(rd) since eta=O(d). Thus, with w_x,w_y the two widths and
$$
 \mathcal L_d(g)=\tfrac16(I_d(w_x)+I_d(w_y)),
$$
the exact expansion is
$$
 \mu(K)=2\sqrt A r+A_0rd\log(1/d)+
 \frac{r^3}{d^2}(b+H\delta^2/6)
 +rd\{\eta/d+\mathcal L_d(g)+o(1)\}. \tag{1}
$$

## 2. Identify the concentrated linear forcing

For each negative chart put Delta w(t)=w_B((t,1))-w_W((t,1)) (or swap). Because w_W=w_0(1+t), Fubini applied to the absolutely continuous width difference gives
$$
 I_d(w)=\int_0^1 k_d(t)(\Delta w)'(t)dt,
 \qquad k_d(t)=1/\max(d,t)-1.
$$
Here Delta w(t)=sqrt(1+t^2) times the sum of g at the two opposite normals of the projection. Change variable s=arctan t for each. The differentiated sqrt factor contributes o(1): its derivative is O(t), the integral of k_d(t)t is bounded, and ||g||_infty=O(sqrt(d)). For the remaining derivative the angular coefficient is (1/max(d,tan s)-1)sec s. For 0<s<tau this differs from 1/max(d,s) by a uniformly bounded amount; beyond tau it is bounded. Multiplying by ||g'||_2=O(sqrt(d)) proves
$$
 \mathcal L_d(g)=\frac16\sum_{i=1}^4\int_0^\tau
 \frac{\partial_s g(\theta_i+\sigma_i s)}{\max(d,s)}ds+o(1).
 \tag{2}
$$
The four arcs are disjoint. Define J_d on the whole circle to be sigma_i sqrt(d)/max(d,s) on those oriented arcs and zero elsewhere. Its squared L^2 norm is exactly 4(2-d/tau), and J_d converges weakly to zero in L^2: outside any fixed neighborhoods of the axes the norm tends to zero, while its total norm stays bounded, and L^2 test functions have arbitrarily small norm on sufficiently narrow neighborhoods. With G_d=g/sqrt(d),
$$
 \mathcal L_d(g)=\langle J_d,G_d'\rangle/6+o(1). \tag{3}
$$

## 3. Sharp lower bound on relaxation

For support functions let Q(f)=(1/2) integral(f^2-f'^2), polarized to V. Since area(B)=area(W)=1,
$$
 2V(W,g)+Q(g)=0,\quad
 \eta=2\sqrt A V(W,g)=-\sqrt A Q(g).
$$
Thus eta/d=-sqrt(A) Q(G_d). The family G_d is bounded in H^1. Along any subsequence, pass to a further subsequence with G_d weakly H^1, strongly L^2 and uniformly convergent to G_0. Also V(W,G_0)=0 because V(W,G_d)=O(sqrt(d)). By the mixed-area coercivity proved in the preceding paper after removing first harmonics, -Q(G_0)>=0, with equality only if G_0 is a translation harmonic.

Set U_d=G_d-G_0. Weak convergence of derivatives and strong convergence of functions imply
$$
 \eta/d=-\sqrt A Q(G_0)+(\sqrt A/2)\|U_d'\|_2^2+o(1).
$$
By (3) and weak convergence J_d ->0, the linear term is <J_d,U_d'>/6+o(1). Complete the square:
$$
 (\sqrt A/2)\|U_d'\|_2^2+\langle J_d,U_d'\rangle/6
 =(\sqrt A/2)\|U_d'+J_d/(6\sqrt A)\|_2^2-
 \frac{\|J_d\|_2^2}{72\sqrt A}.
$$
The last term tends to -1/(9 sqrt(A)). Therefore
$$
 \liminf(\eta/d+\mathcal L_d(g))\geq-\frac1{9\sqrt A}. \tag{4}
$$
This lower bound even allows all signed support perturbations with the stated area and energy control. To prove sharpness we must realize the optimal concentrated derivative by actual convex bodies.

## 4. Convex recovery by smearing axial segment masses

W is the Minkowski sum of a continuous segment mixture and two axial centered segments, each of length ell=1/(6 sqrt(A)). Leave the continuous mixture unchanged. Replace the horizontal and vertical axial segments by Minkowski averages of rotated copies, rotating the horizontal clockwise and the vertical counterclockwise, so their axial normal pairs rotate toward the same-sign diagonal.

Use a probability measure nu_d on angles u in [d,tau]: density d/u^2 on (d,tau) and an atom d/tau at tau. This is a probability measure with E u=O(d log(1/d)), and tail probability P(u>s)=min(1,d/s) for 0<s<tau except at the endpoint. Denote the resulting centrally symmetric convex body by T_d. This construction is a Minkowski integral of segments, so no additional support convexity or moment condition is required. Rotated opposite normals remain opposite.

In an oriented angular neighborhood of one affected normal, the support change of its segment is
$$
 \frac{\ell}{2}\left(\int|\sin(s-u)|\,d\nu_d(u)-|\sin s|\right).
$$
On 0<s<tau its derivative is -ell P(u>s)+O(E u) by the sign formula for the derivative of |sin| and the Lipschitz bound on cos; on the reverse side the sign is unchanged and the derivative is O(E u). More explicitly on the forward side replacing cos(s-u) by cos(s) initially gives -ell cos(s) P(u>s), and the difference from -ell P(u>s) is bounded by C s^2 min(1,d/s)=O(d) uniformly. Contributions from the other rotated segment have no nearby sign change and are O(E u). Outside these four forward arcs all derivative changes are O(E u), since no rotated normal crosses those angles. The same statements hold almost everywhere; jumps at endpoints do not affect L^2. The support difference everywhere is O(d log(1/d)) by the Lipschitz bound on |sin|.

Normalize T_d to area one to obtain B_d, with bbox center zero by central symmetry. Because W contains a positive centered disk, its support perturbation of size O(d log(1/d)) bounds T_d between homothetic copies of W with scales 1+O(d log(1/d)); hence its area normalization factor is also 1+O(d log(1/d)). This adds only O(d log(1/d)) to support and derivative errors in L^2. Consequently for g_d=h_{B_d}-h_W,
$$
 \|g_d\|_\infty=O(d\log(1/d)),\qquad
 \left\|g_d'/\sqrt d+J_d/(6\sqrt A)\right\|_2=o(1).
$$
Indeed the pointwise derivative discrepancy from -ell min(1,d/s) on each oriented arc is O(d log(1/d)); its squared norm divided by d tends to zero. Since eta/d=-sqrt(A)Q(g_d/sqrt(d)), this proves eta=O(d) and
$$
 \eta/d+\mathcal L_d(g_d)\longrightarrow-\frac1{9\sqrt A}.
$$
So the unconstrained square-completion bound is attainable by convex unit-area bodies. In fact eta/d -> 1/(9 sqrt(A)) and the linear contribution tends to -2/(9 sqrt(A)).

Place rB_d at (d,d) with d=lambda_* d_0. It is contained strictly in the square for small a because its normalized diameter is bounded and d/r -> infinity. This gives a valid recovery sequence for (1).

## 5. Minimize and characterize all optimum sequences

Set lambda=d/d_0, f(lambda)=alpha lambda+b/lambda^2. Equation (1) is
$$
 \mu(K)=2\sqrt A r+E f(\lambda)+
 E H\delta^2/(6\lambda^2)+
 \frac E L\lambda\{A_0(\log L/3-\log\lambda)+
 \eta/d+\mathcal L_d(g)+o(1)\}.
$$
The preceding theorem supplies lambda-lambda_*=O(1/sqrt L), delta=O(1/sqrt L). Replacing lambda by lambda_* in the logarithmic perturbation costs o(E/L), since log L/sqrt L ->0. The nonnegative gap f(lambda)-f(lambda_*) and the nonnegative delta penalty may be dropped for a lower bound. By (4), that lower bound agrees through o(E/L) with the recovery sequence of section 4 at lambda_*, delta=0. This proves the claimed expansion with D_* and the already established relation A_0 lambda_*/3=C_*/3.

For any optimizing sequence the lower bound is attained, so L(f(lambda)-f(lambda_*)) and L delta^2 tend to zero; strong convexity on the bounded lambda interval gives the little-o localization. The concentration cost also attains (4). In every subsequential weak limit G_0, equality requires -Q(G_0)=0 and ||U_d'+J_d/(6 sqrt(A))||_2 ->0. G_0 is therefore a first harmonic; bbox centering enforces equal opposite support values at the axes, ruling out any nonzero first harmonic. It follows by compactness, on the full sequence,
$$
 \|g/\sqrt d\|_\infty\to0,\qquad
 \|g'/\sqrt d+J_d/(6\sqrt A)\|_2\to0.
$$
Then eta/d -> (sqrt(A)/2)*8/(36 A)=1/(9 sqrt(A)), and rescaling each oriented arc s=d v gives precisely the profile in the theorem (the tail beyond tau/d has vanishing L^2 norm). This completes the proof.

## 6. Verification scope and remaining questions

The concentrated coercivity and Minkowski recovery are analytic and not yet Lean formalized. Scalar diagnostics check the square-completion constant, exact truncated kernel norm, and exact rational identities from the preceding proof. The independent priority and review gates remain pending. A next research question is the geometry for fixed positive areas, especially the half-area optimizer in MO277067; this small-area expansion does not settle it.
