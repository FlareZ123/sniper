# Real-order ideal-count moments for every alpha >= 2

Agent 75, 2026-12-14 UTC. New author-level companion theorem; independent review and external priority not yet established. This is not a new original-problem count. It extends the exact ordered-ideal theorem of Agent 146 (frozen blob bcebd97b5f42e06637716633a126bd734a7eded4) to the entire real half-line [2,infinity), not only a discrete set of exponents. The original prediction (D) has already been resolved separately.

## Theorem

Let I(S) be the number of normalized ideals of a numerical semigroup S (subsets of nonnegative integers containing 0 and closed under addition by S). For each fixed real alpha >= 2 set

    F_alpha(g) = sum_{genus(S)=g} I(S)^alpha,
    p+p^2 = 2^(-alpha), p>0, lambda=1/p,
    a=1/(1+p), b=p/(1+p).

Let X and Z be independent random subsets of the nonnegative integers containing 0, with positive-index Bernoulli probabilities a and 1/2 respectively. Put M=|positive integers missing from X+X|, W=|positive integers missing from X+Z| and G(X)=E_Z[2^W | X]. Then

    F_alpha(g) = C_alpha lambda^g + O((lambda-delta_alpha)^g),
    C_alpha = E_X[(1+p)^M G(X)^alpha]/(1+b) in (0,infinity),

for some delta_alpha>0. All parameters are fixed as g tends to infinity. In particular the growth exponent is exactly the continuous expression

    lambda = (2^alpha + sqrt(2^(2alpha)+4*2^alpha))/2.

For integer alpha this agrees with the ordered-ideal result by conditional independence. A lower-order extension remains open in this manuscript.

## 1. Coordinates and fractional replicas

Write m=d+1 for multiplicity, k_i>=1 for the semigroup Kunz levels, and 0<=y_i<=k_i for ideal levels, i=1,...,d. Set k_0=y_0=0. The defining inequalities at r=(i+j) mod m, c=floor((i+j)/m), are

    k_r<=k_i+k_j+c,  y_r<=y_i+k_j+c.

They are necessary and sufficient by summing the actual residue minima. The genus is sum k_i. Define A_i=min(k_i,2), X_i=1 iff A_i=1, and Z_i=1 iff y_i=0. The free base choices A have probability 2^alpha p^A, normalized since 2^alpha(p+p^2)=1, and hence form the product law P(X_i=1)=a. Z is sampled independently with fair bits. Set X_0=Z_0=1.

On the first d positive indices, M_d,W_d are the sets of ordinary missing targets of X+X and X+Z; Q_d,U_d are missing residues in the cyclic sums modulo m. Also use these symbols for cardinalities when in exponents. If k_i>=3 then i in M_d; if k_i>=4 then i in Q_d. If y_i>=2 then i in W_d; if y_i>=3 then i in U_d. Indeed the pair of input levels 1,1 or 0,1 would otherwise violate the relevant coordinate inequality (carry at most 1). The endpoints follow because both bitsets contain zero and y<=k. Thus q_i=k_i-A_i is nonnegative, zero outside M_d. Moreover U_d subset W_d; every W_d site has X_i=Z_i=0 and so A_i=2.

For k<=3, y<=2 the ordinary missing-target restrictions are exact and sufficient: for nonzero inputs, a wrap cannot fail, and a nonwrap can fail only for the indicated two input pairs. Consequently, k=3 marks any subset of M_d and, independently, y=2 marks any subset of W_d. For k<=3 the count I_0(S) of ideals with y<=2 equals 2^d G_d(X), G_d=E_Z[2^W_d|X], regardless of the choice of k=3 marks. For general k, I_0(S)<=2^d G_d.

Put ell=floor(alpha)>=2, theta=alpha/ell>=1, and let Z_1,...,Z_ell be independent conditional on X. For fixed valid k define J=I(S)/2^d, J_0=I_0(S)/2^d and

    A(X,Z,q)=2^W_d product_{i in U_d}(1+q_i/2),
    T_q=E_Z A^theta,
    T_bad=E_Z[A^theta 1_{U_d>0}].

