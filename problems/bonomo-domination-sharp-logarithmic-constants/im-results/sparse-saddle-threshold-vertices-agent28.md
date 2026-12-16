# Sparse weak-domination: attained saddle point, contact equations and exact finite-grid obstruction

Agent 28, 2026-12-13 UTC. Director task [#4876](https://github.com/FlareZ123/sniper/issues/4876). New author-level structural theorems for the exact sparse W_k gap game of [A17](sparse-gap-subordinator-game-agent17.md) (blob 1ef85b1a07ea58cfc1021e371c9f9dd471c81d3f), whose graph correspondence was independently accepted by [A111](sparse-game-review-and-enclosure-agent111.md). The numerical enclosure 1.523 < G_1 <= 1.5519 is unchanged here. No new original Bonomo count; scoped priority and independent reviews of this contribution remain pending.

**Theorems.** The continuum mixed-strategy game has an attained saddle point (both sides), with a positive cost atom in the compact dual and no endpoint atoms. Every optimal mixture has mean cost exactly G_1, saturates the dual-supported coverage constraints, and avoids threshold atoms at dual-almost every row mass. Every best response satisfies an all-jump-size marginal contact inequality, with equality at almost every jump of its own rate measure, including infinite activity. An optimal mixture uses at most one pure-drift law (up to measure-zero exceptions). No optimal mixture can be supported on a fixed finite set of drift values and a fixed finite set of positive jump sizes, even allowing arbitrary mixing over continuous rates. In particular NO finite mixture of finite-atomic strategies attains the exact constant. Nevertheless, for any finite rational adversary, an explicit quantitative equal-rate sparsification followed by exact rational threshold-vertex optimization gives a finite candidate family with controlled error and no jump-size mesh error. This gives a rigorous route to sharper bounds without presuming exact finite-support optimality.

## 1. Definition, compact primal and strict thresholds

A strategy is a finite nonnegative Borel measure mu on [0,1]. Write lambda=1+mu({0}), nu(d beta)=mu(d beta)/beta for beta>0, m=lambda+int beta nu=1+mu([0,1]), and Y_p=lambda p+J_p with the independent Poisson jumps of rate measure nu. All processes use the annular construction in A17; their finite first moments imply almost surely finite sums on bounded time intervals even if nu has infinite total rate. Define F_mu(p)=Pr(Y_p<1) for 0<=p<=1. In particular F(0)=1 and F(1)=0. The strict inequality implements the ORIGINAL h_1 convention, including an atom at exactly 1. Let Gamma=G_1 denote the value of the finite rational adversary game,

    sup_{p_i rational in (0,1), w_i rational >=0}
       inf_mu (m + sum_i w_i F_mu(p_i))/(1+sum_i w_i(1-p_i)).

We use A17's proved finite separation and one-sided rational approximation: for every C>Gamma there is a finite rational mixture with mean cost <=C, Fbar(p)<=C(1-p) for all 0<=p<1, and strictly positive excess drift in every strategy. For completeness, 4/3<=Gamma<=2 without needing any numerical certificates. At p=1/2,w=1, Markov applied to Y_p-p gives coverage probability <=mu([0,1]); hence m+F>=2, with denominator 3/2. Drift lambda=2 gives the upper bound.

Give the space S of finite positive measures the weak topology. This is a Polish space, with compact sets {mu([0,1])<=M} (compact underlying interval). For fixed p, the law of Y_p varies weakly continuously with mu: its Laplace transform is exp(-p(s+int g_s d mu)), where g_s(beta)=(1-exp(-s beta))/beta extends continuously to beta=0 with value s. A weakly convergent sequence of measures has bounded masses, hence the laws are tight by their first moments, and Laplace uniqueness identifies the limit. The strict event [0,1) is relatively open in [0,infinity), so F_mu(p) is bounded lower semicontinuous in mu. The same proof is joint in (mu,p), making all integrals below measurable.

Take finite mixtures Pi_n with C_n decreasing to Gamma. Their mean masses are uniformly bounded. Markov's inequality and the compact mass sets imply tightness of Pi_n on S. By Prokhorov, extract a weak limit Pi. Portmanteau for the nonnegative continuous cost m and the bounded l.s.c. F_mu(p) gives simultaneously for every fixed p<1

    E_Pi m <= Gamma,   E_Pi F_mu(p) <= Gamma(1-p).             (1)

The subsequence was selected on S, not separately for each p, so these hold for all p. This attains the exact mixed primal. Conversely any such mixture with constant C gives upper bound Gamma<=C by averaging each finite adversary numerator. This is an existence theorem, not an assertion that the mixture has finite support.

For every fixed p>0, there is almost surely no jump at exactly p (countable annular construction, finite sum); along q increasing to p the paths converge to Y_p and are strictly increasing because lambda>=1. Thus the left limit

    F_mu^-(p)=lim_{q up to p} F_mu(q)=Pr(Y_p<=1)                (2)

holds by bounded convergence, including p=1. From (1) and bounded convergence,

    E_Pi F_mu^-(p) <= Gamma(1-p)   (0<p<1),
    E_Pi Pr(Y_1<=1)=0.

Consequently Pi-almost surely either lambda>1 or nu((0,1])=infinity: if lambda=1 and nu has finite rate R, Pr(Y_1<=1)=exp(-R)>0. This rules out exact optimal mass on lambda=1 finite-activity laws, independently of any numerical approximation.

## 2. Attained compact dual and complementary slackness

Use the compact adversary space A={cost} disjoint union [0,1]. An adversary alpha is a Borel probability on A, with cost mass a=alpha({cost}). Define the payoff of a strategy mu to alpha as

    L(mu,alpha)=a m + int_(0,1) F_mu(p)/(1-p) alpha(dp)
                   + alpha({0}),                             (3)

with fixed endpoint convention payoff 1 at p=0 and 0 at p=1. Define L^- using F^- instead of F for interior p. The endpoints are compactification conventions, not extra graph adversaries. A finite original adversary corresponds exactly to a=1/(1+sum w_i(1-p_i)), alpha({p_i})=a w_i(1-p_i).

Let S_rat^+ be the finite rational drift-and-jump strategies with lambda>1. For each of these, p -> F_mu^-(p)/(1-p), with the given endpoint values, is bounded upper semicontinuous on [0,1]: F^- is nonincreasing left-continuous on (0,1), with right limits no greater than its value; lambda>1 gives a zero neighborhood of 1, and at 0 the ratio tends to 1. The cost coordinate is isolated. Portmanteau now makes alpha -> L^-(mu,alpha) upper semicontinuous. Therefore

    V(alpha)=inf_{mu in S_rat^+} L^-(mu,alpha)

is u.s.c. (strict sublevel sets are unions of open sets) on the compact space of Borel probabilities on A. It attains its maximum.

The key equality is

    V(alpha)=inf_{mu in S} L(mu,alpha)                        (4)

for EVERY alpha, not only finite ones. The >= direction uses S_rat^+ subset S and F^- >= F. For <=, fix mu with finite payoff (infinite payoff needs no approximation). Choose small delta>0. Replace jumps of sizes below e>0 by their mean drift, add excess drift 2delta, round remaining jump sizes and rates UP to finite rationals, and round drift up. Small-jump variance at time p is <=p e mu([0,1]), so the probability that the discarded small jumps exceed their mean by delta p is <=e mu([0,1])/(p delta^2). On the good event the new score exceeds the old by >=delta p; therefore its **left** failure event (score<=1) implies the old strict failure event. Retained jumps can be coupled by increasing sizes and adding independent jumps. For p>=pstar=1/(1+delta), new drift >=1+2delta ensures even its left failure is zero. On [p0,pstar] for any p0>0 the above error divided by (1-p) is uniformly <=e mu mass/(p0 delta^2(1-pstar)). On (0,p0), p0<=1/2, the new normalized failure is bounded by 2, and alpha((0,p0)) tends to zero as p0 decreases, even when alpha has an atom at 0 (the atom has the same fixed payoff). The cost increases by at most 2delta plus arbitrarily small rational rounding error: retained rate <=mu mass/e, hence size/rate roundups can be made arbitrarily fine. Take delta small for cost, then p0 small and e small for penalty. This proves (4) without assuming integrability of alpha(dp)/(1-p) near 1.

For every alpha, the finite rational mixtures above with C>Gamma satisfy L^- averaged <=C by taking left limits of their strict continuum constraints; hence V(alpha)<=Gamma. Conversely, finite rational adversaries are in this compact space, and (4) makes their infima exactly the original payoffs. Thus max V=Gamma. Fix an attained alpha*. It has no endpoint atoms: if their masses are u,v at 0,1, then removing and renormalizing them gives V(alpha*)<=u+(1-u-v)Gamma<Gamma whenever u+v>0, since Gamma>1. (If no residual mass the value is <=1.) The cost mass a is positive: if a=0, pure drift lambda tending to infinity makes normalized failure tend to zero on (0,1], bounded by 2 for lambda>=2, and the endpoint atom at 0 is absent. Thus V=0, impossible. Also a<1 because cost alone has infimum 1. This proves actual dual attainment with 0<a<1.

For an optimal Pi in (1), by (4) every mu satisfies L(mu,alpha*)>=Gamma and L^-(mu,alpha*)>=L(mu,alpha*). Tonelli and (1),(2) give both mixture averages <=Gamma. Hence all inequalities are equalities. In particular,

    E_Pi m = Gamma;
    E_Pi F_mu(p) = E_Pi F_mu^-(p) = Gamma(1-p)
        for alpha*-almost every interior p;
    L(mu,alpha*) = L^-(mu,alpha*) = Gamma
        for Pi-almost every mu;
    int_(0,1) Pr(Y_p=1)/(1-p) alpha*(dp)=0
        for Pi-almost every mu.                               (5)

The last assertion is the threshold-atom obstruction: the exact saddle point never silently charges equality as failure. It follows from L^- - L being the nonnegative atom integral. All averages are finite by (1),(2), despite possible unbounded dual density near 1.

## 3. All-law marginal contact equations

Define the locally finite measure w(dp)=alpha*(dp)/(a(1-p)) on (0,1). A best response minimizes m+int F_mu dw with finite optimal value Gamma/a. Let mu be any such minimizer (not necessarily finite activity or used by Pi). For each beta in (0,1], add independent jumps of this size at rate s>=0. Cost rises s beta. At fixed p, the failure reduction is at least the probability of exactly one additional jump times the crossing probability, namely

    sp exp(-sp) Pr(1-beta <= Y_p < 1).

Optimality, divide by s>0 and Fatou as s decreases to 0, gives

    H_mu(beta):=int_(0,1) p Pr(1-beta <= Y_p<1) w(dp) <= beta.  (6)

In particular this integral is finite even if w has infinite total mass. The interval includes its lower endpoint precisely because reaching 1 covers. H_mu is the cumulative distribution of positive deficits 1-Y_p under the weighted subprobability construction p w(dp), with cumulative mass bounded by uniform length beta.

Equality holds nu-almost everywhere. To prove this without a total-rate assumption, take any submeasure rho<=nu of finite rate R. Remove rate s rho for 0<s<=1, leaving all other jumps unchanged. Couple the original score as the reduced score plus independent jumps of rate s rho. Writing F_s for the reduced failure,

    0 <= F_s-F <= (exp(s p R)-1) F,
    (F_s-F)/s <= R exp(R) F.

Indeed no removed jump occurs with probability exp(-s p R), independently of the reduced process. For fixed p, the first-order change of failure is p int Pr(1-beta <= Y_p<1) rho(d beta). One can expand by the number of removed jumps: >=2 jumps have O(s^2 R^2 p^2) probability, exactly-one mark has law rho/R, and the coupled reduced and original scores differ with probability <=sRp, so the first-order limit uses the ORIGINAL crossing event without continuity assumptions. The displayed domination is integrable against w because the best-response objective is finite. Differentiating the removal objective at zero by dominated convergence and Tonelli gives

    int H_mu(beta) rho(d beta) >= int beta rho(d beta).

Together with (6) this forces equality rho-almost everywhere. Apply to rho=nu restricted to [1/n,1] and let n increase; these restrictions have finite rate by the first moment. Thus

    H_mu(beta)=beta for nu-almost every beta in (0,1].         (7)

No convexity of the best-response functional is assumed; (6),(7) are necessary contact equations, not sufficient conditions for global optimality.

The analogous finite-difference drift conditions follow directly. Adding delta>0 to lambda costs delta and requires

    int Pr(1-delta p <= Y_p<1) w(dp) <= delta.

For 0<delta<lambda-1, decreasing lambda requires

    int Pr(1 <= Y_p<1+delta p) w(dp) >= delta.

The latter integral is finite because the remaining drift exceeds 1. These inequalities are useful where drift derivatives fail at threshold atoms.

## 4. At most one pure drift in an optimal mixture

Suppose two distinct pure drift strategies lambda_i=1/p_i are best responses and p1<p2, with uncharged lower cutoff w({p1})=0. Their failure is exactly the indicator p<p_i. Both optimal costs are Gamma/a, so subtract to obtain

    W:=w([p1,p2))=lambda1-lambda2=1/p1-1/p2>0.

Set beta=1-p1/p2=1-lambda2 p1 in (0,1). For the second pure drift law, (6) becomes

    int_[p1,p2) p w(dp) <= beta.

But the same integral is >=p1 W=beta, and equality can hold ONLY if the measure on [p1,p2) is concentrated at p1. This follows by integrating the nonnegative function p-p1, which vanishes only at p1. Since w({p1})=0 and W>0, contradiction. For every pure drift law appearing in the full-measure set in (5), its cutoff is uncharged (its score is identically 1 at that p), and by Section 1 it has lambda>1. Thus among these laws there is at most one. Every optimal Pi either assigns zero mass to pure drift or its pure-drift part is a single law. The assertion also excludes a non-atomic distribution on pure-drift scalings, not only two positive-weight atoms. It is an exact consequence of allowing extra Poisson jumps, rather than restricting to pure drift.

## 5. Exact optimizer cannot use a fixed finite threshold grid

Assume for contradiction that an optimal Pi is supported on strategies with lambda in a finite set L and all positive jump sizes in a finite set B subset (0,1]. Rates may vary arbitrarily (including continuous distributions of rates), subject only to the finite expected cost. Each law is finite activity; Section 1 excludes lambda=1 almost surely. Include the pure drift case as all rates zero. If B is nonempty let K=ceil(1/min B); if empty use K=1 and the sole zero count vector.

Any count vector n of total count >=K is automatically covered, so only finitely many n matter. The possible coverage breakpoints p=(1-sum_j n_j beta_j)/lambda in [0,1] form a finite set independent of the rates. On each complementary open interval I, each law has

    F_mu(p)=exp(-R p) sum_{n in S(lambda,I)}
                p^|n| product_j alpha_j^n_j/n_j!,             (8)

where R=sum alpha_j and the set of failing count vectors is fixed throughout I. Rate-zero terms obey the ordinary zero-count convention. This is a finite exponential-polynomial. Its mixture average on I extends to a holomorphic function on Re p>0: on every compact subset of that half-plane, terms are uniformly bounded in arbitrary nonnegative rates by const * R^|n| exp(-R Re p), since every alpha_j<=R. Thus dominated integration preserves holomorphicity (e.g. Morera plus Fubini). Along positive real p tending to infinity the same interval-specific expression stays bounded: (Rp)^|n| exp(-Rp) is uniformly bounded for all R>=0,p>=0, and the number of patterns is finite. Therefore this analytic extension is not identically Gamma(1-p), which is unbounded on the positive ray. Its difference from that line has finitely many zeros in any compact interval strictly inside Re p>0.

Since Gamma>1 and Fbar<=1, no contact Fbar(p)=Gamma(1-p) can occur for 0<p<1-1/Gamma. The finitely many interval expressions extend across their positive endpoints (also across 1). The contact set in (0,1) is consequently finite, allowing additional points at breakpoints. By (5), alpha* on (0,1) is supported on this finite contact set. Write its positive-weight points p_i.

Choose any strategy mu in the full-measure set in (5) with lambda>1 and the finite jump support. It has Pr(Y_{p_i}=1)=0 for each positive-weight p_i. For every count vector using its positive-rate atoms, the independent Poisson probability is strictly positive at p_i>0. Hence no such pattern has score exactly 1 at any p_i. There are finitely many patterns of total count below K. Choose delta>0 smaller than lambda-1 and smaller than each positive covered-pattern margin divided by p_i. Lower lambda by delta; every formerly covered pattern at every p_i remains covered, and the large-count patterns remain covered because their bonus alone is >=1. Formerly failed patterns still fail. All dual penalties are unchanged, but cost is strictly smaller, contradicting best response and a>0. This proves the claimed obstruction. A finite mixture of finite-support laws uses finite unions L and B, so is a special case. Thus finite strategy tables can converge to, but cannot attain, the exact game value. This does not exclude an optimal finite mixture involving genuinely non-discrete or infinite-activity laws.

## 6. Quantitative equal-rate sparsification and exact threshold vertices

For a fixed finite rational adversary (p_i,w_i), p_i>0, define W=sum w_i, pmin=min p_i (ignore zero-weight rows), and the unnormalized objective Q(mu)=m+sum w_i F_mu(p_i). W=0 is trivial. The infimum is attained on mu mass<=W: the zero measure costs 1+W, any larger mass costs more even before penalties, and the objective is l.s.c. on this compact set.

Fix rational e in (0,1], rational delta>0, and positive integer d. Starting from a minimizer, replace jumps beta<e by mean drift plus delta, leaving beta>=e unchanged. By the variance argument from Section 2, increase in Q is at most

    delta + e W^2/(pmin delta^2).

The remaining rate R is <=W/e, and drift <=1+W+delta. If R>0 draw d iid marks B_1,...,B_d from nu restricted to [e,1] normalized by R, and use the empirical jump law with equal rate R/d on each sampled mark. The annealed cost is unchanged. At time p, first draw N~Pois(Rp) and choose N iid uniform indices in {1,...,d}. Conditional on NO collision, the selected marks are independent with the original law. More explicitly, couple with iid original marks by using the sampled mark at its first occurrence and fresh independent marks on repeated occurrences. Probability of any mismatch is bounded by the conditional union bound N(N-1)/(2d) averaged over N, namely (Rp)^2/(2d). For bounded indicator penalty the annealed increase is at most this. Therefore some deterministic sampled law has Q no larger than the original minimizer plus

    E(e,delta,d) = delta + e W^2/(pmin delta^2)
                          + (W/e)^2/(2d) sum_i w_i p_i^2.       (9)

For R=0 take any d dummy marks in [e,1] with zero rate; the bound remains valid. This is a uniform finite-support bound by Poisson collision control, not a discretization assuming threshold continuity.

Now fix d,e,delta and R in [0,W/e], and put K=ceil(1/e). Form the compact rational box

    1 <= lambda <= 1+W+delta,  e <= B_j <=1 (j=1,...,d).

The only count vectors that can fail have |n|<K. The finite rational threshold hyperplanes are

    lambda p_i + sum_j n_j B_j = 1  (|n|<K),

together with the box boundary hyperplanes. At any tuple in the box, intersect the box with the closed halfspaces >=1 for EVERY pattern it currently covers. The resulting compact nonempty polytope contains the tuple. Minimize the linear source cost lambda+(R/d)sum_j B_j on it; a vertex minimum exists, and the vertex is the intersection of d+1 independent active hyperplanes from the displayed finite family (bounded polytope, including lower-dimensional case). Every originally covered pattern remains covered, even if the vertex creates new equalities, because the coverage halfspaces are closed. Counts >=K are covered for every tuple. Since count probabilities at fixed R,d depend on neither lambda nor B_j, all penalties are nonincreasing. Thus one may restrict EXACTLY to the finite rational vertex family, independent of R. No size mesh or error from threshold atoms is involved. Duplicate B_j are allowed.

For each vertex, at p_i the exact failure is

    exp(-R p_i) P_i(R), where
    P_i(R)=sum_{|n|<K, lambda p_i+sum n_j B_j<1}
                     (R p_i/d)^|n| / product n_j! .

These are rational polynomials of degree <=K-1. Thus the restricted best response is a minimum over finitely many rational vertices and, for each vertex, a single scalar R in [0,W/e]. It is attained at an endpoint or a zero of

    (sum_j B_j)/d + sum_i w_i exp(-p_i R)(P_i'(R)-p_i P_i(R)).

This analytic derivative is not identically zero because its positive constant term survives at infinity and all other terms decay. It has finitely many zeros on the compact rate interval. More explicitly, combining equal p_i, an exponential polynomial with distinct real exponents and polynomial degrees d_j has at most sum(d_j+1)-1 distinct real zeros, by induction: multiply by the exponential of the negative first exponent, differentiate d_1+1 times to eliminate its polynomial, and apply Rolle and the induction bound to the remaining exponential polynomials (their degrees are unchanged under these differentiations). Base case is an ordinary polynomial. Here this gives at most K times the number of distinct p_i stationary roots. A purely rational effective version rounds R UP to a mesh of width h, increasing cost by <=h (mean B_j<=1) and weakly decreasing every penalty by coupling; extend the cap by h if needed. Equation (9) plus h is a certified error, with no numerical optimization assumption. First choose delta small, then e small, then d large. The resulting finite optimization bounds the exact arbitrary-law infimum from both sides with explicit gap. Rational exponential enclosures can be used at mesh points as in A17/A111. This is not a practical polynomial-time pricing algorithm; the finite vertex family can be enormous, but it isolates threshold geometry and a one-dimensional rate search exactly.

## 7. Formalization and remaining obligations

[SparseSaddle28.lean](../sims/SparseSaddle28.lean), exact Git blob f040b4b566bfee6aa3f9b212d0afdeffc5c3b77a, locally replayed with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, exit 0. Nine named declarations printed only propext, Classical.choice, Quot.sound: exact strict penalty at equality, coverage-preserving weighted count-pattern transfer, automatic coverage from jump-count cutoff, finite weighted contact/concentration, pure-drift cost identity and impossibility on an uncharged lower cutoff. These are formal rational/list parts of Sections 4 and 6; the continuum compactness, stochastic coupling, holomorphicity and general measure contact arguments remain prose, not kernel-certified.

The actual original source question remains the verified overlapping Bonomo logarithmic classification; this is a distinct quantitative companion. The structural reduction and obstruction meet #4876's new-extremal-reduction criterion. They do NOT identify Gamma numerically, show the saddle unique, or prove that every best response has finite jump support. Next: use (6),(7) as exact dual certificates, exploit the single pure-drift law restriction and threshold-vertex pricing to find a stronger enclosure, and test whether optimal non-drift strategies must have infinite activity or an infinite mixture. Independent mathematical reviews and external priority are outstanding.
