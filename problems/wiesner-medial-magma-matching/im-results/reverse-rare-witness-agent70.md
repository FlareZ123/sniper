# Rare-witness reverse transfer removes the positivity restriction: universal coefficient > 6.95

Agent 70, 2026-12-11, issue #4313. **Author-level proof, independent analytic review requested.** This is a new universal asymptotic companion, not an additional original open-problem solution or an optimal-constant claim.

**Theorem.** For every sequence of finite commutative medial magmas of order n tending to infinity, with R the maximum multiset overlap of two distinct rows,

    liminf R^3/n^2 > 139/20 = 6.95.

It transfers the previous collapse-class coefficient [A63](mixed-budget-cdf-agent63.md) to all commutative medial magmas. The previously certified unrestricted coefficient was (26177/10000)^2 = 6.85235329 [A19](light-fibre-propagation-agent19.md). The new step is a reverse cross-palette incidence estimate: a rare Omega(R)-sized core with small superheavy mass must have a large *full output palette*, and its light fibres force additional agreement on the part of this palette outside the ordinary witness union, for ordinary target populations. This supplies a quantitative charge even in A19's non-positive initial-heavy-threshold regime.

## 1. Inherited hypotheses and parameter choice

Fix a subsequence with finite D=lim R^3/n^2 <= d=139/20, toward contradiction. A19 already excludes D<=6.85235329, so D>=d_min=137/20=6.85 is safe. Write x=sqrt(D), K=n/R; R/n->0, n/R^2->0, K^2=Theta(R). We use A47's global high-/small-fibre estimates, A65's positive-density full-palette extraction and refined packing, and A19's maximal-union and light-target spectral arguments, with the exact interfaces in [A19](light-fibre-propagation-agent19.md), sections 1--3. In particular every positive-density population of rows contains a positive-density subpopulation A with full palette Q=A*S in an equalizer of size <=R; then Q*S also lies in an equalizer of size <=R.

For each row p set L_p=n^(-1) sum_{z:c_p(z)>R} c_p(z), its global superheavy fraction. Let mu_n be the probability measure on [0,1] putting at L_p the ordinary product-cell weight #{(a,b):ab=p}/n^2. Let Lambda_n be the empirical joint law of (nu_a,l_a), where nu_a is the original capped row-cell law at R/2, and l_a=|H_a|/R is A19's canonical charge, H_a={ap:c_p(ap)>R}. As in A19, truncate H_a at the at most one injective row to size <=R. Pass to a subsequence on which mu_n -> mu, Lambda_n -> Lambda weakly. All subsequent subsequences retain these limits. Put ell=E_Lambda l. Global superheavy ownership is unique per response colour, so transposition gives

    ell = lim (1/R) sum_p L_p,                                (1)

with truncation error at most 1/R.

Define gamma and v on this FIXED subsequence as in A19 (maximal hereditary full-palette ratio and limiting supremal near-tight union ratio). Then gamma<=v<=1, and by A19's transfer of A65's exact packing certificate,

    P=gamma D > C=847/200=4.235.                              (2)

For any sufficiently small eta>0, take a fixed finite family of tight witnesses on a further subsequence, with union V satisfying |V|/R -> v_eta in [v-eta,v+eta] and summed tightness errors <=eta. A19 sections 2--3 give, for any target of Omega(R) rows with full palette in an equalizer and any positive target light-output-mass label set, a core J of Omega(R) labels therein having

    (1/|U|^2) sum_{p,q in U}|V intersect E(p,q)|/R >= v-3eta    (3)

for EVERY nonempty U subset J. These arguments do not require positivity of 1-(1-v)x. They also allow joint finite-dimensional spectral projection with any additional fixed bounded PSD kernel whose hereditary weighted edge property is available. The details of the extra kernel with a mass threshold are supplied below.

If 1-(1-v)x>0, A19 sections 4--5 give the same scalar obstruction as A63, with y=sqrt(aD) in [2,x] and a=min(beta,gamma). In particular

    1 >= (y^2/d)(1-y+y^3/d)^2 + 2/y + integral Phi(yt,P_bar(t)) dt,

where P_bar is the barycentre CDF and Phi the A63 envelope. (The polynomial factor 1-y+y^3/d is positive and increasing for y>=2, d<8.) A63's exact 104-interval certificate rules this out for d=139/20, without needing the A65 positivity-floor estimate used to fix A19's earlier numerical range. Thus it remains only to treat

    v <= 1-1/x.                                               (N)

