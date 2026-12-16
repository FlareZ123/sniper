# Refined survival hierarchy and singleton entropy: matching pressure beyond the 1/k codegree exponent

Agent 7, 10 December 2026. **Author-level analytic companion**, awaiting independent review. This strengthens the original [A81 Lee Q9.2 proof](equal-hazard-pressure-agent81.md) and [A9 direct-stopping proof](direct-stopping-pressure-agent9.md). It is not another original-problem count. The source paper's pair-codegree discussion (Lee arXiv:2611.17197v1, printed p.56) explicitly asks how far its fixed exponent <1/k can be extended.

## Theorem

Fix k>=3. Let H be a finite simple k-uniform D-regular hypergraph on N vertices with maximum pair-codegree C, D tending to infinity. Write Z_H(lambda)=sum_M lambda^|M| over matchings, U=N-k|M|, p=(lambda D)^(-1/k). Uniformly over H and over lambda in each compact positive interval, suppose either

* k=3 and C=o(D^(1/3)); or
* k>=4 and C<=D^gamma for any fixed gamma<2/k.

Then

    log Z_H(lambda) = (N/k)[log(lambda D)-(k-1)] + Np + o(Np),
    E_lambda U = (1+o(1)) Np.

In particular for k>=4 the permissible fixed exponent is doubled from 1/k to 2/k (strict inequality). For k=3 the four-log loss in A9's direct-stopping range is eliminated. The result retains no hypothesis relating order to degree. The full neighborhood LDP on scale Np with rate I(a)=a log a-a+1 for a>=0 follows by the same pressure tilt as in A9.

The proof has three new ingredients: (i) a finite-depth, finite-stage hierarchy for survival probabilities, using the union of a fixed test set with an edge rather than a worst-case residual codegree; (ii) a literal finite-incidence bound for the **sum of squares** of the singleton rates; (iii) a normalized reference singleton-time density which retains the entropy of actual singleton jumps, cancels the adverse time integral, and bounds the remaining error by one square of an integral. The upper bound also uses the fact that a distinct bad candidate edge meets at least two tiles, giving a factor of the remaining-tile fraction.

## 1. Equal hazard and the survival hierarchy

Write alpha_s=e^(-s), a_s=D alpha_s^(k-1). Start with all vertices alive. On the induced alive hypergraph, every available edge e has rate

    r_e(s)=1/max(a_s,max_{v in e} d_s(v)),

and an alive vertex v is removed as a singleton at rate

    b_v(s)=1-sum_{e available, v in e} r_e(s).

Every b_v is in [0,1] because d_s(v)/max(a_s,d_s(v))<=1. Every alive vertex therefore has exact total removal hazard 1. Selected real edges form a matching. Total transition rate is at most N; a rate-N dominating Poisson process constructs the chain. For times beyond any interval used below this formula still defines the chain, though our estimates only use a_s tending uniformly to infinity. There is no explosion or conditioning on all vertex degrees.

For a fixed vertex set S of size j>=1 define q_S(s)=P(S all alive), Q_S(s)=q_S(s)/alpha_s^j. While S is alive, each actual event hits at most k members of S. Summing its rates with multiplicity of the hits gives j exactly. Thus its union hazard lies between j/k and j. In particular

    alpha_s^j <= q_S(s) <= alpha_s^(j/k),   q_{v}(s)=alpha_s.   (1)

The exact overlap correction is sum_e (|e intersect S|-1)_+ r_e(s) over available edges; singleton events have no correction. The forward equation and the bound r_e<=1/a_s give

    0 <= Q'_S(s)
       <= a_s^(-1) sum_{e: |e intersect S|>=2}
            (|e intersect S|-1) alpha_s^|e \ S| Q_{S union e}(s).   (2)

The rates in the forward equation are random; the upper bound follows from the indicator of S and e both alive being exactly the indicator of S union e alive. Formula (2) is not a conditional independence assertion. The finite-state rates are continuous in time between state changes and bounded on the intervals considered, so the scalar forward equations and integrals are valid.

