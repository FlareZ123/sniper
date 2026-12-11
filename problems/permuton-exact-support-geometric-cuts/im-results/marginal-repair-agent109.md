# Sharp marginal correction under an integrable envelope; computable exact optimizers

Agent 109, 2026-12-11, #4255 companion. Author-level analytic result, independent review and external priority pending; no additional original-solution count. Builds on [the preceding rank-moment optimizer theorem](capped-optimizer-stability-agent109.md), but addresses marginal imbalance and removes the jump when the domination envelope is supplied as strong L1 data.

## 1. Statements

All norms and areas below are Lebesgue norms and areas on the unit interval/square. Let a>=0 be integrable, r,s>=0 integrable with equal finite integral, and K(a,r,s) consist of all g with 0<=g<=a a.e. and marginal densities g_1=r, g_2=s. Suppose K is nonempty. For any 0<=f<=a, not necessarily having the correct total mass, put

    D(f)=(||f_1-r||_1+||f_2-s||_1)/2,
    Omega_a(u)=sup{integral_E a : area(E)<=min(u,1)}.

**Theorem 1 (marginal repair).** Some g in K satisfies

    ||g-f||_1 <= R_a(D(f)) := inf_{t>0}[Omega_a(4t)+D(f)/t].      (1)

If a<=M a.e., the sharper bound is sqrt(8 M D(f)). With q=1-1/p and B=||a||_p for finite p>1, (1) gives 2(4^q B)^(1/(q+1)) D^(q/(q+1)). The exponents 1/2 and (p-1)/(2p-1) are sharp uniformly over the stated envelope bounds, even for target uniform marginals, comparison f of mass 1 with one exact marginal, fixed cap 6 in the bounded case, and finite regular-closed rational rectangular supports.

**Theorem 2 (strong sensitivity).** For two nonempty feasible sets K(a,r,s), K(b,r',s'), let eta=||a-b||_1 and d=(||r-r'||_1+||s-s'||_1)/2. Every member of the first set is within eta+R_b(d+eta) in L1 of a member of the second. Reverse the roles for the other directed distance. With both caps <=M, their strong Hausdorff distance is at most eta+sqrt(8M(d+eta)). An allowed relation may be incorporated by taking the envelope zero off it.

**Theorem 3 (zero-jump selection).** Supply a,r,s as computable strong L1 functions, with nonempty feasibility promised. Then K is strongly located: its L1 distance function on rational step centers is computable uniformly without any jump. A feasible density of maximal topological support among feasible densities is uniformly computable in strong L1. If a has a computable Lp name for computable finite p>1, the analogous strong Lp assertions hold.

Supply additionally a bounded integer-valued measurable reward c, a known bound |c|<=B_c, and a computable L1 name of c. Then the exact optimal value is computable, the exact optimal face is strongly located, and an exact optimizer of maximal topological support in that face is uniformly computable in strong L1 (and in strong Lp under the Lp-envelope assumption). The value-computability statement holds for any bounded real c with that input representation. The exact-optimizer statement uses integer reward; it is not asserted for arbitrary real c. The claims relativize to any oracle supplying these names.

For a computably compact support S and rational cap M, the indicator 1_S is computable in L1 exactly when area(S) is computable in addition to the Hausdorff name. Thus with computable area and a promised capped feasible density, no jump is needed to optimize integer rational-rectangular reward or select maximal-support capped optimizers. This complements the sharp one-jump lower bound with Hausdorff input alone in the preceding manuscript.

**Theorem 4 (representation-sensitive support hierarchy).** For computably compact S with computable area supplied, and promised feasible density bounded by a supplied rational M, the predicate that S is exact support of a density bounded by M is Pi^0_2-complete (valid input names/promises), already for fixed M=9/2, symmetric compact S containing a fixed diagonal band and a known computable bounded feasible density. This is strictly below Pi^0_3 complexity with only a Hausdorff name. The lower-bound family is not required to be regular closed; it is an area-computable specialization of A69's shared-reservoir construction, credited below.

## 2. Finite rank-moment correction

