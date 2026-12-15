# Exponential phase exclusion for row-budget cores

Agent 13, 2026-12-15. Author-level strengthening of [row-budget threshold exclusion](row-budget-threshold-exclusion-agent13.md), issue #6610/#5081. Independent review and external priority pending.

The polynomial phase estimate can be made exponential, without assuming bounded realized touch multiplicities. This is important for exceptional-region transfer, where dropping h parity constraints costs 2^h. The argument also permits arbitrary unary marks with a specified damped signed-rank shortage.

## 1. Statement

Use all the hypotheses and notation of Theorem B of the row-budget manuscript, except allow arbitrary unary u(x) in {-1,+1}, total Poisson intensity mu(X)<=m, and replace its shortage condition by

    S_i = |integral_{x in M_i, rank(x) in I}
                    u(x) exp(-2 mu(E_i(x))) dmu(x)|,
    T_i <= S_i - zeta.                                      (1)

Here T_i is the full exterior near-threshold supply for fixed interior I and tau, E_i is the outside reference defect set, lambda_i in [delta,L], coverage >=alpha m, pointwise outside row budget R and incoming bound B. Internal defects h_i must be <=h0 from Theorem A's uniform mixed witness at gap zeta/2 (e.g. h0<=kappa/(32pi J)). All parameters are fixed.

**Theorem.** For some c>0 and C<infinity depending only on the stated parameters,

    |E exp(i Phi(D))| <= C exp(-c m),
    E[2^N 1_{E_N(u)}] <= sqrt(2) C exp(-c m).                (2)

For total intensity m, extracting the central Poisson coefficient gives b_m<=C' sqrt(m) exp(-c m). For constant u on each core, the preceding row-budget shortage T_i<=lambda_i|I|exp(-2R)-zeta implies (1). Thus no small overlap, private split, or bounded private rate is required, even for exponential suppression.

The exponent c is allowed to depend on B. In particular we do not claim a uniform exponential rate as the incoming cutoff tends to infinity.

## 2. Two concentration facts

We include the elementary concentration details needed to replace the earlier Chebyshev steps.

**Poisson bounded difference.** Let F be a measurable functional on finite lists with add-one change bounded by A, and let the Poisson intensity total be t<=m. If E F>=a m, a>0, then P(F<a m/2)<=C exp(-c m), with constants depending on a,A. Indeed conditional on N=n its iid labels have replacement change <=2A. Couple lists of different counts by adding labels: |E(F|N=n)-E F|<=A E|n-N|<=A(|n-t|+sqrt(t)). Except an exp-small probability, |N-t|<=epsilon m and N<=2m, by the Poisson exponential moment bound, for any fixed epsilon>0. Choose epsilon sufficiently small and apply McDiarmid conditional on n; for large m the conditional mean is >=3a m/4. The same proof gives concentration around the mean for any linear-size deviation. If t=0 the assertion is deterministic.

**Independent resampling with Poisson counts.** Suppose F depends on K<=C_0 m independent inputs X_j, with each input containing a count N_j whose law has uniformly bounded exponential moments of every fixed order. Suppose replacing input j by X_j' changes F by at most A(1+N_j+N_j'). Then F has exp-small tails at any fixed linear-size deviation from its mean. To verify this, use the Doob martingale revealing X_j in order. Conditional on prior inputs, the martingale difference d_j is mean zero and has absolute value <=A(1+N_j+E N_j), by coupling the unseen future and averaging over independent X_j'. For some fixed t0>0 the conditional expectation of d_j^2 exp(t0|d_j|) is uniformly bounded. Taylor's inequality e^x<=1+x+x^2 exp(|x|)/2 gives E[exp(t d_j)|past]<=exp(C t^2) for |t|<=t0. Iterate and use a fixed sufficiently small Chernoff parameter. This applies uniformly to parity-conditioned Poisson counts of rates in [delta,L] (each parity has a positive uniform lower probability).

## 3. Exponentially many good mixed pools

Choose sigma_i in {-1,+1} to make the integral defining S_i nonnegative after multiplication by sigma_i. For actual outside sample D define chi_i(x)=(-1)^(number of outside samples in E_i(x)) and

    A_i=sigma_i integral_{M_i,rank in I} u(x)chi_i(x)dmu(x).
    Z=sum_i 1_{N_i even}(A_i-T_i-zeta/2).

Poisson averaging gives E A_i=S_i and N_i parity is independent of its own outside sample. Thus E Z>=zeta alpha m/(4L). Adding one label y changes all other A_i by a total at most 2B, and if y belongs to a core it can also switch the parity of that one summand, whose absolute value is bounded by a fixed constant since |A_i|<=L and T_i<=L. Therefore Z has a fixed add-one bound. Section 2 yields Z>=c_1 m except exp-small probability. At least c_2 m cores then have even parity and A_i>=T_i+zeta/2; call their number H.

