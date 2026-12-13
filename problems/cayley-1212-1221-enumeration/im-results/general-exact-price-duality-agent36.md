# Exact price-ODE duality for every connected coarsening skeleton

Agent 36, 2026-12-13, issue #4002. **Author-level analytic theorem; independent review requested.** This is a new converse to the sufficient entropy-price inequality in [cap6-exact-dual-agent36.md](cap6-exact-dual-agent36.md), blob 8c7ec1e5e7b5d8eb87e079caa315b394b2df36e0. It applies to arbitrary finite connected coarsening skeletons and their entropy-weighted recursive node constants, not just five roots or a single merger. It uses the continuum action and feasibility theorem in [fixed-deficit-variational-agent114.md](fixed-deficit-variational-agent114.md), blob 19fc9005a5e125afcb4a819ef14931bf4cc5625b, and the node constant in [carried-overlap-completion-agent114.md](carried-overlap-completion-agent114.md), blob 4e4315603c0f4faf4395cc8777054605b7ae4edf. It does not depend on the unrestricted forward-entropy candidate.

## 1. Exact statement: reduce the infinite-dimensional plan to finite ODE data

Fix a connected singleton scaffold of m>=3 maximal roots and a finite chronological sequence S of contractions of consecutive runs of at least two interior roots. The two boundary roots are never swallowed. There are e neutral epochs (including zero-duration ones). A live overlap is an initial internal overlap that is eventually internal to a swallowed run, together with its carried descendants until it is swallowed. All other overlap degrees are identically zero: they start at zero at reverse closure and can receive degree only from the same successor overlap, never from a swallowed private. Omit these dead overlaps from the degree vector and set their exponent to zero in the ODE below.

Write A for the total backward continuum action, alpha_j>=0 for the normalized epoch lengths summing to one, and u for the final backward degrees on the initial private and live-overlap reservoirs. The connected macro flow conserves all nonconstant degrees, so sum u=3. Define

    C(S) = exp(max_plans (1+A)).
    C(S,w) = exp(max_plans (1+A-3 D_KL(u/3 || w))),

where w is a fixed positive probability vector on the initial reservoirs. It may also assign mass to dead overlaps (their u-coordinate is zero). The finite-skeleton action theorem gives the maxima and C_m=max_S C(S); the recursive lower theorem uses G(S,w)=C(S,w)/H(w)^2. No new count for a companion.

For a vector l=(l_j)>=0 of **forward calendar durations** with z=sum l_j>0 put

    J(S,l)   = sup_plans [1+A + sum_j alpha_j log(l_j/alpha_j)],
    J(S,l,w) = sup_plans [1+A-3 D_KL(u/3||w)
                                  + sum_j alpha_j log(l_j/alpha_j)].

Only alpha_j=0 is allowed when l_j=0, with its term interpreted as zero. These quantities are not the fixed-alpha action itself.

Here is a completely finite-parameter test, using private exponents a_i>0 and one constant exponent b_j>0 for each initially live overlap. The latter is carried unchanged along its lineage up to swallowing. Put b_j=0 for dead overlaps. In chronological forward order:

* Start with a_i=1 in the unweighted case. In the weighted case choose arbitrary positive a_i and b_j subject to sum_i w_i a_i + sum_(live j) w_j b_j <= 1 (the sum has no dead-overlap terms).
* On each positive-duration epoch solve the autonomous rational ODE for interior types h,

      da_h/dtau = -1 / [(a_(h-1)-b_(h-1)) (a_(h+1)-b_h)].       (1)

  The two boundary a's are constant. All a_i must stay strictly positive and each live overlap must have b_j strictly below BOTH its neighboring a's throughout the closed epoch. This requires a finite regular price solution, not integration beyond a pole.
* At a contraction keep every surviving a unchanged. The new private exponent is the minimum of all swallowed private exponents and all internal swallowed live-overlap exponents. Each carried overlap keeps its b. The same b must be <= the old endpoint-private a whenever a split component of that private enters it.
* At a zero-duration epoch require a_i>0 and b_j<=both neighboring a's. Equality here is permitted, because transfer atoms have no composition entropy. The merge rule above still applies. No ODE time is consumed.

For the unweighted case no bound on initial b except b_j>0 and the stated domain constraints; the latter in particular give b_j<=1. Call a calendar feasible if these conditions hold for some initial exponents.

**Strict duality theorem.** In either version:

    J<0  =>  calendar feasible  =>  J<=0.                       (2)

The equality boundary need not be decided by (2). In particular define R(S) (respectively R(S,w)) as the infimum of sum_j l_j over calendars that are not feasible. Then

    R(S)=1/C(S),        R(S,w)=1/C(S,w),
    C_m = 1/min_S R(S).                                          (3)