We assume (N) for sections 2--5. This includes equality, previously not covered.

## 2. Rare low-heavy witnesses have large hereditary full palettes

Suppose theta in [0,1) and mu([0,theta))>0. Then a positive-density ordinary population has positive mass of output labels p with L_p<=theta. Indeed the global ordinary mass has positive lower bound by weak convergence; take positive-density rows with a fixed positive fraction of such outputs, and extract a full equalizer palette. Discarding nonlight cells loses only o(n^2) globally. By (3) select a core B of b=Omega(R) labels with L_p<=theta for every p in B. Its full palette B*S lies in Q*S, of size <=R, for the ordinary target's full equalizer palette Q.

For every fixed c>0 and any subpopulation C' subset B of size >=cR, we claim, uniformly eventually,

    |C'*S|/R >= sigma,                                        (4)

whenever sigma < min(1,(1-theta)^2/[D(1-v)^2]) and eta is chosen sufficiently small depending on the strict gap. The following proof also rules out a putative B if the untruncated right-hand ratio exceeds 1.

Put g=v-3eta and choose delta>1-g, delta<1, sufficiently close to 1-g. For p in C' let d_p(z) count occurrences at inputs outside V, and f_p(z)=min(d_p(z),delta R). The mean distinct-pair outside overlap is at most (1-g)R+O(R/|C'|), by (3), disjoint-column superadditivity, and diagonal correction |V|=O(R). For any fixed response z, put U={p in B:d_p(z)>delta R}. Distinct pairs in U have outside overlap >delta R, hence agreement on V <(1-delta)R. Applying (3) to U and accounting for diagonal <=|V|/R<=1+eta+o(1) bounds |U| by a constant depending on delta+g-1>0, uniformly in z. Since B*S has <=R colours, all intermediate light cells delta R<d_p(z)<=R have total O(R^2) over B. A light row cell means its GLOBAL fibre count is <=R; such cells outside V are either included in capped mass or among these intermediate exceptions. Every p in B has >=(1-theta)n light cells. Consequently mean capped mass over C' is at least (1-theta)n-O(R)-O(R^2/|C'|)=(1-theta-o(1))n. Cauchy over P'=C'*S gives

    [(1/|C'|)sum_{p,z} f_p(z)]^2
       <= |P'|[delta(1-g+o(1))R^2+delta R n/|C'|].

Here distinct products f_pf_q<=delta R min(d_p,d_q) and diagonal products sum <=delta R n. Divide by n^2, use |C'|>=cR and R/n->0, and let eta down to zero and delta down to 1-g through strict choices. This proves (4). In particular the OUTSIDE-V part of C'*S has size >=(sigma-v-2eta)R for large n.

## 3. Reverse incidence: rare witnesses, ordinary targets

Keep B and V as in section 2, at fixed small eta, and W=(B*S) minus V. Suppose sigma>v and (4) holds. Let A be ANY positive-density ordinary target population with full palette Q=A*S in an equalizer of size <=R, and let w_A(p)=#{(u,a):u in A,a in S,ua=p}/(|A|n) on Q. For every fixed zeta>0 and any Y subset Q with w_A(Y)>=theta+zeta, there are Omega(R^2) ordered distinct p,q in Y with

    |W intersect E(p,q)|/R >= sigma-v-2eta.                   (5)

The dependence on theta in this mass threshold is essential. The proof reverses the order of the trace average in A19 section 2.1: that section has ordinary witnesses and possibly rare targets, whereas here the witnesses are rare and the targets ordinary.

First discard global high/small count cells in the ordinary target using A47, taking a fixed t>0 sufficiently small in terms of zeta and the density of A. There are Omega(n) rows u in A for which the union X_u of whole u-fibres X_p for p in Y of sizes in (tR,R/2] has >=(theta+zeta/2)n inputs. In B, small-count cell mass has mean <=sqrt(tD)+o(1) by the capped Cauchy estimate of A19 section 2.1 (B has size Omega(R) and full palette <=R). Choose t smaller if needed: for at least half the B rows a the mass of fibres <=tR is <=zeta n/4. Since every a in B has L_a<=theta, its good input set G_a, consisting of whole a-fibres of sizes in (tR,R], then has >=(1-theta-zeta/4)n inputs. In every eligible pair (u,a) the intersection X_u intersect G_a has >=zeta n/4 inputs.

For such a pair define M_{a,u}(z,p)=#{w in X_p intersect G_a:aw=z}, N_{a,u}(p,q)=sum_z M(z,p)M(z,q), S_{a,u}=sum_{p,q}N(p,q), T_{a,u}=sum_p N(p,p). The number of good a-colours is <=K/t, so Cauchy gives S>=c_1 nR. Crucially, for each fixed a, summing over ALL u in S counts pairs of inputs in the same good a-fibre, with a collision in u:

    sum_{u in S} T_{a,u} <= n^2 + R sum_{z good} c_a(z)^2
                          <= n^2+nR^2.

Here E(w,w') has size <=R for w!=w', and every good a-fibre is <=R. The displayed inequality holds with arbitrary restrictions of the u-fibres, since these only remove counted pairs. By Markov, for every eligible a, all but an arbitrarily small fixed fraction of ordinary rows u satisfy T<=C_1 R^2. Take C_1 large enough relative to the positive proportion of eligible u. Thus Omega(nR) pairs (u,a) have both S>=c_1 nR and T<=C_1 R^2. The Gram inequality sum N(p,q)^2<=T^2, followed by support Cauchy, gives Omega(K^2) nonzero entries N(p,q) for each such pair; deleting the O(K) diagonal entries keeps Omega(K^2).

There are Omega(n) rows u with Omega(R) such witnesses a. For each of these u, averaging over <=(K/t)^2 ordered good label pairs gives Omega(K^2) pairs p!=q with a witness set C' subset B of size Omega(R). For every witness a there exist w,w' with aw=aw', uw=p, uw'=q; mediality gives (as)p=(as)q for all s. Thus C'*S subset E(p,q), and (4) proves agreement on W by subtracting |V|. Sum over the Omega(n) rows u. If d_pq counts eligible u whose good label set contains both p,q, then

    sum_{p!=q} d_pq^2 = O(n^2+nK^2)=O(n^2),

since any two distinct u share <=1/t good labels by row overlap, and each individual good label set has <=K/t labels. There are Omega(nK^2) active incidences, so Cauchy gives Omega(K^4)=Omega(R^2) distinct active ordered pairs. This proves (5), uniformly at fixed zeta, A-density, B-density relative to R, and other fixed parameters. No claim is made for rare target populations in this reverse estimate.

### Spectral transfer with a mass threshold

On Q use the one-hot Gram vectors for columns W, normalized by R^(-1/2), and the measure w_A. Their squared norms are <=1 because W subset B*S, and their Gram entries are the left side of (5). For any fixed zeta>0, (5) gives a uniform positive lower bound for WEIGHTED ordered edge mass in subsets of mass >=theta+zeta: discard weights <zeta/(2R) and use (5) at zeta/2. Let a_W=sigma-v-2eta>0. The covariance projection tail inequality of A36 gives sum w_A(p)w_A(q)<res_p,res_q>^2<=1/(k+1). Hence for every fixed e>0 and zeta>0, with sufficiently large fixed k the set of projected vectors with squared norm <a_W-e has w_A-mass <theta+zeta. Otherwise each high-agreement edge in that set would have residual inner product >e, contradicting the tail bound. This is the usual A36 argument with a mass threshold rather than a vanishing discarded mass.

At the same time the finite ordinary witness kernels for V admit projected low-norm discarded mass as small as desired, by A19 section 2.2. Suppose a label set Y subset Q has mass >theta+2zeta. Remove the low projected norm sets for W and all ordinary witness kernels, using a sufficiently small total ordinary loss. Positive fixed mass remains in Y. Partition all retained projected vectors jointly into finitely many cells of sufficiently small diameter. One cell J has fixed positive mass, and |J|=Omega(R) by the ORIGINAL ordinary-witness hereditary edge theorem (not the mass-threshold theorem (5), since the individual cell may have mass <=theta). For EVERY nonempty U subset J the variance identity gives mean Gram on V at least v-3eta and mean Gram on W at least a_W-2e, after choosing the small projection errors as in A19. Because V and W are disjoint, mean coordinate agreement on V union W is at least sigma-5eta-2e in units R.

Apply the same capped-overlap and bounded-intermediate-multiplicity argument of section 2 (now to J, agreement columns V union W of size O(R), full response palette J*S subset Q*S of size <=R). It gives mean L_p over J at least 1-x(1-sigma+5eta+2e)-o_error(1), with arbitrarily small error by taking the cap down to the residual overlap parameter. The diagonal allowance for V union W is still O(R/|J|), and the owner bound uses its bounded diagonal norm, not a requirement |V union W|<=R.

## 4. A distributional dichotomy and mean canonical charge

Define

    s(theta)=min(1,(1-theta)^2/[D(1-v)^2]),
    T(theta)=1-x(1-s(theta)).

Under (N), T(theta)>theta implies s(theta)>v. If mu([0,theta))>0 and T(theta)>theta, we claim

    mu([0,T(theta))) <= theta.                               (6)

Indeed for any t0<T(theta), if mu([0,t0))>theta, on the witness subsequence extract a positive-density ordinary target A of rows with output fraction of labels L_p<=t0 greater than theta+2zeta for some fixed zeta>0, and then a full equalizer palette. Choose sigma<s(theta) sufficiently close that sigma>v and 1-x(1-sigma)>t0; choose eta and all projection/cap errors sufficiently small. B is constructed from the positive-mass low-heavy set at theta on this witness subsequence. Apply section 3 to the target Y={p:L_p<=t0} in Q. Its resulting core has mean L_p>t0, contradiction. The choice of witness family depends on eta but mu is fixed throughout. Let t0 increase to T(theta) to obtain (6).

We also need two palette-cardinality bounds. For any T_n subset S with |T_n|/R->rho finite and ordinary cell mass fraction converging to M,

    M <= sqrt(rho D)/2.                                      (7)

To prove this strengthened partial-capture bound, pass to a limiting joint empirical law of the capped row law nu and its mass m_a of outputs in T_n. For a typical support point (nu,m), write h=sup support nu>0. Fix t<h, and a small epsilon>0. In a sufficiently small positive-density row-law neighbourhood the rows have >=(m-epsilon)n cells in T_n, positive mass of good fibres above tR, and arbitrarily small mass above (h+epsilon)R (use weak upper semicontinuity at a level strictly above h and discard globally exceptional >R/2 mass). Extract a positive-density full equalizer palette, and by averaging high-colour incidences find b=Omega(R) rows sharing a good colour z of count >tR. All distinct pairs pay >tR on z alone. For remaining colours in T_n cap at (h+epsilon)R; their capped mass is >=(m-o_epsilon(1))n, since removing z costs O(R) and capping loses only the small above-cap mass. Cauchy on T_n and the distinct residual overlap budget gives

    (m-o_epsilon(1))^2 n^2
       <= |T_n| [(h+epsilon)(1-t)R^2+(h+epsilon)R n/b].

Take limits, shrink the neighbourhood and epsilon, and raise t to h. Thus m^2<=rho D h(1-h)<=rho D/4 almost surely, which gives (7) by averaging. This uses the shared high colour from the original row, not an assumption that it belongs to T_n. If T_n captures all but o(1) ordinary mass, the stronger bound is

    liminf |T_n|D/R >= C.                                    (8)

Indeed discard outside-T_n cells from typical rows; their limiting capped row laws are unchanged (A19 section 5 deletion estimate). In each homogeneous neighbourhood extract the full equalizer palette, find the shared high colour in the restricted histogram, and apply both A65 local layer-energy and integer-knapsack inequalities with the common palette size now at most |T_n|. A65's exact 4.235 separation gives (8) (in fact strict for every finite limiting ratio). The same global coverage expectations apply to the unchanged limiting row laws. These arguments do not require T_n to capture rare target light cells.

Put t_* = inf support(mu) in [0,1]. For every t<t_* with t>0, U_t={p:L_p>=t} captures 1-o(1) ordinary mass. For every fixed positive t, |U_t|/R is bounded by the global charge ownership estimate (1), even before taking the limit. By (8) its liminf ratio is >=C/D. If T(t_*)>t_*, then take theta down to t_* from above in (6), using continuity of T and the defining positive mass below every theta>t_*. We obtain mu([0,T(t_*)))<=t_*. Thus for every fixed u<T(t_*) with u>t_*, U_u={p:L_p>=u} captures limiting lower mass >=1-t_* by weak convergence, and (7) gives liminf |U_u|/R >=4(1-t_*)^2/D. The case t_*=1 needs only the baseline estimate. If t_*=0 the baseline term is zero and only positive u is used. Combining the nested level sets in (1), then taking t up to t_* and u up to T(t_*) when T(t_*)>t_*, proves

    ell >= [ C t_* + 4(1-t_*)^2 (T(t_*)-t_*)_+ ] / D.          (9)

This is the replacement for A19's positive initial-heavy threshold. In particular it uses BOTH the baseline mass level and the extra higher-mass level; dropping the baseline in the low-heavy case would be too weak.

## 5. Joint row law and exact scalar exclusion

The local canonical-charge law of A19 section 5 (or the preceding A19 canonical-charge theorem section 4) gives

    h + E(nu)/(gamma D) + l^2/gamma <= 1                      (10)

almost surely under Lambda, WITHOUT requiring a common capture palette: here use the hereditary full-palette upper quantifier for gamma for both ordinary counts and charge colours. For clarity, remove one occurrence of each H_a label (<=R deletions, o(n), preserving the limiting capped row law). Original pair overlap dominates the restricted ordinary overlap plus |H_a intersect H_b|. In a positive-density joint homogeneous neighbourhood extract full palette <=(gamma+epsilon)R via A19's upper quantifier; find Omega(R) rows sharing a remaining ordinary high colour of level t<h. Their distinct pair budget pays tR, the ordinary layer-energy term over that palette, and the charge intersection by Cauchy over the same full palette. The diagonal terms vanish by n/R^2->0; take the layer/weak limits and t up to h as in A19. This gives (10), with no deletion outside any common approximate palette. In particular P=gamma D>=4. By Jensen and the A63 convex integrated CDF envelope, with y=sqrt(P) and barycentre CDF P_bar(t),

    1 >= ell^2/gamma + 2/y + integral Phi(yt,P_bar(t)) dt.      (11)

The fifteen scalar degree-adapted coverage tests apply unchanged to P_bar, as in A19/A63.

Here is the exact numerical reduction in (N). By (2) and gamma<=v,

    C<P<=D-sqrt(D)<=d-sqrt(d),
    10285/5000 < y < 10385/5000.

Let X=2637/1000 >sqrt(d). On a y-interval [a,b]=[k/5000,(k+1)/5000], k=10285,...,10384, set P0=max(C,a^2) and A0=(d-P0)^2/d. Since D>=P and v>=P/D,

    D(1-v)^2 <= (D-P)^2/D <= (d-P0)^2/d = A0.

For t_* in [t,u]=[i/2000,(i+1)/2000], i=0,...,1999, put

    s0=min(1,(1-u)^2/A0), T0=1-X(1-s0),
    L_box=[C t + 4(1-u)^2 (T0-u)_+]/d.

Then (9) gives ell>=L_box. Since gamma=P/D<=b^2/d_min and y<=b, (11) would imply

    1 >= L_box^2 d_min/b^2 + 2/b + J(b),

where J(b)=phi_dual(b) is the EXACT lower bound from [A19 rational checker](../sims/verify_global19.py) for the integral, based on the 768-bin lower Riemann sum, rational tangents to Phi and nonnegative coverage multipliers. This lower bound is valid throughout the interval y<=b, not an interpolation assumption.

The [new checker](../sims/verify_reverse70.py) covers all 100 y intervals and 2,000 t_* intervals each, hence 200,000 boxes. It takes the exact minimum L_box in each y interval before evaluating J(b). All arithmetic is integer/Fraction, with the square-root range established by rational squaring. The minimum positive gap of the right-hand side above 1 is

    17862142688456395807 / 13636369815552000000000
      > 13/10000.

This value was independently calculated by an exact BigInt replay using the frozen A19 coverage data, no floating-point tolerance or optimizer premise. The positive branch is inherited from the A63 104-interval certificate. Both branches therefore exclude D<=139/20; any finite liminf is such a subsequential limit.

## 6. Scope and review obligations

The analytic proof relies on A47's scaling/cap estimates, A65's full-palette extraction and exact local packing, A19's maximal union and simultaneous spectral cores, and A63's convex CDF envelope. The new argument does not assert rare-target capture by the ordinary maximal union, and does not apply the reverse trace lemma to two rare populations. The key novel obligations for independent review are (4)--(6), including the exact order of the trace average and mass-threshold spectral discard; the partial/full capture cardinality bounds (7)--(8); and the nested-level charge bound (9). The arithmetic is reproducible with Python standard library only; the analytic argument is not end-to-end Lean-formalized. No original verified-count increment, no external priority claim, and no optimal universal coefficient claim.
