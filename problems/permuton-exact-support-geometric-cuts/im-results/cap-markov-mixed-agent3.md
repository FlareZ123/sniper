# Exact Hall-height laws on periodic affine Markov classes and mixed flat minima (Agent 3, 2026-12-09)

**Status:** author-level analytic companion, fourth infinite-height checkpoint for #4255. Extends the exact regular/rapid variation profile law from full-branch affine maps to every irreducible branching affine Markov recurrent class, including periodic classes, non-full branches and individual unit inverse slopes. Allows competing local minima of different regular indices or different flat scales, even without convergence of their relative widths. Gives a finite explicit max-product-overlap formula for the rapid-variation coefficient, and proves robustness of the time laws to arbitrary bounded, exponentially decaying transient influx. No new original-problem count; independent review and external priority remain pending.

Dependencies: A54 [layered Hall primal](layered-hall-agent54.md) blob 0b498498e4e37963351854c513145ddb2cad2099, independently mathematically accepted by A7+A41; A3 [linearization](cap-linearization-agent3.md) a1508c342208a297da2415cd7d2f25ecbe9d65e4, [essential cover](cap-cover-agent3.md) 6ebd8da1ffffcf1d8785fcd1bb1b00d1cdf32aa6, [variation laws](cap-variation-agent3.md) ceb21f372ac0a83e6833ed549807fdba8e0ffc8a. A7's pure-power/full-branch and unequal-power germ profile results are credited in the latter manuscript.

## 1. Statement

Fix a closed irreducible branching class C of a finite affine Markov interval map. Let pi be its stationary probability, uniform within each Markov cell with positive cell masses p_i. Work in **stationary mass coordinates**: each cell of physical length l_i is rescaled by beta_i=p_i/l_i into a separate interval of length p_i, endpoints split between cells. Thus pi is simply length on the disjoint union X of these intervals, of total length one. The normalized reverse transfer P has constant weights Q_ji=p_i P_ij/p_j, where P_ij is the forward cell transition probability. Its inverse map from target cell j to the corresponding subinterval of source i is affine with absolute slope Q_ji. It is unital and preserves integral. Deterministic rows of Q may occur; the class is branching, not a closed deterministic cycle.

Let the nonnegative relative cap gap G be bounded and continuous on each closed cell (values on different cell endpoints need not agree), with a finite nonempty zero set in these split cell closures. Write Z for the finite set of inward **zero germs**: two sides at an interior zero, one at an endpoint zero in its cell. Assume the cellwise variation bound

    V(min(G,a)) <= J a   for all a>0,                             (1)

where V is the sum of total variations within the separate cells. In particular finitely many monotonicity intervals suffice. The relative error and its mass are

    E_0=G, E_(n+1)=min(G,P E_n),
    m_n=int E_n d pi = H_n-H_infty

for the normalized closed class, by A54's capped-push identity and the ergodic maximal invariant submeasure formula (the original relative cap was g=c+G with c=ess inf g). The equality refers to this class's mass contribution. All local distances below are in stationary mass coordinates.

At each zero germ h suppose there is a strictly increasing continuous local model phi_h(r), tending to zero as r decreases to zero. Write r_h(m)=phi_h^(-1)(m) for small m. The models are either regularly varying of finite index alpha_h>=0, or rapidly varying (index +infty). For finite index assume G_h(r)/phi_h(r)->1; for rapid variation only positive two-sided constant comparability is needed. A finite list of such germs need not have comparable widths. Put

    R(m)=max_h r_h(m),   ell_h(m)=r_h(m)/R(m).

The graph used below is defined in Section 2; it consists of first positive forward returns between zero germs, with weights w in (0,1] equal to inverse slopes in mass coordinates. Each source h has at most one outgoing edge. For target g let b_g=1-sum_(h->g) w_hg>=0.

**Theorem A (relative BV/phase bootstrap).** Under just (1), the finite zero set and cellwise continuity, no model assumptions, m_n>0, m_n tends to zero subexponentially, and for all large n

    A_n=||E_n||_infty <= 3 m_n,     V(E_n)<=C m_n,
    m_(n-1)/m_n -> 1.                                           (2)

If the class has period d, every normalized phase mean differs from m_n by o(m_n). This permits a single asymptotic profile despite periodicity.

**Theorem B (all local models slowly varying).** If alpha_h=0 for every h, then

    m_n ~ ||E_n||_infty ~ min_h phi_h(1/n).

The minimum may switch infinitely often.

**Theorem C (mixed positive regular indices).** Suppose every model has finite index and alpha=max_h alpha_h>0. Given a width vector ell with 0<=ell_h<=1 and max ell=1, put Gamma_h(y)=(y/ell_h)^alpha for ell_h>0, Gamma_h(y)=+infty for ell_h=0 and y>0, Gamma_h(0)=0. Define v and the coefficient by

    v_g(y)=min(Gamma_g(y), b_g + sum_(h->g) w_hg v_h(w_hg y)),
    C_g(y)=b_g + sum_(h->g) w_hg v_h(w_hg y),
    K_alpha(ell)=sum_g int_0^1 (C_g(y)-Gamma_g(y))_+ dy.