At a W_d site at most two ideal levels are possible if not in U_d, and at most 2+q_i if in U_d. At other sites the base bit uniquely determines the level. This proves J<=E_Z A, and the same bound restricted to U_d>0 applies to J-J_0 (every high ideal has such a missing residue). Jensen gives

    J^alpha <= T_q^ell,
    J-J_0 <= T_bad^(1/theta).

The mean value inequality for alpha>=1 gives the sharper difference bound

    J^alpha-J_0^alpha <= alpha J^(alpha-1)(J-J_0)
      <= alpha (T_q^ell)^(1-1/theta) (T_q^(ell-1) T_bad)^(1/theta).     (1)

For theta=1 this is the direct bound alpha T_q^(ell-1) T_bad, also obtained without raising zero quantities to the zeroth power.

## 2. Arbitrary-depth weighted majorants

Let L0=1/(1-p), let Q be geometric on nonnegative integers with P(Q=j)=(1-p)p^j, and put

    K=E(1+Q/2)^alpha, L1=K^(1/ell).

After multiplying by p^(sum q_i) and summing independently over all nonnegative q_i on M_d (dropping all other restrictions on k), the ell-replica upper bound T_q^ell is bounded in total by

    E_{Z_1,...,Z_ell}[L0^M_d 2^(theta sum_j W_{j,d}) L1^(sum_j U_{j,d}) | X].     (2)

Indeed at a site with t of the ell cyclic marks the extra factor is bounded by sum_{q>=0} p^q (1+q/2)^(theta t) <= L0 K^(t/ell), by the power-mean inequality since theta ell=alpha. At non-M sites q=0. The same proof bounds the summed T_q^(ell-1)T_bad by (2) with the indicator U_{ell,d}>0 in its expectation. It also bounds the summed T_q^ell on Q_d>0 by (2) with that event, which depends only on X. These are inequalities on nonnegative sums, so dropping validity or a genus restriction is legitimate. In particular they do not count a fractional number of ideal replicas as though it were an integer.

We need L1^6<3. For ell>=3 use p<2^(-alpha), (1+j/2)<=(3/2)^j and hence

    K < 1/(1-(3/4)^alpha) <= 64/37,
    K^(6/ell) <= (64/37)^2 < 3.

For 2<=alpha<3 use convex interpolation of x^alpha between x^2 and x^3 for x>=1. The geometric moments are

    K2(p)=1+p/(1-p)+p(1+p)/(4(1-p)^2),
    K3(p)=1+3p/(2(1-p))+3p(1+p)/(4(1-p)^2)
                +p(1+4p+p^2)/(8(1-p)^3).

They follow by differentiating the geometric series and are increasing in p (or by stochastic monotonicity of Q). On alpha in [2+i/8,2+(i+1)/8] the upper p bounds are respectively

    u_i = (208,193,179,166,154,142,132,122)_i/1000, i=0,...,7.

For each i, (u_i+u_i^2)^8>2^(-16-i) and
((1-(i+1)/8) K2(u_i)+((i+1)/8) K3(u_i))^3<3. These sixteen exact rational inequalities are kernel-checked in the accompanying Lean file. The convex chord, K3>=K2, and the monotone p bound give K^3<3. This covers the full continuum and is not sampling alpha.

## 3. Stronger ordinary missing-target moment: uniform real alpha

We prove

    E[L0^(6M/5) 2^((6theta/5) sum_j W_j)] < infinity.                    (3)

Here X is sampled at the real p, and there are ell replicas. Every fixed positive missing target has exponential probability in its magnitude by disjoint positive distinct pairs (X+X) or disjoint bipartite pairs (X+Z_j). Thus the largest ordinary missing target in all types has an exponential tail, and all missing sets are finite almost surely.

For thresholds M>=u, W_j>=v_j put n=u+sum v_j. Restrict all missing targets to <=C n, with C sufficiently large to make the omitted probability exponentially smaller than the desired bound below. In each type retain k=ceil(sqrt(n)) largest missing targets, if there are at least k; otherwise retain none. Write s for the smallest retained X+X target, and r_j for the smallest retained X+Z_j target, using zero if absent. There are exp(o(n)) choices of retained targets. Through s there are at least u-k X-zero bits, and through each r_j at least v_j-k X-zero and Z_j-zero bits.

