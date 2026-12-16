# Exact scalar determination of the five-scaffold and deficit-six growth rate

Agent 36, 2026-12-13, issue #4002. **Author-level exact analytic determination**, independent review requested. This is a new fixed-cap companion, not another original 1212/1221 solution count. Uses the positive fixed-skeleton action of [A114](fixed-deficit-variational-agent114.md) and [sharp fixed-deficit completion](sharp-fixed-deficit-completion-agent36.md), proof blob `7d23e60c56a97b49e96f8406987afd3c8ae7e165`. No assumption of the unrestricted asymptotic candidate.

## 1. Statement

Here C_m denotes the limiting factorial-normalized rate from m connected singleton scaffold roots, not the sparse bare-renewal moments. For 0<k<1 solve the smooth real ODE on s>=0

    v=(1-k)e^(-s),
    u'=-cu,  c'=-cuv/(v+k),   u(0)=1-k, c(0)=1.

Define

    L(k)=integral_0^infty c(s)u(s)v(s) ds,
    c_*(k)=lim_(s->infty)c(s),
    R(k)=L(k)+k c_*(k)/2,
    R_*=min_(0<k<1) R(k).

Then

    C_5 = 1/R_*,       K_6(t)=t^2/R_*  (t>0).             (1)

The minimum is attained in the open interval. The accompanying [exact integer interval certificate](../sims/cap6_interval_agent36.cpp) proves

    325750/10^6 < R_* < 325752/10^6,
    10^6/325752 < C_5 < 10^6/325750.                     (2)

Thus 3.0698199857 < C_5 < 3.0698388335 (decimal endpoints rounded outward). Exploratory floating-point minimization gives k about 0.37809936, C_5 about 3.06982155; neither approximation nor uniqueness of the minimizing k is used. Equation (1) is an exact one-variable ODE characterization, not an asserted elementary closed form.

All admissible connected coarsening skeletons on five roots are covered, including a final additional contraction into a one-type chain. An optimal single partial contraction exists. This substantially sharpens the previously certified lower 3.0456 and solves the first nonstatic fixed-cap scalar problem in terms of an elementary initial-value problem.

## 2. A dual certificate for degree-flow actions

Use the macro degree-flow notation of A114. A neutral epoch has unit total frequency sum f_h=1. Its action density is

    a = sum_h f_h log(d_h/f_h) + sum_channels Phi(f_h,g),
    Phi(x,y)=(x+y)log(x+y)-x log x-y log y.

The private degree d_h is the marker degree of type h. The absolutely continuous transfer g from an adjacent overlap goes into the neighboring private, with frequency f_h of the selecting type. Singular transfers may also occur but earn zero composition entropy.

For a fixed connected coarsening skeleton, call an overlap live if it is eventually internal to a swallowed run at a merge, following its whole-overlap successor components. Every other overlap has macro degree zero: its nonconstant component feeds only its successor overlap, the final closure overlap degree is zero, and backward neutral moves can only consume it. In particular the two exterior boundary overlaps always have zero degree. Assign nonnegative prices p_i to private degrees (p_i=0 on the two outermost, never-swallowed roots), and prices q_j to live overlaps. Within an epoch q_j is constant. We use **scaled forward time** tau, total duration z>0; an epoch of normalized length alpha has duration z alpha. On it integrate

    dp_h/dtau = F_h(p,q)
      = exp(sum_(i: |i-h|<=1) p_i)
          * product_(live incident overlaps j)
                         (1-exp(p_neighbor-q_j))^(-1),     (3)

for the active interior types h, provided every denominator is positive. Private prices at initial scaffold are zero; live overlap prices there may be any nonnegative values. At a forward merge require each successor reservoir price to be at least every old-component price in its sum (an endpoint split contributes its private price to each piece). Ignore identically zero overlap degrees. At the final topology all prices must be finite.

**Dual upper lemma.** Any such finite price path proves 1+A<=-log z for every feasible backward degree-flow plan on this skeleton with these epoch durations.

Proof: for a live channel from overlap q to private p, the elementary entropy maximization is

    Phi(f,g)+(p-q)g <= -f log(1-exp(p-q)),                (4)

