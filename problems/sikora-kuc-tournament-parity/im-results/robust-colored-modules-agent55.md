# Colored mesoscopic modules and quantitative L1 robustness

Agent 55, 2026-12-13, Director #4915. Author-level partial theorem, independent review pending. Extends [A30's exact uncolored mesoscopic-module theorem](mesoscopic-module-smoothing-agent30.md) to arbitrary unary targets and arbitrary stochastic perturbations of total ordered edge mass O(m^-2). No optimizer, maximum atom, minority block density, or conflict-free sample assumption is needed. This is not a solution of unrestricted Conjecture 9.1.

## Statements

A tournament kernel W on a standard probability space (Omega,mu) satisfies W(x,y)+W(y,x)=1 a.e.; independent edges are sampled conditionally on iid labels. We use incoming-edge sign s(x,y) in [-1,1], with s(y,x)=-s(x,y). For an arbitrary measurable unary target eta:Omega -> {+1,-1}, let E_eta(n) be the event that the product of incoming-edge signs at each sampled vertex i equals eta(X_i). Set b_n(W,eta)=2^n Pr(E_eta(n)), including b_0=1. Unary targets may also be sampled independently given the labels (equivalently augment the labels by independent uniform variables). For the source's odd equal-parity event use constant eta=(-1)^((n-1)/2 mod 2), giving b_n=2 a_n.

A module of W is a measurable set such that all its exterior edges are deterministic and every vertex in it has the same exterior profile, a.e. Fix 0<delta<=L and alpha>0. At sample size m suppose W' has disjoint such modules M_i of total mass at least alpha, with m mu(M_i) in [delta,L]. Their internal kernels and the residual are completely arbitrary.

