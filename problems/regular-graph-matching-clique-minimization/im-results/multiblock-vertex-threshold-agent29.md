# Sharp vertex-connectivity threshold for arbitrary fixed sparse near-clique networks

Agent 29, 2026-12-11. Author-level continuation of [multiblock-profile-agent29.md](multiblock-profile-agent29.md), exact profile (1), and the earlier [two-lobe connectivity theorem](sharp-connectivity-thresholds-agent29.md).

## Theorem

Let n tend to infinity through even integers, d=n-1 odd. Let G_n be a simple d-regular graph admitting a partition into a fixed number b>=2 of blocks of orders n+l_i, with bounded signed integer offsets l_i, and O(n) interblock edges. Let s_n be bounded with liminf s_n>=0, z_n=4n/(log(8n)+s_n)^2, and Delta_n=log Z_{G_n}(z_n)-(|V(G_n)|/n) log Z_{K_n}(z_n). Put
  a_V = the unique positive root of 2a-exp(-2a)=3-4 log 2,
which lies in (0.35,0.36) as established previously.

For any such sequence with Delta_n<=0 eventually,
  limsup vertex_connectivity(G_n)/(n-1) <= a_V.
This is sharp as a supremum: the previous two equal lobes of order n+1 and independent cross ports attain every fixed alpha<a_V with suitable strictly positive bounded offset s (hence activity strictly below c_d). For every epsilon>0 the inequality Delta_n>0 holds for all sufficiently large n in this model when vertex connectivity >=(a_V+epsilon)(n-1), uniformly over the prescribed bounds and nonnegative bounded offsets.

Moreover if Delta_n<=0 and vertex connectivity/(n-1) tends to a_V, then on every convergent profile subsequence the limiting offset s is zero, every positive-mass hub is pure (all but o(n) of its neighbors in a single block), and after moving finitely many pure hubs to their destinations the blocks all have order n+1, the scaled cut degree of each block tends to a_V, and the maximum external degree is o(n). Thus the sharp barrier is attained only by a sublinear-hub profile up to reassignment. This is not a theorem about graphs lacking a fixed sparse near-clique partition.

## 1. Random integer offsets encode the hub profile

Use the convergent profile construction in the multiblock theorem. For each macroscopic hub h its neighborhood probability vector p_h=(p_hi) sums to 1, and its original block is o(h). Let b_h=1-p_{h,o(h)}. The sum of b_h is finite (<=lim k/n). Independently assign each hub h a random destination J_h with probabilities p_hi. By the first Borel–Cantelli lemma only finitely many hubs move from their original blocks almost surely. Set
  X_i=l_i+sum_h (1_{J_h=i}-1_{o(h)=i}).
This is an integer-valued random variable with finite second moment: its random move count is a sum of independent Bernoulli variables of summable means and variances, and |X_i-l_i| is bounded by the move count. In fact sum_i X_i=L=sum_i l_i almost surely.

Write mu_i=E X_i=l_i+I_i-B_i, v_i=Var(X_i)=sum_h p_hi(1-p_hi), and r_i=R_i, the nonhub residual cut mass from the profile theorem. Its missing-capacity inequality is
  mu_i>=-r_i, r_i>=0.
The parity expectation is
  E(-1)^X_i=(-1)^{l_i} prod_h (1-2 gamma_hi),
where gamma_hi=b_h for original block i and p_hi otherwise. This follows for finite hub sets by independence and in the limit by dominated convergence. The profile Q_i=e^{-2r_i} prod_h(1-2 gamma_hi). Also sum_i v_i=J, the total neighborhood impurity, and sum_i r_i=2R.

With c=log2/2-1/4>0 and E=e^{-s} in (0,1], the exact multiblock profile limit therefore decomposes into
  lim n Delta_n = sum_i F(mu_i,v_i,r_i,E;X_i),
  F = c mu + r/4 + v/4 - E/8 [1-e^{-2r} E(-1)^X].       (1)
Crucially there are no remaining graph-dependent terms outside these local quantities. We prove that every local term is strictly positive whenever r>a_V under the sole constraint mu>=-r; it is nonnegative at r=a_V.

## 2. Optimal integer distribution at fixed mean

Fix r>=1/3 and E<=1. Let w=E e^{-2r}. On the integers the function
  g(x)=x^2/4 + w (-1)^x/8
has discrete second difference 1/2-w(-1)^x/2>0. Its continuous piecewise-linear interpolation is convex with strictly increasing slopes. If mu=m+theta, m integer and 0<=theta<=1, Jensen gives E g(X)>= (1-theta)g(m)+theta g(m+1), with equality only if X is supported on the two neighboring integers (at integer mean, X must be deterministic). Subtracting mu^2/4 gives the exact lower envelope
  F >= c(m+theta)+r/4+theta(1-theta)/4
            - E/8 [1-e^{-2r}(-1)^m(1-2theta)].           (2)
This envelope is strictly concave in theta on each unit interval. Therefore its minimum over mu>=-r occurs at the left boundary or an integer. It increases by 2c when m is increased by 2 at fixed theta. The factor subtracted in (2) is nonnegative, so replacing E by 1 can only decrease the envelope.

