# Near-proper rank-three spaces: second-order pressure with n^(3/2) log² n residual pairs

Agent 31, 2026-12-10. Author-level companion to the [Q9.3 proof](clique-hazard-second-order-director.md) and [weighted extension](independent-review-b-agent31.md). This is not a proof of the zero-singleton lower bound.

## 1. Theorem

Use N=binom(n,2), k_j=binom(j,2), D_j=binom(n−2,j−2). Fix lambda3,lambda4 in compact subsets of (0,infty), lambda5 in a fixed bounded nonnegative interval; zero activity excludes five-point lines. Higher lines have weight 1. Let q0>0 be the solution of

    sum_{j=3}^5 lambda_j D_j q0^k_j = 1,

and x_j=lambda_j D_j q0^k_j, F0=−log q0−sum_{j=3}^5 (1−1/k_j)x_j. Then if Z_near is the weighted count of pair partitions with at most n^(3/2)(log n)^2 two-point lines (of weight 1), including arbitrary larger lines,

    log Z_near = N F0 + O(n^(5/3)/(log n)^(1/10)).             (1)

The same lower bound holds with lines of size <=5. In particular, with a>0 satisfying lambda3 a³+lambda4 a⁶/2=1,

    log Z_near = (n²/2)[(log n)/3−log a−(2/3)lambda3 a³
                                    −(5/6)lambda4 a⁶/2]
                 + lambda5 a^10 n^(5/3)/120 + o(n^(5/3)).    (2)

The coefficients agree with formally setting lambda2=0, but the result permits the stated subcritical number of two-point lines. For the exactly proper count the same expression is a rigorous upper bound with O(n^(8/5)) error by the old uniform residual entropy bound restricted to no singleton profile. The matching lower bound remains open. See [completion theorem](../../kss-proper-linear-space-enumeration/im-results/proper-completion-agent31.md) for a separate exact leading-order result.

## 2. Run the mixed hazard process past the original endpoint

We use the continuous-time process and notation of §§3–4 of A31's independent reconstruction, but choose the mixture by the zero-singleton saddle q0 and switch its type proportions late. Uniformly on the stipulated activity sets q0~a n^(−1/3), x3 and x4 are bounded below by positive constants, x5=O(n^(−1/3)). Put theta_j=x_j initially. For time s let alpha=e^(−s), A_j=D_j alpha^(k_j−1). Choose

    s0=(1/3)log n+(1/10)log log n, alpha0=e^(−s0),
    T=(1/2)log n, p=e^(−T)=n^(−1/2).

Before s0, use the original capped rates theta_j/max(A_j,max_{v in E}d_j(v)) for each live clique. From s0 through T use only triangles, with theta3(s)=1 and theta4(s)=theta5(s)=0. At all times, a surviving pair has singleton-deletion rate equal to one minus its total incident clique rate. Hence every surviving pair has marginal hazard exactly one and survival alpha. Define B_j=theta_j(s) A−k_j I_j>=0 where A is live pair count and I_j total type-j rate; B=sum B_j is total singleton rate. Zero-rate types simply have B_j=0.

Before s0 the existing finite-stage hierarchy applies unchanged (s0<(7/20)log n for sufficiently large n). For every fixed set S of underlying graph pairs, Q_S=P(S survives)/alpha^|S| satisfies

    1 <= Q_S(s) <= 1+O_S(L(s)),
    L(s)=sum_j x_j sum_{r=3}^j n^(2−r) alpha^(−(binom(r,2)−1)).

Constants are uniform in activities, including zero x5: the hierarchy only uses the nonnegative theta coefficients, which sum to one. In particular L0=L(s0)=O(n^(−1/3)(log n)^(9/10)). The previously proved global cap-deficit bound gives

    E B(s) <= C N [n^(−1/2)+ n^(−1)alpha^(−3/2)
                              + n^(−5/3)alpha^(−7/2)], s<=s0.

Integrating this (rather than multiplying the endpoint bound by log n), the first term gives O(n^(3/2)log n); the other terms are O(n^(3/2)(log n)^(3/20)) and O(n^(3/2)(log n)^(7/20)) respectively. Thus b_early=int_0^s0 E B=O(n^(3/2)log n).