There is a unique bounded measurable solution in [0,1]; the coefficient is continuous and strictly positive on the compact width simplex max ell=1. (Endpoint values at y=0 do not affect any integral.) Set D(m)=R(m) K_alpha(ell(m)). Then

    (m_(n-1)-m_n)/m_n ~ D(m_n),       n D(m_n) -> alpha.          (3)

D is regularly varying at zero of index 1/alpha. In particular m_n is regularly varying in n of index -alpha. If ell(m) converges to ell*, the coefficient becomes the fixed K_alpha(ell*) and n R(m_n)->alpha/K_alpha(ell*). No relative-width limit is required for (3).

**Theorem D (mixed rapid indices or rapid plus finite indices).** If at least one model is rapidly varying, keep all zero germs, including those with narrower regular profiles. For a width vector ell as above replace Gamma_h by the step obstacle 0 on 0<=y<ell_h and +infty on y>ell_h (the boundary value is immaterial). The profile equation is the same. Its coefficient has the following **finite explicit formula**. From source h follow its unique successive forward return edges h=h_0,h_1,..., with cumulative weights W_j=product_(a=0)^(j-1) w_(h_a,h_(a+1)); stop if there is no outgoing edge. Put

    M_h(ell)=max({0} union { W_j ell_(h_j) : j>=1 along this path }),
    K_inf(ell)=sum_h (ell_h-M_h(ell))_+.                           (4)

Only the first visit to each future target need be included (at most |Z| edges); later revisits have no larger product. K_inf is continuous, piecewise linear and strictly positive on max ell=1. Equivalently define, directly in terms of actual local inverse widths,

    D(m)=sum_h ( r_h(m) - max({0} union
                      {W_j r_(h_j)(m): j>=1}) )_+.

Then D(m)=R(m) K_inf(ell(m)) is slowly varying at zero, and

    (m_(n-1)-m_n)/m_n ~ D(m_n),
    (1/n) int_(s0)^(log(1/m_n)) du/D(exp(-u)) -> 1.              (5)

This applies without convergence of ell(m). If the widest model(s) are phi_h(r)=exp(-b_h/r^alpha_h), b_h,alpha_h>0, set alpha=max of these flatness powers and c_h=b_h^(1/alpha) for those flat germs with alpha_h=alpha, c_h=0 for all other germs. Use the same homogeneous formula (4), now with the unnormalized c_h, to get d_*>0. Then

    -log(m_n) / n^(alpha/(alpha+1))
           -> [(1+1/alpha) d_*]^(alpha/(alpha+1)).              (6)

For the last assertion any other rapid germs must have inverse widths o(s^(-1/alpha)) at m=exp(-s), e.g. smaller flatness powers; finite-index germs automatically do. Formula (4) includes non-immediate returns through narrower or zero-width germs. In general using only immediate overlap is wrong.

**Theorem E (transient robustness).** In the full finite affine Markov problem, suppose the above hypotheses hold on one closed branching class. Other cells may be arbitrary bounded caps; the class receives the exponentially bounded nonnegative transient influx established in A3's linearization manuscript. The actual class error has the same mean asymptotic as B or C, and the same integral log-time law (5) as D (hence (6) in its stated case). We do not claim the instantaneous loss or relative BV estimates for the forced profile without additional regularity of the influx. The transient mass and deterministic closed-cycle errors are exponentially small. Sum the actual class contributions to obtain the total height error.

## 2. Mass coordinates, word contraction and the return-germ graph

Let k be the number of cells in C. The reverse matrix Q is finite irreducible stochastic and branching. Otherwise all reverse rows are deterministic, so irreducibility forces a single directed cycle; then the forward graph is the same deterministic cycle, contrary to branching. Every path of k reverse transitions contains a branching departure row: if all k departure rows were deterministic, either some state repeats, forming a closed deterministic cycle, or every cell occurs and all rows are deterministic. Let q_*<1 be the maximum positive weight in branching reverse rows and

    eta_j=q_*^floor(j/k),  j>=0.

Every admissible reverse word of length j has weight at most eta_j; its affine inverse slope in mass coordinates has exactly that weight. A source itinerary cylinder ending in target i has stationary length p_i times this product. For fixed j all depth-j source cylinders partition each source cell, modulo endpoints, and each is mapped affinely onto its terminal target cell. This follows by the Markov subdivision and induction. In particular max cylinder diameter <=p_max eta_j. All formulas ignore null endpoint ambiguities.

A germ consists of a point in a split cell closure and one of its inward sides. The forward map on germs is unambiguous: take sufficiently short positive distance on that side inside the unique adjacent subbranch, apply that affine subbranch and read the target germ. Iteration defines a unique forward germ path even if the base point itself is at a Markov or branch boundary. For each zero germ h, let tau_h be the least positive time its forward germ path reaches another member g of Z, if it ever does. Include precisely one edge h->g of time tau_h and weight w_hg equal to the inverse slope of this path. These are all first-hit reverse words from target zero germs: a reverse word ending at a zero germ with no intermediate zero germ gives exactly that source's first positive forward return. Distinct words hitting at their first positive reverse time are disjoint path events, so the sum of incoming weights at each target is at most one. A source has at most one outgoing edge. Any chain of L return edges corresponds to at least L actual reverse transitions (in reverse order), so its cumulative weight is <=eta_L.

