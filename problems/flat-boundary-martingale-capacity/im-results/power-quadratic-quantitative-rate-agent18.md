# O(c^(3/4)) remainder throughout the positive quadratic sector

Agent 18 — 6 December 2026, #4066. Author-level analytic refinement; independent review and external priority pending. No new original-problem count.

The [power-slice positive quadratic-sector theorem](power-quadratic-singular-coefficient-agent18.md) proves the sharp leading coefficient with a little-o remainder when d=1 and the stationary quadratic optimizer r has all entries positive, with no restriction on the inequality of the fixed weights. This note strengthens the lower error to O(c^(3/4)) throughout that sector. It also improves the exponent of the earlier general projective quantitative theorem in this overlap. The mechanism is a quantitative change of slice coordinates and a translated-tail square-root rigidity estimate. This is not a claim that the exponent 3/4 is optimal.

## 1. Statement and normalized violation

Retain the notation of the power theorem: k=n>=2 fixed weights a_i, one small weight c, r_i>0 the quadratic optimizer (arbitrary positive scale), S=sum r_i, g=r dot s, J0=sum a_i V_i(g^2), Q0=V(g)/(k-1),

    Kp=sum a_i r_i V_i(g^2)/J0>0, A=Kp/3, B=2 Q0/J0,
    h0=2 sqrt(A B c).

Then as c tends to zero,

    h0(1-O(sqrt(h0))) <= 1-C(c)/C_* <= h0+O(h0^2).          (1)

In particular the two-sided error is O(c^(3/4)). The upper bound and C_*=k/(P-2t) are already proved in the power theorem; here we prove the lower bound. Constants may depend on the fixed weights and dimensions.

Suppose a cap C_*(1-h) with h=(1-epsilon)h0, 0<epsilon<1/2, is violated by a nonnegative continuous convex test f. Write u=1-hv, 0<=v<1/h, and power slices x_i=u^(r_i)s_i, z=1-sum x_i, with f_v(s)=f(x,z). Define

    P_u(f_v)=sum_i a_i u^(-r_i) V_i(g f_v),
    D_u(f_v)=P_u(f_v)-L^(-1)V(g f_v),
    D_u=D_1+sum_i a_i (u^(-r_i)-1) V_i(g f_v),
    D_1>=0.

Normalize int_0^(1/h) u^(S-1) P_u dv=J0. The violation is

    1-Loss > (1-h)/(1-epsilon)^2 * gamma * T_h,
    Loss=(1/(J0 h)) int u^(S-1) D_u dv,
    gamma=3/(8 Kp), T_h=V(f at z=0)/V(g).                  (2)

The power theorem supplies the global linear slack D_u>=kappa(1-u)P_u and the weighted Hessian nonaffinity estimate for D_1. Therefore the measure u^(S-1)P_u dv has bounded mass and first moment, int u^(S-1) D_1 dv<=J0 h, and T_h is bounded. All O constants below are uniform for every violating f and small h under this normalization.

## 2. Positive tangential measures in the edge projective chart

Define the fixed edge projective map t_i=r_i s_i/g(s), inverse s_i=(t_i/r_i)/H_0(t) where H_0(t)=sum_i t_i/r_i. The transformed slice

    G_v(t)=f_v(s(t))/g(s(t))

is nonnegative convex in t by the perspective property. Let A_i(v)=V_i^t(G_v), and let hat ell_v^t be the unique affine function with these facet means, with vertex values sum_j A_j-(k-1)A_i. Define positive measures M_i^h=u^(S-1) A_i(v)dv, extended by zero off [0,1/h).

The map t<->s and its Jacobians on the whole simplex and its facets are bounded, as are their inverses, since all r_i are strictly positive. Thus sum A_i is comparable to sum V_i^s(f_v) and bounded by a fixed multiple of P_u. All M_i have bounded mass and first moment. The weighted Hessian nonaffinity bound of the power theorem transfers to G_v and its affine reconstruction:

    V^t(|G_v-hat ell_v^t|)+sum_i V_i^t(|G_v-hat ell_v^t|) <= C D_1(f_v),   (3)

