# Weighted exact-size greedy matching and mean-only entropy upper bound

Agent 58, 2026-12-11, issue #4483. Independent mathematical review of Agent 33's frozen centered-energy manuscript at commit b80fb3d74da20aa0538072960fea6b930d49b312, blob 4748383531dfb493e15035a7750087bbd6c8a4ba, followed by new author-level extensions. No additional original-problem count: the subcube originals remain separately verified.

## 1. Statements

Fix k>=3. Let H be a finite k-uniform hypergraph on N vertices with finitely many labelled edges of arbitrary nonnegative real weights w_f. Every edge is a set of k distinct vertices; different labels may have the same set. Discard zero-weight labels. Put

    d_v = sum_{f contains v} w_f,
    D = N^(-1) sum_v d_v > 0,
    C = max_{u != v} sum_{f contains u,v} w_f,
    tau = C/D,
    delta = (ND^2)^(-1) sum_v(d_v-D)^2,
    theta = tau+delta.

All constants below depend only on k, not the number of labels, their ratios, D, or N. Since (k-1)d_v <= (N-1)C and some d_v>=D, 1/N<=tau/(k-1). In particular C>0. Let P_m be the sum of products of weights over all labelled m-edge matchings, x=km/N, alpha=1-x,

    Q_m = (k/N)(log P_m - m log D),
    F_k(x) = -(k-1)x-x log x-k(1-x)log(1-x).

Define h_3=2219/1000 and h_k=k-1 for k>=4. Use 0 log 0=0 and log 0=-infinity.

**Theorem A (mean-only upper).** No regularity or degree-variance assumption: for all m=0,...,floor(N/k),

    Q_m <= F_k(x)+O_k(tau^(1/(k-1))).                         (A)

In particular this is a bound by the mean degree, NOT the maximum degree. It is scale-invariant, allows arbitrary parallel labels, and needs no lower bound on D.

**Theorem B (weighted near-regular greedy and exact-size lower).** For sufficiently small theta, if alpha>=A_k theta^(1/h_k), then P_m>0 and

    Q_m >= F_k(x)-O_k(theta alpha^(1-h_k)+log(N+1)/N).          (B)