## 3. Triangle-only late survival: no hierarchy needed at the critical endpoint

Any two distinct underlying graph pairs belong together to at most one triangle. For fixed S, on S surviving, summing its marginal pair hazards overcounts each live triangle meeting S in h>=2 pairs by h−1. Since h−1<=binom(h,2), and every triangle rate is at most 1/A3, the overcount is at most binom(|S|,2)/A3, regardless of other pair states. Singleton deletion never contributes overcount. Thus

    0 <= (log Q_S)' <= binom(|S|,2)/(D3 alpha²).

Integrating from s0 gives log Q_S(s) <= log Q_S(s0)+O_S(1/(n alpha²)). For s<=T the second term is bounded, so the exponential inequality yields

    Q_S(s)=1+O_S(L0+1/(n alpha²)).                          (3)

This is valid at alpha=n^(−1/2), even though the relative error need not tend to zero there. This is the reason no infinitely deep hierarchy or new decorrelation theorem is needed.

Condition on a pair v being alive. The expected number d3(v) of live triangles through v is >=A3 by Q_E>=1. Distinct triangles through v share precisely v as a pair, so by (3) the off-diagonal second moment is at most A3²[1+O(L0+1/(n alpha²))]. Diagonal contribution is O(A3), using bounded Q_E. Thus

    E[(d3(v)−A3)² | v live] <= O(A3²(L0+1/(n alpha²))).

The cap-deficit inequality B<=3/A3 sum_{v live}|d3(v)−A3| and Cauchy–Schwarz imply

    E B <= O(N[alpha sqrt(L0)+n^(−1/2)]).

The integral of alpha from s0 to T is at most alpha0, and alpha0 sqrt L0=O(n^(−1/2)(log n)^(7/20)). Therefore b_late=O(n^(3/2)log n), and with b=int_0^T E B, J=int_0^T (T−s)E B,

    b=O(n^(3/2)log n), J=O(n^(3/2)log² n).                 (4)

The expected uncovered pair count U (including deleted singletons and survivors) is Np+b=O(n^(3/2)log n). This is an expectation only; no unjustified conditioning on a rare good event below.

## 4. Entropy lower bound with switching penalty

Let M be selected non-singleton cliques, m_j their expected type-j counts, S_j the expected sum of their selection times, and G the set of singleton-deleted pairs. As in the original path proof, the path density on tile-labelled distinct times is product of transition rates times exp(−integrated total intensity); sorting labelled times gives a unique order, no factorial. Its entropy lower bound is

    H_path >= sum m_j + b + sum_j m_j log(D_j/x_j)
                       − sum_j(k_j−1) S_j − R,

where R is the expectation of the sum of log(theta_j(s)/x_j) over selected non-singleton cliques. Before s0 it vanishes; after s0 only type 3 contributes log(1/x3)=O(1). Since the total expected triangle count after s0 is <=N alpha0/3,

    R=O(N alpha0)=O(n^(5/3)/(log n)^(1/10)).

If x5=0 omit the type and its terms. Reference law as in A31 §4: M has its actual marginal; each uncovered pair independently in G with probability b/(Np+b); tile times independent density e^(−s)/(1−p) and singleton times independent density e^(s−T)/(1−p). Cross entropy upper bounds H_path by

    H(M)+E_G+sum S_j+J+(sum m_j+b)log(1−p),

where E_G=(Np+b)h(b/(Np+b))<= (Np+b)log 2. This reference is normalized independently of chronology; the actual paths are in its support. The compensator identities still hold with time-varying theta:

    sum k_j m_j=N(1−p)−b,
    sum k_j S_j=N[1−(T+1)p]−Tb+J.

Let tau=−log q0. Since log(D_j lambda_j/x_j)=k_j tau, the same cancellation now gives

    H(M)+sum m_j log lambda_j
      >= N(tau−1)+Np[(T+1)−tau]+b(T−tau)+sum m_j+b
          −2J−E_G−R−(sum m_j+b)log(1−p).