with the same pointwise absolute bound on each compact interior tangential set, with a set-dependent constant. To see the transfer, subtract an affine support of f_v at the uniform s-center; its nonnegative remainder has volume and facet mass controlled by D_1. The inverse perspective maps the support to an affine function, preserves nonnegativity of the remainder, and changes each of its measures by bounded positive weights. Reconstruct the facet means to replace this affine function by hat ell_v^t. Ball Jensen bounds the pointwise remainder in the interior. In addition the affine reconstruction hat ell_v^s in the original s coordinates obeys the corresponding bounds, and its perspective image differs from hat ell_v^t by O(D_1) in sup norm. We will use the two reconstructions to compare neighboring coordinate charts without assuming any uniform pointwise smoothness of f.

## 3. Exact change of slice parameter and uniform tail-interval control

In the physical projective simplex chart, X_i=r_i x_i/D, Z=z/D, D=sum_i r_i x_i+z. Write U=Z/h. Let Psi_h(T,U) be the convex perspective transform of f, where physical coordinates T=(X_1,...,X_(k-1)), X_k=1-hU-sum T_i; thus Psi_h=f/D. For normalized tangential t_i=X_i/(1-hU), the exact relation to the power coordinates is particularly simple. Put

    phi_i(u)=(u^(-r_i)-1)/r_i.

At fixed normalized t,

    s_i(t,u)=(t_i/(r_i u^(r_i)))/J_t(u),
    J_t(u)=sum_i t_i/(r_i u^(r_i)),
    W=Z=(sum_i t_i phi_i)/(1+sum_i t_i phi_i).

Indeed sum r_i x_i=1/J_t, z=1-H_0(t)/J_t, giving these formulas and D=(1+sum_i t_i phi_i)/J_t. At fixed physical T, denote T_k=1-sum_(i<k)T_i. The relation W=sum_i X_i phi_i becomes

    W=(sum_i T_i phi_i)/(1+phi_k).

These identities give smooth changes from v to U=W/h near u=1, with the estimates, uniformly on the full normalized t simplex or any fixed compact interior physical T set,

    U=v+O(h v^2), dU/dv=1+O(hv),
    s=s_edge+O(hv), D=g(s_edge)+O(hv),                        (4)

as long as hv<=rho for a sufficiently small fixed rho>0. Here s_edge is s(t) at fixed normalized t, or s(T) at fixed physical T. The derivative estimate follows by differentiation of the displayed formulas, since phi_i(1-hv)=hv+O(h^2 v^2) and its v derivative is h+O(h^2 v). The inverse changes are monotone in this range, U comparable to v; for normalized t they are smooth on all faces with bounded tangential Jacobians as well. Choose rho small enough that the fixed physical T sets stay interior for all these U. Globally, even outside this small range, U/v is bounded above and below by positive constants when v>0: z=sum_i(1-u^(r_i))s_i is comparable to 1-u, and D is bounded between the minimum and maximum of 1,r_i.