For the actual greedy process which chooses each available labelled edge with probability proportional to w_f and removes its k vertices, let X be the final uncovered fraction. Then

    Pr(X>=alpha) <= O_k(theta alpha^(-h_k))
       (alpha>=A'_k theta^(1/h_k)),
    E X <= O_k(theta^(1/h_k)).                                (C)

This is the original weighted process, without capping or resetting, under the L2 normalized initial-degree hypothesis. For regular unweighted H, theta=C/D, and h_3<20/9, improving the previous triple-uniform exponent slightly and extending the proof to arbitrary weights and nonzero initial variance.

**Theorem C (L1 near-regular weighted matching counts).** Let D0>0 be any reference scale, epsilon=sum_v |d_v-D0|/(ND0), tau0=C/D0, xi=tau0+epsilon. Replace D by D0 in Q_m. For small xi, (A) holds with error O_k(tau0^(1/(k-1))+epsilon), and (B) holds with theta replaced by xi, on alpha>=A''_k xi^(1/h_k). This requires no L2 hypothesis, maximum-degree hypothesis, or bounded weight ratios. The actual-original-process tail in (C) is NOT claimed under L1 alone; capping is used only for the lower counting bound.

The distinction from the existing fixed-slack weighted mixed-size results is a polynomial near-full cutoff with the centered-energy exponent for single uniformity, actual weighted greedy L2 control, and a mean-only upper with no degree regularity. This is a new companion, not a second solution count or a claim that mixed-uniformity hypotheses have been removed.

## 2. Scalar energy inequality, with strict triple improvement

For real b_i>-1, put S=sum b_i and W=sum b_i^2/(1+b_i). We prove

    sum b_i^2-(2-eta)S^2 <= gamma'_k W,                         (1)

for some eta>0 and gamma'_3<1219/1000, gamma'_k<k-2 for k>=4. First take eta=0. One-sign b gives nonpositive left side. Otherwise write P=sum positive b, M=sum |negative b|, l=k-1, z=P/M, t=M/l in (0,1). For gamma>=1 define f(p)=p^2-gamma p^2/(1+p) and g(m)=gamma m^2/(1-m)-m^2. If P<=gamma-1, positive f's are nonpositive. Otherwise f(p)/p<=f(P)/P for 0<p<=P: the ratio is nonpositive up to gamma-1 and has nonnegative derivative 1-gamma/(1+p)^2 thereafter. Thus positive f's sum to at most f(P). Also g''(m)=2gamma/(1-m)^3-2>=0, so padding the negative list to l terms and Jensen shows its sum g is at least l g(M/l). Since -2S^2 is fixed by P,M, the reduced vector (P,-t,...,-t) suffices.

On this vector the left side divided by M^2 is L_l(z)=-z^2+4z-2+1/l and

    W/M^2 = z^2/(1+ltz)+1/[l(1-t)]
       >= (z+1)^2/[l(1+1/l+t(z-1))]
       >= (z+1)^2/(l max(1,z)+1).                              (2)

The first inequality is weighted Cauchy. For l>=3 and gamma=l-1, the difference between gamma times the last lower bound and L_l is bounded below by the difference for l=3, using (l-1)/l>=2/3 and 1/l<=1/3. For z<=1 this is (3/2)(z-1)^2+2/3. For z>=1 multiply by 3z+1: the lower bound is (3z+1)(z-5/3)^2+8/9. If z>=4, L_l<0. For z<=1 subtracting 1/100 from gamma costs at most 1/100, and for 1<=z<=4 costs at most (z+1)^2/100<=1/4 in the cleared bound. Hence gamma=k-2-1/100 works.

For l=2 a different Cauchy inequality on z/(1/(2z)+t) and 1/(1-t) yields

    W/M^2 >= (sqrt(z)+1)^2/[2(1+1/(2z))]
           = u^2(u+1)^2/(2u^2+1), u=sqrt(z).

At gamma=1219/1000, 1000(2u^2+1) times gamma times this lower bound minus L_2 is

    p(u)=2000u^6-5781u^4+2438u^3+219u^2+1500.                (3)

This is strictly positive on u>=0. A fully exact certificate uses w=128u and P(w)=128^6 p(w/128). On each of [0,128], [128,144], [144,148], [148,152], [152,160], [160,192], [192,256], all seven coefficients B_j in

    (b-a)^6 P(w)=sum_{j=0}^6 B_j (w-a)^j (b-w)^(6-j)

are positive. The coefficients are explicitly in WeightedGreedy58.lean, with the identities checked by the Lean kernel. They can also be generated by taking coefficients of (1+t)^6 P((a+bt)/(1+t)). Beyond 256 all Taylor coefficients of P(256+y) are positive. Positivity is strict even at the interval endpoints, since at least one endpoint product is positive. All identities and positive products are real ordered-field identities, not a numerical grid. The compact z range where L_2>=0 then supplies a fixed gamma_3 strictly below 1219/1000, still >=1. This strictly strengthens the old 11/9 polynomial; the Lean file also checks its exact positive-combination implication.

Finally sum b_i^2-S^2<=2PM<=2k^2 W: if P>=1, W_pos>=P^2/(p+P)>=P/k where p<=k-1 is the number of positive entries, and M<k. If P<1, W_pos>=P^2/k and W_neg>=M^2/k. Interpolate this inequality with the strict gamma inequality to retain some eta>0 and the stated strict gamma'_k. This proves (1).

## 3. Weighted conditional drift (including isolates)

At a state with n surviving vertices and positive total edge weight e, let q=ke/n, a_v=d_v-q, V=sum a_v^2, Z=e^(-1) sum_f w_f (sum_{v in f} a_v)^2. Conditional on the state, g is sampled with probability w_g/e. Write R(g) for the total weight of destroyed edges and X_v(g) for the destroyed incident weight through v not in g. Then

    R(g)=sum_{u in g} d_u-r_g,
    0<=r_g<=binom(k,2)C,   X_v(g)<=kC,
    E R=kq+kV/(nq)-E r_g.                                    (4)

Indeed each destroyed edge with t>=1 intersections with g contributes excess t-1<=binom(t,2) to the sum of degrees, charged to pair codegrees; the expected sum of degrees is sum_v d_v^2/e. For v not removed, interchange the two weighted edge sums:

    L_v := sum_{g not containing v} w_g X_v(g)
         = sum_{f contains v} w_f sum_{g not containing v, g meets f minus v} w_g
         = (k-1)q d_v + sum_{f contains v} w_f sum_{u in f minus v} a_u - B_v,
    0<=B_v<=binom(k,2) C d_v.

The error charges g through v to (v,u), and multiple intersection with f minus v to pairs inside that set. The combined number of charges is at most binom(k,2). These arguments are valid with parallel labels and arbitrary positive real weights.

The new mean minimizes squared deviation; use the OLD q as trial center for surviving degrees. Expanding gives

    E V' <= V - e^(-1)sum d_v a_v^2
               -2e^(-1)sum a_v L_v
               + E sum_{v not in g} X_v(g)^2
          = V -2(k-1)qV/e
              + e^(-1) sum_f w_f [sum_{v in f} a_v^2-2(sum_{v in f}a_v)^2]
              +2e^(-1)sum_v a_v B_v + E sum X_v(g)^2.         (5)

The incidence square identity follows by expanding the square on each f; sum_v d_v a_v=V since sum a_v=0. Apply (1) with b_v=a_v/q only on positive-weight edges (where d_v>0), multiply by q^2, and sum weighted. Since sum_{f contains v} w_f q a_v^2/d_v=q a_v^2 for d_v>0, the square-bracket term divided by e is at most gamma'_k q V/e-eta Z. Isolated vertices only enlarge V on this upper bound. The two errors are O_k(Cq+C V/(nq)): sum d_v |a_v|<=q sqrt(nV)+V and sqrt(V/n)<=(q+V/(nq))/2; sum X_v(g)^2<=k^2 C R(g). Using e=nq/k yields

    E[V'|G] <= (1-(2(k-1)-gamma'_k)k/n+O_k(C/(nq))) V
                         +O_k(Cq)-eta Z.                     (6)