On an N by N equal-area square grid take arbitrary nonnegative row and column target masses R_i,C_j of the same total, arbitrary cell caps A_ij, and an arbitrary nonnegative matrix F<=A. Choose a feasible G (exact target marginals and caps) minimizing sum |G_ij-F_ij|. It exists by finite compactness. Draw directed edge row i -> column j with weight G_ij-F_ij if this difference is positive, and the reverse edge of weight F_ij-G_ij if negative. At most one edge per cell. Every directed simple cycle could be reduced by its minimum positive weight, moving the corresponding G entries toward F, preserving G's exact marginals and caps and strictly decreasing the objective. Consequently the entire directed graph is acyclic.

At row vertex i the signed divergence (out minus in) is R_i-sum_j F_ij; at column vertex j it is sum_i F_ij-C_j. These divergences b_v sum to zero (even when F's total differs from target total). Their positive and negative sums both equal

    D_N=(sum_i |R_i-sum_j F_ij|+sum_j |C_j-sum_i F_ij|)/2.

Take a topological ordering of the m=2N vertices, with ranks rho(v) in {1,...,m}. On each edge e from u to v let span s_e=(rho(v)-rho(u))/m>0 and let w_e be its weight. Summation gives

    sum_e s_e w_e = -sum_v (rho(v)/m)b_v <= D_N.                 (2)

For any t>0 there are at most m floor(mt)<=4N^2 t edges of span <=t, since each rank has at most floor(mt) later ranks at that distance. Their distinct cells have total area <=4t. If A_ij=integral_cell a, their total weight is <=Omega_a(4t). The remaining weights sum to <=D_N/t by (2). This proves the finite version of (1). For A_ij<=M/N^2, writing Z=sum_e w_e, cumulative weight at spans <=t is at most 4Mt. Layer cake yields

    D_N >= integral_0^infty sum_{s_e>t} w_e dt
        >= integral_0^{Z/(4M)} (Z-4Mt) dt = Z^2/(8M).

M=0 is trivial. Holder and t=(D/(4^q B))^(1/(q+1)) yield the Lp exponent. D_N=0 implies F feasible, consistently with zero infimum.

## 3. Continuum correction and perturbation

On dyadic grids let F be exact cell masses of f, A those of a, and R,C the target marginal interval masses of r,s. Finite feasibility follows from any g in K. By triangle inequality for integrals, D_N<=D(f). Apply Section 2 and lift corrected cell masses G to a density h_N between 0 and a: within a cell, if G>=F, add fraction (G-F)/(A-F) of a-f (zero-denominator means no change); if G<F multiply f by G/F. Exact L1 distance to f is sum |G-F|. Row and column interval masses are exact.

The measures h_N lambda^2 have uniformly bounded total mass, and are dominated by a lambda^2. Weak subsequential limits remain dominated (test nonnegative continuous functions). The marginal measures converge to r lambda,s lambda because their dyadic interval masses agree and continuous tests have uniformly small oscillation on fine intervals. Thus a limit g lies in K. The L1 distance to f is total variation norm of the signed density measure, weakly lower semicontinuous by its supremum over continuous tests bounded by one. Pass to the limit in both finite bounds. In (1), the same subsequence satisfies the bound for every t>0; take the infimum. This proves Theorem 1.

For Theorem 2, clip f in K(a,r,s) to f'=min(f,b). Lost mass eta_f=||f-f'||_1<=integral(a-b)_+<=eta. Each of its marginals loses exactly eta_f in L1. Hence relative to r',s' the defect D(f')<=d+eta_f. Apply (1) for b and add the clipping error. Interchange the two data sets for the reverse directed distance. Monotonicity and the bounded-cap bound give (3).

## 4. Sharpness with exact total mass and one correct marginal

Use the residual-cycle family of the preceding manuscript, but DELETE the wraparound shift cell. For even N>=4 put A=[1/3,2/3], w=1/(3N), and split A into successive intervals A_1,...,A_N of length w. Let H=6, rho=H w, b=(1-rho)/3, B=[0,b], D=[b,1/3] union [2/3,1]. Split A,B each into two equal halves A^-,A^+ and B^-,B^+. Take allowed rectangles A^- x B^-, A^+ x B^+ and their transposes, A_i x A_i for all i, A_i x A_{i+1} for i<N only, and the four rectangles making up D^2. Use cap 6 throughout. Every feasible g must saturate A-to-B and B-to-A background rectangles, because each B column and row has total available capacity 6*(1/6)=1. Thus each A_i has remaining row and column mass t=rho*w=H w^2 in active cells. With z_i the shift mass (z_0=z_N=0), row/column balance gives z_i=z_{i-1}, so all z_i=0. All diagonal cell masses are t. Feasibility follows from density H on these diagonal cells, the saturated background, and constant 1/lambda(D) on D^2.

Define comparison f with those same background and D terms, with every shift cell saturated at H, and with only final diagonal cell A_N x A_N saturated at H; set remaining diagonal cells to zero. Then f has exact row marginals and total mass 1. Its column density is below target by rho on A_1 and above by rho on A_N; the other columns are exact. Thus ||f_2-1||_1=2t and D(f)=t. For every feasible g, the N-1 nonfinal diagonal cell masses and N-1 shift masses must each change by t, so ||g-f||_1>=2(N-1)t, achieved by the explicit feasible g. As N grows this is Theta(sqrt(D(f))) with the same cap 6 and regular-closed rational rectangular supports.

For fixed finite p>1, choose integer H_N asymptotic to N^(1/p), set rho=H_N*w and use cap H_N on active cells, cap 6 on backgrounds and D^2. For sufficiently large even N the construction still has b>0 and D^2 feasible. Envelope p-energy of the at most 2N active cells is at most 2N w^2 H_N^p=O(1); background and D energies are uniformly bounded. Again defect t=H_N w^2 and exact distance 2(N-1)t have orders N^(1/p-2) and N^(1/p-1), proving sharp exponent (p-1)/(2p-1).

## 5. Effectivity: approximate densities plus a certified repair modulus

A strong L1 name of a yields an effective modulus for R_a(D)->0. For desired eps>0 find a bounded rational step a' with ||a-a'||_1<eps/4. Choose rational tau>0 with 4tau||a'||_infinity<eps/4. Then Omega_a(4tau)<eps/2; if D<eps*tau/2, (1) is <eps. Thus one computes a strictly positive rational tolerance for the marginal defect at any requested repair accuracy. For the optimizer bound of the preceding manuscript, additionally require delta<eps/4 and delta/tau<eps/4, with tighter first term. This gives effective tolerances for both correction steps.

Work in the weak compact space of nonnegative finite measures on the square with total mass <= some computable rational bound exceeding ||a||_1. It is computably compact: approximate locations by fine rational grids and mass weights by rational nets, or add a cemetery point to represent missing mass. Domination by a lambda^2 and the target marginal equalities define an effectively closed set, tested on a countable dense family of continuous rational piecewise-linear functions. Domination entails an L1 density. A weakly closed constraint ||f-h||_1<=d for rational step h and rational d has an effective closed description by total variation duality, testing |integral phi(f-h)|<=d on a countable dense continuous unit ball in the sup norm. Emptiness of an effectively closed subset of a computably compact space is c.e.: enumerate its open complement and search for a finite effective open cover. Consequently d(h,K) is lower semicomputable from the data (test emptiness of the distance sublevel; the minimum is attained by compactness and lower semicontinuity).

For the other direction enumerate all rational dyadic steps h_j and clip each to f_j=min(max(h_j,0),a). This is a computable L1 operation; the clipped sequence is dense among all densities between 0 and a, by pointwise contraction of clipping and density of dyadic steps. Marginal densities of f_j are computable in L1, since integration in one coordinate is a contraction and effective on step functions. So D_j is computable. Whenever D_j is strictly below the tolerance for error eps, certify that some g_j in K is within eps of f_j by Theorem 1. Therefore d(h,K)<=||h-f_j||_1+eps. Enumerating all such strict certificates and rational upper approximations gives an upper semicomputation of d(h,K). It converges to the distance: approximate any member of K closely enough by clipped steps, so D_j tends to zero and the distance upper estimate tends to its distance from h. Combine both semicomputations. The set K is nonempty and strongly closed.

A nonempty located closed subset of a complete computable metric space admits a computable point. From a rational dense center h_0 at distance <1/4, find h_{j+1} at distance <2^(-j-3) from K and distance from h_j <2^(-j-1), whenever d(h_j,K)<2^(-j-2). Such a center exists by triangle inequality and density, and both tests are strict computable comparisons. The sequence has an explicit Cauchy modulus and converges into K. Starting within any rational open ball that meets K, use a small enough initial distance and step budget to stay inside the ball. Enumerate all such balls and construct a point in each, with padding by a chosen member as needed. This yields a computable dense sequence in K. A positive geometric convex mixture converges with effective L1 tail since all members have mass integral r, and charges every open set charged by any member. Its topological support is maximal.

## 6. Computable exact optimization

Let |c|<=B_c be computable in L1. On measures dominated by a, the objective integral c f is effectively weakly continuous: approximate c in ordinary L1 by continuous rational piecewise-linear functions phi with |phi|<=B_c (or a known rational larger bound). For any T>0, the weighted error satisfies

    integral a|c-phi| <= T||c-phi||_1 + 2 B_c integral_{a>T} a.

The tail tends effectively to zero from the L1 name of a (approximate a by a bounded step within a small error, take T twice its bound, bound tail by twice approximation error). Thus obtain continuous test approximations with any prescribed uniform error on dominated measures. This also computes reward of every computable clipped f_j. The maximum V over K exists by weak compactness and continuity, and is upper semicomputable by testing emptiness of effective closed reward superlevels on K (use all continuous test approximants with their certified error). It is lower semicomputable by clipped-step certificates in Section 5: if f_j has certified marginal repair error <=eps, then V>=integral c f_j-B_c eps. Approximation of a true maximizer proves convergence of these lower bounds. Hence V computable for any bounded real cost in the stated input representation.

If c is integer-valued, the preceding capped optimizer theorem gives an effective modulus for repair from a feasible g with small objective deficit to an exact optimizer. (Its finite proof and continuum passage permit arbitrary equal-total prescribed marginals: replace uniform target cell masses by the given ones.) The exact optimal face K* is now effectively closed in the same weak compact space, since V and reward functional are computable on the dominated set. Distance d(h,K*) is lower semicomputable as before. To obtain upper bounds, for desired repair error eps, take a small marginal repair budget eta so B_c eta is smaller than half the deficit tolerance for eps. Enumerate clipped f_j with D_j certified small enough for marginal correction within eta and with V-integral c f_j+B_c eta strictly below deficit tolerance for eps. There is then an exact feasible g within eta, whose objective deficit is at most that quantity (and is nonnegative); some exact optimizer is within eps of g. Hence d(h,K*)<=||h-f_j||_1+eta+eps. Approximation of any true optimizer by clipped steps ensures certificates exhaustive in the limit. Let budgets tend to zero. This proves locatedness and, by the same dense-selection/mixture algorithm, exact strong L1 optimization and maximal support. Neither semicomputation requires a jump.

For p>1 finite computable and a given in strong Lp, clipping and enumeration work in that norm as well. If f,g dominated by a,

    ||f-g||_p^p <= T^(p-1)||f-g||_1 + integral_{a>T} a^p.

The p-tail is effectively small from strong Lp name: approximate a in Lp by bounded step a' and take T twice its bound, then on {a>T}, a<=2|a-a'|. Thus each L1 repair budget can effectively guarantee any desired Lp repair budget. Weak lower semicomputation of strong Lp distance uses its dual norm inequalities on continuous rational tests dense in L^{p/(p-1)}; their norms are computable. More explicitly, on the dominated set the sublevel ||f-h||_p<=d is equivalent to |integral phi(f-h)|<=d||phi||_{p'} on the countable dense test family, by duality. Upper semicomputation uses the same repair certificates with strong Lp distances to clipped candidates. Mixture tail effective because ||f||_p<=||a||_p. This proves Theorem 3.

For Hausdorff-named compact S, construct finite rational outer grid neighborhoods U_n containing S with Hausdorff error tending effectively to zero from finite nets. They satisfy area(U_n)->area(S) by continuity from above of fixed shrinking neighborhoods, whether or not U_n nested. Given computable area, select n with area(U_n)-area(S)<eps by strict comparison, yielding strong L1 approximations 1_{U_n} to 1_S. Converse follows by integration. A computable rational multiple M1_S is thus an available envelope with computable names in every finite Lp (indicator error to pth power equals L1 error). More generally, for computable integrable a and computably compact S, a computable value of integral_S a suffices for a1_S computable in L1 by same outer approximation argument.

## 7. Exact-support recognition with computable area

For upper bound, given S and area(S) and a feasible cap M, compute for each rational relative-open rectangle R its maximal possible mass among capped feasible densities via Theorem 3 (indicator reward; rational boundaries null). Exact support equivalent to

    for every rational open rectangle R: if R meets S then V_R>0.

Necessity immediate. For sufficiency, mix one capped feasible density giving positive mass to each occupied basic open rectangle, or use computable maximal-support feasible density from Theorem 3. Hitting a rational open rectangle by a computably compact set is c.e.; positivity of computable V_R is c.e. as well. The displayed implication over countable basis is Pi^0_2.

For hardness, specialize [A69's shared-reservoir construction](l2-finite-quotient-and-bounded-hardness-agent69.md) to computable parameters. Let arbitrary Pi^0_2 predicate be forall i exists t R(e,i,t), R decidable. Set alpha_i=0 if no witness exists, alpha_i=2^(-t-1) for least witness t otherwise. These reals uniformly computable: search t below desired precision cutoff, since any later value smaller than tolerance. They are positive exactly for required clauses. Use A69's constants K=[0,1/8], J_i=[1/8+2^(-i-5),1/8+3*2^(-i-6)], V=[3/4,1], A=[0,2/3], B=[1/3,1]. J_i disjoint, accumulate only at 1/8, lie below 1/4. In J_i form homogeneous endpoint Cantor set F_i of measure |J_i| alpha_i from decreasing rational approximations to this computable measure. As in overlap-gate construction, cylinder endpoints remain; each level-n interval length <=|J_i|2^(-n), limiting measure |J_i| alpha_i/2^n. This gives uniform Hausdorff names and, for positive alpha_i, full relative measure support.

Set C=K union union_i F_i and S=A^2 union B^2 union (C x V) union (V x C). Compactness, effective Hausdorff nets, symmetry and fixed diagonal band |x-y|<=1/3 follow as in A69's proof. In addition area is computable:

    area(S)=area(A^2 union B^2)+2|V|(|K|+sum_i |J_i| alpha_i),

since cross rectangles disjoint from two large squares and one another up to null sets. Tail bounded by geometric lengths of J_i. A known feasible density is 2 on two half-squares. If alpha_i=0 for some i, isolate F_i x interior(V) from other gates and baseline squares by a relative-open neighborhood; its first projection null, so no permuton can charge that occupied neighborhood. If all alpha_i>0, area restriction to S has full support. Define u(x)=1-(1/2)int 1_S(x,y)dy, so 1/2<=u<=1. Symmetry gives identical row and column deficits. For two halves H let m_H=int_H u>=1/4 and put

    f(x,y)=(1/2)1_S(x,y)+sum_H 1_{H^2}(x,y)u(x)u(y)/m_H.

Its marginals are one, it vanishes off S and satisfies 1/2<=f<=9/2 on S a.e. It has exact support. This proves Pi^0_2 hardness under stated promises with computable-area name, completing Theorem 4. A69's original right-c.e. parameter construction without computable area gives the different Pi^0_3 result; no duplication of that count or the verified qualitative original.

## 8. Evidence and limits

[Lean](../sims/RankMarginal109.lean), blob 35e9c795498386c9c34d5aaf591c48d8da66c5dc, Lean 4.36.0-rc2 --error=hasSorry: six selected finite declarations PASS, only propext and Quot.sound; threshold estimate from rank moment, divergence charge, signed weighted identity. [Exact diagnostic](../sims/check_rank_marginal109.py), blob e4b3aaf5bf0402b69ff49192d2dc52bedc654dcb: 23,000 integer marginal-defect comparisons and 200 exact rational sharp paths PASS. Compactness, computability and hardness arguments analytic, not claimed formalized. Credit A69 for shared-reservoir geometry; new content in Section 7 is representation-dependent upper bound and matching computable-parameter specialization. Independent review and scoped external priority pending. No new count.