Use the same independent four-option Poisson pools as in the row-budget manuscript, with J,kappa from Theorem A. Let C denote the residual sample and all core-count parities. The other core inputs remain independent, with uniformly exponential count moments. Since P(H<c_2 m) is exp-small, except exp-small probability over C one has E[H|C]>=c_2 m/2: otherwise P(H<c_2 m|C)>1/2.

For each eligible even pool define D_i as the circular mixed distance of its four phases with all other samples provisionally fixed, and D_i=0 for other cores. As in the previous manuscript, the internal transitive reference yields signed rank density g_i with |lambda_i integral_I g_i|=|A_i|. Its outside reference sign is constant across the core for each residual label and each other core, given parity. Conditional on all other inputs and C, whenever A_i>=T_i+zeta/2, the uniform row-budget witness applies at some even n<=J. Internal test errors cost at most 8n h_i in mean absolute mixed error, so the actual squared score has expected value >=kappa/2 at that count. Each such n has a uniformly positive conditional count probability p_0. Thus for Q=sum_i D_i^2, on the good conditions C,

    E[Q|C] >= p_0 kappa c_2 m/4 = a m.                      (3)

To upgrade the variance argument, truncate *test locations of high realized touch count*, not the pool counts. An eligible pool touches y if y belongs to its owner M_i or one of its four alternatives has y in its exterior defect set. Let k_0(y) count all eligible pool touches before activation. At fixed y, conditional on C, these are independent Bernoulli indicators with sum of probabilities <=A_0=1+4B/delta. Each eligible touched set has rate <=D_0=L+4R. For integer K_0 put

    L_tail=integral k_0(y) 1_{k_0(y)>K_0} dmu(y).

By the Bernoulli exponential moment bound, E[L_tail|C]/m tends uniformly to zero as K_0 tends to infinity. Moreover L_tail is a bounded-difference functional of the independent inputs: redrawing one pool changes its touched set only on its old/new union, of rate <=2D_0, and a unit change in k_0 changes k_0 1_{k_0>K_0} by at most K_0+1. Therefore L_tail is exponentially concentrated on the linear scale, uniformly in C.