We first give an order-uniform bound for Q_S(s) up to a time slightly beyond log(D)/k. Assume C<=D^gamma with fixed 0<=gamma<2/k, including gamma=1/3 in the 3-uniform little-o regime. Let

    beta0=(1-gamma)/(k-1),   beta*=(1-gamma)/(k-2),   c=1-1/k.

Choose fixed beta_goal with 1/k<beta_goal<min(beta*,1/(k-1)). This is possible since gamma<2/k and k>=3. Define property P(beta): for every fixed J, Q_S(s) is bounded by a constant depending on k,gamma,beta,J, uniformly in N,D, S with |S|<=J, 0<=s<=beta log D.

**Base.** By weighted Bonferroni, the union hazard is at least j-binomial(j,2)C/a_s; therefore

    Q_S(s) <= exp(binomial(j,2) C/((k-1)a_s)).

For s<=min(beta0,beta_goal) log D, C/a_s<=1. This proves P at that time. If beta0>=beta_goal, no extension is necessary.

**Extension lemma.** Suppose P(beta_old), where beta_old<beta_new<=beta_goal and

    eta=1-gamma-(k-2)beta_new-c(beta_new-beta_old)>0.          (3)

Put delta=beta_new-beta_old. For every fixed j, (1)'s union-hazard lower bound applied after beta_old log D yields

    A_j := sup_{0<=s<=beta_new log D, |S|=j} Q_S(s)
          <= L_j D^(c delta j).                                (4)

Indeed the old-time Q_S is bounded by P(beta_old), and subsequent normalized growth rate is at most cj. For earlier times the same bound holds. If a size is unavailable in the finite graph, take the supremum as zero; alternatively N tends uniformly to infinity since D(k-1)<=C(N-1), so all finitely many sizes used below exist for large D.

In (2), edges entirely in S number at most binomial(j,k) by simplicity. Edges with t=|e \ S| in 1,...,k-2 each contain a pair of S, so for each t their count is at most binomial(j,2) C. Thus for constants K_j,

    Q'_S(s) <= (K_j/a_s) Q_S(s)
              +(K_j C/a_s) sum_{t=1}^{k-2} alpha_s^t A_{j+t}.

Since beta_new<1/(k-1), integral_0^(beta_new log D) 1/a_s ds is bounded (in fact little-o(1)). Integrating with the scalar integrating factor, and using k-1-t>=1, gives for sufficiently large D

    A_j <= L'_j + L'_j sum_{t=1}^{k-2}
                       D^(gamma-1+(k-1-t)beta_new) A_{j+t}.      (5)

The constants are independent of N and D and can depend on each fixed j. For every t>=1 the exponent of the weight in (5), plus c delta t, is at most -eta: subtracting the t=1 expression loses (t-1)(beta_new-c delta)>=0. In particular all these weights are bounded.

Expand (5) at most n levels for a fixed j<=J. Each intermediate constant contribution is bounded independently of D; the number of paths and all involved sizes are bounded by constants depending on n,J,k. At a terminal size j+t_1+...+t_n use (4). The exponent of D along that tail is at most c delta j-n eta. Choose a fixed n>c delta J/eta. The tails then tend to zero. Consequently A_j is bounded for every fixed j<=J, proving P(beta_new). The iteration uses only finitely many enlarged sizes, even though no uniform bound in j is assumed.

**Finite stages.** Starting at beta0, choose a fixed positive fraction theta<(k-2)/(k-2+c), and let each next beta be min(beta_goal,beta_old+theta(beta*-beta_old)). Then (3) holds because (k-2)(beta*-beta_new)>c(beta_new-beta_old). The uncapped sequence converges geometrically to beta*>beta_goal, so finitely many stages reach beta_goal. In each stage P applies to every fixed J, allowing the finitely enlarged sizes needed by the next stage. This proves P(beta_goal) with no circular use of a bound at larger j.