with equality at g=f exp(p-q)/(1-exp(p-q)), for q>p. For f=0 the same inequality holds. Read the price path backwards in normalized reverse time, so p'_h=-z F_h. Let W be the pairing of all prices with corresponding private/overlap degrees. Then the absolutely continuous derivative adds to a the ordinary frequency price terms, the channel differences (p-q)g, and -z sum F_h d_h. Thus

    a + W'_ac <= sum_h f_h log(F_h d_h/f_h)
                         - z sum_h F_h d_h
                 <= -log z-1.                            (5)

The last step is log x<=x-1 and sum f_h=1. At zero f use the continuous extended convention; the marker integrability is as in A114. A singular transfer changes W by (p-q) times its mass, nonpositively; it has zero entropy. Therefore A_epoch+W_end-W_start<=alpha(-log z-1), including zero-duration atomic-transfer epochs. The forward merge price condition implies that at the reverse split W_fine<=W_coarse, for every degree allocation. Summing telescopes with nonpositive jump errors: at reverse start all macro degrees vanish; at reverse end W>=0 (initial scaffold prices nonnegative). This proves the lemma.

## 3. Single partial contraction, exact upper radius

Five roots have three interior neutral types A,B,C. By reflection it suffices to merge A and B, leaving two adjacent interior types D,C. The only live fine overlap is AB. Put its price mu=-log k, 0<k<1. Set a=exp(-p_A), b=exp(-p_B), c=exp(-p_C). The fine price ODE (3) becomes

    da/dtau=-1/(b-k),
    db/dtau=-1/[c(a-k)],
    dc/dtau=-1/b,                  (a,b,c)(0)=(1,1,1).  (6)

It is regular while a,b>k and c>0. To reach the boundary without a singular numerical step, set b=k+v, a=k+u, v=(1-k)e^(-s), and d tau/ds=cuv. Equation (6) is then exactly the ODE in Section 1. Both u,c decrease; c stays positive. Indeed integral_0^infty v/(v+k) ds=log(1/k), so c>=k (using u<=1), whence u<=exp(-ks) and c_*>=k. Thus a,b approach k at tau=L(k), c approaches c_*>0. For finite s, tau<L(k) strictly; (6) cannot continue regularly at L(k).

At the partial merge choose p_D=mu and leave p_C unchanged. This meets the merge price condition since p_A,p_B<mu. All coarse overlaps are zero. With two adjacent types, d(exp(-p_D-p_C))/d tau=-2, so the remaining finite-price duration is strictly less than k c(l;k)/2 after fine duration l<L(k), where c(l;k) means the solution of (6) at forward time l.

We show that for every z<R_* and every split z=l+l_2 into fine and coarse durations, such a k can be chosen. The functions L,c_* are continuous on (0,1), by the smooth regularized ODE and uniform tails on compact subintervals. Endpoint limits are

    R(1)=1/2,
    R(0)=L(0)=integral_0^infty e^(-s)/(1+s)^2 ds > 1/3.

At k=1 the initial u,v vanish; at k=0 the limiting regularized solution is u=c=1/(1+s), v=e^(-s); dominated convergence for L uses cuv<=e^(-s). The strict lower follows (1+s)^(-2)>exp(-2s) for s>0. By (2), proved independently below, R_*<1/3, and the minimum is attained in (0,1). For l=0 choose k sufficiently close to 1 so k/2>z. For 0<l<=z<R_*, take the first k_0 in (0,1) with L(k_0)=l, approached from L(k)>l; continuity and the endpoint limits of L guarantee it. As k tends to k_0 from that side, the regularized s at time l tends to infinity, and the uniform tails give c(l;k)->c_*(k_0). Thus

    l + k c(l;k)/2 -> R(k_0) >= R_* > z.

A sufficiently close k satisfies the strict fine and coarse feasibility inequalities. By the dual lemma every one-partial-merge plan has C rate <=1/z for every z<R_*, hence <=1/R_*.

## 4. No other skeleton beats this upper

We give a scaling argument that handles all remaining possibilities without an assumption about the preferred contraction schedule. The four kinds of skeleton on five connected roots are no merge, one full merge of all three interior roots, one partial merge into two interior roots, and two successive partial merges ending with one interior root. Zero-length epochs are included.

With no merge the overlap degrees vanish and the regularized fine ODE is (6) with k=0, finite until L(0)>1/3>R_*. The dual lemma applies.