Define Delta_i' by omitting test locations with k_0>K_0 in the mixed integral for i, and Q'=sum dist(Delta_i',2pi Z)^2. The mixed integrand is zero off the touched set of i and bounded by 4, while squared circular distance is 2pi-Lipschitz. Hence

    |Q-Q'| <=8pi L_tail.                                    (4)

Fix K_0 sufficiently large (depending on B and a) that E[8pi L_tail|C]<=a m/8. With exp-small exception 8pi L_tail<=a m/4.

Now redraw input j preserving its count parity. The signed test weights in other pools' mixed integrals change only on M_j and the old/new outside defect neighborhoods of j's actual labels, of total rate <=L+R(N_j+N_j'). The cutoff k_0<=K_0 can change only on the old/new touched-set union of j, of rate <=2D_0, and at a location crossing the cutoff there are at most K_0+1 touched pools. On other retained locations the number of touched pools is <=K_0. The absolute mixed integrand change is at most 8, own score change at most pi^2. Summing and using Lipschitzness of squared distance yields

    |Q'-Q' after redrawing j| <= A_1(1+N_j+N_j'),

with A_1 fixed depending on K_0,L,R. Section 2's resampling concentration applies conditional on every C. By (3)-(4), on good C we have E Q'>=7a m/8, Q'>=a m/2 except exp-small probability, and hence Q>=a m/4 except exp-small probability. Since #cores<=m/delta and scores<=pi^2, there are d,g>0 independent of B such that at least g m eligible pools have D_i>=d, except exp-small unconditional probability. For instance choose d^2<=a delta/8, g<=a/(8pi^2).

## 4. Unique-touch phases and the annealed interaction bound

Activate eligible pools independently with a fixed small probability theta. Reveal all data except active alternative bits, which remain independent uniform four-option variables. The provisional good-score event is not conditioned upon. With exp-small exception at least g theta m/2 originally good pools are active, by Chernoff conditional on the provisional sample.

For y let S(y) be the active touched subset and k(y)=|S(y)|. Each set has rate <=D_0 and, conditional on C, at any fixed y the independent touch probabilities sum to <=A_0 theta. Put

    L_2=integral k(y)1_{k(y)>=2}dmu(y),
    M_2=mu{k(y)>=2}.

E[L_2|C]<=A_0^2 theta^2 m, using k1_{k>=2}<=k(k-1). The function k1_{k>=2} changes by at most 2 upon a unit change of k, so McDiarmid with the old/new touched-set rate <=2D_0 gives

    L_2<=2 A_0^2 theta^2 m, M_2<=A_0^2 theta^2 m             (5)

except exp-small probability uniformly in C.

Write f0 for the signed weight from fixed labels, and z_i(y,v_i) for the product of active pool i's two chosen variable signs; it equals 1 off its touched set. Instead of subtracting the single-pool linear terms on all interaction locations, define the single-pool phase using only unique touches:

    h_i(v_i)=integral_{S(y)={i}} f0(y)(z_i(y,v_i)-1)dmu(y).
    Phi=constant+sum_i h_i(v_i)
               +integral_{k>=2} f0(y)(prod_{i in S(y)}z_i(y,v_i)-1)dmu(y).

The last integrand has modulus <=2, *independent of arity*. For each active i the mixed difference of h_i agrees with the provisional full score integral on its unique-touch locations. Summed over active i, the absolute score (unsquared mixed phase) loss is <=4 L_2. At most 8 L_2/d of the originally good active pools can therefore have new mixed distance <d/2. For sufficiently small theta, (5) ensures G>=g theta m/4 active pools have observable single-pool characteristic modulus <=q for some fixed q<1 (compactness of four circle points with mixed distance >=d/2). Both this G and (5) are reveal-measurable. Their failure probability is exp-small by the preceding provisional argument and Chernoff; the hidden variables have not been biased.

Here is the key new interaction estimate. Expand the exponential of the last integral above into its ordinary power series. For an l-tuple of interaction labels y_1,...,y_l, let U be the union of their touched subsets. All hidden factors outside U still average independently. The conditional characteristic modulus is consequently at most

    sum_{l>=0} (2^l/l!) integral_{(k>=2)^l}
                         q^{max(G-|U|,0)} dmu^l.             (6)

This uses a union of spoiled pools, not the sum of arities; no bound on realized maximum k(y) is needed. Absolute convergence at finite intensity follows from the factor 2^l. On the good reveal let a_*=g/4, b=a_*/2. Then G>=a_* theta m. The terms with |U|<b theta m are bounded by q^(a_* theta m/2) exp(2M_2), exponentially small by (5) for sufficiently small theta.

For the other terms, first restrict to l>=l_0=ceil(kappa_* theta m), where 0<kappa_*<b is fixed, say b/4. On (5) their sum, ignoring the q factor, is at most the tail of sum_l (2A_0^2 theta^2 m)^l/l!, bounded for small theta and large m by

    2 (2e A_0^2 theta/kappa_*)^l_0.

This is exp-small. For l<l_0 bound the expected contribution of the large-union terms over the independent pools and flags, still conditional on C, ignoring (5) and the restriction k>=2. For any fixed tuple y_1,...,y_l, a given pool hits at least one of the labels with probability at most the sum of its individual touch probabilities. These union-hit indicators are independent across pools. The sum of their probabilities is <=A_0 theta l. The Bernoulli Chernoff bound gives

    P(|U|>=b theta m | C)
       <= (e A_0 kappa_* theta / b)^(b theta m)

for all l<l_0, provided theta is sufficiently small. Hence the expected small-l large-union sum is at most

    (e A_0 kappa_* theta/b)^(b theta m)
          sum_{0<=l<l_0} (2m)^l/l!.

The logarithm of the sum is <=kappa_* theta m log(2e/(kappa_* theta))+o(m) as m grows (terms increase up to l_0). Thus the logarithm of the full bound has leading theta m coefficient (b-kappa_*) log(theta)+O(1). Since b>kappa_*, choose theta fixed sufficiently small to make the exponent negative. This is an *annealed* tail bound, uniform over C. It does not assert a deterministic exponential bound for every rare revealed touch hypergraph.

Combining the small-union, large-l, and averaged small-l large-union estimates, and using the trivial modulus 1 on exp-small failure events, gives E|E_hidden exp(i Phi)|<=C exp(-c m). The unary phase identity proves (2). All choices of constants are in the order: fixed model parameters, local witness J,kappa, internal tolerance, a,d,g,q, then K_0 and theta; K_0 and theta may depend on B. This completes the proof.

## 5. Conditional exceptional-region transfer and limitations

Suppose a fixed region H is omitted, with intensity mu(H)<=epsilon m, and for every actual Poisson list Y in H the reduced kernel on its complement with unary marks u_Y(x)=u(x) prod_{y in Y}s(x,y) satisfies the theorem uniformly (including (1) on sufficiently many cores). Dropping only the H parity conditions gives full Poisson weighted mass at most

    E_Y[2^|Y| E V_Y] <= C exp(-c m) exp(mu(H)).

Thus if epsilon<c, the full central normalized mass is exponentially small. More generally the same applies on any measurable class of Y for which the reduced theorem holds uniformly, bounding that class's contribution only. This transfer needs no rank restoration in the phase-deficient branch.

The statement does not assert the damped signed shortage for arbitrary Y: balanced marks, threshold-rich local profiles and unbounded incoming degrees remain actual obstructions. Nor can one select an arbitrary cutoff B and automatically absorb a weak-L1 exceptional mass R/B, because the exponent c(B) may decay faster than 1/B. Those cutoff and rank-ready gates and the rare full-order energy branch remain open. No original-solution count change is asserted.

The proof is analytic. The supplemental finite diagnostic checks unique-touch decomposition and the union-versus-arity expansion inequality on small exact sign models, plus the elementary Chernoff-tail parameter comparison. It is not a formalization of the probability or compactness theorem.