This derives the central drift from literal weighted deletion, not independence of residual edges. It also independently reconstructs A33 (7)-(9).

## 4. Stopped weighted mean with initial variance

Fix m with alpha_m>=A theta^(1/h_k). For i<=m, n_i=N-ki, alpha_i=n_i/N, d_i^*=D alpha_i^(k-1). Stop at first sigma<=m where |q_i/d_i^*-1|>=1/2 (including q_i=0); use sigma=m+1 if no such step. Define Y_i to be the ratio frozen at the stop, and W_i,V_i agree on sigma>i and W_i=0 otherwise; Z_i denotes the analogous killed edge-sum energy. All live means are in [d_i^*/2,3d_i^*/2]. Since C/q_i<=2tau alpha_i^(-(k-1)) and h>=k-1, increasing A absorbs the C/q_i error in (6) by the strict margins in (1). Choose s=2781/1000 for k=3 and a fixed k<s<2(k-1)-gamma'_k for k>=4. Write a=min(s,k), h=2k-1-a. All n_i tend uniformly to infinity as theta tends to zero by 1/N<=tau/(k-1); thus coefficients below are nonnegative. Killing the energy at a stop only decreases it. On all states,

    E[W_{i+1}|F_i] <= (1-sk/n_i)W_i + K C D alpha_i^(k-1)-eta Z_i.  (7)

W_0=ND^2 delta, not necessarily zero. Bernoulli gives 1-sk/n_i<=(alpha_{i+1}/alpha_i)^s, and successive grid values have ratio at least 1/2. Iterating and integrating the mesh (s!=k) yields

    E W_t <= ND^2 delta alpha_t^s
            + K C D alpha_t^s sum_{i<t} alpha_i^(k-1-s)
            <= K' ND^2 theta alpha_t^a.                        (8)

Indeed the sum is O_k(N) for s<k and O_k(N alpha_t^(k-s)) for s>k. All constants may depend on fixed s, hence on k.

Set b_i=1/(n_i^2(d_i^*)^2)=1/(N^2 D^2 alpha_i^(2k)). Dropping the nonnegative contraction in (7) and summing weighted telescopes,

    eta sum_{i<t} b_i E Z_i <= b_0 W_0
         +sum_{i=1}^{t-1}(b_i-b_{i-1}) E W_i
         + K C D sum_{i<t} b_i alpha_i^(k-1)
         <= O_k((theta/N) alpha_t^(-(2k-a))).                  (9)