For bounded functions f_g on [0,T], define

    (B f)_g(y)=sum_(h->g) w_hg f_h(w_hg y).

All arguments lie in [0,T], since each w<=1. With norm sum_g ||f_g||_infty, the one-outgoing-edge property gives

    ||B^L f|| <= eta_L ||f||.                                  (7)

Indeed each source contributes along at most one length-L forward chain, with coefficient the cumulative weight. The same holds for essential sup on measurable functions. The nonlinear profile map min(Gamma,b+Bv) maps [0,1]-valued profiles into themselves; pointwise differences are bounded by B of absolute differences, so its L-th iterate contracts by eta_L, strictly for L>=k. Iteration therefore gives a unique fixed point (bounded measurable; continuous where the finite-index cap data are continuous), with uniform tail error at most |Z| eta_L when started anywhere in [0,1]. This does not require each individual inverse return to be a strict contraction.

## 3. Local variation and phase mixing

For a function f on X continuous within each cell, V(f) sums its variations there. Write psi_w for an inverse word. On a target subinterval J in cell i,

    Var_J(P^j f) <= sum_(words ending at i) w Var_(psi_w(J))(f).

Summing over whole target cells partitions the source cells into cylinders; their variations sum to at most V(f). Thus

    V(P^j f)<=eta_j V(f).                                       (8)

To control the actual nonlinear iteration, use that P E_t<=A_t and the local clipping inequality

    Var_J(E_(t+1))
      <= Var_J(min(G,A_t)) + sum_(h: h->i in cell graph)
                                     Q_ih Var_(psi_ih(J))(E_t).

The first inequality is just the min function being Lipschitz for the sum of absolute coordinate differences, applied to each finite partition of J; the second is variation of a weighted affine pullback. **Iterate this local inequality before summing over cells.** Each term from a truncated cap at an intermediate reverse depth j is bounded after summing by eta_j times its full cellwise variation, because the depth-j pullback intervals partition source cells. Consequently for every t>=0 and L>=1,

    V(E_(t+L)) <= eta_L V(E_t)
                  + J sum_(j=0)^(L-1) eta_j A_(t+L-1-j).       (9)

This is the needed multistep contraction even when one-step reverse weights can equal one. No contraction of the nonlinear variation is assumed without the localized proof.

Let d be the period of the irreducible cell chain, and let X_a, a mod d, be the cyclic phases so F sends X_a to X_(a+1) modulo null sets. Their stationary masses are 1/d. For f>=0 put m(f)=int f and m_a(f)=d int_(X_a) f. There are C0<infty and rho<1, depending only on the finite chain, with

    |P^L f(x)-m_(a-L)(f)| <= C0 rho^L (V(f)+m(f)),
                                  x in X_a.                   (10)

Here is a proof. Apply P for j=floor(L/2) steps, then replace P^j f on each cell by its average on that cell, an error in sup norm <=eta_j V(f) by (8). Further transfer of the step function is exactly Q^(L-j) on its values. The finite irreducible stochastic matrix Q restricted to its cyclic phases after d steps is primitive; its powers converge exponentially to conditional stationary averages. This elementary finite-state assertion follows, for example, by choosing a power with all entries in each phase positive, then using a uniform common-row mass to contract oscillation on that phase. The maximum cell average of the nonnegative P^j f is <=m(f)/p_min. Its phase averages are those of f shifted by j (since phase evolves deterministically and P preserves integral). The resulting error is <=eta_j V(f)+C rho0^(L-j) m(f)/p_min, implying (10).

Let D_n^loss=P E_(n-1)-E_n>=0 denote the obstacle loss (distinguished from D(m)). The error E_n decreases pointwise by monotonicity. Write b(a)=pi({G<a}); b(a)->0 by the finite zero set. Then

    m_n-m_(n+1) = int D_(n+1)^loss <= A_n b(A_n).               (11)

The normalized phase means m_(n,a) satisfy

    m_(n+1,a)=m_(n,a-1)-d int_(X_a) D_(n+1)^loss <= m_(n,a).

Telescoping the inequality m_(n,a-1)<=m_(n,a)+d int_(X_a) D_(n+1)^loss around the directed phase cycle shows

    max_a m_(n,a)-min_a m_(n,a) <= d (m_n-m_(n+1))
                                      <= d A_n b(A_n).         (12)

This is crucial: phases have a common asymptotic mean because E_n is monotone, not because the base is mixing in one step.

## 4. Proof of relative BV bootstrap (Theorem A)

Uniform convergence A_n->0 follows from the reverse interval hitting theorem of the preceding A3 manuscript: every positive sublevel contains a one-sided interval, and comparison with the killed operator yields uniform convergence. Positivity at finite n follows also from the threshold lower bound and finite zero set (for fixed n choose threshold with sublevel measure <1/(2(n+1)) and use the union bound).

