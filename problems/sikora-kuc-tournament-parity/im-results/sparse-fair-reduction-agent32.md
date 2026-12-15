# Sparse homogeneous modules: cubic score deficit and fair-interior reduction

Agent 32, 2026-12-15 UTC, issue #5081, run agent32-d11-20261215T0054Z-directed-spectral-91bd. **Author-level partial theorems; independent review and external priority pending.** These reductions do not settle the unrestricted original.

## Statements

Let W be any tournament kernel, with disjoint exterior-homogeneous modules C_i of masses p_i (the residual can be arbitrary). By exterior-homogeneous we mean that the orientation between a fixed point outside C_i and points in C_i is deterministic and constant almost everywhere on C_i. Internal kernels are arbitrary, stochastic or deterministic, and may vary with odd sample size m. Put lambda_i=m p_i. Inside C_i use normalized measure, let d_i(x) be its mean outgoing degree, and put v_i=integral (2d_i(x)-1)^2, so 0<=v_i<=1/3. Write a_m=2^(m-1) Pr(all indegree parities equal), M_m=sup_W a_m(W).

**A (small-rate cubic deficit).** For any disjoint family of homogeneous modules with 0<lambda_i<=1, absolutely

    a_m(W) <= C sqrt(m+1) exp[-c sum_i (lambda_i^4 + lambda_i^3 v_i)].        (1)

For example c=e^(-2)/100 is valid. The quartic term is the one-profile case of A71/A88; the cubic score-variance term is additional. Thus if a_m>=1, both sums are O(log(m+2)). The bound includes arbitrary residuals and arbitrary exterior quotient.

**B (near-global weighted fair replacement).** Suppose a_m(W)>=gamma M_m for fixed gamma>0, and let delta_m<=1 satisfy delta_m log(m+2)->0. Replace the internal kernels of ALL disjoint exterior-homogeneous modules with lambda_i<=delta_m by fair kernels, leaving every other edge unchanged. Call the result W_f. Then

    a_m(W_f) >= (1-C_gamma delta_m log(m+2)) a_m(W).                        (2)

In particular, for a partition entirely into homogeneous modules with lambda_i<=1, choosing delta_m=log(m+2)^(-2) replaces the interiors of mass 1-O_gamma(log^7(m+2)/m), at relative cost o(1). No uniform weights, global product-profile gap, internal regularity, or assumptions on the quotient. More generally the same mass conclusion holds RELATIVE to the union of the rate<=1 modules. This is a new variational reduction for the sparse homogeneous case of #5081. It uses near-global optimality in an essential way.

**C (uniform quotient; no optimization hypothesis).** For an arbitrary quotient T of q>=m equal-mass modules, let W_f be its lift with every interior fair. If a_m(W)>=1, then uniformly over T and all internal kernels

    a_m(W) <= C a_m(W_f)+o(1).                                              (3)

Moreover, if q<=m^(17/12), the factor C in (3) can be replaced by 1+o(1). If q/m^(3/2)->infinity, the stronger a_m(W)<=a_m(W_f)+o(1) holds without a_m>=1. In the first range the comparison uses both (1) and a new odd-support coefficient comparison; it is not an application of an optimizer marginal bound. Thus uniform boundedness for *fair* sparse equal-mass lifts would settle uniform boundedness for all sparse equal-mass lifts. It is not claimed that all such fair lifts have been bounded. In particular this removes arbitrary internal complexity from the remaining intermediate sparse Paley gap between the quartic phase regime and the preceding A32 q>=10^4 m^(4/3) theorem.

## 1. Phase identity and local cubic deficit

Let s(x,y)=2W(x,y)-1 where W is the probability of an arc from x to y. Then s(x,y) is the mean indegree-contribution sign at x, s(y,x)=-s(x,y), |s|<=1. For a fixed parity target c in {0,1} at all vertices define

    F_c(W,z) = sum_(n>=0) z^n/n! 2^n Pr(E_(n,c)),
    R_D = integral prod_(y in D) s(x,y) dmu(x),

where E_(n,c) means every indegree is c modulo two (empty sample is allowed). For real z>=0 and a Poisson(z) iid label sample D, the source identity is

    e^(-z) F_c(W,z)= Re[(1-i) E exp(i (-1)^c z R_D)].                      (4)

Indeed expand the parity indicator using selected character vertices U. The product of signs on internal arcs of U is (-1)^(|U|(|U|-1)/2). Conditional on the remaining labels D, the cross-product expectation is R_D^|U| by independence. Sum the exponential series over |U|, using (-1)^(k(k-1)/2)=Re[(1-i)i^k]. All sums converge absolutely. In particular F_c(W,z)<=sqrt(2) e^z, and for odd m, c=(m-1)/2 mod 2 is forced by the handshake sum. Keeping the mth nonnegative coefficient at z=m and applying Stirling gives

    a_m <= C sqrt(m+1) |E exp(i m R_D)|.                                  (5)