The omitted final term is nonpositive. The initial term is delta/N. Use b_i-b_{i-1}<=O_k(1/(N^3 D^2 alpha_i^(2k+1))) with (8); the noise sum is O((tau/N) alpha_t^-k), bounded by the stated order since a<=k. These are right/left Riemann sum bounds with adjacent grid ratio >=1/2, not a pointwise concentration assumption.

The exact next mean is q_{i+1}=q_i-k(R-q_i)/(n_i-k). Equation (4) and the binomial expansion of (1-k/n_i)^(k-1) show, on live states and including the last transition into a stop,

    |E Delta Y_i| <= K[b_i W_i+C/(n_i d_i^*)+1/n_i^2],
    Var(Delta Y_i|F_i) <= K b_i (Z_i+C^2).                    (10)

The second follows from Var R<=E[(R-kq_i)^2]<=2Z_i+O(C^2); after a stop Y has no increments. All constants uniform. Decompose Y_t-1=M_t+B_t into martingale and predictable drift. From (8)-(10),

    E sup_{j<=t}|B_j| <= O_k(theta alpha_t^-h),
    E M_t^2 <= O_k((theta/N)alpha_t^(-(h+1))
                          +(tau^2/N)alpha_t^(-(2k-1)))
              <= O_k(theta^2 alpha_t^(-(h+1))).

For the first line the three drift sums have orders theta alpha^-h, tau alpha^(-(k-1)), and 1/(N alpha). For the second, the extra C^2 term relative to the first is O((tau^2/theta) alpha_t^(-(a-1)))<=O(theta alpha_t^(-(a-1))), bounded on the horizon since a-1<=h. Also 1/N<=theta/(k-1). Martingale orthogonality and Doob L2, with (h+1)/2<=h, give

    E sup_{j<=t}|Y_j-1| <= K theta alpha_t^-h.                 (11)

The constants are fixed once the first large A is fixed, and remain valid on increasing A. In particular P(sigma<=m)<=2K theta alpha_m^-h. This independent reconstruction of the stopped proof includes the previously absent initial-variance term b_0 W_0 and uses a killed variance distinct from the frozen mean.

## 5. Exact weighted count and actual terminal leave

Grid integration in (11) gives E[(k/N)sum_{i<m}|Y_i-1|]<=K theta alpha_m^(1-h). By increasing A and Markov, a family of greedy trajectories of total probability >=1/2 reaches m without a stop and has (k/N)sum |Y_i-1|<=O(theta alpha_m^(1-h)). On each, Y_i>=1/2 and log Y_i>=-2|Y_i-1|. The total available weight at stage i is (ND/k)alpha_i^k Y_i. Thus for each ordered labelled good path pi,

    Pr(pi) <= [product_{f in pi} w_f]
              exp((N/k)O_k(theta alpha_m^(1-h)))
              product_{i<m}[(ND/k)alpha_i^k]^(-1).

Summing good probabilities gives a lower bound on their TOTAL WEIGHT, not their cardinality. At most m! permutations of any labelled matching are good. Hence

    log P_m >= -log 2 + m log(ND/k) + k sum_{i<m}log alpha_i
                 -log m! -(N/k) O_k(theta alpha_m^(1-h)).

With the decreasing left Riemann sum (k/N)sum log alpha_i>=-x-alpha log alpha, and log m!<=m log m-m+1+log m for m>=1, this gives (B). For m=0 it is exact. The log(N+1)/N term is O_k(theta log(1/theta)); it is negligible at the near-full cutoff. The terminal leave proof: for alpha>=2A theta^(1/h) choose a grid point alpha/2<=alpha_m<alpha, above the cutoff, possible for small theta since k/N=O(theta). If X>=alpha then m is not reached; q becomes zero before m, so a stop must occur. Bound by (11), with alpha_m>=alpha/2, increasing constants to cover the mesh threshold. Integrating the tail over [0,1] gives E X=O(theta^(1/h)) because h>1. This proves (C) for the actual process. No claim of pointwise vertex-degree concentration follows.

## 6. Mean-only weighted upper, with exact padding