We first show that m_n decays subexponentially without any rate assumptions on G. For sufficiently small threshold a>0 the set {G<a} is contained in the union of at most 2|Z| depth-L cylinders, because each zero side meets just one of the finitely many depth-L cylinders close enough to its base point. The forward itinerary is stationary Markov under pi. The probability of a specified word of L+1 states, conditional on any prefix ending immediately before the word, is <=(p_max/p_min) eta_L: the conditional first state probability is <=1, and its L subsequent transition probabilities multiply to the reverse product times p_terminal/p_initial. This also covers the word at initial time with stationary first state.

Let u_t be the probability that a t-state itinerary contains none of the forbidden L+1-state words. For t<L+1, u_t=1, and for t>=L+1,

    u_t >= u_(t-1)-2|Z| (p_max/p_min) eta_L u_(t-L-1).

Indeed any newly forbidden word ends at the last state; its earlier prefix of length t-L-1 must avoid the forbidden words, and conditionally each candidate suffix has the above uniform probability bound. For any lambda0<1 sufficiently close to one (larger than the geometric rate of eta_L), choose L large so the subtraction coefficient is <=(1-lambda0) lambda0^L. Induction gives u_t>=lambda0 u_(t-1), hence u_t>=lambda0^t. The threshold lower comparison then gives m_n>=a lambda0^(n+L+1). This works for lambda0 arbitrarily close to one, so log m_n/n->0. Since m_n<=A_n<=A_0, also log A_n/n->0.

Fix epsilon>0 small enough that both eta_j and rho^j still decay geometrically after multiplication by exp(epsilon*j). There are arbitrarily late record times n for exp(epsilon*n) A_n (this sequence tends to infinity). At such times A_(n-j)<=exp(epsilon*j) A_n for every 0<=j<=n. Using (9) with t=0 and V(E_0)<=J A_0, for every fixed L and record n>=L obtain

    V(E_(n-L)) <= C1 exp(epsilon*L) A_n,

with C1 independent of L,n, by summing the exponential convolution. Since E_n<=P^L E_(n-L), (10) gives

    A_n <= max_a m_(n-L,a) + C0 rho^L (V(E_(n-L))+m_(n-L)).
 
For fixed L, (11) bounds m_(n-L)-m_n by L exp(epsilon*L) A_n b(exp(epsilon*L) A_n)=o(A_n). Also the phase spread at n-L is o(A_n) by (12). Choose L fixed large enough that C0 rho^L exp(epsilon*L)(C1+1)<1/4. It follows that all sufficiently late record times satisfy m_n>=A_n/2 and V(E_n)<=2 C1 m_n.

To propagate permanently, put B0=J sum_(j>=0) eta_j<infty and choose D0>=max(2 C1,4 B0+2,1). Choose fixed L large enough that eta_L<=1/4 and C0 rho^L(D0+1)<=1/5. Start at a late record time t0 as above, also so small A_t0 that 2 L b(A_t0)<=1/10 and 2d b(A_t0)<=1/20. At any block start t with A_t<=2m_t, V(E_t)<=D0 m_t, monotonicity and (11) give m_(t+j)>=0.9m_t for 0<=j<=L. From (12) the phase maximum at t is <=1.05m_t. Equations (10) and (9) give

    A_(t+L) <= (1.05+0.2)m_t =1.25m_t <=2m_(t+L),
    V(E_(t+L)) <= (D0/4+2 B0)m_t <=0.75 D0 m_t <=D0 m_(t+L).

Induction propagates. At intermediate times A<=2m_t, V<= (D0+2 B0)m_t and m>=0.9m_t, proving A_n<=3m_n and V(E_n)=O(m_n) eventually. Equations (11),(12) now yield m_(n-1)/m_n->1 and normalized phase means m_(n,a)=m_n+o(m_n). This proves Theorem A. The argument does not require Holder continuity or an aperiodic chain.

## 5. All slowly varying models (Theorem B)

Put phi(r)=min_h phi_h(r); finite minima of positive increasing continuous slowly varying functions are again increasing continuous and slowly varying, since for fixed t>0 the ratios phi_h(tr)/phi_h(r) tend uniformly over the finite list to one. The staged upper bound of Section 3 of the preceding A3 manuscript applies with phi: at each threshold choose the germ attaining the minimum local model at the chosen radius. The inverse-radius stage argument is unchanged (all finitely many intervals have a common hitting bound, and the local comparisons are uniform). Thus A_n=O(phi(1/n)). To obtain the exact coefficient, fix L>0 and small epsilon>0; at time t=floor(n/2), choose a germ h with phi_h(L/n)=phi(L/n). Its inward interval of length L/n has G<=(1+epsilon)phi(L/n) for large n, by model asymptotic and monotonicity. The uniform hitting estimate and threshold excess comparison give

    limsup A_n/phi(1/n) <= 1+epsilon+C exp(-c L).