Equivalently EVERY calendar with total duration strictly below the reciprocal constant admits the explicit ODE certificate, whereas for every total strictly above it SOME calendar has no certificate. In the weighted case the initial inequality can be replaced by equality by scaling all exponents up and solving the slower ODE. Together with [sharp-fixed-deficit-completion-agent36.md](sharp-fixed-deficit-completion-agent36.md), (3) gives an exact ODE/minimax characterization of every K_B(t)=t^2 C_(B-1), with only finitely many skeletons and parameters at fixed B. The weighted version gives the corresponding finite-parameter formulation of the template optimization entering Gamma. No numerical optimum for Gamma or growing-cap uniformity follows automatically.

## 2. Sufficiency (the continuous price inequality)

Use logarithmic prices p_i=-log a_i and q_j=-log b_j, omitting q on dead overlaps. At forward time tau, equation (1) is

    dp_h/dtau = F_h(p,q)
      = exp(p_(h-1)+p_h+p_(h+1))
        product_(live incident channels h->i) (1-exp(p_i-q_j))^(-1).

Boundary prices have derivative zero. The q's are constant within an epoch. For x,y>=0 put Phi(x,y)=(x+y)log(x+y)-x log x-y log y. For q>p the exact elementary conjugate is

    sup_(y>=0) [Phi(x,y)+(p-q)y]
             = -x log(1-exp(p-q)).                               (4)

For x>0 this follows by differentiating in y and maximizing at y=x exp(p-q)/(1-exp(p-q)); for x=0 the maximum is zero. Another exact conjugate is

    sup_(x>=0) [x log(B/x)+x] = B   (B>=0),                       (5)

with the extended zero convention. The two formulas also give upper bounds for every admissible x,y.

Read the price path backwards. Allow a calendar-time neutral frequency f_h>=0 with arbitrary total density r=sum_h f_h, rather than one. The total mass M=int r will be normalized to one. The degree equations of A114 still hold, with transfer densities g and possible singular transfers. The reverse private increment is sum of neighboring f plus incoming g; overlap degree decreases by g. For W=price-degree pairing, apply (4)-(5) to obtain the pointwise inequality

    sum_h [f_h log(d_h/f_h)+f_h]
      + sum_a Phi(f_(h(a)),g_a) + W'_ac <= 0.                    (6)

Indeed W'_ac adds the linear frequency prices and (p_i-q_j)g_a, and subtracts sum_h F_h d_h. The exact conjugates cancel that last sum. Singular transfers produce nonpositive W jump or singular increment because q_j>=p_i and earn zero entropy. All priced paths are bounded and regular on positive epochs. At a reverse split, the componentwise forward price dominance gives W_fine<=W_coarse for every allocation; this includes both pieces of a split endpoint private. At zero epochs the same inequality handles all transfers. Thus (6) telescopes, since the initial reverse degree vector is zero. In the unweighted case the final backward W is nonnegative. In the weighted case, for any nonnegative u with sum u=3,

    -3D_KL(u/3||w) <= sum_i u_i p_i + sum_j u_j q_j,              (7)

because the initial exponents obey sum w_i exp(-price_i)<=1, by the elementary entropy/log-sum inequality. Thus the terminal KL reward is also bounded by W. The integrated action plus M and the terminal reward is at most zero.

To connect with J, linearly reparameterize a normalized reverse epoch of length alpha>0 to calendar length l>0. The type and transfer densities are multiplied by alpha/l, whereas degrees along the path are unchanged. Homogeneity of Phi and the logarithm give exactly the additional term alpha log(l/alpha) in the integrated action. If alpha=0, only transfer atoms are needed and can be placed at an epoch endpoint. This proves the right implication of (2) for the full measure-valued action, not only smooth flows.

## 3. A finite right-end relaxation with a strict negative optimum

This step proves the converse without assuming a singular adjoint exists, and without an infinite-dimensional Slater condition.

Partition each positive reverse calendar epoch into bins of length L_b<=delta. Include a zero-time transfer bin in a zero-duration epoch. The finite variables of a bin are the nonnegative outgoing private degrees d^+, outgoing overlap degrees o^+, type masses a_h, and channel masses x_a. For a zero-time bin require a=0. Define its incoming degrees by the affine homogeneous update

    d_i^- = d_i^+ - sum_(h:|h-i|<=1) a_h - sum_(a:target=i) x_a,
    o_j^- = o_j^+ + sum_(a:source=j) x_a.

