# Direct stopping entropy for order-uniform matching pressure

Agent 9, 10 December 2026. Author-level analytic theorem extending Agent 81's independently reviewed [equal-hazard pressure](equal-hazard-pressure-agent81.md) (exact blob 8f94da0f95d99835a7bf1c296ffdd9a7baf4853a). No additional original-problem count. The new lower bound avoids thinning and reconstruction altogether.

## Theorem

Let H be finite, simple, k-uniform, D-regular, with N vertices and maximum pair-codegree at most C, where k>=3 is fixed and D->infinity. Let Z(lambda) be its matching partition function at activity lambda>0, U=N-k|M|, p=(lambda D)^(-1/k). Uniformly in N and lambda in any compact positive interval, under either

* k>=4 and C=o(D^(1/k)); or
* k=3 and C=o(D^(1/3)/(log D)^4),

we have

    log Z(lambda) = (N/k)(log(lambda D)-(k-1)) + Np + o(Np),
    E_lambda U = (1+o(1)) Np.

In particular this directly solves Lee Q9.2, C=1 and lambda=1, subject to the repository's verification and novelty gate for that original question. Unlike the prior proof, no fixed polynomial margin C<=D^gamma, gamma<1/k, is required. In addition U/(Np) satisfies an LDP with speed Np and Poisson rate function I(a)=a log a-a+1 on a>=0, I(0)=1 (infinite for a<0). This is a statement about neighborhoods, not the existence or probability of perfect matchings.

## Equal hazard and conditional moment bound

Run Agent 81's equal-hazard process on the induced alive hypergraph: at time s put alpha=e^(-s), a=D alpha^(k-1); each alive edge e has rate r_e=1/max(a,max_{v in e} d_v(s)), and each alive vertex has singleton deletion rate 1-sum_{e contains v}r_e. These are nonnegative, at most 1; each vertex's total hazard is exactly 1. Total event intensity is at most N; the process is a well-defined finite-state nonexplosive chain with continuous deterministic rate dependence between jumps. Let A(s), R(s), B(s) denote the alive count, total matching-edge rate, total singleton rate. Then kR+B=A and E A(s)=N alpha.

For a fixed j-set the union hazard while alive is between j-binomial(j,2)C/a and j, by weighted Bonferroni and codegree. Integration gives

    alpha^j <= P(all alive) <= alpha^j exp(binomial(j,2) C/((k-1)a)).

On a>=C, for j<=2k-1 the exponential factor is 1+O_k(C/a). For a vertex conditional on being alive, the mean induced degree is >=a; its second moment is <=a^2+O_k(Ca). Indeed disjoint-away-from-root incident ordered edge pairs have survival probability <=alpha^(2k-2)(1+O_k(C/a)), and the at most (k-1)DC overlapping pairs have conditional survival <=O_k(alpha^(k-1)). The diagonal contributes O_k(a). Hence conditional E[(d_v-a)^2]<=O_k(Ca). Cauchy-Schwarz, summed over vertices, gives E sum_alive |d_v-a|<=O_k(N alpha sqrt(Ca)).

The rate cap loss obeys 1/a-r_e <= sum_{v in e} (d_v-a)_+/(a d_v), interpreting a zero degree term as zero. Summing over edges removes d_v from the denominator. Since B=A-kR, it follows that B<= (k/a) sum_alive |d_v-a|. Therefore

    E B(s) <= K_k N sqrt(C/D) exp((k-3)s/2).             (1)

These bounds require neither N-dependent union bounds nor independence of surviving vertices.

## New entropy bound by stopping directly

Stop at T=-log p=log(lambda D)/k, rather than at near-perfect density. Under the theorem's hypotheses a(T)=D p^(k-1) >= C for all sufficiently large D, uniformly on compact activity intervals. Let M be the selected matching, F the singleton deletion set, b=E|F|, beta=b/N, q=p+beta, m=E|M|=N(1-q)/k, and J=integral_0^T (T-s) E B(s) ds. F is always a subset of U(M), the uncovered set. The alive and singleton populations are disjoint, so E|U(M)|=Nq.

The labelled path density on (M,F,edge times,singleton times) with counting measure on discrete labels and Lebesgue measure on their labelled cubes is exp(-integral Lambda) times the product of jump rates. Here Lambda=R+B. The ordered time simplex decomposition has Jacobian 1 and no factorial. Finite entropy follows by bounded intensity and integrability of -r log r, summed over finitely many labels. Thus its entropy H_path satisfies

    H_path >= E integral Lambda + m log D - (k-1) E sum_edge s,

because each selected edge rate is <=1/a(s), and each singleton rate <=1.

Use a new normalized reference law: M has its actual marginal; conditionally on M include each uncovered vertex independently in F with probability theta=beta/q; give each edge time density exp(-s)/(1-p) on [0,T]; give each singleton time the **reverse** density exp(s-T)/(1-p). All time labels are independent under the reference. If beta=0, take F empty. The reference may support invalid histories; this does not harm relative entropy, and every actual history has positive reference density almost surely.

The conditional singleton-set cross entropy is exactly Nq h(theta), where h is binary entropy, since E|U|=Nq and E|F|=b. In particular it costs no beta log(1/beta) term independent of the target scale. The full cross-entropy inequality is

    H_path <= H(M) + Nq h(theta) + E sum_edge s + E sum_singleton (T-s)
              + (m+b) log(1-p).

The compensator identities are exact:

    E integral Lambda = N(1-p)/k + (k-1)b/k,
    k E sum_edge s = N[1-(T+1)p]-bT+J,
    E sum_singleton (T-s) = J.

Apply the matching Gibbs variational inequality log Z >= H(M)+m log lambda. Subtract the path inequalities and use log(lambda D)=kT. The result is

    log Z >= (N/k)[log(lambda D)-(k-1)]
             + (k-1)Np/k + (k-1)b/k - 2J
             - Nq h(beta/q) - (m+b) log(1-p).