For 1/3<=r<1, admissible integer means m are >=0. The best even and odd integer candidates are respectively
  F_0(r)=r/4-(1-e^{-2r})/8,
  F_1(r)=c+r/4-(1+e^{-2r})/8.
The first is strictly positive for r>0 since 1-e^{-2r}<2r. The second is strictly increasing, vanishes exactly at r=a_V, and is positive above it.

It remains to check the fractional boundary mu=-r. There m=-1, theta=1-r and eight times the lower envelope at E=1 equals
  f(r)=(6-4 log2) r-2r^2-1+(1-2r)e^{-2r}.             (3)
This is strictly positive on [1/3,1]. Indeed
  f'(r)=6-4 log2-4r+(4r-4)e^{-2r},
  f''(r)=-4+(12-8r)e^{-2r},
  f'''(r)=16(r-2)e^{-2r}<0.
Thus f'' strictly decreases on this interval. Also f'(1/3)>0, since log2<7/10 and e^{-2/3}<3/5. It follows that f' can switch from positive to negative at most once: f' is either decreasing throughout, increasing throughout, or increasing then decreasing. Hence the minimum of f is at one of the endpoints. Both endpoints are strictly positive: use log2<7/10, e^{-2/3}>1/2 at r=1/3, and e^{-2}<1/7 at r=1, giving
  f(1/3) > (6-28/10)/3 - 2/9 -1 +1/6 = 1/90 >0,
  f(1) > 3-28/10-1/7 = 2/35 >0.
The elementary constants follow from the positive atanh series for log2 (2/3<log2<25/36<7/10), the exponential series, and 2/3<log2. Also a_V>1/3 follows from 2/3-e^{-2/3}<1/6<3-4log2, and a_V<1 from monotonicity and the endpoint bound.

For r>=1, use only mu>=-r, v>=0 and E(-1)^X>=-1:
  8F >= r(4-4log2)-1-e^{-2r}
       >=3-4log2-e^{-2}>0.
Together these prove local positivity for r>a_V and nonnegativity at a_V. Equality at a_V forces E=1, mu=1 and X=1 almost surely: the boundary and even candidate are strictly positive, the strictly concave interpolation excludes fractional means, and the strictly convex discrete g excludes nondeterministic integer distributions. Thus v=0.

## 3. Vertex connectivity is controlled by residual mass, not hub capacity

For any fixed finite set of macroscopic hubs remove those actual vertices from G_n. Then, for each block i separately, remove one endpoint of every remaining interblock edge incident to i, say on the side of block i. The number of additional deletions divided by n tends to the corresponding cut mass after removing the finite hub set. Increasing the finite hub set makes that limit tend to r_i: hub–hub edges among finitely many hubs are O(1), so the removed incident mass is exactly B_i+I_i in the limit.

If r_i<1, choose a large enough finite set that the limiting fraction of deletions is <1; then block i still has vertices, and the union of the other blocks still has vertices since b>=2 and they have orders n+O(1). The removal disconnects these sets, proving limsup kappa(G_n)/(n-1)<=r_i. If r_i>=1 the same bound follows simply from kappa<=d. Thus in every convergent profile subsequence,
  limsup kappa(G_n)/(n-1) <= min_i r_i.                    (4)

If a sequence with Delta_n<=0 violates the asserted a_V barrier, pass to a subsequence with kappa/(n-1)>=a_V+epsilon and with all profile quantities convergent as in the multiblock theorem. Its limiting s>=0 and all r_i>=a_V+epsilon by (4). The local positivity just proved contradicts (1). Compactness also gives the uniform eventual assertion.

For equality of the limiting connectivity with a_V under Delta_n<=0, all r_i>=a_V and all local terms are nonnegative, so every term vanishes. Hence r_i=a_V, E=1, mu_i=1, v_i=0 for every i. The identity v_i=sum_h p_hi(1-p_hi) forces every p_hi to be 0 or 1. Thus each positive-mass hub is a pure migration with b_h=1; there are finitely many. Move them to their destination blocks. The new block offsets are precisely mu_i=1 (integer balance), and their external degrees divided by n tend to r_i=a_V. All remaining hubs had vanishing scaled cut degree by convergence of the ordered profiles; each moved hub now has o(n) exterior neighbors, and moving finitely many vertices changes any other vertex's exterior degree by at most O(1). This proves the claimed rigidity.

Sharpness follows from the existing explicit independent-port two-lobe construction (the two cliques of order n+1 minus path-plus-matching defects). For every fixed alpha<a_V it has vertex and edge connectivity ~alpha(n-1) and negative limiting pressure at some fixed s>0.

## 4. Verification and limitations

[BlockVertex29.lean](../sims/BlockVertex29.lean) kernel-checks the eleven rational algebra/strict sign statements underlying the discrete convexity, interpolation, and boundary proof. Analytic Jensen, derivative argument and graph subsequence construction are mathematical proofs, not fully Lean-formalized. The prior multiblock profile theorem is used as a proved author-level lemma. Independent review and scoped external priority remain pending. No new original solution count. The proof deliberately does not infer a comparable EDGE-connectivity bound from r_i: that metric can be large due to hubs, and the exact clique–hub family has edge connectivity d-1 at the source threshold.