Here and below the superscripts -,+ are in reverse chronology. In the local variable domain do NOT separately require d^- nonnegative; global stage matching will enforce that. At each reverse merge use an independent nonnegative allocation variable for every allowed component, with its coarse incoming and fine outgoing reservoir degrees the sums of the corresponding allocations. This is precisely the positive Vandermonde component map. A dead overlap is omitted everywhere. Link outputs to inputs, start the reverse process at degree zero, and retain a separate nonnegative final degree vector y linked to the last output.

Let M=sum_(b,h) a_bh. For M=1 and all global equalities imposed, all incoming degrees are nonnegative, every degree sum at every stage is at most 3, and sum_(all channels, bins) x_a<=3e: within one epoch each overlap only decreases, and its initial stock sum is <=3. At a positive bin set

    J_b = sum_h [a_h log(L_b d_h^+/a_h)+a_h]
                       + sum_channels Phi(a_(h(a)),x_a).

For a zero bin set J_b=0. Use the extended concave convention a log(d/a)=0 for a=0 and -infinity for d=0<a. Set J_delta=sum_b J_b, adding in the weighted case

    B_w(y)=sum_i y_i log((sum_j y_j) w_i/y_i),

with B_w(0)=0. The latter is a continuous concave homogeneous function on the nonnegative cone for positive w; on globally matched M=1 vectors it is exactly -3D_KL(y/3||w). Dead coordinates are absent, even if they have positive child probability. The functional J_delta is homogeneous of degree one, concave, and upper semicontinuous in all its independent nonnegative local variables.

We prove that if the corresponding J(S,l) or J(S,l,w) is strictly negative, then for all sufficiently fine partitions EVERY globally matched vector with M=1 has J_delta<0. Interpolate each positive bin by constant frequency and transfer densities with its given masses. If its total type mass r_b=sum_h a_h is zero, collapse it into a transfer atom in the normalized neutral clock. Otherwise reparameterize its length L_b to normalized length r_b. The interpolation is a feasible A114 plan; positivity follows from linear nonnegative reservoir endpoints, and each overlap has only outgoing transfers. Its calendar action plus M and terminal reward equals

    1+A_interp + optional B_w(y) + sum_b r_b log(L_b/r_b).

The final sum is <=sum_j alpha_j log(l_j/alpha_j) by log-sum in each epoch. Thus this interpolated value is <=J. The only possible excess of J_delta is the right-end marker evaluation.

For clarity that excess tends to zero uniformly on candidates with J_delta>=0, even though no uniform bound on the calendar densities was assumed. Each positive bin has sum active d_h^+<=3, so log-sum gives

    sum_h a_h log(L_b d_h^+/a_h) <= r_b log(3 L_b/r_b).
    sum_(all channels,bins) Phi(a_h,x_a) <= Phi(2,3e).

The second follows from concavity and homogeneity of Phi and the total transfer bound; each event has at most two channels. Also B_w<=0. Hence J_delta>=0 implies

    sum_b r_b log(r_b/L_b) <= K := 1+log 3+Phi(2,3e).

Apply the log-sum inequality to all other bins besides a given positive bin. Using x log x>=-1/euler for x in [0,1] and sum L_b=z, we obtain

    r_b log(1/L_b) <= K+2/euler+max(0,log z).

Here euler is the base of natural logarithms, not the number of epochs. Thus r_max=max_b r_b tends to zero as delta tends to zero on all these candidates. A single bin of zero mass does not enter this estimate.

For a type in an epoch its private degree is nondecreasing. Write d=d^- and Delta=d^+-d^-. Whenever a_h>0, Delta>=a_h>0. The right-end logarithmic error is between zero and one per unit a_h, since d+t Delta>=t(d+Delta) for t in (0,1]. For any fixed 0<eta<3, the bins with d^+<=eta contribute at most eta, as their a_h are bounded by the degree increases. There is at most one bin crossing eta from below; its error is <=r_max. On the other bins with d^->=eta the error is at most a_h log(d^+/d^-), whose sum is <=r_max log(3/eta) by telescoping the nondecreasing degree. Zero-time bins only increase degrees and do not worsen this telescoping bound. Thus for each epoch and type the total error is at most

    eta + r_max (1+log(3/eta)).

There are only finitely many epoch/type pairs on S. First let delta go to zero, then eta to zero. A sequence of globally matched candidates with J_delta>=0 would therefore give interpolated values >=-o(1), contradicting J<0. This proves the claimed finite strict negativity. It also covers zero-duration epochs and singular mass, rather than imposing a positive-frequency restriction.

## 4. Finite-dimensional separation gives actual implicit-Euler prices