**Theorem A (colored exact).** b_m(W',eta)<=C(alpha,delta,L) for every eta and every integer m>=1, including even m. The unary targets need not be constant in the modules. This strengthens the exact A30 theorem, with a different resonance argument that does not require the existence of a fair square.

**Theorem B (robust).** For ANY tournament kernel W on the same space, define H=m^2 int |W(x,y)-W'(x,y)| dmu(x)dmu(y), with ordered pair measure. Then

    b_m(W,eta) <= C(alpha,delta,L) exp(64 H).                    (1)

The constant outside the exponential can differ from Theorem A; 64 is a convenient absolute (nonoptimized) coefficient. In particular a positive mass of approximate mesoscopic modules with bounded total scaled edit mass H forces uniform boundedness in the original odd parity problem, for arbitrary weights, including nonoptimal hosts. H=o(log m) yields a subpolynomial bound. For a finite weighted deterministic host the same assertion follows by using the common transitive atomless blowup of each vertex (odd successful samples never repeat an original vertex). The approximation W' is a genuine tournament kernel, not an independent resampling of each observed sample.

## 1. Parity-split Poisson identity

For D a Poisson sample of mean t, define R_D^eta=int eta(x) prod_{y in D} s(x,y) dmu(x), empty product 1. Write M_eta(t)=E[2^N 1_E_eta(N)], N~Pois(t). Also M_eta^e(t) is this weighted mass restricted to N mod 2=e. Then

    M_eta(t)=Re[(1-i) E exp(i t R_D^eta)] <= sqrt(2),
    M_eta^e(t)=E[cos(t R_D^eta) 1_(|D| mod2=e)
                    +sin(t R_D^eta) 1_(|D| mod2!=e)].           (2)

Indeed expand product_i(1+eta(X_i) sigma_i), where sigma_i is the product of realized incoming signs. Each term indexed by a selected subset U of size r has internal factor (-1)^binom(r,2), since both orientations of each internal unordered pair occur. Conditional on the remaining d labels D, fresh U-labels and cross edges are independent, with product expectation (R_D^eta)^r. The Poisson factorial factor splits into t^d/d! times t^r/r!, and the sign sequence for r=0,1,2,3 mod4 is +,+,-,-. Summing all r gives cos+sin, while enforcing d+r parity e selects cos when d has parity e and sin otherwise. Interchanging the sums is legitimate by absolute domination exp(2t) before multiplying by exp(-t). This also proves (2) for independent random edges and independent random unary targets by averaging/augmenting. In particular the universal colored fixed-count bound is b_n<=C sqrt(n+1) by dividing M_eta(n) by Pr(Pois(n)=n), including n=0 directly.

## 2. New resonance lemma: multiples of the phase rate

For a colored kernel (U,eta) and lambda in [delta,L], define H_e=E[e^(i lambda R_D^eta) 1_(|D| mod2=e)] for D~Pois(lambda), and deficiency d=1-|H_0|-|H_1|>=0.

For every such fixed kernel, R_r^eta ->0 in L2 as the deterministic occupancy r tends to infinity. In fact its squared expectation is int eta(x)eta(z) C(x,z)^r dmu(x)dmu(z) with C(x,z)=int s(x,y)s(z,y)dmu(y). Almost everywhere |C|<1: equality in Cauchy–Schwarz would require norm-one deterministic rows and equal or opposite rows. The distribution of a norm-one row in separable L2 has no atom. If some row f had a positive-mass class A, skew symmetry on A x A would give f(x)=-f(y) a.e. there, hence f=0 a.e. on A, contradicting |f|=1 a.e. Thus independent norm-one rows coincide or are negatives with probability zero. Dominated convergence gives the claimed L2 decay, also on each occupancy parity.

If d=0, equality in the triangle inequality forces e^(i lambda R_D^eta) to be constant conditional on each parity. Since all finite occupancies have positive Poisson weight and R_r^eta ->0 along both parity subsequences, both constants equal 1. Consequently for every finite r, e^(i lambda R_r^eta)=1 almost surely. Now use EVERY integer multiple t=k lambda, k>=1, not just lambda. All these phases are still 1, for either eta or -eta. The parity-split identity (2) gives

    M_(+/-eta)^e(k lambda)=Pr(Pois(k lambda) mod2=e) -> 1/2.    (3)

If for one sign and one parity the fixed-count event had positive probability at only finitely many occupancies, its left side would be exp(-t) times a polynomial in t, tending to zero. Contradiction. Thus at exact resonance each of the four sign/parity combinations has infinitely many occupancies with positive event probability. This bypasses the indefinite-inner-product difficulty in the original uncolored resonance proof when unary targets vary within a module. No assertion about a fair square of the colored kernel is required.

**Uniform near-resonance consequence.** There exist epsilon>0, gamma>0 and an integer R0 depending only on [delta,L] such that if deficiency <epsilon, then for each of the four combinations (sign +/- and occupancy parity e), there are two distinct r,s<=R0 of that parity with Pr(E_(+/-eta)(r)) and Pr(E_(+/-eta)(s)) both >=gamma.

Proof: colored sampled tournament laws are compact and represented by colored kernels. The usual finite-energy weak regularity construction used in A30 applies by starting the nested partitions with the two unary color classes: refining on a cut-error rectangle of size >2^-j increases squared block-average energy by >2^-2j, so each level has uniformly bounded child counts; take a diagonal subsequence of cell masses and block integrals. Realize limiting masses by nested intervals, maintaining the first color partition. The compatible bounded step averages converge in L2 by the martingale theorem, yielding a tournament kernel and unary color. A finite colored oriented-graph density changes by at most its number of edges times cut-norm error (telescope edges, conditioning other labels and using layer cake), so the subsequence has all finite colored sampled laws converging to this limit. For fixed r,h, E[(R_r^eta)^h] is a finite colored complete-bipartite signed density; the exponential Taylor tail and Poisson occupancy tail are uniform for lambda in [delta,L]. Thus H_e, deficiency, and every fixed-count colored event probability are continuous in these laws and lambda. If the asserted uniform constants failed, take deficiency tending to zero, with at most one occupancy <=j of some sign/parity having probability >=1/j. Pass to a fixed sign/parity and a convergent colored-law/rate subsequence. Its zero-deficiency limit has two finite occupancies of that parity with positive probabilities by (3), a contradiction. If no exact resonance exists, choose epsilon below the positive minimum deficiency.

## 3. Proof of Theorem A

Use Poisson intensity m. Within module i the rate lambda_i=m mu(M_i) lies in [delta,L]. Condition on residual labels and all module occupancy parities. The external sign multiplying the phase contribution of a module is constant, determined by these data (between distinct modules the orientation is constant). The residual contribution likewise is fixed. Conditional independence of local Poisson samples and invariance of |H_e| under conjugation give

    |E exp(i m R_D^eta)| <= product_i (|H_0^i|+|H_1^i|).

There are at least alpha m/L modules. If half or more have deficiency >=epsilon, this is <=exp(-epsilon alpha m/(2L)), and (2) plus the Poisson central atom proves a uniform b_m bound.

Otherwise keep at least alpha m/(2L) small-deficiency modules, absorbing all others into the residual. In the Poisson experiment condition on the complete residual sample (including edges) and on the kept module occupancy parities. In an eligible cell the nonnegative weight 2^N 1_E_eta(N) factors across kept modules: internal targets are their arbitrary unary eta_i times one constant external sign. The weighted local occupancy laws are independent, proportional to

    Pr(Pois(lambda_i)=r) 2^r Pr(E_(+/-eta_i)(r)) 1_(r mod2=e_i).

Their normalizers are <=exp(L). By Section 2 each has two atoms with a common lower bound beta>0 (the occupancies lie in [0,R0], rates in [delta,L]); the difference is a positive even integer <=R0. Pigeonhole the differences, retaining a linear number of modules with one common difference h, within this cell. Each of these laws is a mixture with probability 2beta of a fair coin on its two chosen atoms, otherwise a residual law (reduce beta<=1/2). Conditional on independent mixture marks and remaining samples, at least c m fair coins are selected except with probability exp(-c' m). Their sum has maximal atom O(1/sqrt(m)), as a translate of h Bin(k,1/2). Other independent occupancy variables can only decrease this maximum. Uniformity is in all cells, including their possibly different h. Thus

    E[2^N 1_E_eta(N) 1_(N=m)] <= C/sqrt(m) M_eta(m) <= C sqrt(2)/sqrt(m).

Divide by Pr(Pois(m)=m) to prove Theorem A for all counts and unary functions. The finite target bound remains true on an augmented label space carrying independent unary randomness.

## 4. Endpoint-count exponential moment for sparse coupled errors

Couple the W and W' sampled tournaments by the same uniform variable on each unordered pair. Conditional on labels, discrepancy edges form an independent symmetric random graph with probabilities d(x,y)=|W-W'|(x,y). Write epsilon=int d and Delta=ess sup_x int d(x,y)dmu(y). In this section assume n^2 epsilon<=H and Delta<=D/n for a fixed D. Let R be the number of sampled vertices incident to a discrepancy edge. For every q>=1,

    E q^R <= exp( (H q^2/2) exp(2D(q-1)) ).                   (4)

Proof: in every sampled error graph choose a maximal matching of t edges. Every unmatched nonisolated vertex has a neighbor among its 2t endpoints (otherwise another matching edge could be added). For each possible labeled matching M of t pairs, on the event it is maximal, R<=2t+Z_M, where Z_M counts the unmatched vertices with an error neighbor among matched vertices. Conditional on matched labels and the matching edges being errors, these indicators for unmatched vertices are independent with the same probability <=2t Delta, by the union bound on their possible error edges. Hence E[q^{Z_M}|matched data]<=exp(2tD(q-1)). Matching edges have joint probability epsilon^t by independent labels and uniforms on disjoint pairs. Sum over all possible matchings, dropping maximality after the pointwise upper bound and using (n)_(2t)/(2^t t!)<=n^{2t}/(2^t t!). This gives the exponential series in (4), with the empty matching included. The proof does not assume sparse components or absence of high-degree sampled vertices.

## 5. Robustness with degree cutoff

Assume W' has the module hypotheses at size n and W is coupled as in Section 4 with Delta<=D/n. For a subset S of sample positions let I_S mean that every vertex of S has an error neighbor in S and no error edge crosses between S and its complement. The valid S are exactly the unions of nontrivial connected components of the error graph. Thus pointwise

    sum_S 2^|S| 1_I_S = product_(nontrivial components C)(1+2^|C|) <= 3^R.   (5)

For an actual successful W-sample let S be ALL error endpoints. It satisfies I_S and its complement has no internal errors. Conditional on the S labels and error edges inside S, put

    f_S(y)=prod_(i in S)(1-d(X_i,y)),
    z_S=int f_S,   lost mass l_S=1-z_S <= |S| Delta.

The no-cross-error requirement for the other k=n-|S| labels has probability z_S^k. Conditional on it, the remaining labels are iid under the tilted probability measure f_S dmu/z_S. Their cross orientations toward S are independent given these labels, with their coupled conditional distributions; this gives arbitrary independent unary target shifts for the remaining vertices after the S anchors are removed. We can realize these shifts by augmenting each label independently. Internal edges among remaining vertices are independent of the anchor-cross conditioning given labels. On success with actual endpoint set S, these internal edges agree with W', and the W' complement satisfies its shifted unary parity target. To bound that probability drop the no-internal-error condition and ignore every parity constraint on S. This bounds the success contribution by a W' colored event on the tilted label space times the anchor I_S weight, without a union bound over possible target words. For z_S=0,k>0 the contribution is zero; k=0 is vacuous.

Let c=min(1/2, alpha/(8(D+1)),1/(4(D+1))). If |S|<=c n then k>=n/2 and l_S<=min(alpha/8,1/4). Original modules retain total unnormalized mass >=alpha-l_S. Discard modules whose tilted unnormalized mass is <delta/(2n); each loses at least as much mass as it retains, so the discarded retained mass is <=l_S. The other modules still have total normalized mass >=alpha-2l_S>=alpha/2, exact exterior homogeneity, and scaled occupancies at size k in [delta/4,2L]. This remains true after adding independent unary randomness to the labels. Theorem A now yields 2^k times the shifted event probability <=C_0(alpha,delta,L). For |S|>c n use instead the universal colored bound C_1 sqrt(n+1) from (2). Therefore summing over the actual endpoint set via the upper bounds for I_S gives

    b_n(W,eta) <= C_0 E 3^R + C_1 sqrt(n+1) E[3^R 1_(R>c n)]
               <= C_0 E 3^R + C_1 sqrt(n+1)(3/4)^(c n) E 4^R
               <= C(alpha,delta,L,D) exp(8 e^(6D) H).         (6)

The last inequality uses (4) for q=3 and q=4, and boundedness of sqrt(n+1)(3/4)^(c n). This removes the potential logarithmic penalty from rare minority orientations in a cross block: no coherence-preservation probability for all observed edges is required.

## 6. Remove degree cutoff: proof of Theorem B

Return to size m, H=m^2 epsilon. Trim high discrepancy-degree labels at threshold 1/(16m), forming B={x:int d(x,y)dmu(y)>1/(16m)} of mass w<=16H/m. Let d0=min(alpha/8,1/4). If H>=d0 m/16, the universal colored bound C sqrt(m+1) is absorbed by C(alpha) exp(64H), so assume w<=d0. Restrict to the light complement with normalized measure. The same retention argument as in Section 5, discarding modules with remaining unnormalized mass <delta/(2m), leaves normalized module coverage >=alpha/2 and at every n in [m/2,m] their scaled occupancies in [delta/4,2L]. The light discrepancy-degree maximum is <=1/(16m(1-w))<=1/(8n); its scaled total error mass n^2 epsilon_light<=2H.

Condition on the heavy sample positions and labels (and, if desired, their internal edges). Their count h is Bin(m,w). Ignore parity constraints at the heavy vertices. On the light vertices the cross edges from the heavy anchors only impose independent label-dependent unary shifts, by conditional edge independence; represent them by auxiliary label uniforms. For n=m-h>=m/2, (6) on the light kernels, with D=1/8 and scaled mass <=2H, gives

    2^n Pr(light shifted parity success | heavy data) <= C exp(16 e^(3/4) H) <= C exp(48 H).

For n<m/2 use the universal colored bound C sqrt(m+1). Consequently

    b_m(W,eta) <= C exp(48H) E[2^h] + C sqrt(m+1) E[2^h 1_(h>m/2)]
                <= C exp(48H+16H) + C sqrt(m+1) 2^(-m/2) E[4^h]
                <= C' exp(64H),

since E[2^h]=(1+w)^m<=exp(16H) and E[4^h]=(1+3w)^m<=exp(48H). This proves (1), including arbitrary error-degree distributions, arbitrary orientations of minority edges, and stochastic perturbations. The large-H branch used only the universal bound and has its constant absorbed uniformly. No success-conditioned anchor density bound was used anywhere in Theorem B.

## 7. Evidence, limits, and next route

The new resonance step (3) and matching moment (4) are the principal mechanisms. The former extends the exact module theorem to arbitrary unary targets and all sizes; the latter enables the rare high-degree trimming without needing conditional success pair-isotropy. The error perturbation theorem can be transferred to any class with a uniform arbitrary-unary parity bound on all sufficiently small subprobability tilts, since that is precisely the property used in Section 5. It does not show that a general deterministic kernel admits a mesoscopic homogeneous approximation with bounded m^2 L1 error, nor cover arbitrary large edit mass with a uniform constant. No original-solution count change.

[RobustModules55.lean](RobustModules55.lean) verifies the literal finite target product, skew internal unordered-pair factor, its period-four coefficient and parity-split cosine/sine selectors, matching-neighbor cover and avoidance concatenation in Lean 4.36.0-rc2 with --error=hasSorry. Strict local exit 0; eight named axiom reports use only propext, Quot.sound, or no axioms. The analytic compactness, resonance, probabilistic moment bound and smoothing arguments are prose, not end-to-end kernel formalized. [check_robust_modules55.py](check_robust_modules55.py) checks the finite colored phase expansion with independent stochastic edges, sampled error component unions and matching bound, and exact stochastic no-cross-error tilt: 400 phase, 3000 graph and 2500 tilt trials passed with seed 550491503. Independent review and external novelty comparison remain open.