For a two-merge skeleton with fine, middle, last scaled durations l_3,l_2,l_1 summing to z<R_*, both fine internal overlaps AB and BC are live, and the coarse shared overlap DC is live. Choose w>l_1 sufficiently close to l_1, with 0<w<1 and

    (l_3+l_2)/(1-w)^3 < R_* .                             (7)

This is possible since at w=l_1 the strict inequality follows from z<R_* and

    w+(1-w)^3 R_* >= R_*  (0<=w<=1),

whose derivative is 1-3(1-w)^2 R_*>0. Put rho=1-w. Use the single-merge result of Section 3 on the scaled durations l_3/rho^3 and l_2/rho^3. There is k' in (0,1) for which the one-live-overlap fine solution exists through l_3/rho^3 and its coarse no-live-overlap remaining duration exceeds l_2/rho^3.

For the two-merge fine price path choose k=w+rho k' and w as the exponentials of the two negative overlap prices. The first merge is AB. Here the fine ODE is

    a'=-1/(b-k),  b'=-1/[(a-k)(c-w)],  c'=-1/(b-w).

Write a=k+rho U, b=k+rho V, c=w+rho Q, and sigma=tau/rho^3. Then

    U'=-rho/V, V'=-1/(UQ), Q'=-rho/(V+k'),
    (U,V,Q)(0)=(1-k',1-k',1).

The one-merge comparison solution in these shifted variables satisfies the same equations with rho replaced by 1. On the positive orthant all off-diagonal derivatives are nonnegative, and the rho-field is componentwise at least the 1-field. The cooperative ODE comparison principle (or a strict epsilon-perturbed first-crossing argument on compact positive boxes) shows U,V,Q dominate that solution. Therefore the fine phase is finite and positive throughout l_3. Denote the one-merge comparison third coordinate there by Q_1.

At the first merge take new private exponent k, carry the third coordinate c and the BC live overlap exponent w. This meets the price condition (k>w, c>w, a,b>k). For the middle two-type system with the live overlap exponent w, private exponents d,c obey d'=-1/(c-w), c'=-1/(d-w). The product (d-w)(c-w) decreases at rate 2, and the ratio stays constant. Its remaining regular duration is (k-w)(c-w)/2, at least rho^2 k' Q_1/2 > l_2 (use the one-merge coarse bound and rho^2>=rho^3). At the final merge choose the new exponent w, as allowed by all component prices. The last one-type equation for that exponent is e'=-1, finite for l_1<w. The dual lemma proves the required upper.

For a single full merge directly from three types to one, use the same w>l_1 and (7) with l_2=0. Set both fine overlap exponents equal to w, shift and scale as above with k'=0, and compare to the static k'=0 fine solution through l_3/rho^3<R_*<L(0). Both internal overlaps and all swallowed private exponents permit new exponent w, so again the last phase is finite. Thus every five-root skeleton has growth <=1/R_*.

## 5. Matching lower: an adjoint at the scalar minimum

Fix an interior minimizing k, write L=L(k), c_*=c_*(k), z=R(k), x=k c_*/(2z), y=L/z. The intended forward order is fine length y followed by a single partial merge and coarse length x. In reverse start with the two-type neutral epoch of length x and constant frequencies 1/2,1/2, zero overlap degrees. Both interior private degrees at its end are x, and its action is x(log(2x)-1). At reverse merge allocate the whole swallowed-center degree x to AB overlap, with fine private degrees d_A=d_B=0 and d_C=x. We must prove that the fine plan can use exactly this stock and attain the dual bound even though the price path reaches its singular boundary.

On the regular fine forward path (6), let p=(p_A,p_B,p_C), F=(F_A,F_B,F_C) be as in (3) with one live overlap k. Thus

    F_A=1/[a(b-k)], F_B=1/[bc(a-k)], F_C=1/(bc).
    
Construct a nonnegative vector D(tau) on [0,L) satisfying the adjoint equations

    D'=- (J_p F)^T D,         D dot F=1,                  (8)
    D_A,D_B ->0, D_C -> k c_*/2   as tau up to L.