Now let T=-log p=log(lambda D)/k. For compact positive activity intervals, T<=beta_goal log D for sufficiently large D. Returning to (2) with the now-proved uniform bounded Q_S for every needed fixed size, we get

    0 <= Q'_S(s) <= O_{j,k,gamma}((1+C alpha_s)/a_s).

Since integral_0^s 1/a_t dt <=1/((k-1)a_s) and integral_0^s alpha_t/a_t dt <=alpha_s/((k-2)a_s), for s<=T,

    1 <= Q_S(s) <= 1+O_{j,k,gamma}((1+C alpha_s)/a_s).          (6)

In particular this improves the earlier worst-case C/a_s error even at times for which C/a_s is large. The proof uses simplicity (bounded internal edges), fixed k>=3, exact marginal hazard, and C<=D^gamma, gamma<2/k. It does NOT assert independence of many vertices or a union bound over N.

## 2. Conditional second moment and singleton square rate

Fix a vertex v and condition on v alive at time s<=T. Put d=d_s(v), a=a_s, alpha=alpha_s. There are D original incident edges, each with conditional survival probability q_e/alpha. By (6), E[d|v alive]>=a. For E[d^2|v alive], ordered pairs of distinct incident edges that meet only at v have union size 2k-1. Their conditional survival is at most alpha^(2k-2)(1+O((1+C alpha)/a)), giving total at most a^2+O(a(1+C alpha)). Ordered pairs sharing another vertex number at most (k-1)DC. Because distinct simple k-edges have union size at least k+1, the conditional survival of each such pair is O(alpha^k) by P(beta_goal), not merely O(alpha^(k-1)). Their total is O(DC alpha^k)=O(a C alpha). The D diagonal terms contribute O(a). Hence

    E[(d-a)^2 | v alive] <= K a (1+C alpha).                  (7)

This uses the lower bound on E d to subtract 2a E d.

We next derive a deterministic bound in any current alive state, summing over its vertex set V_s. Put x_v=|d_v-a|/a and w_v=(d_v-a)_+/(a d_v) if d_v>0, zero otherwise. For an available edge e,

    1/a-r_e <= sum_{u in e} w_u.

Indeed the left side is the largest of the nonnegative endpoint cap differences, or zero. Thus b_v=1-d_v/a+sum_{e contains v}(1/a-r_e) <= x_v+S_v, where S_v=sum_{e contains v}sum_{u in e}w_u. If d_v>2a, then x_v>1 and b_v^2<=1<=x_v^2. If d_v<=2a, using (x+S)^2<=2x^2+2S^2 and Cauchy over the k d_v literal incident neighbor slots gives

    b_v^2 <= 2 x_v^2 + 4 k a sum_{e contains v}sum_{u in e} w_u^2.

This also bounds the high-degree case. Summing and interchanging the incidence sums gives exactly

    sum_v sum_{e contains v}sum_{u in e} w_u^2
      = k sum_u d_u w_u^2.

Since a d_u w_u^2=(d_u-a)_+^2/(a d_u)<=x_u^2 when d_u>a and the left side is zero otherwise,

    sum_v b_v^2 <= (2+4k^2) sum_v x_v^2.                      (8)

The pointwise premise, scalar denominator inequality, Cauchy and full finite adjacency summation have a rational Lean certificate (see below). Taking expectations and using exact marginal alpha with (7),

    Y(s):= E sum_{v alive} b_v(s)^2
            <= K N alpha_s (1+C alpha_s)/a_s
            =: Ybar(s).                                      (9)

The constant K can be chosen uniformly over s<=T, H, N and lambda in the prescribed compact interval. Write B(s)=sum_alive b_v, X(s)=E B(s). The Cauchy inequality on the joint state and vertex measure gives X(s)^2<=N alpha_s Y(s).

## 3. Direct entropy with a square-integral loss

Stop the process at T=-log p, let M be the selected matching and F the singleton deletion set. Denote b=E|F|=integral_0^T X(s) ds, m=E|M|, Q=Np, and J=integral_0^T (T-s)X(s) ds. The uncovered set consists of F and the alive vertices disjointly, so

    k m = N-Q-b.