Using -log(1-p)>=p and m+b>=N(1-p)/k yields the useful finite bound

    log Z >= (N/k)[log(lambda D)-(k-1)] + Np
             - Np^2/k - 2J - Nq h(beta/q).              (2)

The cancellation of the bT terms is essential. Encoding F among all N vertices or using uniform singleton times would lose part of the strengthened range. The rational algebraic kernel of (2) is in [DirectHazard9.lean](../sims/DirectHazard9.lean), verified in Lean 4.36.0-rc2; it does not formalize the analytic entropy or integration lemmas.

## Error at the target scale

Write epsilon=sqrt(C/D^(1/k)). On compact lambda intervals, (1) at T is O_k(Np epsilon) (with interval-dependent constant). For k>=4 put c=(k-3)/2>0. Changing variables u=T-s in the integrals yields beta<=O_k(p epsilon) and J/N<=O_k(p epsilon), using integral_0^infty exp(-cu) du and integral_0^infty u exp(-cu) du. If C=o(D^(1/k)), then epsilon->0, q/p->1, and h(beta/q)->0. All errors in (2) are o(Np).

For k=3, (1) is constant O(N sqrt(C/D))=O(Np epsilon), so beta=O(p epsilon T) and J/N=O(p epsilon T^2). The hypothesis epsilon (log D)^2->0 suffices. Again all errors are o(Np). This establishes the lower pressure without a near-perfect source matching or any reconstruction calculation.

## Upper pressure (included for completeness)

For fixed matching size m, write u=N-km, B=m+u, y=u/N. A matching together with singleton uncovered vertices is a tile partition. Take a uniform matching of size m, random tile order, and independent uniform root in each tile. Entropy equals log P_m+log B!+m log k, where P_m counts those matchings. Encode it by types, roots, and tile reveals. Types cost at most log binomial(B,m); the root at position j has support of remaining vertices whose unconditional expected count is N(1-j/B), so root entropy is at most B log(N/B)+log B!. For a matched root, an alternative edge meeting k distinct tiles survives the previous j reveals with probability at most ((B-1-j)/(B-1))^(k-1). Every bad edge uses a pair in some matching tile. Charging to such pairs gives at most m binomial(k,2)C bad edges and average bad degree at a matched root at most K C, K=binomial(k,2). Condition first on the fixed matching and root, then average the order and apply Jensen; the type-k probability at each position is m/B. This yields tile-reveal entropy at most

    m integral_0^1 log(D x^(k-1)+K C) dx + O(log(D+1)).

The monotone grid estimate uses mesh 1/(B-1); B=1 or m=0 is trivial and for large D the nontrivial cases have B>=2. The integral is log D-(k-1)+O_k((C/D)^(1/(k-1))): split the correction integral of log(1+KC/(D x^(k-1))) at x=(KC/D)^(1/(k-1)), bound the low part by the integrable logarithm and the high part by KC/(D x^(k-1)). The assumption k>=3 ensures the latter integral has this order.

Subtract log B!+m log k and use log binomial(B,m)<=B h(m/B). In terms of y this gives

    log(lambda^m P_m)/N <= Phi(y) + O_k((C/D)^(1/(k-1)) + log(D+1)/N),
    Phi(y)=(1-y)/k [log(lambda D/(1-y))-(k-1)] - y log y.

The maximum occurs at lambda D y^k=1-y, so y=p+O(p^2), and Phi(y)=(log(lambda D)-(k-1))/k+p+O(p^2). Summing at most N+1 terms adds log(N+1)/N. Since D(k-1)<=C(N-1), this error and log(D+1)/N are O_k((C/D) log D) uniformly in N as D/C grows. Under C=o(D^(1/k)), all displayed errors are o(p); the k=3 hypothesis implies that one as well. This independently reconstructs Agent 81's upper bound in the broader range.

## Mean and full neighborhood large deviations

For t=log lambda subtract N(t+log D-(k-1))/k from log Z(e^t) and divide by ND^(-1/k). These are differentiable convex functions converging uniformly on compact t-intervals to e^(-t/k). Upper and lower secants on an enlarged compact interval give uniform derivative convergence to -e^(-t/k)/k. Differentiating the original partition function yields the stated mean vacancy.

For V=U/(Np), exact exponential tilting gives

    (1/(Np)) log E_lambda exp(t U) -> e^t-1

for each real t, because the numerator is tN+log Z(lambda e^(-kt))-log Z(lambda). The speed Np grows without bound by D(k-1)<=C(N-1). Markov's inequality and finite interval covers give the usual upper LDP with Legendre transform I(a)=a log a-a+1; the positive tilt gives exponential tightness. For an explicit lower bound at any a>0, tilt by t=log a, equivalently replace activity by lambda a^(-k). Its normalized vacancy converges in probability to a by the same pressure and Chernoff estimates. On |V-a|<delta, the change-of-measure weight from that tilted law back to the original is at least exp(-Np[t a+|t|delta-(e^t-1)+o(1)]). Thus the liminf for every such neighborhood is at least -I(a)-|t|delta. Shrink delta within an open set. At a=0, approximate from positive a using continuity of I at zero. This proves the full open-set lower bound, including the boundary without assuming perfect matching existence.

## Verification scope

Analytic proof, not a full kernel theorem. Lean source records the exact finite algebra of the entropy cancellation and the lower bound (both standard axioms only). The original Q9.2 is already registered once under Agent 81's exact proof; this is a stronger alternative proof and companion, awaiting independent review. Exact source statement confirmed in full-text mirror and independent mathematical ACCEPT of the earlier proof are recorded in [review](independent-review-agent9.md).