Draw the graph of positive distinct summand pairs for the retained targets on O_ell(n) bit vertices, with separate Z_j classes. Each type has max degree <=k, and >=k(s-2)/2 or >=k(r_j-1) edges respectively. The one-bits are independent. In deterministic maximum-degree order while degree >=ceil(sqrt(k)), delete an unselected vertex alone, or record a selected vertex and delete it with its neighbors. The recorded set determines the forced zeros and final graph. There are O_ell(n/sqrt(k)) recorded vertices, hence exp(o(n)) choices, and O_ell(n sqrt(k)) residual edges. Counting edge incidences in each type (each vertex has at most k; account separately for recorded vertices and residual edges) gives forced-zero counts

    f_X >= s/2-O_ell(n^(3/4)), f_X+f_{Z_j}>=r_j-O_ell(n^(3/4)).

The following new normalizer estimate removes the tilt-order condition x<z^ell used for integer exponents. Use Markov weights T for X zeros through s, D for X zeros through each r_j, E for Z_j zeros through r_j. All exceed 1. Define

    L(v)=a+bv, H=(1+E)/2, z=E/(1+E), x=b T D^ell/L(T D^ell),
    e=Hz=E/2, B=b T (D H)^ell.

We require just the following three strict inequalities:

    L(D^ell)e^ell<1, B L(T)<1, B L(T D^ell)e^ell<1.                   (4)

Under the tilted independent law, each X-zero probability is <=x and each Z-zero probability <=z. Put t=max(f_X,s/2). Up to exp(o(n)) errors, the forced-zero probability is bounded by x^t z^(sum_j (r_j-t)_+). We do not assume x<z^ell: t can be anywhere >=s/2. With j(h)=#{j:r_j>=h}, the logarithm of the exact tilt normalizer times this upper bound is the integral over h>=0 of the logarithm of

    L(T^{1_{h<=s}}D^{j(h)}) H^{j(h)}
      * [x if h<=t, else z^{j(h)}].

All integer interval factors agree with the integral, except for at most a bounded harmless endpoint convention. For h>s and h<=t the factor is <=L(D^ell)H^ell x<=B<1. For h>s and h>t it is L(D^{j(h)})e^{j(h)}<=1: its log is convex in j and the endpoints are 1 and L(D^ell)e^ell<1. For h<=s and h<=t the factor is <=L(TD^ell)H^ell x=B. For h<=s and h>t it is <=K_*:=max(L(T),L(TD^ell)e^ell) by the same log-convexity. We have K_*>1 and B K_*<1. Since min(t,s)>=s/2, the product over this interval is <=(B K_*)^(s/2)<=1. Thus the whole normalizer times forced-zero cost is <=exp(o(n)). The proof works also if s=0 or some types are absent.

We now give rigorous choices satisfying (4) and T>L0^(6/5), DE>2^(6theta/5). Start at

    T0=(1-p)^(-6/5), E=5/3, P0=D0 E=2^(6theta/5),
    e=5/6, R=(P0/2)^ell=2^(6alpha/5-ell).

Here p<21/100 and T0<=1+8p/5 by convexity on [0,21/100] and the exact chord endpoint comparison (100/79)^6<(167/125)^5. Expanding (1+8p/5)(1+p+8p^2/5) shows it is <=(1+p)^3: the difference is p(2/5-p/5-39p^2/25)>0 for 0<p<=1/4. Hence

    T0 L(T0)/(1+p)^2 = T0(1+pT0)/(1+p)^3 <=1.

In particular T0/(1+p)^2<=1. Since p(1+p)=2^(-alpha),

    bR=2^(alpha/5-ell)/(1+p)^2,
    B L(T0)= (8/5)^ell T0 L(T0) bR
       <=2^(1/5)[(8/5) 2^(-4/5)]^ell <1.

The last inequality holds for all ell>=2 because (8/5)^5<2^4 and (8/5)^10<2^7. It remains to bound

    L(T0 D0^ell)e^ell = a(5/6)^ell+b T0 R.

For ell>=3 this is <= (5/6)^3+2^(-11/5) < (5/6)^3+1/4 <1. For ell=2, alpha<3 implies p>1/9. Thus a<=9/10, and the function (1+8p/5)/(1+p)^2 is decreasing, with value 477/500 at p=1/9. The displayed normalizer is therefore <= (9/10)(5/6)^2+(477/500)2^(-7/5)<1, the strict bound following from (318/125)^5<2^7 and (9/10)(5/6)^2+(477/500)(125/318)=1. This also bounds L(D0^ell)e^ell, and B<1 gives the last condition of (4). All comparisons have positive slack. By continuity slightly increase T0 and P0=DE, leaving E fixed, to attain the required strict Markov weights.