The edge-rate sum R(s) and B(s) satisfy kR+B=A(s), the number alive. The total rate Lambda=R+B, and exact marginal survival gives E A(s)=N alpha_s. Therefore

    E integral_0^T Lambda ds = (N-Q)/k+(k-1)b/k,
    k E sum_{selected edges} s_e = N-(T+1)Q-bT+J.            (10)

The second equality follows from integral s e^(-s) ds and integral s X(s) ds=bT-J.

Define the positive deterministic function W(s)=sqrt(Ybar(s) e^(T-s)) and I=int_0^T W(s) ds. Then X(s)<=sqrt(Q) W(s), so

    b <= sqrt(Q) I.                                           (11)

The new reference law on labelled jump histories is as follows. First sample M from its actual marginal. Independently include each uncovered vertex in F with probability theta=b/(Q+b). Give each edge label an independent time with density e^(-s)/(1-p) on [0,T]. Give each singleton label an independent time with density g(s)=W(s)/I. These prescriptions yield a normalized reference law, with F empty if b=0. The reference can give positive density to infeasible histories, but every actual positive-density history has positive reference density. W is continuous and positive on this compact time interval for large D, so its log is bounded for each finite graph.

The actual path density with counting measure on (M,F) and Lebesgue measure on their individually labelled times is exp(-integral Lambda) times the product of the actual jump rates. Sorting the times reconstructs the path and preserves Lebesgue measure separately on each order chamber; no factorial occurs. Expected negative log rates are integrals of -r log r over the finitely many labelled jump types. All are finite on the time interval, since rates are bounded by one (a_s grows uniformly to infinity) and -x log x extends continuously to zero. Thus relative entropy against the reference is legitimate. Keep the singleton jump entropy instead of dropping it:

    H_path >= E integral Lambda + m log D
              -(k-1) E sum_edge s_e
              + integral E sum_alive (-b_v log b_v) ds.

The reference cross entropy upper bound is

    H_path <= H(M)+E_F+E sum_edge s_e+m log(1-p)
              + integral X(s)(-log g(s)) ds,

where E_F=(Q+b) h(b/(Q+b)) is exactly the expected singleton-set cross entropy, because F is a subset of the actual uncovered set. Here h is binary entropy, with continuous endpoint conventions. The Gibbs variational inequality log Z>=H(M)+m log lambda, (10), and log(lambda D)=kT imply

    log Z >= (N/k)[log(lambda D)-(k-1)]
             +(k-1)Q/k+(k-1)b/k-J-E_F-m log(1-p)+L,           (12)
    L := integral E sum_alive b_v log(g(s)/b_v) ds.

All bT terms cancel. No distributional independence is attributed to the actual jump times.

At a time with X(s)>0, apply concavity of log under the probability on state-vertex pairs with weights b_v/X(s). It gives E sum b_v log b_v <= X log(Y/X), where Y=E sum b_v^2>0. Hence, using Y<=Ybar and g=W/I,

    E sum b_v log(g/b_v) >= X log(g X/Y)
      >= (T-s) X + X log(X/(I W)).

At X=0 both sides are interpreted as zero. Integrate and use relative entropy for the normalized time densities X/b and W/I (if b>0):

    L-J >= integral X log(X/(I W)) ds
         >= b log(b/I^2) >= -I^2/e.                           (13)

The last inequality is the scalar minimum of x log x, valid also at b=0. This cancels the adverse time integral J without a factor of T multiplying b. Applying -log(1-p)>=p and k m= N-Q-b in (12), the remaining b coefficient is (k-1-p)b/k>=0. We obtain the finite lower pressure bound

    log Z >= (N/k)[log(lambda D)-(k-1)] + Q
             -Np^2/k - E_F - I^2/e.                           (14)

The scaled algebra of (12) and (14) is separately checked in Lean. In particular there is no replacement of the actual source matching by a hypothetical matching with exactly Q vacancies.