For each tau_j<L tending to L, prescribe D_C(tau_j)=k c_*/2, D_B=0 and D_A=(1-F_C D_C)/F_A>=0 (indeed F_C D_C<1/2). Integrate backwards to 0; the reverse linear field has nonnegative entries because all price derivatives of F are nonnegative. The Hamiltonian D dot F is constant, by differentiating and using p'=F. So 0<=D_i<=1/F_i<=1. On compact subintervals the ODE gives equicontinuity, and a diagonal subsequence converges to a solution of (8). Since F_A,F_B diverge at L their D coordinates vanish there. Also -D'_C=F_B D_B+F_C D_C<=1, so the endpoint limit of D_C is as prescribed. This proves existence without assuming a unique singular adjoint.

Put f_h=F_h D_h and

    g_A=f_B k/(a-k),   g_B=f_A k/(b-k).

They are nonnegative, sum f=1, and differentiating (8) gives

    -D'_A=f_A+f_B+g_A,
    -D'_B=f_A+f_B+f_C+g_B,
    -D'_C=f_B+f_C.

In particular the transfers g are integrable (D is bounded and nonincreasing in forward time).

We now compute their total stock exactly by differentiating the parameter k. First justify differentiability up to the regularized endpoint. On any compact k-interval [a_0,b_0] inside (0,1), c>=a_0, u=O(e^(-a_0 s)), and r=v/(v+k) and its k-derivative are O(e^(-s)). At fixed regularized s, u_k/u=-1/(1-k)-integral_0^s c_k. Differentiating c'=-cur gives

    |c_k'(s)| <= C e^(-(1+a_0)s)
                     (1+|c_k(s)|+integral_0^s |c_k|).

The integrable-coefficient Gronwall inequality applied to sup_(r<=s)|c_k(r)| proves a uniform bound, because (1+s)e^(-(1+a_0)s) is integrable. Hence u_k=O((1+s)e^(-a_0 s)), and both c_k and the derivative of tau(s,k)=integral_0^s cuv converge uniformly as s->infty. The limits are the derivatives c_*'(k), L'(k). Also the fixed-s derivatives of p_A,p_B tend to -1/k and that of p_C tends to -c_*'/c_*.

For tau<L differentiate p(tau;k) at fixed tau. The forward variational equation and adjoint imply

    d/dtau [ D dot partial_k p ] = D dot partial_k F
                                 = (g_A+g_B)/k.          (9)

Here partial_k F at fixed p has factors 1/(b-k) for A and 1/(a-k) for B; C contributes zero. The initial parameter derivative vanishes. At tau=tau(s,k), the fixed-tau derivative is the fixed-s derivative minus F times partial_k tau. Using D dot F=1, the endpoint limits proved above, and D_A,D_B->0, gives

    integral_0^L (g_A+g_B) d tau
      = -k L'(k) - k^2 c_*'(k)/2
      = k c_*/2,

where the last equality is exactly R'(k)=0. Thus the available stock is precisely exhausted.

Read the constructed functions backward in normalized fine time s_rev, tau=L-z s_rev, 0<=s_rev<=y. Set d_i=D_i/z and use the frequencies f and transfer densities g at tau. The displayed derivative equations are exactly the fine degree-flow equations. The initial degrees are d_C=x, d_A=d_B=0, the sole overlap has stock x, and integral (g_A+g_B) ds_rev=x. Hence the stock never goes negative and vanishes at the end. Outer boundary degrees can follow their required neighbor unit frequency increments; they have no price and no effect on these equations. This is a feasible A114 plan.

The equality conditions of (4) and (5) hold at each regular interior time: g/f is the specified geometric-entropy optimizer, and f_h=z F_h d_h. In the fine epoch use overlap price -log k. At its reverse start p_C=-log c_* and the only overlap has degree x; at the reverse end the private prices are zero and overlap stock zero. The prices and degrees have finite limits and integrable derivatives (positive price derivatives integrate to finite endpoint values, and transfers are integrable), so integrate the equality through the endpoint. The fine action is

    y(-log z-1) + x log(1/(k c_*)).

Adding the coarse action x(log(2x)-1) gives A=-log z-1 since 2x/(k c_*)=1/z. The fixed-scaffold action theorem realizes this rate in actual connected histories (including arbitrarily accurate finite-bin approximations); hence C_5>=1/R_*. Together with Section 4, (1) follows. This matching lower is constructive from ANY interior minimizer, without a numerical optimizer or uniqueness premise.