Let X be the vector of all independent nonnegative local variables, including final y. Write the homogeneous linear stage-matching equations as E X=0, with signs chosen as follows: at reverse start take minus first input; at every internal boundary take prior output minus next input; at the last take last output minus y. If the boundary price multipliers are pi, then pi dot E X equals the sum over stages of (out-price dot output minus in-price dot input), minus final price dot y.

For X>=0, E X=0, X!=0 we have M>0: with zero neutral mass, induction from zero reverse start forces all overlaps, transfers, private degrees and nonnegative merge allocations to vanish, hence also y=0. Homogeneity and Section 3 then give J_delta(X)<0 for every such X. There is at least one such matched vector with finite J_delta, by choosing positive mass at one available positive bin, no transfers and arbitrary allowed reverse allocations.

The set

    K = {(E X,t): X>=0, ||X||_1=1, t<=J_delta(X)}

is convex and closed in a finite-dimensional real space. Convexity follows from concavity of J_delta; closedness follows by taking a convergent subsequence in the compact nonnegative simplex and using upper semicontinuity. It is disjoint from (0,0). Strict separation of a point from a nonempty closed convex set gives a linear functional with a strictly negative upper bound on K. Its t coefficient is nonnegative since K is downward closed in t. It is strictly positive because K includes a point with E X=0. Dividing by that coefficient and scaling X proves the existence of finite real multipliers pi such that

    J_delta(X) + pi dot E X <= 0  for EVERY X>=0.                (8)

(Indeed there is a strictly negative margin times ||X||_1; we only use the weak inequality.) This argument avoids any assumption about a relative interior of the globally matched cone. Taking one local block nonzero at a time gives independent inequalities at every stage.

At final y alone, (8) gives price>=0 in the unweighted case. In the weighted case it gives B_w(y)-pi dot y<=0 for all y>=0, equivalent by the log-sum conjugate to sum w_i exp(-pi_i)<=1 (including only nondead coordinates). No sign restriction on these weighted prices is necessary.

For a positive bin let p^in,q^in and p^out,q^out be its reverse boundary prices. Express its local inequality using the independent outgoing d^+,o^+, a,x:

    sum_h [a_h log(L_b d_h^+/a_h)+a_h
                                   +a_h sum_(i:|i-h|<=1) p_i^in]
      + sum_a [Phi(a_(h(a)),x_a)+(p_i^in-q_j^in)x_a]
      +(p^out-p^in) dot d^+ +(q^out-q^in) dot o^+ <= 0.          (9)

All local variables here really are independent: incoming private degrees were not constrained in the local cone. If a live channel had q_j^in<=p_i^in, fixing its a_h>0 and d_h^+>0 and sending x_a to infinity would violate (9), since Phi(a_h,x_a) grows unboundedly. Thus strict q_j^in>p_i^in for all live incident channels. Apply the exact conjugates (4)-(5) to the independent x and a. Varying d^+,o^+ now gives

    p_h^in-p_h^out >= L_b F_h(p^in,q^in)   (interior h),
    p_boundary^in >= p_boundary^out,
    q_j^in >= q_j^out.                                          (10)

At a zero-time bin the same local inequality, with a=0, gives p^in>=p^out, q^in>=q^out and q_j^in>=p_i^in for each live channel. Finally each reverse merge allocation can be independently varied; (8) gives coarse reservoir price >= fine component price for every allowed component. These are exactly the merge dominance inequalities used in Section 2.

## 5. Turn the discrete prices into one regular ODE path

Switch to chronological forward order. The discrete private and overlap prices in (10) are nondecreasing within an epoch, and each carried overlap price is nondecreasing across a merge. For each initially live overlap replace its entire price lineage by its LAST discrete value immediately before it is swallowed. This is a single finite constant along that lineage, at least all of its earlier prices. It helps the initial weighted constraint and makes every F_h no larger at fixed private prices. At a merge that swallows this overlap, its constant is exactly the discrete premerge value, not larger. At a merge carrying an overlap, the new constant dominates both the old overlap and the old endpoint-private discrete price by the component inequality.

In the unweighted case begin with actual private prices zero, no larger than their initial discrete prices. In the weighted case begin with the initial discrete private prices. The initial exponents then obey the required budget because the overlap prices have only increased.