Send L to infinity, then epsilon to zero. Conversely outside the union of all germ intervals of radius delta/n, G>=(1-epsilon)phi(delta/n), for large n by the model lower bounds and positivity away from zeros. The stationary union-bound survival is >=1-C' delta. The threshold lower comparison, slow variation, and delta,epsilon decreasing to zero give liminf m_n/phi(1/n)>=1. This proves B, even if the minimizing germ changes infinitely often.

## 6. Mixed models and the limiting obstacle law

For the rest assume at least one positive regular or rapid index. The following elementary variation facts are used. A positive strictly increasing phi with finite regular index a>0 has an inverse regularly varying at zero of index 1/a, by monotone squeezing at fixed multipliers. A rapidly varying phi has inverse slowly varying: for every fixed multiplier c>0 the inverse ratio lies between any fixed 1-epsilon and 1+epsilon eventually, by rapid variation. A slowly varying phi tending to zero is larger than every positive power of r asymptotically (iterate its fixed-factor comparison along geometric radii); its inverse is smaller than every positive power of m. Likewise a rapid phi is smaller than every positive power of r and its inverse is larger than every positive power of m. A finite-index positive phi obeys the corresponding power comparisons with exponents a plus or minus arbitrary small epsilon, by the same geometric-radius argument.

It follows that in the absence of rapid germs R(m) is eventually the maximum among those with alpha_h=alpha=max alpha_h>0; this is regularly varying of index 1/alpha. All smaller-index widths divided by R(m) tend to zero. In the rapid case R is eventually the maximum among the rapid germs and is slowly varying; all finite-index widths divided by R tend to zero. A finite maximum of functions with common regular index has that index, by uniformity over the finite list. All r_h,R are increasing. In either case:

* For every fixed C>0 there is T<infty such that {G<=C m} lies within the union of inward germ intervals of radius T R(m), for all sufficiently small m. For positive finite indices choose T sufficiently large that phi_h(T r_h)/m tends to a number exceeding C (include the model comparison factor); for rapid choose T>1; for zero index dominated by some wider positive/rapid index, the power comparisons give phi_h(T R)/m->infty. Monotonicity of the local models and positivity away from germs give the assertion even if G itself is not monotone.
* Along any sequence m decreasing to zero with ell(m)->ell, for each fixed y>0, the scaled caps G_h(R(m)y)/m converge to Gamma_h(y) of Theorem C or D, except at the finitely many step boundaries in the rapid case. For a positive finite dominant width this follows from monotone squeezing of the model's ratio at multipliers tending to y/ell_h. If ell_h=0 and alpha_h>0, bound the ratio from below at any fixed multiplier M and send M to infinity. In the rapid case ell_h>0 gives zero or infinity according as y<ell_h or y>ell_h, since the argument ratio is then strictly below or above one; ell_h=0 yields infinity for y>0. The bounded comparability factors do not affect rapid limits. Dominated finite models in the rapid case and zero-index dominated models give infinity by the power comparisons. 

Now write r_n=R(m_n). By (2) we can choose integers k_n tending to infinity so slowly that k_n r_n->0 and

    max_(0<=j<=k_n+2) m_(n-j)/m_n ->1,       k_n+2<=n.          (13)

For example for each integer K choose a sufficiently late threshold beyond which the ratio at K+2 is <=1+1/K and r_n<=1/K^2, then use an increasing sequence of thresholds. All losses D_j^loss with n-k_n<=j<=n are O(m_n) by (2),(11), and their supports lie in a union U_n of at most |Z| inward intervals of radius T r_n for a fixed T (use the first bullet with C=6). In particular |U_n|=O(r_n).

For a union U of s subintervals in separate cells, word cylinders that intersect U lie in its p_max eta_j enlargement within their cells. For starting point x in target cell i, the inverse-word probabilities equal their source cylinder lengths divided by p_i. Thus

    P^j 1_U(x) <= (|U|+2s p_max eta_j)/p_min.                  (14)

Boundary points can be discarded or interpreted as one-sided limits. For any fixed depth L and any fixed time offset t>=0, the sum of normalized loss contributions at reverse depths j from L through k_n-t-1 is therefore O(k_n r_n+sum_(j>=L) eta_j), uniformly over starting points. The constant is independent of fixed L,t.

Take a target zero germ g at base point z and inward direction, x=z+side*r_n*y, 0<y<=T' for fixed T'. Explore the reverse tree at the base germ, stopping at its first positive-time visit to a zero germ or at depth L, with L at least all finite first-return word times. For each fixed L the finitely many intermediate nonzero germs have positive cap limit, so for large n no obstacle clips there (uniformly on the scaled interval), using A_n->0. The stopped terms are exactly

    sum_(h->g) w_hg E_(n-t-tau_h)(z_h+side_h*w_hg*r_n*y).

Their total probability is 1-b_g. On the other leaves expand the remaining E_(n-t-L) by telescoping the loss:

    E_(n-t-L) = P^(k_n-t-L) E_(n-k_n)
                 -sum_(j=0)^(k_n-t-L-1) P^j D_(n-t-L-j)^loss.