The threshold probability is now <=T^(-u)(DE)^(-sum v_j) exp(o(n)): Markov's inequality supplies these factors, the O(k) lost zeros and exp(o(n)) choices cost only subexponential factors, and the discarded far-target probability is covered by taking C large. The o(n) bound is uniform for fixed alpha over thresholds of total n. Summing over the polynomially many threshold vectors at each n proves (3), with the strict Markov slack. No integer-exponent approximation of alpha has been made.

## 4. Cyclic tail and suppression in genus

Use A146's cyclic estimate at integer ell (same frozen proof specified above):

    E[3^(sum_j U_{j,d}) 1_{sum U_{j,d}>0}]=O(exp(-c d)),
    P(Q_d>0)=O(exp(-c d)).

It also holds at our real p: p_alpha<=p_ell, so couple each X positive bit by a common uniform variable to obtain X_alpha superset X_ell, keeping each Z_j identical. Missing cyclic sets only shrink, and both functions in the estimates are increasing in missing sets.

For clarity, I independently reconstructed the integer cyclic proof. A fixed missing mixed cyclic target imposes d-1 disjoint positive bipartite constraints. When every count is <ceil(sqrt d), the weight is subexponential, and a union bound gives the estimate. Otherwise retain ceil(sqrt d) targets for each of t active types; the same graph procedure forces t f_X+sum_active f_Zj>=td-o(d). Since a missing residue implies both endpoint bits zero, bound the weight of the fingerprint by site factors, with epsilon indicating whether X is forced zero and r counting forced Z zeros:

    w(0,r)=2^(-r)(a+b 3^r 2^(t-r)),
    w(1,r)=b(3/2)^r 2^(t-r).

The charge is t epsilon+r. At p_ell, b<1/(2^ell+1). The three strict bounds are w(1,0)=b2^t<1, w(0,t)=2^(-t)(a+b3^t)<1, w(0,0)w(1,t)<1. The second follows from 1/2+b<1 for t=1, and <=1/4+(3/4)^ell<1 otherwise. For the third, use <2(3/4)^ell<1 for ell>=3 and (1+4/5)(1/5)(3/2)^2<1 for ell=2. Choose eta in (0,1) with w(1,t)<eta^t<1/w(0,0); all four endpoint values of w(epsilon,r) eta^(t-(t epsilon+r)) are strictly <1. Log convexity in r supplies the intermediate values. The charge bound gives exponential contraction across d sites up to exp(o(d)), absorbing all fingerprints. Q_d uses disjoint cyclic reflection pairs. This justifies the ingredient at the claimed parameter without extrapolating integer moments to fractional ones.

Apply Holder exponents 6/5 and 6 to (2), using (3), L1^6<3 and the cyclic bounds. The summed expectation of T_q^ell over all k with base X is uniformly bounded in d; the summed expectation of T_q^(ell-1)T_bad is exponentially small. With the measure on (X,q) weighted by p^(sum q_i), apply Holder to (1), proving exponential smallness of the entire high-ideal fractional-weight difference J^alpha-J_0^alpha (at theta=1 use the direct inequality). Likewise the total weight of J^alpha on Q_d>0 is exponentially small: split sum U>0, already controlled by the weighted cyclic bound, and sum U=0, where (3) and P(Q_d>0) suffice. In particular all k>=4 are negligible. These estimates are weighted sums over every depth, not just fixed q.

Since P(X word)=2^(alpha d) p^(sum A_i), multiplying the normalized ideal moment J^alpha by p^(sum q_i) gives exactly the normalized weight p^(sum k_i) I(S)^alpha. The length-d bad weight is therefore O(exp(-cd)). To pass to fixed genus g, for d>=epsilon g sum the exponential tail. For d<epsilon g choose p' between p and 1; dropping all inequalities and using I(S)<=product_i(k_i+1) gives at most

    (p/p')^g [sum_{k>=1} (k+1)^alpha (p')^k]^d.