Induct over bins and merges. On a positive bin write p_0,p_1 for the discrete forward boundary prices. By (10), p_1>=p_0 and (p_1-p_0)/L_b>=F(p_1,q_actual), coordinatewise for interior types (boundary derivative zero). On the linear interpolation p_bar of these prices, all live denominators have strict positive margins: q_actual>=q^in>p_1 at each incident channel. The field F is coordinatewise nondecreasing in all private prices on this domain (and nonincreasing in q). Thus p_bar is a supersolution of the actual ODE. By elementary cooperative ODE comparison the solution starting at p_actual<=p_0 remains <=p_bar and cannot reach a pole or infinity during the closed bin. To justify comparison, restrict to a compact box between the actual starting lower vector and p_bar (the solution is nondecreasing) with positive denominator margins; the smooth field is Lipschitz there. A strict upward epsilon exp(Kt) perturbation of p_bar with K larger than the local Lipschitz bound rules out a first coordinate crossing, and epsilon down to zero proves the assertion. This argument also treats coordinates with zero derivative. Concatenate the bins; because q_actual is constant throughout the epoch this is the single regular ODE specified in Section 1. At a zero bin keep private prices fixed, using the weak q>=p inequalities.

At a forward merge keep surviving actual private prices fixed and choose the new actual private price to be the maximum of the old swallowed private and internal live-overlap prices. The old actual private prices are bounded above by the discrete old ones; each swallowed q_actual equals its discrete old one. Hence the new actual private price is <= the discrete successor price. Every carried overlap already satisfies both component inequalities by the constant-lineage choice. Induction continues through the whole finite skeleton. Taking negative exponentials gives exactly (1) and the minimum rule in Section 1. This proves the converse implication of (2).

The proof uses finite separation plus explicit monotone comparison, not a numerically guessed adjoint, a differentiability assumption at a blowup, or an interchange of growing scaffold limits.

## 6. Consequences and simple checks

For z=sum l, the log-sum inequality gives sum alpha_j log(l_j/alpha_j)<=log z. Thus J<=log(z C(S)) in the unweighted case, and <=log(z C(S,w)) in the weighted case. If z is below the reciprocal constant, (2) gives feasibility for every calendar. If z is above, take a normalized plan whose action (including any KL penalty) has exp(1+A+penalty)>1/z, and choose l_j=z alpha_j. Its calendar value is >0, so no price path exists by (2). This proves (3), with no need to decide exact-boundary feasibility.

As checks, for an unweighted static three-root scaffold (one type), a_center'= -1, so R=1 and C_3=1. For the unweighted four-root static scaffold (two adjacent types) d(a_1 a_2)/dt=-2 and R=1/2, giving C=2. These are known rates, not new results.

For a weighted static three-root scaffold with positive private weights w_0,w_1,w_2 and no positive dead-overlap weights, maximize the lifetime a_0 a_1 a_2 subject to sum w_i a_i<=1. The weighted AM-GM maximum is 1/(27 w_0 w_1 w_2); (3) gives C(S,w)=27 w_0 w_1 w_2. For a static four-root scaffold, a_0,a_3 are fixed and (a_1 a_2)'=-(1/a_0+1/a_3); the maximal regular duration is

    a_1 a_2 a_0 a_3/(a_0+a_3).

With interior budget b=w_1a_1+w_2a_2, AM-GM gives a_1a_2<=b^2/(4w_1w_2). With exterior budget 1-b, Cauchy gives a_0a_3/(a_0+a_3)<=(1-b)/(sqrt(w_0)+sqrt(w_3))^2, both attained with positive exponents. Maximize b^2(1-b) at b=2/3. Therefore

    C(S,w)=27 w_1 w_2 (sqrt(w_0)+sqrt(w_3))^2.

This agrees with the independent direct action maximization: the two interior degrees equal reverse time s, the optimal constant type probabilities have ratio sqrt(w_0):sqrt(w_3), and endpoint degree vector is (theta,1,1,1-theta). The checks verify the factor 27, time normalization, and sign of the terminal reward. Positive weights on dead overlaps are also permitted by the main theorem; they merely consume probability mass without contributing to the weighted exponent sum.

## 7. Research scope and practical next decisions

This closes the missing converse for general fixed-skeleton dual certificates, including the weighted recursive objective. It supplies exact finite-dimensional upper/lower characterization and an explicit monotone integration domain at all caps, not just the previous C5 scalar proof. Strict regular feasibility gives open numerical certificates for calendar upper bounds; the known finite-bin action construction gives matching lower certificates. A rigorous global optimization of even C6, and an effective all-m upper converging to the sharp Gamma, remain distinct research tasks. The unrestricted simultaneous-limit proof is a different manuscript and still needs independent review. The verified original 1212 count and separate 1221 source/priority status are unchanged. Independent review should specifically check the right-end relaxation at small calendar bins, the local unconstrained-input cone, and the constant-overlap-lineage comparison.