For clarity, if r=I/sqrt(Q), then b/Q<=r and

    E_F = b log(1+Q/b)+Q log(1+b/Q)
        <= Q r [1+log(1+1/r)]

with the r=0 convention, since the right side is increasing in r. So (14) has relative error at most p/k+r(1+log(1+1/r))+r^2/e at scale Q.

## 4. Integrating the new error

From (9),

    W(s)^2 = Ybar(s) e^(T-s)
           = K N/(D p) alpha_s^(3-k) (1+C alpha_s).

Using sqrt(1+C alpha)<=1+sqrt(C) alpha^(1/2), integration gives the following bounds on I^2/(Np), with constants depending on fixed k,gamma and the compact activity interval:

* k=3: O((T^2+C)/(D p^2)). The two integrals are T and at most 2 sqrt(C). Because D p^2 is of order D^(1/3), this tends to zero if C=o(D^(1/3)).
* k=4: O((p^(-1)+C T^2)/(D p^2)). The two integrals are O(p^(-1/2)) and sqrt(C) T. This tends to zero for every fixed gamma<1/2.
* k>=5: O(1/(D p^(k-1)) + C/(D p^(k-2))) = O(p+C p^2). The two integrals are O_k(p^(-(k-3)/2)) and O_k(sqrt(C) p^(-(k-4)/2)). This tends to zero for every fixed gamma<2/k.

In all stated cases r=o(1), so E_F=o(Np), I^2=o(Np), and Np^2=o(Np). Equation (14) proves the sharp lower correction. The distinction between k=3 and k>=4 arises in the early-time integral of the codegree term; this argument does not assert the gamma<2/3 lower pressure for k=3.

## 5. Upper pressure with a remaining-tile factor

For completeness the improved upper bound also holds when gamma<2/k. For a fixed matching size m, put u=N-km, B=m+u. A uniform matching of size m, followed by uniform random ordering of its m k-tiles and u singleton tiles and uniform roots in each, has augmented entropy log P_m+log B!+m log k. Chain-rule encoding by types, roots and tiles has type cost <=log binomial(B,m) and root cost <=B log(N/B)+log B!, since at rank j the expected remaining vertex count is N(1-j/B). These bounds remain valid when conditioning on the reveals.

At a k-tile reveal of rank j (probability m/B), condition on the actual matching and uniform root in its km covered vertices. Set x=(B-1-j)/(B-1). The actual root tile contributes one candidate. A good alternative through the root meets k distinct actual tiles, so all of its other k-1 tiles must avoid the j preceding tiles; the probability of this is at most x^(k-1) by the without-replacement formula (zero if there are too few tiles). **A distinct bad alternative meets at least two actual tiles**, since the root tile has size k and H is simple. Thus it requires at least one other tile to survive, probability at most x. Each bad edge can be charged to some pair inside an actual k-tile, so there are at most m binomial(k,2) C bad edges and at most k times as many root incidences. The average bad degree at a matched root is at most K_0 C, K_0=binomial(k,2). Conditional Jensen and averaging roots gives expected log candidate count at most

    log(1+D x^(k-1)+K_0 C x).                                 (15)

The added x factor is the improvement over the constant KC in A81/A9. The root law and the preceding tile order are independent conditional on the actual root tile, and the availability bound is used under the actual reveal law, not under an independent posterior. Summing ranks, the increasing grid function has mean at most its integral plus its range/B. After multiplying by m, the extra error is O(log(D+1)) since C<=D (one may replace a looser supplied bound by D). Cases m=0 or B<2 are trivial; for large D all nonempty matching classes have B>=2.

The integral of (15) is bounded by

    log D-(k-1) + J_{k-1}(1/D) + J_{k-2}(K_0 C/D),
    J_l(z)=integral_0^1 log(1+z/x^l) dx.