## 6. Certified enclosure of the scalar minimum

The attached integer program proves (2) independently of the action argument. Here are all analytic ingredients of the certificate.

L(k) is nonincreasing: in (6) increasing k makes the vector field componentwise smaller on the common positive domain; its off-diagonal derivatives are nonnegative. Comparison shows that the larger-k solution cannot outlast the smaller-k solution, since the latter's a,b tend to the smaller k at its endpoint. This also covers k=0 by the explicit regularized solution. The limit c_*(k) is nondecreasing: in the regularized variables u,-c,r,v with r=v/(v+k), the ODE is cooperative,

    u'=u(-c), (-c)'=-u(-c)r,
    r'=r^2-r, v'=-v.

Larger k has componentwise smaller initial data (1-k,-1,1-k,1-k), thus -c decreases in k. Consequently for every parameter interval [a,b] in [0,1],

    R(k) >= L(b)+a c_*(a)/2.                              (10)

To enclose L,c_* at dyadic k, add J'=uv, J(0)=0. Since (uv)'=-cuv-uv,

    L(k)=(1-k)^2-J(infty).
    
The five-dimensional polynomial system (u,-c,r,v,J) is cooperative on u,r,v>=0, -c<=0. The checker uses signed integer intervals at scale 2^52. A step h=1/8 propagates lower and upper **point** endpoint states by comparison, enclosing each with a ninth-order Taylor polynomial plus a rigorous tenth-order remainder interval. At any intermediate point of the step, u,r,v lie between their initial value times (1-h) and that value, because their logarithmic decay rates are at most 1; -c lies between its initial negative value and that value times (1-h); J increases by at most h u_0 v_0 for that step. This supplies a valid remainder box. All Taylor coefficient recurrences follow from the polynomial RHS by coefficient convolution; Taylor's theorem bounds each remainder by h^10 times the tenth coefficient interval evaluated on that box. Outward signed integer floor/ceiling operations enclose every addition, multiplication and division. Endpoints are clipped only to true invariant bounds u,r,v,J in [0,1], -c in [-1,0]; J<= (1-k)^2<=1 follows from J'=uv. Cooperative comparison avoids using a potentially unstable interval dependency subtraction as a monotonicity assumption.

After T=24,

    J(T) <= J(infty) <= J(T)+u(T)v(T),
    c(T)-c(T)u(T)r(T)/(1-r(T)) <= c_* <= c(T)

when r(T)<1. The first uses v(s)=v(T)e^(-(s-T)), u nonincreasing. The second uses r'=-r(1-r), hence future r integral <=r(T)/(1-r(T)), and c,u nonincreasing. For k=0 use c_*=0, for k=1 L=0,c_*=1. Clip the lower c_* to zero if necessary.

Run from repository root:

    g++ -std=c++17 -O3 -Wall -Wextra problems/cayley-1212-1221-enumeration/sims/cap6_interval_agent36.cpp -o /tmp/cap6_interval36
    /tmp/cap6_interval36

Do NOT disable assertions. It first evaluates the dyadic floor of 0.3781 at scale 2^52, proving R<325752/10^6. It then adaptively bisects [0,1], certifying each leaf via (10) with strict lower >325750/10^6. The exact integer comparisons, not printed decimal values, are the certificate. Local execution: 2,566 certified leaves, 2,568 parameter evaluations, maximum depth 19. Sample displayed R interval [0.3257518334667324, 0.3257518335690028]; least displayed leaf lower 0.3257500007703709. All assertions passed. The arithmetic uses bounded int64 endpoints, checked narrowing from signed 128-bit products/sums, and exact rational comparison; no float is used for any proof decision.

## 7. Scope and next obligations

This resolves the fixed-cap six rate exactly and proves a second contraction cannot improve the optimal single partial contraction in the five-scaffold model. The scalar price/adjoint technique generalizes to other fixed skeletons, but no minimax equality for arbitrary m or numerical value of Gamma is claimed here. The proof uses the earlier author-level exact degree-flow theorem and A36 sharp fixed-cap completion; independent review of both and of the present singular adjoint and comparison/certificate is requested. No change to source priority, verified original count, growing-cap or sparse-condensation status.