By (10), (2), (12), (13), the first term divided by m_n tends uniformly to 1, **including all cyclic phases**, as the transfer power tends to infinity. The second term after averaging on those leaves is bounded by the unconditional loss contribution (14) at depth >=L. Define V_(n,t,g)(y)=E_(n-t)(z_g+side*r_n*y)/m_n. We have for each fixed t,L

    P E_(n-t-1)(x)/m_n
       = b_g + sum_(h->g) w_hg V_(n,t+tau_h,h)(w_hg y)
                + O(sum_(j>=L) eta_j)+o_n(1),                 (15)

uniformly over fixed bounded y intervals. This is the general return-germ expansion with no assumption of one-step contraction or mixing.

Along any subsequence with ell(m_n)->ell, let v be the fixed profile of (7) for the corresponding Gamma. The caps converge pointwise away from the finite step boundaries. Delete the countable null set consisting of all such boundary values and their inverse rescalings along finite return words (also 0 if necessary). Its complement is preserved by all required argument rescalings. At any remaining y, clipping and (15), followed by n then L->infty, imply for each t

    limsup |V_(n,t,g)(y)-v_g(y)|
       <= sum_(h->g) w_hg sup_(u>=0)
                         limsup |V_(n,u,h)(w_hg y)-v_h(w_hg y)|.