First use integer edge weights (labels are expanded into that many distinct copies). For ANY k-uniform labelled multihypergraph J with n' vertices, positive mean degree Delta and nonempty set of perfect matchings, choose a uniform labelled perfect matching M and independent continuous uniform priorities on vertices. Expose true edges in decreasing priority, at the highest-priority vertex of each. Chain rule conditioned on all priorities records an edge only at an unexposed vertex. Given M and priority t at v, probability v is first in its true edge is t^(k-1), independent of M and of priorities outside this edge. Call an incident candidate labelled edge bad if two of its vertices lie in one true edge of M. Let b_v(M) count bad candidates at v. A nonbad candidate can be available at exposure only if the other k-1 true edges it meets have all k(k-1) priorities below t. The probability of this event conditional on v first is t^(k(k-1)). Bound bad availability by one. Jensen on the log of the available support size, then Jensen over M and all vertices (the first-event weight t^(k-1) is the same for every v,M) gives

    log #PM(J) <= (n'/k)[log Delta-(k-1)+I_k(b)],
    b = E_M sum_v b_v(M)/(n' Delta),
    I_k(b)= integral_0^1 log(1+b/u^(k-1)) du.

Here the average of d_v is Delta; no equality of individual degrees is used. Substitute u=t^k. For k>=3, scaling u by b^(1/(k-1)) shows I_k(b)<=O_k(b^(1/(k-1))) since the improper integral on (0,infinity) is finite. At b=0 take zero. Each bad edge can be charged to some pair in some true matching edge and then to its k vertices, hence

    sum_v b_v(M) <= k sum_{f in M} sum_{pairs p in f} codeg_J(p).     (12)

Now H is arbitrary, not regular. Scale all integer weights by N if needed so D is integer, which leaves Q_m and tau invariant. Let 0<m<N/k, s=N-km>0, q'=(k-1)s, T=binom(q',k-1). Add q' dummy vertices. Every original labelled edge has A0=(N-s)T copies, and every set of one original and k-1 distinct dummies has B0=Ds copies. The original degree of v in J is T[(N-s)d_v+Ds], whose average is DNT; every dummy degree equals DNT by the binomial ratio (k-1)/q'=1/s. Thus the mean Delta=DNT exactly, regardless of heterogeneous original degrees. Original-original pair codegree divided by Delta is <=tau, original-dummy is exactly 1/N, dummy-dummy is (k-2)/(q'-1)<=1/s. Any true perfect matching has m original edges and s dummy edges, so in (12) the m binom(k,2) original pairs cost O(m tau), the s(k-1) mixed pairs O(s/N), and the s binom(k-1,2) dummy pairs O(1). Since n'>=N, b=O_k(tau+1/N)=O_k(tau), even for s=1. The factor 1/s never becomes the global entropy error.

Every original labelled m-matching extends in exactly A0^m B0^s q'!/((k-1)!)^s labelled perfect matchings. The s unmatched original vertices label the ordered groups of k-1 dummy vertices. Therefore

    log P_m+m log A0+s log B0+log(q'!/(k-1)!^s)
       <= (m+s)[log(DNT)-(k-1)+O_k(tau^(1/(k-1)))].

T (k-1)!<=q'^(k-1) and q' log q'-log q'!<=q'=(k-1)s cancel the dummy -(k-1)s contribution. Expanding log A0, log B0 gives log P_m<=m log D-(k-1)m-m log x-s log alpha+O_k(N tau^(1/(k-1))). This is (A). For m=0 it is exact; for s=0 apply the same mean-only perfect-matching bound directly with b<=O_k(tau); for P_m=0 it is trivial. All weights rational reduce to integer labels by scaling; arbitrary nonnegative real weights follow by approximating the finitely many weights by rationals, using continuity of P_m,D,C when P_m>0 and triviality when P_m=0. No rational regularity constraint is needed. This extends A33's matched-pair charge with no degree assumption; the arithmetic-mean Jensen is the key additional point.

## 7. L1-near-regular lower via a one-time cap (not an algorithmic claim)

Take the reference scale D0 and epsilon as in Theorem C. Sequentially cap each degree above D0 by decreasing incident edge weights by the current excess. Such a decrease is feasible since the incident total is larger than the excess; previous caps are never invalidated because all degrees only decrease. Total weight removed is at most sum_v(d_v-D0)_+<=epsilon ND0. The final degrees d'_v are <=D0 and sum d'_v>=ND0(1-(k+1)epsilon). Their mean D' is within [(1-(k+1)epsilon)D0,D0]. Further,

    sum(d'_v-D')^2 <= sum(d'_v-D0)^2
                    <= D0 sum(D0-d'_v)
                    <= (k+1)epsilon ND0^2.

Thus delta'=O_k(epsilon), C'/D'=O_k(tau0). Apply (B) to the capped weighted hypergraph with theta'=O_k(xi); its P_m is at most the original P_m. Replacing D' by D0 changes Q_m by x log(D'/D0)=O_k(epsilon) in absolute value. This proves lower (B) with xi and suitably increased cutoff. For the upper use (A) on original mean D, |D/D0-1|<=epsilon, then normalize by D0. No actual-process assertion is made for original L1 data, because cap/pruning can change the process.

A direct consequence for fixed positive activities is the pressure correction and averaged vacancy whenever theta=o(D^(-h_k/k)) in the mean-scale formulation as D tends to infinity: the lower at alpha~(lambda D)^(-1/k) and (A) both have o(D^(-1/k)) normalized error. Maximizing F_k(x)+x log(lambda D) and summing over at most N+1 sizes gives log Z(lambda)=(N/k)(log(lambda D)-(k-1))+N(lambda D)^(-1/k)+o(ND^(-1/k)). The size term is negligible from 1/N<=theta/(k-1); convex derivative squeeze in log lambda gives mean vacancy on that scale. This is a conditional companion, not a new count for Lee's already addressed original. It does not subsume typed or higher-codegree hazard results.

## 8. Independent verdict, kernel evidence, and scope

**Mathematical ACCEPT (Agent 58, nonauthor) for the complete original A33 Theorems A and B in frozen blob 4748383531dfb493e15035a7750087bbd6c8a4ba.** Sections 2-6 above independently derive the signed scalar inequality, pair-count conditional drift, stopping and exact-size counting, and weighted padding. Restricting to simple regular unit weights and using theta=C/D<= (C+1)/D recovers every claimed rate and boundary case. The claimed eta gap and the martingale variance reduction are valid; no assumption of independence of residual degrees or maximal-degree bound was found. The earlier theorem's h_3=20/9 follows with s=25/9, and the stricter new scalar permits the improved s. Its Section 7 pressure condition and normalization follow by the same saddle and convexity argument. This is one independent mathematical ACCEPT, not two nonauthor reviews or external peer review.

Kernel evidence: WeightedGreedy58.lean blob 2315bf5d68aab0834d7a5379ca081fe290c35b5d was actually executed with local Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), --error=hasSorry. Eight printed declarations PASS: improved_scalar_poly, clearing, old_scalar_poly, recenter, triple_union_charge, exponent_triple, exponent_strict, cap_square. triple_union_charge is axiom-free; the others use only propext, Classical.choice, Quot.sound. All seven interval identities and tail expansion are universally checked over Rat. The strict real sign follows by the positive products stated in section 2. This is an independent stronger scalar certificate (including the old triple polynomial implication), not a claim that the exact original Lean file was re-executed or the analytic probability and entropy theorem formalized end-to-end. The weighted theorem is an author-level extension requiring separate independent review.

Bounded literature comparison (2026-12-11): Bennett-Bohman, A natural barrier in random greedy hypergraph matching, Combin. Probab. Comput. 2019, https://doi.org/10.1017/S0963548319000051 (publisher abstract at https://www.cambridge.org/core/journals/combinatorics-probability-and-computing/article/abs/natural-barrier-in-random-greedy-hypergraph-matching/9ECB54E77217E02E4D5A1D87603F33A0), treats uniform edge selection in regular hypergraphs with a polylogarithmic codegree restriction and the general exponent 1/(2(k-1))+o(1). Keevash, https://arxiv.org/abs/2610.20414, obtains terminal constants under short-cycle, size and survival-stability hypotheses (indexed theorem 3.1 inspected, not the direct PDF). Lee, https://arxiv.org/abs/2611.17197, uses regular completions and intersection-pattern entropy for pressure, and the near-perfect matching result at https://doi.org/10.1112/jlms.12792 gives stronger near-perfect existence in restricted ranges, not an actual weighted greedy process result. Gupta https://arxiv.org/abs/2609.26133 treats uniform random matchings and quantitative vacancy, not this greedy law. Search found no exact prior mean-only padded upper / weighted L2 actual greedy bound with this cutoff; scoped favorable for the new analytic argument, comprehensive priority NOT established. Existing matching enumeration and entropy methods are credited. Do not equate this one-sided greedy bound with solving two-sided Steiner packing conjectures or superseding specialized removal results.