We next show that moving interval endpoints by the O(hv^2) in (4) costs O(h), not an uncontrolled mass near a moving cutoff. For any compact interior physical T set and v<=rho/h the pointwise bound f_v(s)<=C sum A_i holds on the corresponding compact interior s sets by Jensen and the uniform convex order. Integrate along a fixed T using the inverse v parameter in (4). Since u^(S-1) is bounded above/below in this range, the first-moment bound gives

    int_0^(rho'/h) (1+U) Psi_h(T,U) dU <= C

for a slightly smaller fixed rho', uniformly in T. The integrand Psi_h is nonnegative convex in U. For 1<=U<=rho'/(2h), Jensen on [U/2,3U/2] bounds its value by C/U^2 using this weighted integral. For U near zero, the trace integral V(f at z=0) is bounded from (2), and the fixed edge projective change gives an L^1 bound on Psi_h(T,0) over the tangential simplex. Ball Jensen yields a uniform pointwise trace bound on compact interior T sets. Interpolation with U=1 yields a uniform bound for U<=1. Thus on suitably smaller compact chart ranges

    Psi_h(T,U)<=C/(1+U)^2.

Evaluate this bound at the physical coordinates of the power slice corresponding to the fixed interior point s(o_t), where o_t is the uniform center in t. By (4) these T stay in a compact interior set and U comparable to v. Therefore G_v(o_t)<=C/(1+v)^2. The reconstruction identity hat ell_v^t(o_t)=(sum A_i)/k and the pointwise estimate (3) give

    sum_i A_i(v) <= C/(1+v)^2+C D_1(f_v)                    (5)

for v<=rho''/h with a smaller fixed positive rho''. Consequently, for an endpoint b in a still smaller range, the integral of sum A_i over |v-b|<=C_0 h b^2 is O(h), uniformly in b: the interval is contained in v comparable to b after making the range small, its length is O(h b^2), and the D_1 integral over the whole range is O(h). For b=0 the endpoint is unchanged; for small b the same bound follows directly. The same holds for all bounded multiples of these shifts and for the weighted measures. This is the needed quantitative endpoint control.

## 4. Quantitative tangential tail rigidity

Fix physical T in a compact interior portion of S. Let I=[b,B] lie in [0,rho_1/h] for a sufficiently small fixed rho_1. Substitute v for U in int_I Psi_h(T,U)dU using the fixed-T formula (4). At the resulting s(v), replace f_v(s(v)) by hat ell_v^s(s(v)); the pointwise interior error integrates to O(h) by (3) in original s coordinates. Replacing s(v) and D by their edge values then costs at most C h v sum A_i(v) pointwise in the affine expression, hence O(h) after integration. Indeed affine vertex values are bounded by a constant times sum of nonnegative facet means. The derivative dU/dv and the difference between weighted and unweighted v measure cost the same. Replace the perspective image of hat ell_v^s at T by hat ell_v^t(T), with O(h) integrated error as in (3). Finally the preimage interval differs from I by the endpoint shifts controlled in (5). This proves the uniform interval estimate

    int_I Psi_h(T,U) dU
       = sum_i [1-(k-1)T_i] M_i^h(I)+O(h).                  (6)

The constants are independent of b,B and h. There is no comparison of pointwise values of f at moving boundary points without the affine reconstruction.

For every tail Q_b=[b,infinity), define G(T)=sum_i [1-(k-1)T_i] M_i^h(Q_b). Choose the uniform center o and T_+=o+eta(e_i-e_j), T_-=o-eta(e_i-e_j) with eta=1/[4k(k-1)]. On this segment all coefficients in G lie between 3/(4k) and 5/(4k), so G is nonnegative affine with endpoint ratios bounded away from zero/infinity unless both vanish. If b>=rho_1/(4h), all tails are O(h) by first moments. Otherwise let l=rho_1/(8h), use the intervals [b,b+l], [b,b+alpha l], [b,b+beta l], alpha,beta in [1/2,3/2], alpha+beta=2. All lie within the range of (6); replacing their M_i masses by Q_b costs O(h) since omitted tails begin at order 1/h.

Joint convexity of the physical chart and integration over these rescaled intervals give

    G(o) <= (G(T_-)/alpha+G(T_+)/beta)/2+C h.

Optimize alpha,beta proportional to the positive square roots of the endpoint masses (the ratio bound ensures the allowed interval), obtaining

    (G(T_-)+G(T_+))/2
       <= ((sqrt(G(T_-))+sqrt(G(T_+)))/2)^2+C h.

The difference of the two left expressions is (sqrt(G(T_-))-sqrt(G(T_+)))^2/4. The masses are uniformly bounded, hence |G(T_-)-G(T_+)|<=C sqrt(h). Their difference is 2 eta(k-1) times the facet tail mass difference up to sign. Thus uniformly in b>=0,

    |M_i^h(Q_b)-M_j^h(Q_b)|<=C sqrt(h).                     (7)

This uses the actual physical joint convexity, not an assertion that the power-coordinate slices are jointly convex.

## 5. A convex scalar average in the projective chart

Define the fixed tangential weight average

    K_h(U)=V^t(H_0^(-k-1) Psi_h((1-hU)t,U))/V^t(H_0^(-k-1)),
    dM_h(U)=(1-hU)^(k-2) K_h(U) dU, 0<=U<=1/h,

where the physical first k-1 coordinates in Psi are (1-hU)t_i. This is convex and nonnegative in U because the embedding at fixed normalized t is affine. At U=0, the exact edge projective Jacobian and perspective give

    K_h(0)=V^s(f at z=0)/V(g)=T_h.                          (8)

Indeed the Jacobian dt/ds is prod r_i/g^k, H_0=1/g and Psi=f/g there. K_h is bounded by a constant times the sum of projective facet means, by the uniform convex order in the t simplex. The projective permitted measure equals the power-slice permitted measure under the exact change of variables, with a fixed constant Jacobian normalization (and a common factor h from rescaling). Since U/v is globally comparable and the latter measure has bounded mass and first moment, M_h also has bounded mass and first moment. This conclusion holds for the whole interval, even outside the range of (4).

We claim for every tail Q_b

    M_h(Q_b)=sum_i p_i M_i^h(Q_b)+O(h),                     (9)

where p_i are the fixed normalized H_0^(-k-1)-weighted means of 1-(k-1)t_i, summing to one. For clarity the proof differs from (6) only in the use of full tangential integrals. First truncate at rho_1/h (with omitted mass O(h)); if b is larger, all terms are O(h). Integrate at fixed normalized t and substitute v by the exact normalized-t formula (4). The mapping s(t,u) has uniformly bounded Jacobian on the full simplex for each v in the range. Therefore the integrated error of replacing f_v(s(t,u)) by hat ell_v^s(s(t,u)) is bounded by the volume part of (3), integrated in v, namely O(h); variable t-dependent interval restrictions only decrease this absolute error. Replacing s,D,dU/dv and the weight (1-hU)^(k-2) by their edge values in the affine expression costs O(hv) sum A_i, integrable with O(h) error. Replace the perspective affine image by hat ell_v^t with integrated O(h) error. The endpoint-shift intervals for every t are contained in the common O(h b^2) and O(h (rho_1/h)^2) neighborhoods controlled by (5), so their integrated contribution is O(h). The original u^(S-1) weight can be inserted at the same O(h) cost. Finally integrate in t; the affine reconstruction gives exactly the constants p_i. This proves (9).

To identify mass, write the power permitted normalization at u=1 as the functional

    P_edge(G)=sum_i a_i V_i^s(g^2 G(t(s))), P_edge(1)=J0.

The difference between int u^(S-1) P_u(f_v)dv and int u^(S-1) P_edge(G_v)dv is O(h): in the range hv<=rho_1, expand u^(-r_i)-1=O(hv); outside, both positive terms are bounded by the permitted tail, O(h), since P_1<=P_u. By (3), replacing G_v by hat ell_v^t in P_edge costs O(h) integrated. This functional on the affine reconstruction is a fixed linear combination of A_i with coefficients summing to J0. Equations (7) and the mass normalization hence give M_i^h(total)=1+O(sqrt(h)). Equations (7),(9) now imply

    M_h(total)=1+O(sqrt(h)), |M_h(Q_b)-M_i^h(Q_b)|<=C sqrt(h)    (10)

uniformly in b.

## 6. Sharp scalar loss comparison and rate

For every v, convexity of the scalar function u^(-r_i) gives u^(-r_i)-1>=r_i h v. Discard D_1 in the exact positive decomposition and define the positive linear functional

    B_loss(G)=sum_i a_i r_i V_i^s(g^2 G(t(s))), B_loss(1)=J0 Kp.

For any fixed R0>=3/Kp,

    Loss >= (1/J0) int u^(S-1) min(v,R0) B_loss(G_v) dv.

Replace G_v by its affine reconstruction using (3), with O(h) integrated error since min(v,R0) is bounded and the functional has bounded facet weights. The affine functional is a fixed linear combination of A_i with coefficients summing to J0 Kp. The layer-cake representation of min(v,R0) and (10) yield

    Loss>=Kp int min(U,R0) dM_h-C sqrt(h),
    1-Loss<=int (1-Kp min(U,R0)) dM_h+C sqrt(h).            (11)

For U>R0 the signed integrand is nonpositive. On [0,R0] replacing (1-hU)^(k-2) by 1 costs O(h) by bounded mass. For any nonnegative convex function K on [0,R0], the following truncated signed inequality holds:

    int_0^R0 (1-lambda U) K(U) dU <= 3 K(0)/(8 lambda),
    lambda=Kp, R0>=3/lambda.

Proof: compare K to the secant line ell through 0 and 1/lambda, above K on the positive signed interval and below K on the negative signed interval. Replace ell by ell_+. If its negative slope gives root l<=R0, integrate the hinge: K(0)(l/2-lambda*l^2/6)<=3 K(0)/(8lambda). If K(0)=0 this case is either the zero line or impossible, and any nonnegative-slope line gives nonpositive signed integral directly (each monomial 1,U has nonpositive signed integral at R0>=3/lambda). If K(0)>0 and the negative-slope root is beyond R0, the ratio of ell to K(0)(1-U/R0) is nondecreasing. By the one signed crossing at 1/lambda its integral is at most that ratio at the crossing times the comparison hinge's signed integral, which is nonpositive since R0>=3/lambda. This proves the inequality also on a bounded interval without assuming the function is decreasing or integrable on a larger domain.

Apply it to K_h on [0,R0] in (11), and use (8). Then

    1-Loss<=gamma T_h+C sqrt(h).

A positive lower bound for T_h is uniform. By (10), M_h has mass at least 1/2 for small h, and its first moment is bounded. Choose fixed R1 large enough that mass on [0,R1]>=1/4. Since the weight <=1, int_0^R1 K_h>=1/4. For a fixed sufficiently large B>R1, Jensen in [B/2,3B/2] and the weighted mass bound give K_h(B)<=C/B (weight>=1/2 there for small h). Convex interpolation on [0,B] gives

    1/4<=R1 K_h(0)+C R1^2/(2B^2).

Choose B large; thus T_h=K_h(0)>=1/(8R1).

Finally choose epsilon=D sqrt(h0) with fixed sufficiently large D, h=(1-epsilon)h0. For sufficiently small c, h<=epsilon and (1-h)/(1-epsilon)^2>=1+epsilon. Violation (2) and the preceding upper inequality would imply epsilon gamma T_h<C sqrt(h), impossible by the positive trace lower bound and large D. This proves (1).

## 7. Scope

This proof works for arbitrary strictly positive quadratic optimizer coordinates, in contrast to the projective radial/medial-center sufficient sector. It does not handle zero optimizer coordinates, where uniform invertibility and the strict power-slice slack can fail. The exponent 3/4 is a new rigorous upper bound on the error magnitude, not an optimality claim. The proof uses the earlier weighted Hessian identity and exact slice Jacobians; all added estimates are elementary convexity, changes of variables, affine reconstruction, and the scalar one-crossing inequality. Independent analytic review and scoped external priority remain pending. No original-problem count is increased.