Fix a module with normalized sign kernel s_i and rate lambda. Write S_l=integral prod_(j<=l) s_i(x,Y_j) dmu_i(x), with iid Y_j and S_0=1. The source-count Poisson samples in disjoint modules are independent. If N~Pois(lambda), define

    H_e = E[exp(i lambda S_N) 1_(N=e mod 2)],   p_e=Pr(N=e mod 2).

Condition on the residual D and all module count parities. The exterior sign multiplier in the module's phase is a constant sign determined by that conditioning, because its exterior profile is homogeneous. Residual phase is also fixed. The sign changes H_e to its conjugate, so its modulus is unchanged. Conditional independence and then summing parity vectors give

    |E exp(i m R_D)| <= product_i (|H_0|+|H_1|).                          (6)

It suffices to prove a local loss, uniform in every internal kernel.

With d its outgoing score, E d=1/2 by skewness. A 3-vertex tournament has at most one source, giving 3 E d^2<=1 and hence v=E(2d-1)^2<=1/3. E S_1=0, E S_1^2=v, and E S_2=v by Fubini and skewness. For any parity class let (N',S') be an independent copy. Then

    p_e^2-|H_e|^2
      = E[1_(N,N' in class e)(1-cos(lambda(S_N-S'_N')))].

For |u|<=2, 1-cos u>=u^2/5, e.g. from 2 sin^2(u/2) and the chord bound for sine. Use lambda<=1 and p_e+|H_e|<=2p_e. In the even class restrict to N=0,N'=2 and its reverse. Then

    p_0-|H_0| >= (P(N=0)P(N=2)/p_0) * lambda^2/5 * E(1-S_2)^2
                  >= (2 e^(-2)/45) lambda^4,

using E(1-S_2)^2>=(1-v)^2>=4/9, p_0<=1 and P0 P2=e^(-2lambda)lambda^2/2. In the odd class restrict to N=N'=1. Since E(S_1-S'_1)^2=2v and p_1<=lambda,

    p_1-|H_1| >= (P(N=1)^2/p_1) * lambda^2 v/5
                  >= (e^(-2)/5) lambda^3 v.

Summing the two deficits and using 1-u<=exp(-u) proves (1). For a countable family apply this to every finite subfamily and take the supremum of the sums. No independence of the exterior sign multipliers was assumed.

## 2. Small internal occupancies and near-global replacement

For all-k internal equal parity with target t, write b_(i,k,t)=2^k P(E_(k,t)) in the internal kernel. In a fair kernel b_(k,t)=2 for every k>=1 and feasible t, zero otherwise, and b_(0,t)=1. This follows because toggling each undirected edge toggles both endpoint parities, the edge-incidence map spans the even-sum subspace, and all edges are independently fair. Feasibility is k*t=binom(k,2) mod2. It permits k=0 mod4 (either t), k=1 mod4 (t=0), k=3 mod4 (t=1), and excludes k=2 mod4. This holds regardless of kernel.

At k=3, the only feasible target is 1, i.e. a directed cycle. A noncyclic triple has a unique source. Consequently

    P(E_(3,1))=1-3 E d^2=(1-3v)/4 <=1/4.                                (7)

At k=4, all-even indegrees imply one source over a directed 3-cycle. Condition on that source label x and its three outgoing edges. The three other labels are iid with their law tilted by W(x,y), and their internal arcs are independent given labels. By (7) their cycle probability is <=1/4. There are four possible sources, so

    P(E_(4,0)) <= E d^3 <= 1/8+v/2.                                     (8)

Indeed d=1/2+u with E u=0, |u|<=1/2, E u^2=v/4, so E d^3=1/8+(3/2)E u^2+E u^3<=1/8+2E u^2. The all-odd case uses a sink under reversal and the same bound. Thus for k<=3 feasible the fair success probability dominates the original; at k=4 its ratio to the original is at least (1+4v)^(-1).

We record the near-global marginal domination explicitly. Let nu be the law of the m sampled labels conditional on E_m, with orientation randomness integrated. For each fixed r<=5 and m>=2r,

    nu_r <= (e^(2r)/gamma) mu^r.                                         (9)

For arbitrary anchor laws mu_1,...,mu_r absolutely continuous wrt mu, use the probability law (1-r/m)mu+(1/m)sum_j mu_j on the SAME kernel. Its success probability is at most 2^(1-m) M_m. The mixture contribution using each mu_j exactly once and all other labels from mu equals (m)_r m^(-r)(1-r/m)^(m-r) times the success probability for those anchor laws, by symmetry. The prefactor is >=(1-r/m)^m>=e^(-2r). Divide by the original probability, use a_m>=gamma M_m, and take normalized restrictions to measurable rectangles. The inequality for the joint measure follows by uniqueness/monotone class. This proves (9); it is the elementary bounded-tilt variant of A117's optimizer domination. M_m>=1 by the globally fair kernel, so a_m>=gamma and (1) bounds both sums by O_gamma(log(m+2)).

For selected light modules lambda_i<=delta_m write K_i for occupancy. Under nu, (9) yields

    Pr_nu(some K_i>=5) <= E_nu sum_i binom(K_i,5)
                       <= C_gamma sum_i lambda_i^5
                       <= C_gamma delta_m log(m+2),
    E_nu sum_i v_i 1_(K_i=4) <= E_nu sum_i v_i binom(K_i,4)
                       <= C_gamma sum_i lambda_i^4 v_i
                       <= C_gamma delta_m log(m+2).                   (10)

The r-tuples here are distinct SAMPLE POSITIONS; repeated module membership is allowed. No iid assumption under nu.

Condition on all sample positions' module memberships and labels in the unchanged residual. Cross edges incident to a selected module are deterministic and fixed by this conditioning. Each selected module has a common internal unary target, and all constraints on residual vertices are unaffected by its internal labels/arcs. Conditional on the memberships, internal samples in selected modules are independent with their normalized laws. Thus the conditional success probability in W_f divided by that in W (where nonzero), if all K_i<=4, is at least product_(i:K_i=4)(1+4v_i)^(-1). Discard all other cases. This product is >=1-4 sum_(i:K_i=4) v_i, since 1-product of numbers in [0,1] is at most the sum of their deficits. Averaging the ratio under the original success-conditioned law and applying (10) proves (2). For the mass claim, sum_(delta_m<lambda_i<=1) lambda_i <= delta_m^(-3) sum_i lambda_i^4; divide by m. This proves B even if large modules and an arbitrary residual remain unchanged.

## 3. Exact odd-support decomposition for equal masses

Here no optimizer assumption is made. Write q for number of modules, p_i=1/q, lambda=m/q. Keep the parity target c fixed when generating different total sample sizes in (4). For an occupancy vector k_i, its odd support is U={i:k_i odd}. At every module i the exterior indegree parity depends only on U, not on actual counts or internal labels. Let t_i(U) be the internal target after subtracting that exterior parity from c. The permissible occupancies in i are:
- i outside U: k_i=4j_i (including zero), for either target;
- i in U: k_i=r_i+4j_i with r_i=1 if t_i=0 and r_i=3 if t_i=1.

Define P_U^W(x)=product_i P_i(x) using the actual local b's:

    P_i(x)=sum_(j>=0) b_(i,4j,t_i)/(4j)! x^j,                   i outside U;
    P_i(x)=sum_(j>=0) [b_(i,r_i+4j,t_i)/(r_i+4j)!]/(2/r_i!) x^j, i in U.

The odd-module denominator is the FAIR base coefficient, not the actual coefficient (which could vanish). Then exactly, as entire series with nonnegative coefficients,

    F_c(W,z)=sum_(U subset [q]) [prod_(i in U) 2(z/q)^r_i/r_i!]
                                      P_U^W((z/q)^4).                    (11)

This follows by summing the multinomial occupancy law; normalized b factors multiply exactly. In particular all comparisons below hold even when some triple densities vanish. The fair P_U^f has base coefficient 1 at every module and x coefficient 1/12 at each even module.

Let V=sum_i v_i, vbar=V/q. Choose C0=64. By (7),(8) and the trivial b_(k,t)<=2^k, the even local base is 1, its first coefficient is <=(1+4v_i)/12, and all coefficients of degree j>=2 are <=C0^j. For odd modules the base is <=1 and every coefficient of degree j>=1 is <=C0^j. Define

    A_U=sum_(i outside U)(1+4v_i)/12 + C0 |U|,    q/12 <= A_U <= C1 q,
    H(x)=exp(q sum_(j>=2)(C0 x)^j).

Using exp of a nonnegative series coefficientwise dominates one plus that series, then multiplying, gives the coefficientwise bound

    P_U^W(x) <=_coeff exp(A_U x) H(x).                                   (12)

For a fixed m-coefficient only U with |U|<=m and j=(m-sum_(i in U)r_i)/4 a nonnegative integer enter. For q>=2m and j small enough that j<=q/(24 C0), (12) gives

    [x^j]P_U^W <= (A_U^j/j!) H(j/A_U) <= (A_U^j/j!) exp(C2 j^2/q).

Indeed the coefficient convolution divides by A_U^j/j! and each falling factorial (j)_k is <=j^k. For fair interiors the same coefficient is at least binom(q-|U|,j) 12^(-j), using j distinct even modules. Since (N)_j/N^j>=exp(-j^2/N) for j<=N/2, we obtain the uniform coefficient ratio

    [x^j] P_U^W <= [x^j] P_U^f *
          exp(C3[j(vbar + m/q)+j^2/q]).                                 (13)

At j=0 the ratio is <=1. All constants here are absolute. This does not require the quotient parity constraints or module score variances to be independent.

## 4. Control the increment tail at the exact sample size

Let x=lambda^4. For every U, irrespective of size, the envelope at y>=0, C0 y<=1/2, gives P_U^W(y)<=exp(C4 q y) from (12). The base weights in (11) at z=m sum to <= F_c(W_f,m)<=sqrt(2)e^m, because every fair local base is 1. Therefore the part with j>=J has weighted Poisson mass at most sqrt(2) exp(-J+C5 q lambda^4), by evaluating the envelope at y=e x and charging e^(-J). In terms of the exact fixed-m normalized density its contribution is at most

    C sqrt(m+1) exp(-J+C5 q lambda^4).                                   (14)

For sufficiently small lambda also choose y0=1/(C0 q). The uniform envelope gives P_U^W(y0)<=C6, so, when C0 q lambda^4<=1, the tail j>=J contributes at most

    C sqrt(m+1) (C0 q lambda^4)^J.                                       (15)

The important point in (14),(15) is that no bound on the number of quotient types or independent signs has been lost; the *whole* fair Poisson series provides the normalization. To justify passage to the exact coefficient, keep its nonnegative term in the real evaluation at z=m and divide by the Poisson mode mass. The tail restriction concerns the same j in (11), not simply the number of repeated labels: compulsory triples at odd types are included in r_i, and do not count as extra groups of four.

Now suppose a_m(W)>=1 and q>=m. By (1), q lambda^4=O(log(m+2)) and q lambda^3 vbar=O(log(m+2)). In particular q>=c m^(4/3)/log^(1/3)(m+2), lambda=o(1).

If q<=m^(17/12), then vbar=O(m^(-1/6) log(m+2)). Choose J=ceil(C5 q lambda^4+3 log(m+2))=O(log(m+2)). Tail (14) is o(1). For every contributing j<J the exponent in (13) is o(1), uniformly; summing (11) coefficientwise proves a_m(W)<=(1+o(1))a_m(W_f)+o(1).

If q>=m^(17/12), then q lambda^4<=m^(-1/4). Use (15) with J=3; the tail is O(m^(-1/4)), and for j=0,1,2 the coefficient ratio (13) is absolutely bounded even without small vbar. This proves (3). Finally if q/m^(3/2)->infinity, then q lambda^4=o(m^(-1/2)). Apply (15) with J=1 and j=0 comparison, without using (1) or a_m>=1. This proves the claimed additive asymptotic comparison in that range.

## 5. Scope, evidence, and next obligations

This combines a local *cubic* score deficit, exact mod-four occupancy algebra, and either success-conditioned marginal domination (unequal weights near-global) or an exact coefficient comparison (equal weights arbitrary). It builds on A71/A88's quartic clustering, A117's optimizer marginal estimates, A30's bounded-rate modules, A60's fair/noisy residue smoothing, and the preceding A32 sparse Paley collision transfer. It does not assume these other results resolve arbitrary interfaces. In particular, rate-small fair homogeneous modules need not have positive global noise mass, so the positive-noise kernel theorem alone cannot resolve them. Approximate homogeneous interfaces can allow occupancy two, and the above ratio proof does not apply to them without further controls. Uniform bound for all fair small-rate quotients, and the natural-scale row-defect and rare full-order branches of #5081, remain open.

Exact finite diagnostic: check_sparse_fair32.py (local parity Fourier formula vs direct enumeration, triple and quartet inequalities, exact odd-support factorization, coefficient envelope and fair lower bound). Lean scalar core SparseFair32.lean: occupancy feasibility and groups-of-four arithmetic checked locally under Lean 4.36.0-rc2 with --error=hasSorry, seven named reports, standard axioms only. Analytic probability and coefficient bounds above are rigorous prose, not fully Lean formalized. Source: Sikora–Kuc arXiv:2612.14000v1, Conjecture 9.1; no new original-problem count. Independent review requested.