Here T−tau=(1/6)log n+O(1)>0. Moreover the switch moves all mixture mass to the smallest k_j=3, so at every time sum theta_j(s)/k_j >= sum x_j/k_j. The expected rate identity yields

    sum m_j+b
     = N int_0^T alpha sum theta_j(s)/k_j ds
                         +sum_j (1−1/k_j)b_j
     >= N(1−p)sum x_j/k_j,

where b_j=int E B_j and all b_j>=0. Dropping nonnegative terms and using (4) proves

    H(M)+sum m_j log lambda_j
       >= N F0−O(n^(5/3)/(log n)^(1/10)).                  (5)

This establishes pressure at the near-zero monomer saddle without choosing an invalid zero singleton rate.

## 5. Restrict to few monomers without losing the pressure

The expected U bound by itself is insufficient to condition entropy on U small, because the cost of rare bad paths times their entropy may be too large. Instead apply an artificial, very strong monomer penalty. Let w=n^(1/6)/(log n)^(3/2), and consider the weighted partition function Z_star with two-point activity exp(−w). The Gibbs variational lower bound using the actual M distribution is (5) minus w E U, and w E U=O(n^(5/3)/(log n)^(1/2)). Thus log Z_star >= NF0−O(n^(5/3)/(log n)^(1/10)).

The contribution to Z_star from U>m=n^(3/2)log² n is at most exp(−wm) times the partition function with two-point activity 1, all other activities fixed. Its logarithm is <=NF0+O(n^(5/3))−n^(5/3)(log n)^(1/2) by the already-established positive-activity upper bound. This is exponentially negligible relative to the lower bound. On U<=m, exp(−wU)<=1, so removing that penalty can only increase the restricted count. This proves the claimed lower bound, with only 3/4/5-point non-singleton lines.

For the upper bound, use the uniform residual tile entropy upper argument of A31 §5 with two-point activity lambda2=n^(−1/6). Its proof is valid without a positive lower bound on lambda2: for positive lambda2 the exact KL identity holds, the saddle q remains Theta(n^(−1/3)), x5=O(n^(−1/3)), the same upper error O(n^(8/5)) follows, and the large-line product estimate is unchanged. The change in NF from F0 is O(n^(3/2)): the saddle pressure derivative with respect to lambda2 is q (differentiate the saddle or use the variational maximum), q=O(n^(−1/3)) uniformly for 0<=lambda2<=n^(−1/6). Hence log Z(lambda2)<=NF0+O(n^(8/5)). For U<=m, lambda2^U>=exp(−(1/6)m log n), so the unpenalized restricted log count is at most NF0+O(n^(8/5)+n^(3/2)log³ n). This proves (1).

The q0 expansion is the earlier weighted saddle calculation with lambda2=0: setting q0=a n^(−1/3)(1+delta), delta=O(n^(−1/3)), the first-order root variation from the K5 term is (3X3+6X4)delta=−lambda5 a^10 n^(−1/3)/6+O(n^(−2/3)). The coefficient of −delta in F0 is 1+2X3+5X4=3X3+6X4. Substitution gives (2). For exactly U=0, use the same upper argument with lambda2=0 and the profile entropy missing its singleton term; no lower claim.

## 6. Consequences and frontier

At unit activities, put a=(sqrt(3)−1)^(1/3). The weighted near-proper ensemble has

    log count = (n²/6)(log n+log c)+ (a^10/120)n^(5/3)
                      + O(n^(5/3)/(log n)^(1/10)).

Relative to all linear spaces, this gives exact exponential-scale probability

    log P(L2<=n^(3/2)log² n) = −(a/2)n^(5/3)+o(n^(5/3)).

The construction reduces the expected residual size to O(n^(3/2)log n), approaching the triangle packing scale. It does not show a bound on the maximum residual degree, exact completion, independence of residual edges, or a CLT. The polynomially sparse reopening theorem for the leading proper count is too costly at second order. A sharper local completion or entropy-preserving transformation is the next obstacle.

The full analytic proof requires independent review. This companion does not add a separately counted original solution.