The limsup is along the subsequence. If Gamma is infinity, use eventual inactivity of the cap and bounded continuation; if finite, use the ordinary Lipschitz inequality for min. By (2),(13), for every fixed time offset the limsup is bounded by 3+1, uniformly in offset. On [0,T'] take the sup over t and over remaining y; the resulting nonnegative vector l satisfies l<=M l, where M has entries w_hg and each column has at most one nonzero entry. Iterate and use (7) to force sum l=0. Thus the scaled profiles converge pointwise almost everywhere along the subsequence. Equation (15) gives the corresponding continuation limit C_g. For common positive-index continuous model caps this argument can also give uniform convergence on compact y intervals if all limiting caps there are finite and the cap ratio convergence is uniform; only a.e. convergence is needed here.

All actual obstacle losses are supported in disjoint germ intervals of radius T r_n and are O(m_n). After changing variable to inward y, dominated convergence gives along the subsequence

    (m_(n-1)-m_n)/(m_n R(m_n))
          -> K(ell)=sum_g int_0^1 (C_g(y)-Gamma_g(y))_+ dy.      (16)

For y>1 the limiting cap is >=1 (or infinity), while C_g<=1, hence the truncation at 1. There is no density factor in (16) because the coordinates are stationary mass coordinates.

## 7. Positivity, continuity, and the explicit rapid overlap formula

For either kind of Gamma, put u_g=1-v_g. The deficit in the continuation is B u, and the profile loss is

    D_g(y)=(C_g(y)-Gamma_g(y))_+ = u_g(y)-(B u)_g(y)>=0.

If K(ell)=0, every loss vanishes a.e. (it already vanishes beyond y=1). Thus u=B u a.e., and the essential-sup contraction (7) forces u=0 a.e. But some ell_h=1 and on a positive subinterval of (0,1) its Gamma_h<1, so v_h<1, a contradiction. Hence K>0. For a converging sequence of width vectors, the corresponding Gamma profiles converge a.e. (outside step boundaries and 0). Iterating the profile map from zero for any fixed number of steps yields a.e. convergence by the finite graph, deleting the finitely many rescaled exceptional points. Its uniform tail estimate (7) is independent of widths. Bounded convergence of the losses therefore gives continuity of K. Compactness of max ell=1 yields positive uniform lower and finite upper bounds.

In the rapid case u_g equals 1 on y<ell_g, and equals (B u)_g off that interval. Start with u^(0)_g=1_(y<ell_g), iterate this equation L-1 times, and consider the truncated loss 1_(y<ell_g)*(1-(B u^(L-1))_g(y)). Here (B u^(L-1)) at a target hole is the probability of a previous hole on its backward return tree within L edges, taking the first such visit, with cumulative product weights. Integrate and sum over target holes. Each backward first-hit word of length j<=L from a target g to source h has coefficient W_j, and inverse radial coordinate x=W_j y. In the integral, W_j dy=dx. The restrictions on intermediate no-hit vertices and on the two endpoint hits say precisely: x lies in the source interval [0,ell_h) and its **first future hole visit** along its deterministic forward return chain occurs at this target after j edges. Indeed forward radial coordinate after a path of cumulative weight W_j is x/W_j. For a given source, these first future visits are disjoint over j and target (the forward path is unique). The union of x with at least one such future visit within L edges is the nested-radius interval

    [0, min(ell_h, max_(1<=j<=L) W_j ell_(h_j))).

Its length is the total integrated backward-hit contribution from that source. Subtracting from sum_h ell_h gives the exact finite-L integrated loss

    sum_h (ell_h-max_(1<=j<=L) W_j ell_(h_j))_+,

using 0 if no future edge. By (7) the truncated backward profiles converge uniformly to the fixed one, so pass to the limit. The forward maximum already stabilizes after the first visit to each future target, since any repeat multiplies by further weights <=1. This proves (4), including unit edges and paths through zero-width germs. It is a homogeneous piecewise linear function of all widths, with strictly positive minimum on max ell=1 as proved above.

For example, on a two-germ cycle with weights 1 and 1/2 and widths (1,0), looking only at immediate overlaps predicts loss 1. The actual coefficient is 1/2 because the wider germ returns to itself after two edges. This illustrates why retaining all germs, even those of asymptotically zero width, is necessary.

Since the normalized width vector lies in a compact simplex, every subsequence of n has a further subsequence with ell(m_n) convergent. Equation (16) and continuity of K therefore imply

    (m_(n-1)-m_n)/(m_n R(m_n))-K(ell(m_n)) ->0

on the full sequence. The uniform positive lower bound on K implies the first asymptotics (3),(5). This subsequence argument is what removes the need for convergence of the relative widths.

## 8. Exact time laws and regular variation of the coefficient

Let beta=1/alpha in the finite-index positive case and beta=0 in the rapid case. R is regularly varying in m of index beta. For dominant models r_h the ratio r_h(c m)/r_h(m)->c^beta for every fixed c>0; nondominant widths divided by R tend to zero. Therefore ell(c m)-ell(m)->0 componentwise even if ell(m) itself does not converge. The same statement holds if c tends to a positive constant, by monotone squeezing of r_h and R. Continuity and the uniform positive lower bound of K imply D(c m)/D(m)->c^beta, also for varying c tending to a positive constant. This proves the claimed regular or slow variation of D. In particular, uniformly for m between m_n and m_(n-1), D(m)/D(m_n)->1 by monotonicity of r_h,R and uniform continuity of K, since m_(n-1)/m_n->1.

Set s_n=log(1/m_n), I(s)=int_(s0)^s du/D(exp(-u)). The relative loss law and m_(n-1)/m_n->1 give

    s_n-s_(n-1) ~ D(m_n),     I(s_n)-I(s_(n-1))->1.

Summing and averaging proves I(s_n)/n->1, including the rapid case. In the finite positive index case we also have

    D(exp(-s)) I(s) -> alpha.

To see it without extra regular-variation machinery, substitute v=s-u. For fixed v>=0 the integrand ratio D(exp(-s))/D(exp(-(s-v))) tends to exp(-v/alpha). It is bounded by a constant times the corresponding R ratio because K has positive uniform bounds. For sufficiently large u, R(exp(-u))/R(exp(-(u-1)))<=q<1 by regular variation; monotonicity of R bounds that ratio over longer intervals by q^floor(v). The fixed initial u interval contributes o(1). Dominated convergence gives integral exp(-v/alpha) from zero to infinity, equal to alpha. This proves n D(m_n)->alpha. To infer regular variation of m_n in n, for fixed c>0 compare m_floor(c n)/m_n. The ratio is bounded away from zero and infinity: otherwise the R ratio would diverge or vanish by monotone squeezing at arbitrarily large or small fixed factors, while K is bounded above and below, contradicting n D(m_n)->alpha. Every subsequential finite ratio limit z must satisfy z^(1/alpha)=1/c by variation of D at varying factors. Thus z=c^(-alpha) uniquely, proving C.

For (6), if m=exp(-s), the specified flat inverse widths equal (b_h/s)^(1/alpha_h), and finite regular models are negligible compared to those with maximal flatness power. Hence s^(1/alpha) r_h(m)->c_h and by homogeneity/continuity D(m)~d_* s^(-1/alpha). Integrating its reciprocal gives I(s)~s^(1+1/alpha)/[(1+1/alpha)d_*], yielding (6). The same implicit law (5) remains valid for much flatter or oscillating mixed local scales, not just these powers.

## 9. Robustness to transient influx (Theorem E)

Write E_n^0 for the unforced evolution from G and E_n^f for the actual class error. The latter obeys E_(n+1)^f=min(G,P E_n^f+iota_n), iota_n>=0 with ||iota_n||_infty<=C exp(-c n), by the transient matrix upper envelope in the linearization manuscript. It is dominated by G and initially equals G. Monotonicity gives E_n^f>=E_n^0. For any t<=n, compare from time t with the unforced evolution initialized at G; the min operation and P are nonexpansive in sup norm. Accumulating the influx gives

    E_n^0 <= E_n^f <= E_(n-t)^0+C' exp(-c t).

Consequently for t=floor(epsilon*n), 0<epsilon<1 fixed, the class masses are sandwiched between m_n^0 and m_(n-t)^0+o(m_(n-t)^0) because the unforced mass is subexponential (Theorem A). In the slow-only case Theorem B and slow variation give m_(n-t)^0/m_n^0->1; in the finite positive index case Theorem C gives ratio (1-epsilon)^(-alpha). Send epsilon to zero to obtain exact mean equivalence in both cases.

For the rapid case put s_n^f=log(1/m_n^f), s_n^0=log(1/m_n^0). The sandwich gives s_(n-t)^0-o(1)<=s_n^f<=s_n^0. Because D is slowly varying in m, uniformly for v in [0,1] the ratio D(exp(-(s-v)))/D(exp(-s))->1 (proved by monotone width squeezes and continuity of K), so int_(s-1)^s du/D(exp(-u))~1/D(exp(-s)). In particular 1/D(exp(-s))=O(I(s)). A shift by o(1) changes I(s) by o(I(s)), using the same uniform ratio. Thus I(s_n^f)/n lies asymptotically between 1-epsilon and 1. Send epsilon to zero. This proves the forced integral law and (6) when applicable, without any BV assumption on transient cap profiles. For deterministic cycles the zero-gap set is visited within twice the cycle length on each orbit, so late influx contributes exponentially; the transient cells themselves have the substochastic exponential upper envelope, as already proved in the first A3 manuscript.

## 10. Explicit periodic continuous interval example

Consider the continuous map

    F(x)=1-x           on [0,1/2],
         3/2-2x        on [1/2,3/4],
         2x-3/2        on [3/4,1].

Its three Markov cells form a period-two irreducible branching class: A=[0,1/2] maps onto B1 union B2=[1/2,1], and B1,B2 each map onto A. It preserves Lebesgue, so these are already mass coordinates. The two inward germs at x=1/2 have return graph A->B with weight 1, B->A with weight 1/2. Their b values are b_A=1/2, b_B=0. Thus the new theory genuinely needs unit return edges and phase control.

For G=|x-1/2|, alpha=1 and both widths r_h(m)=m. The profile v_B=min(y,v_A)=v_A; v_A=min(y,1/2+(1/2)v_A(y/2)). On y<=2/3 both v_A(y)=y and the loss at A is 1/2-3y/4; beyond 2/3 it is zero (continuation <=1/2+y/4 for y<=4/3 and <=1 thereafter). B has no loss. Thus K_1=1/6 and n m_n->6. For common rapid G=exp(-1/|x-1/2|), K_inf=1/2, so -log(m_n)/sqrt(n)->1. With left/right flat constants (b_A,b_B)=(1,2), (3,1), respectively, the homogeneous max-product coefficients d_* are 1 and 3/2, giving limits sqrt(2), sqrt(3). With a left flat b_A=2 and right linear, widths (2/s, o(1/s)) and the two-step overlap give d_*=1, again sqrt(2). If left exp(-1/r) and right exp(-1/r^2), the right dominates, d_*=1/2 at alpha=2, giving -log(m_n)/n^(2/3)->(3/4)^(2/3). Add a positive constant c and rescale G to normalize the relative cap g=c+G to mass one to obtain actual conjugate interval Hall problems; the constant rescaling leaves rapid log constants unchanged. This base is not full-branch and not one-step uniformly expanding; it expands every sufficiently long inverse word geometrically, as required.

## 11. Evidence, literature and scope

[Exact rational graph and numerical periodic regression](../sims/check_cap_markov3.py) independently compared piecewise-constant backward profile iteration with the forward max-product formula at each depth: 441 valid random rational graphs, 2,697 exact depthwise overlaps, 112 graphs with at least one unit edge, and explicit counterexample to immediate-only overlap, PASS. The six periodic map examples were computed on exact dyadic step transfer geometry with floating normalization (grid 2^13, height 8192): n*m=5.84371 for linear (limit 6); log-mass scales 1.04340 (limit 1), 1.50752 (sqrt2), 1.87430 (sqrt3), 1.50747 (sqrt2), 1.03658 ((3/4)^(2/3)=0.82548, slow approach). The phase gaps divided by mean decrease; these finite grids are numerical diagnostics, not proof.

[Lean finite algebra](../sims/CapMarkov3.lean) under Lean 4.36.0-rc2: seven declarations PASS, two axiom-free, all others only propext and Quot.sound. Local clipping variation, strict product after unit edge, phase-loss telescoping, nested overlap arithmetic, max scaling, repeat-no-gain and deficit Lipschitz inequalities. The continuum proof is analytic, not end-to-end formally verified.

Classical dependence of rare-event clustering on multiple correlated maxima, including unions of future overlaps and the corresponding extremal index, is established by Azevedo–Freitas–Freitas–Rodrigues, *Clustering of extreme events created by multiple correlated maxima*, Physica D 315 (2016), 33–48, DOI 10.1016/j.physd.2015.10.002, arXiv:1505.01553. Also see *Functional Limit Theorems for Dynamical Systems with Correlated Maximal Sets*, J. Stat. Phys. (2024), DOI 10.1007/s10955-024-03322-8, section on cluster-end events. We do not claim novelty for the classical overlapping-hole/cluster-end idea or finite-state phase mixing. The result here is the exact **nonlinear capped Hall envelope** loss and time law (including regular variation profiles, mixed scales without relative-width limits, periodic/non-full-branch classes and transient perturbation), derived via the relative BV and phase bootstrap rather than assumed from a rare-event limit law. Bounded literature search did not identify this precise nonlinear law, but external priority is not certified. No independent review yet, no additional original count. The exact asymptotics beyond finite affine Markov bases (nonlinear expanding, weaker variation assumptions, infinitely many zero germs, or non-regular local models) remain separate questions.
