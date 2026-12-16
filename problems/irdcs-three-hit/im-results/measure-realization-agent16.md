# Complete continuum limit and duality for bounded-hit exact IRDCS

Agent 16, 2026-12-14. New author-level quantitative/structural companion. The original existence theorem is already internally verified. No new original-problem count. This extends [Agent73's bounded rational polygon density realization](density-realization-agent73.md) to all feasible finite measures, including singular measures supported on allowed boundary faces. The extension requires a different loss-repair argument: repairing the whole smoothed Gram matrix can make the reservoir hierarchy circular when the smoothing scale tends to zero.

## Theorem

Fix an integer H >= 6. Put

    K_H = disjoint union, k=3,...,H, of Dbar_k,
    Dbar_k = {(t,u): 0 <= u <= t, u+(k-1)t <= 1 <= u+kt}.

This is compact, and every (t,u) in Dbar_k has 1/(k+1) <= t <= 1/(k-1). The interior D_k is defined by the four strict inequalities. For a finite nonnegative Borel measure mu on K_H define its point marginal P mu on [0,1] and modulus marginal T mu on [0,1] by

    P mu = sum_{k=3}^H sum_{j=0}^{k-1} (u+jt)_* mu_k,
    T mu = sum_{k=3}^H t_* mu_k.

Let F_H consist of all such measures satisfying P mu = Lebesgue measure and T mu <= Lebesgue measure (as measures). Then F_H is nonempty, compact and convex for weak convergence. For an exact distinct-modulus cover C of [n] by full rows of 3..H hits put

    mu_C = (1/n) sum_{(a,d,k) in C} delta_(k,d/n,(a-1/2)/n).

**Every weak limit of mu_C as n tends to infinity belongs to F_H; conversely, for every mu in F_H there exist exact 3..H covers C_n for every sufficiently large n with mu_{C_n} converging weakly to mu.**

In particular, for every continuous real cost c on K_H, the least normalized discrete cost converges to the minimum

    p_H(c) = min_{mu in F_H} integral c dmu.

The exact dual formula is

    p_H(c) = sup { integral_0^1 W(x) dx - integral_0^1 F(t) dt :
                   W,F continuous, F >= 0,
                   sum_{j=0}^{k-1} W(u+jt) - F(t) <= c(k,t,u)
                   on every Dbar_k }.

When c is constant rational on each hit-count component (in particular c=6*1_{k=6} for H=6), the supremum is unchanged by requiring W,F to be continuous rational piecewise-linear functions. Such a dual certificate is checkable by a finite rational vertex enumeration. Thus signed-weight certificates are asymptotically complete for minimizing any rational linear statistic of row counts. The same strong dual with continuous functions applies to the reciprocal cost c=1/t (heft). Simultaneous values of any finite collection of continuous costs have a compact convex limiting attainable set, the image of F_H. No particular numerical optimum is asserted.

## 1. Necessity and compactness

A full k-hit row has 1 <= a <= d, d>1 and a+(k-1)d <= n < a+kd. With midpoint phase u=(a-1/2)/n and t=d/n, these are exactly the strict inequalities defining D_k (assuming d>1 separately). Its hit coordinates are (x-1/2)/n for the actual integer points x. Consequently P mu_C is the midpoint Riemann measure of [n], converging to Lebesgue. Distinct moduli give T mu_C <= (1/n) sum_{d=1}^n delta_{d/n}, converging weakly to Lebesgue; the inequality passes to a weak limit by testing nonnegative continuous functions. The total mass of a feasible measure is between 1/H and 1/3, since its point marginal has mass one. The maps P,T are weakly continuous on this finite disjoint union of compact domains. Nonnegative measures of bounded mass are weakly compact, so F_H is compact and convex. The verified 3..6 theorem already supplies nonemptiness, or use its reference density directly.

## 2. Interior smoothing of an arbitrary feasible measure

Fix mu in F_H. Let h>0 be small (its order of choice is important below). Draw real alpha,beta from a smooth probability density rho supported compactly in

    1+h < alpha < 1+2h,  -3h/4 < beta < -h/4.

Transform each row by the same affine transformation of its hit coordinates, x -> alpha*x+beta; in row coordinates (t,u) -> (s,v)=(alpha*t,alpha*u+beta). Keep it only when its transformed first and last hits lie strictly in (0,1). The previous point satisfies v-s=alpha*(u-t)+beta < -h/4, and the next point satisfies v+ks >= alpha+beta > 1+h/4. Thus every retained row lies strictly in D_k. A discarded row had a hit in [0,h] union [1-2h,1]: indeed alpha*x+beta<=0 implies x<h, and alpha*x+beta>=1 implies x>1-2h. Since P mu is exactly Lebesgue, the discarded row mass for each transformation is at most 3h. The discarded point mass is at most 3Hh.

For fixed original (t,u), the Jacobian of (alpha,beta)->(s,v) is t, bounded below by 1/(H+1). The transformed measure before restriction has bounded continuous density

    f_k(s,v) = integral (1/t) rho(s/t, v-(s/t)u) dmu_k(t,u).

Uniform boundedness and continuity follow from boundedness and uniform continuity of rho on compact sets, with t bounded away from zero. The retained density is c_h,k = f_k * 1_{D_k}; denote its measure by mu_h. Each individual affine transform before restriction sends the point marginal dx to density 1/alpha on [beta,alpha+beta], and sends the modulus marginal to a measure bounded by (1/alpha) ds. Restriction only decreases both. Hence

    P mu_h <= dx, T mu_h <= dt, (P mu_h)([0,1]) >= 1-3Hh.

At every coordinate the actual open slice is bounded above by 1: the corresponding untruncated marginal has the pointwise upper bound 1 by the same affine change of variables, and cropping decreases the integral. More explicitly the untruncated densities are continuous, with bounded support, so their section integrals are continuous and the a.e. marginal bound holds everywhere. Thus exceptional slice conventions cannot violate the bound. Finally mu_h converges weakly to mu as h -> 0: the affine transformations are uniformly O(h) from identity on the compact domain, and row mass lost is at most 3h. This construction allows mass on the faces u=t and u+kt=1, which a naive symmetric convolution followed by restriction would lose in nonvanishing proportion.

## 3. Reference mixture and discrete weights

Use the fixed reference density c0 on the 142 polygons from [the verified 3..6 theorem](optimal-six-hit-exact-agent40.md), exact manuscript blob edfc83fbe8a93527edaa5ab7a2d1d2a8e8e80411 and [reference certificate](../sims/six_hit_fractional.py) blob 90810e87deee04a38035eb167bd17fb2e3b7ee55. Its point marginal is 1 a.e., resource load <=.99, weights O(1/N), and the Gram spectral gap of Section 2 of that proof holds for N divisible by 5040. Let N=5040 ceil(n/5040). For every full row of [N] give it weight

    w^h_C = c_h,k(d/N,(a-1/2)/N)/N,
    w^0_C = c0_k(d/N,(a-1/2)/N)/N,
    w_C = (1-lambda) w^h_C + lambda w^0_C,

where 0<lambda<1 is fixed first. A superscript 0 refers only to the reference weights. A positive sample is a literal full row of 3..H hits by the midpoint inequalities; for large N its modulus is >1. For fixed h, these weights are O_h(1/N). Point degree and modulus load are uniformly at most 1+o(1) and 1-.01 lambda+o(1), respectively. Indeed for each hit index and point, the corresponding t-section of D_k is one interval. Uniform continuity of f_k on a compact set bounds the Riemann-sum error uniformly by a modulus of continuity at O_H(1/N), plus O_h(1/N) from the two interval ends. For each fixed modulus the same argument applies to the u-section. The reference has the uniform estimates in the verified theorem. Also

    sum_{i=1}^N g_i >= (1-3Hh-o(1))N,
    g_i = sum_{C contains i} w_C <= 1+o(1).

The first follows from the two-dimensional Riemann sum (all boundaries have area zero), or summing the one-dimensional approximations. All little-o statements in this proof hold as n -> infinity with the parameters fixed. Normalized row weights in each fixed rational rectangular bin B (with a consistent boundary convention, and separating k) converge to m_B=((1-lambda)mu_h+lambda mu_0)(B). Bin boundary lattice counts are O(N) and each sampled row has weight O_h(1/N); hence boundaries contribute o(1) after normalization.

## 4. Uniformly small loss from random reserves, independent of the smoothing scale

This is the step needed to avoid a circular parameter choice. The ordinary arbitrary-deletion bound for the smoothed density depends on its possibly enormous sup norm. We use random reserves and repair only the reference weights.

For a point i and j != i, set

    A_i(j) = sum_{C contains i,j} w_C,
    B_i(d) = sum_{C contains i, modulus d} w_C.

Because every supported row has d>N/(H+1), the positive integer quotient |i-j|/d is at most H. There are at most H rows containing any two distinct points, and at most one row containing a given point and having a given modulus. Thus both arrays have maximum entry O_h(1/N), while

    sum_{j != i} A_i(j) <= (H-1)g_i <= 2H,
    sum_d B_i(d) = g_i <= 2

for large N. These latter bounds are independent of h. We repeatedly use the following elementary concentration fact: for independent Bernoulli selectors X_e and nonnegative a_e with max a_e <= C_h/N and sum a_e <= C (constant), a weighted sum exceeds its expectation by any fixed epsilon>0 with probability at most exp(-2 epsilon^2 N/(C_h C)), by Hoeffding, since sum a_e^2 <= C_h C/N. A union bound over the N points makes all such bounds simultaneous with probability tending to one. The constants in the exponent may depend on fixed h; the expected-loss bounds and probability thresholds need not.

Use the exact reserve/absorber construction from Sections 3--4 of the verified 3..6 theorem and Sections 3--4 of its [first existence proof](three-hit-existence-agent40.md), exact blob 8e8ee10a6c3db649551401c245045457e9a8650e. Here are the extra constraints and why they can all be met.

* Reserve each modulus in [2,n] independently with probability theta. For each point, lost weight is at most sum_{d selected} B_i(d), of expectation <=2 theta. Fix theta sufficiently small; simultaneously the uniform switch and transport availability and |Q|<=2theta*n from A40 hold with probability tending to one. Intersect these events with the weighted-loss concentration event. This chooses Q.
* The old-triple universe U in A40, restricted to Q, has at most L*n rows, each point in <=3L rows and each modulus in <=L rows, with fixed L=48012. Select each row independently with small rho_B>0; retain only conflict-free selected rows. Let W be the point union of the resulting bank. For surviving i, its lost weight due to W is bounded by the independent sum over selected old triples R of

      a_R = sum_{j in R, j != i} A_i(j).

  Every a_R is O_h(1/N) and their total is <=3L*2H. The expectation is at most 6LH*rho_B. Choose rho_B small, in particular 3L*rho_B <= beta_bank/2 for a chosen tiny bank-size bound beta_bank. The A40 bank switch availability holds with probability tending to one for any fixed positive rho_B, and |W|<=beta_bank*n has probability >=1/2 by Markov. The additional uniform weighted-loss event has probability tending to one, so all three are simultaneously possible. The endpoint switch count constant eta_B>0 is fixed by theta,rho_B, independent of h.
* Independently reserve free points outside W at levels 0,...,5 with probabilities p_0,...,p_5 decreasing as in A40. Conditional on the fixed Q,W, the loss from the union F of the free reservoirs at a surviving i is at most sum_{j in F,j!=i} A_i(j), of expectation <=2H*p_0, with the same concentration. The original uniform transport candidate counts eta_l*n and |F_j|<=2p_j*n also hold with probability tending to one by the same Chernoff argument. Impose any additional fixed upper bound on p_0, then choose the remaining p_j successively as in A40; every eta_l>0 is independent of h.
* Delete the bounded padded tail [n+1,N]. The loss at any remaining point due to the tail is O_h(1/N).

In particular, given any small fixed e>0 and delta>0, we can first choose theta,beta_bank,rho_B,p_0,...,p_5 so that, for all sufficiently large n, the original bank and transport properties hold, |W union F union tail|+|Q| <= delta*N, and every remaining point loses total mixed incident weight <= e. To see the quantitative order, make each of the three expected losses <e/8, apply concentration with deviation e/8, and take n large enough for the tail loss <e/4. Also make 2theta+beta_bank+12p_0 < delta/2. All constants are chosen using H, lambda, e, delta and A40's template/bank constants, not h. One first fixes these probabilities and the resulting positive availability constants, then chooses h, then takes n sufficiently large. The actual random choices may of course depend on the sampled weights.

## 5. Repair only the reference, not the smoothed mixture

Let V be the surviving point set after the deletions and retain only full rows disjoint from deleted points and with modulus outside Q. Use the Gram matrix G0' of retained **reference** rows, G0'=sum_C w^0_C 1_C 1_C^T on V. By the uniform spectral gap of the verified theorem and its arbitrary-small-deletion argument there is delta_ref>0 such that, if the number of deleted points and moduli is <=delta_ref*N, G0' has a fixed positive least eigenvalue c_ref. Its off-diagonal entries are O(1/N), with constant depending only on the fixed reference. For every b on V the solution of G0' z=b satisfies

    ||z||_infinity <= K ||b||_infinity

for a fixed K. Indeed ||z||_2 <= sqrt(N)||b||_infinity/c_ref, each diagonal entry is at least c_ref, and the off-diagonal row norm is O(1/sqrt(N)); the individual coordinate equations give the displayed inequality. Importantly, K does not depend on h, mu, lambda, or the random choices.

Let b_i=g_i-sum_{retained C contains i} w_C be the lost mixed incident weight. By Section 4, 0<=b_i<=e for all i in V. Solve G0' z=b. On retained rows put

    w'_C = w_C + w^0_C * sum_{i in C} z_i.

Then the point degree of w' at i is exactly g_i. Nonnegativity follows if 6Ke<lambda, since the correction uses only reference rows of length <=6 and w_C >= lambda*w^0_C. The resource load increases by at most 6Ke times the reference load (<=1+o(1)). Taking e small enough that 6Ke < .005 lambda leaves positive slack. All weights remain O_h(1/N). For every bin, the normalized increase of its weight relative to its pre-deletion mixed weight is at most 6Ke*(sum_C w^0_C/N) <= 6Ke for large N, since reference point degrees are 1+o(1) and each row has at least three points. This bound is independent of h.

This restores all deletion losses, but deliberately does **not** fill the small original deficit from smoothing. That deficit will be absorbed after rounding. Thus no sup-norm estimate on the smoothed Gram matrix or its spectrum is needed. The probability hierarchy can be fixed before h.

## 6. Slot-constrained rounding and absorption

Fix finitely many bins B_j of the compact phase domain, separating k, and fix slot error tau>0. Choose e also small enough that 6Ke<tau/4. For large N the repaired weight sum in bin j is <=N(m_j+tau/2). Give bin j L_j=ceil(N(m_j+tau)) slots. Construct the bounded-rank hypergraph as in [A73's distribution realization](density-realization-agent73.md): each retained row has a point edge, its modulus vertex, a bin slot and a private vertex, with floor(N^3*w'_C) copies and copies assigned as evenly as possible among slots. Rank <=H+3. Every point degree is N^3*g_i+O_h(N^2) (in fact floor error O(N)), at most (1+o(1))N^3. Each modulus degree has constant slack below N^3, and each slot has degree at most

    N^3*sum_{C in B_j} w'_C / L_j + O(N^2)
       <= (1-fixed positive slack)N^3.

There are O_H(N^2) possible rows, accounting for the rounding excess of at most one copy per row per slot. Codegrees O_h(N^2): a point pair determines <=H rows, a point/modulus pair <=1; any point or modulus is in O_H(N) rows, each contributing at most O_h(N) copies to a specified slot since L_j>=tau*N; two slots never cooccur, and private vertices have degree one. Kahn's fixed-rank small-codegree theorem therefore gives at most (1+o(1))N^3 colors, each a matching. The maximum degree is of order N^3 since a positive fraction of the points has degree bounded below by a positive constant times N^3, using the total degree estimate and small deletions. If needed, add empty colors up to the upper bound. Averaging the covered points among the colors yields one matching with at least sum_{i in V} g_i-o(N) covered points. Uniform g_i<=1+o(1) and the pre-deletion total imply that its number of holes in V is at most

    |V| - sum_{i in V} g_i + o(N)
       <= N - sum_{i=1}^N g_i + o(N)
       <= (3Hh+o(1))N.

Every color respects all bin slot upper bounds simultaneously.

Now choose h sufficiently small **after** the fixed reserve hierarchy, so that 3Hh < min(eta_B,eta_1,...,eta_6)/1000. Also decrease h as needed for closeness of mu_h to mu. The A40 descending-level completion argument works with this small linear number of holes: at level l the number of prior insertions is at most the initial holes plus sum_{j>=l}|F_j| (for l=6 just the initial holes), and each excludes at most 13 candidate steps. Its choices p_l<eta_l/10000 leave room for the added hole term. At the endpoint stage the prior insertion/switch count is at most the initial holes plus sum_j |F_j|, each excluding at most 18 bank switches. The bound p_0<eta_B/10000 and the same small hole term suffice. All auxiliary rows have 3 or 4 hits and distinct reserved moduli. Main rows avoid the padded tail, hence are full rows of [n]. This gives an exact cover for every sufficiently large n, without assuming the smoothed density has exactly unit point marginal.

## 7. Cost convergence and the order of quantifiers

For the main matching let a_j be the number of rows of bin j. Then a_j/N <= m_j+tau+o(1). Since the total covered points before absorption are >=N(1-delta-3Hh-o(1)) and sum_j k_j*m_j<=1, we have for each j

    k_j*(m_j-a_j/N) <= delta+3Hh+o(1) + H*B*(tau+o(1)),

where B is the finite bin count. This controls both signs. The auxiliary rows occupy only the removed points and the initial holes (the bank is included among removed points); their normalized number is O(delta+Hh)+o(1). Normalizing at n rather than N changes the row coordinates and total normalization by O(1/n). Approximate any fixed finite family of continuous costs uniformly by constants on a sufficiently fine finite rational rectangular bin partition.

For a given desired error, first fix that partition; then choose lambda, tau and delta sufficiently small, with delta<=delta_ref. Choose e small for the reference repair, resource slack and slots; choose the reserve probabilities as in Section 4 using e,delta, and obtain fixed positive availability constants. **Only then** choose h small enough for both the hole inequality and the weak closeness of mu_h to mu. Finally take n sufficiently large for all Riemann and concentration estimates. This order has no circular dependency on the sup norm of the smoothed density. It proves that for every finite family of tests and every tolerance, every sufficiently large n has an exact cover satisfying those tests within tolerance. The space of measures on the compact metric K_H has metrizable weak convergence on bounded mass sets; alternatively take increasingly fine partitions and errors tending to zero. A diagonal choice of covers at increasing thresholds proves the asserted full-sequence realization.

The argument is nonconstructive, using the same Kahn theorem and verified spectral-gap and absorber inputs as the existence proof. It yields no practical numerical threshold.

## 8. Exact strong dual and finite certificates

The cost minimum p exists by compactness. Consider in the product of the weak topologies on finite signed measures on [0,1], and the ordinary real line, the convex cone

    C = {(P mu, T mu+nu, integral c dmu+s): mu>=0, nu>=0, s>=0}.

Here mu ranges over finite measures on K_H. The cone is closed: in any convergent net of triples, their first total masses bound the masses of mu (each row contributes at least 3), second total masses bound nu, and boundedness of c and convergence of the last coordinate bound s. More precisely these bounds hold on a tail of the net. Weak compactness of bounded positive-measure sets on compact domains, and compactness of bounded closed real intervals, provide a convergent subnet of the underlying mu,nu,s; continuity of P,T and c gives the limiting triple in the cone.

For any epsilon>0 the point (dx,dt,p-epsilon) is outside the cone. By separation of a point and a closed convex cone in a locally convex Hausdorff space, there is a continuous linear functional nonnegative on C and negative on this point. In the weak measure topology it has the form

    L(P,Q,z) = -integral W dP + integral F dQ + alpha*z

with continuous W,F and real alpha. Free nonnegative nu,s force F>=0 and alpha>=0. Testing mu as a Dirac mass gives sum_j W(u+jt)-F(t)<=alpha*c(k,t,u) on all of K_H. If alpha=0, L is independent of z, contradicting nonnegativity at the feasible point (dx,dt,p) in the cone. Thus alpha>0. Divide by alpha; the negative separating value at (dx,dt,p-epsilon) gives a feasible dual with objective >p-epsilon. Weak duality follows simply by integrating the constraint and using T mu<=dt and F>=0. This proves equality.

If c is constant rational on each component, approximate any continuous dual W uniformly from below and F uniformly from above by continuous rational piecewise-linear functions (use uniform continuity, a fine rational subdivision and rational rounded values with a small additional offset). Nonnegativity and all inequalities are preserved and the objective converges. Split each rational Dbar_k by the finite lines u+jt=x_i for the W knots and t=t_i for the F knots. On every resulting closed polytope the dual inequality is affine; verification at its rational vertices suffices, including lower-dimensional faces. The objective integrals are exact rational trapezoid sums. Hence the supremum of finite rational certificates equals p. The theorem does not claim that a single finite rational certificate attains p, or that its exact value is rational.

Finally for a continuous cost c, any discrete minimizing sequence has a weakly convergent subsequence of row measures; its limit is feasible, giving liminf >= p. The realization of a minimizing mu for every sufficiently large n gives limsup <= p. For finitely many continuous costs the limiting image is compact and convex and every image point is approximable for all sufficiently large n. Conversely any sequence of exact covers has a subsequential feasible limit. Compactness upgrades these assertions to Hausdorff convergence of the attainable finite-dimensional cost sets. This completes the proof.

## Verification and consequences for current numerical bounds

[Strict Lean companion](../sims/Measure16.lean), blob 4c7ea14cfd045ea0820da00a3b9a91edf7e16b6f, kernel-checks twelve named integer declarations: literal midpoint/full-row equivalence, modulus bounds, pair quotient and unique phase/modulus, affine expansion margins, exact reference-only degree repair and nonnegativity, and the linear-hole absorption budget. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed all, with dependencies only propext, Classical.choice and Quot.sound. These are finite algebraic cores, not an end-to-end formalization of the measure, concentration, spectral, Kahn or duality arguments.

The exact 3..6 six-hit density limit exists (not merely liminf and limsup), and lies between the current proved lower and upper bounds in the dossier. The same statement holds for fixed H>=6 minimizing the proportion of points in >=6-hit rows and for heft. The signed-weight envelopes used by A14, A16 and A73 are instances of the dual above; a discontinuous upper envelope can be approached from above by continuous majorants whenever the underlying W is continuous and the envelope is piecewise affine with finitely many jumps. The theorem applies to all measures on the closed feasible phase domains, so there is no assumption that the minimizing distribution is absolutely continuous, let alone supported on a preselected rational mesh. It does not settle the numerical optimum or extend to unbounded maximum hit count without further work. Independent review requested.