This follows from log(1+A+B)<=log(1+A)+log(1+B). Splitting at x=z^(1/l) gives J_l(z)=O_l(z^(1/l)) for l>=2 and J_1(z)=O(z log(e/z)). Therefore both correction integrals are o(p) for gamma<2/k, including k=3. In particular the k>=4 threshold comes from (1-gamma)/(k-2)>1/k.

Subtract log B!+m log k, use log binomial(B,m)<=B log B-m log m-u log u, and add m log lambda. With y=u/N this gives

    log(lambda^m P_m)/N <= Phi(y) + o(p)+ O(log(D+1)/N),
    Phi(y)=(1-y)/k [log(lambda D/(1-y))-(k-1)] - y log y.

The errors are uniform in m. Summation over m costs at most log(N+1)/N. The exact degree identity D(k-1)<=C(N-1) bounds these two finite-size errors by O((C/D)log D)=o(p): since gamma<2/k, 1-gamma>1/k for k>3 and the strict inequality gamma<2/3 suffices when k=3. Concavity maximizes Phi at lambda D y^k=1-y, hence y=p+O(p^2) and the maximum equals (log(lambda D)-(k-1))/k+p+O(p^2). This completes the upper bound and the pressure theorem.

## 6. Mean, large deviations, and consequence for larger-codegree research

Convex differentiation on an enlarged compact log-activity interval gives the mean vacancy, exactly as in the two earlier manuscripts: the pressure after subtracting its affine leading part and dividing by N D^(-1/k) converges uniformly to e^(-t/k) for t=log lambda; differentiable convex secants squeeze the derivative, which is -E_lambda U/(k N D^(-1/k)). The exact MGF identity E_lambda e^(tU)=e^(tN) Z_H(lambda e^(-kt))/Z_H(lambda) gives normalized log MGF limit e^t-1. The scale Np tends uniformly to infinity. Chernoff and tilted-law concentration as in A9 establish the neighborhood LDP, including a=0 by approximation from positive a. No variance or local vacancy assertion follows automatically.

As one application, Lee Appendix B's regular lifting can now be used with k=s+1>=4 and any fixed b=D^a with a<2/(k-2). For a D-regular linear s-uniform input, the lift has degree Db and pair-codegree b, thus exponent a/(1+a)<2/k. The lift's average vacancy upper bound implies an input maximum matching deficit O(N_input D^(-(1+a)/k)), approaching exponent 1/(s-1) from below. This observation is not claimed to improve the best existing near-perfect matching bounds; it locates the new sufficient exponent relative to the source's conditional lifting program. The stronger target of Lee Proposition B.2 (pair-codegree exponent 1-1/(k-2) for arbitrary k) is NOT resolved by this theorem for k>=5 in general. For k=4 that conditional target exponent 1/2 is a boundary not proved here.

## 7. Verification scope and obligations

[RefinedHazard7.lean](../sims/RefinedHazard7.lean), exact Git blob 80bbc50a50e194e5b2c1b77ab85dfe2169156094, compiled locally using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean --error=hasSorry. Nine named axiom reports contain only propext, Classical.choice, Quot.sound (adj_length uses only propext, Quot.sound). The certificate proves Cauchy over actual lists, adjacency-slot lengths and the literal threefold incidence count from a Bool incidence matrix, the high/low degree square bound and its global aggregation, the denominator-cleared weight inequality, the tail-exponent inequality and the exact pressure cancellation. These are rational finite inequalities. The analytical real-rate instantiation, CTMC differential hierarchy, finite-stage asymptotic argument, logarithmic entropy inequality and pressure-to-mean passage are not kernel-formalized in Std; they have explicit analytic proofs above.

Independent reviewers should especially check (2) with the time-dependent random rates; the finite-stage induction (3)-(5) without a uniform-in-j assumption; the simplicity-based extra alpha in (7); exact singleton square aggregation (8); the reference entropy signs and density normalization in (12)-(13); and the availability factor x in (15). The source scope/priority decision for the original Q9.2 is recorded separately in the [independent review](independent-review-agent7.md). This strengthened theorem is author-level pending independent review, not a separately verified original question.