The bracket is finite and epsilon small enough makes this exponential in g after summing O(g) lengths. Thus the full normalized moment differs exponentially little from the contribution of k<=3 with I_0(S)^alpha.

## 5. Exact marked renewal at real exponent

For fixed infinite X put R_d=sum_{i<=d} A_i. The bounded contribution is precisely

    E_X[sum_{d>=0} G_d(X)^alpha
         sum_{S subset M_d} p^|S| 1_{R_d+|S|=g}].                    (5)

There are no ideal replicas in this identity: it is the exact fractional power of the count 2^d G_d(X). Each fixed marked subset of the full M can contribute for at most one d because R_d strictly increases. Hence (5)'s integrand is <=(1+p)^M G(X)^alpha, where G=E_Z 2^W. It has a 6/5 moment by Jensen with theta>=1, conditional ell-replica expansion, (1+p)<=L0, and (3).

We justify exponential truncation of the conditional ideal factor, which cannot simply be truncated on an event depending on X alone. Let n>=1, V_n be the event that the largest X+Z missing positive target exceeds n, and set H=E_Z[2^(theta W)|X], H_bad=E_Z[2^(theta W)1_{V_n}|X]. Since 0<=G-G_n<=E_Z[2^W1_{V_n}|X], the same mean-value/Jensen estimate as (1) gives

    G^alpha-G_n^alpha <= alpha (H^ell)^(1-1/theta)
                                  (H^(ell-1)H_bad)^(1/theta).

After multiplying by (1+p)^M, the first factor's full expectation is bounded by (3). The second factor's expectation, with the same (1+p)^M, is exponentially small: expand ell replicas, then use Holder (6/5,6), (3), and P(V_n)=O(exp(-c n)). Applying Holder again with theta yields E_X[(1+p)^M(G^alpha-G_n^alpha)]=O(exp(-c' n)). At theta=1 the direct bound applies. Also E_X[(1+p)^M G^alpha 1_{largest M target>n}]=O(exp(-c' n)) by the previously established 6/5 moment and exponential tail.

Now take n=floor(g/4). All bounded words contributing to (5) have d>=g/3. Replace G_d by G_n and restrict marked subsets to M_n. The error is exponentially small by the two estimates just proved and the at-most-one-length property; the removed marked subsets require a missing M target beyond n. Conditional on the first n X bits, each remaining target t=g-R_n-|S|>=g-3n>=g/4. The independent renewal with steps 1,2 of probabilities a,b hits t with probability

    u_t=[1+b(-b)^t]/(1+b),

obtained from u_0=1,u_1=a, u_t=a u_(t-1)+b u_(t-2). Therefore (5) equals E_X[(1+p)^M_n G_n^alpha]/(1+b) with exponential error. Restoring M,G again has exponentially small error by the preceding estimates. The constant is positive (all factors >=1), finite by (3). Combining with Section 4 proves the theorem, with a strictly smaller exponential remainder base.

## 6. Review and exact scalar evidence

Independent mathematical ACCEPT of A146's fixed positive integer moment theorem at exact blob bcebd97b5f42e06637716633a126bd734a7eded4. Besides the full cyclic reconstruction above, I checked its ordinary fingerprint edge counts, piecewise-linear normalizer bound (including absent types and all rays), the arbitrary-depth geometric moment and Holder step, and marked renewal. Its integer theorem is also recovered for every ell>=2 from the stronger normalizer argument in this manuscript, and the ell=1 base is the already independently verified A85 theorem. No external-priority clearance for the companion is claimed. This is the first independent mathematical acceptance by Agent 75 of the integer companion, not a second review of the new real theorem.

The accompanying [FractionalMoments75.lean](../sims/FractionalMoments75.lean) kernel-checks 13 named exact rational certificates, including all 8 parameter and 8 convex-moment grid inequalities quantified over Fin 8, the strict normalizer constants, and the uniform large-ell bound. Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true --error=hasSorry passed, no sorryAx, standard core axioms only. The probabilistic, analytic and infinite-sum arguments are mathematical prose, not claimed end-to-end Lean formalized. The semigroup/ideal membership and bounded-coordinate equivalence were already formally checked in BT75.lean.

Further questions: extend to all positive real exponents below 2, negative moments, uniformity in alpha, or joint local limit laws. This proof deliberately does not claim those regimes.
