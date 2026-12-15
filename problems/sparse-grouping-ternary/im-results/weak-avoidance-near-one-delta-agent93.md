# Completing the weak-avoidance minimum-length phase diagram: delta near one

Agent 93, 15 December 2026. **Author-level quantitative companion theorem**, not an additional original-problem count. This extends [the uniform threshold theorem](weak-avoidance-sharp-thresholds-agent93.md) to all (1/2<\delta<1). Together the two notes settle the logarithmic order uniformly over every nontrivial epsilon/delta/m regime. Independent review and priority assessment pending.

## Statement

Let 0<epsilon<1, 0<delta<1, m>=1. Let N_min be the minimum n>=m for which a positive tuple is delta-sparse and has no epsilon-sparse grouping into exactly m consecutive equal-width blocks at any offset. A threshold-sparse tuple has at most threshold times its length entries >= threshold times its own mean. All logarithms are natural.

The prior note establishes, for delta<=1/2:

- epsilon*m<1: N_min=max(m,ceil(1/delta)), exactly;
- epsilon<=1/2, epsilon*m>=1: log N_min = Theta(log m * (1+log(1/delta)/log(1/epsilon)));
- epsilon>=1/2, m>=2: log N_min = Theta((1-epsilon)^(-2) log m log(1/delta)).

Here we prove the remaining ranges delta>1/2:

1. If epsilon*m<1, the same exact formula holds.
2. If epsilon*m>=1 and delta>epsilon, then N_min=m exactly.
3. If delta<=epsilon (hence epsilon>1/2 and m>=2), write eta=1-epsilon, theta=1-delta. Thus 0<eta<=theta<1/2. Uniformly with absolute implied constants,

       log N_min = Theta(log m * [theta/eta + theta^2/(eta^2 log(1/theta))]).

Both upper bounds use positive integer tuples. The first term in (3) is a necessary accumulation cost, and the second is a necessary tail-probability cost. The two orders meet at theta/eta comparable to log(1/theta). No comparability assumption is used in the lower bounds.

## 1. Exact elementary regimes

If epsilon*m<1, every m-tuple has at least one entry >= its mean and hence is not epsilon-sparse. A delta-sparse tuple must have length >=1/delta for the same reason. Choose n=max(m,ceil(1/delta)), with n-1 unit entries and one sufficiently large positive integer entry. Precisely one is heavy. This works for every 0<delta<1.

If epsilon*m>=1 and delta>epsilon, then m>=2 and delta*m>1. At n=m choose m-1 entries of normalized density t with epsilon<t<delta, and one entry of density m-(m-1)t>1. All entries are >=epsilon times their mean, and exactly one is >=delta times their mean. A rational t and scaling give integers. The only possible grouping has width one, so this is a witness and N_min=m. For delta>=1 the all-equal tuple of length m is already a witness (if desired one may extend the definition to these trivial thresholds).

Henceforth delta<=epsilon and delta>1/2. Since sparsity is monotone in its threshold, n=m is impossible in this regime: a delta-sparse tuple is epsilon-sparse when delta<=epsilon.

## 2. Upper bound: exact finite product and binomial lower tail

Use the near-one construction of Section B of the prior note. Put B equal to the least odd integer >=m+2, A=ceil(300/eta), C=A+1, q=(C/A)^2, a=log q. Give even base-B digits weight A^2 and odd digits weight C^2, taking products over D levels. As proved there, every m-block grouping (indeed every grouping of at most m equal-width consecutive blocks at any offset) has max/min ratio <1/epsilon. This holds for every D, with B<=m+3 and

       eta/301 <= a <= eta/150.

The lower inequality follows from 2 log(1+1/A)>=2/(A+1)>=1/A and A<=301/eta. Under a uniform random leaf the odd-digit count Z is Bin(D,p), p=(B-1)/(2B) in [2/5,1/2]. Its normalized density is

       X=q^Z/(1+p(q-1))^D,
       log X <= a(Z-pD),

by convexity of the exponential. Put t=2theta/a+1. If Z<=pD-t then log X<=-2theta-a<log(1-theta), since -log(1-theta)<=2theta for theta<=1/2. So this event consists of delta-light entries. We need its uniform probability at least theta, which makes the tuple delta-sparse.

The following elementary binomial lower-tail estimate suffices. For 2/5<=p<=1/2, t>=1 and integer D>=400t, put p'=p-t/D-2/sqrt(D). Then p/2<=p'<p. Under Bin(D,p'), the event E={|Z-Dp'|<=sqrt(D)} has probability >=3/4 by Chebyshev, and E implies Z<=Dp-t. At a count z in E, the logarithm of the likelihood ratio P_p(z)/P_p'(z) equals

       -D KL(p'||p)+(z-Dp') log(p(1-p')/(p'(1-p))).

Writing h=p-p', the elementary inequality log u<=u-1 gives KL(p'||p)<=h^2/[p(1-p)]<=5h^2; the derivative of log odds on [1/5,1/2] is <=7. Thus the log likelihood ratio is >=-5Dh^2-7sqrt(D)h. Since Dh^2<=(2t^2/D)+8 and sqrt(D)h<=t^2/(2D)+5/2, we obtain

       P_p(Z<=Dp-t) >= exp(-14t^2/D-59).         (U1)

Let L=log(1/theta). If L>=120 choose D=max(ceil(400t),ceil(28t^2/L)). Then 14t^2/D+59<=L/2+59<=L, so (U1) gives probability >=theta. Moreover t=O(theta/eta), and log n=D log B is at most an absolute multiple of log m * (theta/eta+theta^2/(eta^2 L)).

If L<120, the delta=1/2 product from the prior note has D=O(eta^(-2)). It is also delta-sparse for every delta>=1/2, by monotonicity of sparsity. Here theta^2/L>=e^(-240)/120, an absolute positive constant, so its log length has the same asserted upper order. The constants are intentionally not optimized.

## 3. Inherited estimates and balanced tree

For the lower bound assume m>=3 and eta<=10^(-10). The larger-eta range is automatic up to an absolute constant because theta<=1/2 and log n>=log m. We use the following exact estimates from the prior note, all obtained from **weak avoidance alone**.

- In any valid m-grouping, fewer than eta*m cells are light (mass <(1-eta) times grouped mean). Its normalized L1 deviation from the mean is <=4eta.
- Every interval I of length m<=|I|<=m^3 has L1(I):=sum |a_i-mu_I| <= C_D eta S_I, with C_D=234480, S_I its mass and mu_I its mean (Section D).
- For every interval of length >=m, every prefix has mass differing from its proportional mass by <=C_0 eta S_I, C_0=10^6 (Section E). A subinterval has discrepancy at most twice that. This is valid for arbitrary offsets.
- At an interval of length N>=m^3, split into m children of lengths ell or ell+1, ell=floor(N/m). The child means, with child lengths as weights, have relative mean oscillation <=alpha=C_A eta on every contiguous child subrange, C_A=4+4C_0 (Section G). The weight ratio is <=2.

Recursively split by the last rule until the length is <m^3. All terminal lengths are >=m, every internal child length is >=m^2, and the maximum number d of internal splits on a branch is <=ceil(log_m n). Select a root entry uniformly at random. At a split the child is selected with probability proportional to its length. Define X as child mean divided by parent mean; its conditional mean is 1. Let M be the product of all internal ratios along the selected path. The root-normalized entry density equals M times its density relative to the terminal interval.

The new facts required are that (i) exceptionally small ratios are rare, not just small in mean square, and (ii) inverse moments have the right quadratic dependence. We prove both rather than assuming uniform block ratios.

## 4. Rare exceptional child ratios

At an internal interval N=m*ell+r, r<m, take the left and right endpoint windows of length m*ell, each an exact m-grouping of width ell. Every balanced child is contained in at least one of these windows: the first child fits in the left window, the last in the right, and the interior children fit in both since their endpoint distance is >=ell>r. Choose one containing window for each child.

The window mean is >=(1-2C_0 eta) times the parent mean by the prefix/suffix discrepancy bound, because the window has at least half the parent length. Call a child bad if it meets any light ell-cell in its chosen window. Each window has fewer than eta*m light cells, each of which meets at most two balanced children (their lengths are >=ell). Thus there are fewer than 4eta*m bad children, of conditional length weight <=8eta.

A good child intersects at most two cells of its chosen window, since its length is <=ell+1. For a portion of length u of a heavy cell of mass w, its mass is >=max(0,u/ell-2C_0 eta) w, hence >=max(0,u/ell-2C_0 eta)(1-eta)ell mu_window. Summing these portions, dividing by the child length (>=ell), and using the window mean bound gives

       X >= (1-4C_0 eta)(1-eta)(1-2C_0 eta)
         >= 1-(1+6C_0)eta.                      (R1)

All factors are nonnegative in our eta range. Consequently at every internal split, the conditional probability of X<1-10^7 eta is <=8eta.

## 5. Rare exceptional terminal entries

We now establish that for every interval I of length m<=N<=m^3,

       # {i in I : a_i < (1-2*10^6 eta) mu_I} <= 38 eta N.   (R2)

The proof is finite, including nonmultiples of m.

**Base m<=N<=3m.** Cover I by at most seven width-one m-windows, using starts at distance <=floor(m/2) and a final window ending at the right boundary. The local L1 bound on I implies any such window W has mean >=(1-2C_D eta) mu_I: the absolute mass discrepancy of a subset from its proportional mass is at most L1(I)/2, and N/m<=3. Each window has fewer than eta*m entries below (1-eta)mu_W. Therefore all but <=7eta N entries of I are >=(1-K_a eta)mu_I, K_a=1+2C_D.

**Middle m<=N<=m^2.** Set k=floor(N/m). If k=1 the base applies. Otherwise cover I by its two endpoint windows W of length mk. Each window has mean >=(1-C_D eta)mu_I by L1(I)/2 and N/(mk)<=2. Partition the m k-cells of W into successive chunks of ceil(m/k) cells, merging a short final chunk into its predecessor. Every chunk C has length in [m,3m] and consists of whole k-cells. Declare a chunk bad when mu_C<(1-K_b eta)mu_W, K_b=2C_D+2.

Each heavy k-cell in a bad chunk contributes at least (K_b-1)eta k mu_W to the sum of absolute deviations from mu_C, by summing its entries. Since L1(C)<=C_D eta |C|mu_C, the fraction of heavy-cell length in a bad chunk is <=C_D/(K_b-1)<1/2. All bad chunks together consequently occupy <=2eta |W|: the total light-cell length in W is <eta|W|. For a good chunk use the base terminal estimate, so only <=7eta|C| entries may fall below (1-K_a eta)mu_C. Thus all but <=9eta|W| entries of W are >=(1-(K_a+K_b)eta)mu_W. Covering by both endpoint windows gives at most 18eta N exceptions to threshold (1-K_mid eta)mu_I, K_mid=K_a+K_b+C_D=1172403.

**Final m^2<=N<=m^3.** Again take both endpoint windows of length mk, now k=floor(N/m) in [m,m^2]. Their means are >=(1-C_D eta)mu_I. The light k-cells occupy <eta of each window. Within a heavy cell, the middle estimate gives exception fraction <=18eta to threshold (1-K_mid eta) times that cell's mean, which itself is >=(1-eta)mu_W. Thus in each window exception fraction <=19eta at threshold (1-(K_mid+1)eta)mu_W. Covering I with both windows yields <=38eta N exceptions at threshold (1-(K_mid+1+C_D)eta)mu_I. Since K_mid+1+C_D<2*10^6, (R2) follows.

In particular the terminal root-normalized ratio is >=1-10^7 eta except on conditional probability <=38eta. This count estimate, not merely the terminal L1 estimate, is what controls the accumulation cost when theta tends to zero.

## 6. First lower bound: accumulation cost

By (R1), (R2), and a union bound along the random branch, the probability of at least one ratio (internal or terminal) below 1-K eta, K=10^7, is <=(8d+38)eta<=46(d+1)eta. On the complementary event, the root-normalized density is >=(1-K eta)^(d+1)>=1-K eta(d+1).

Delta-sparsity implies uniform probability >=theta of density <1-theta. If K eta(d+1)<theta, such entries must lie in the exceptional event, whose probability is at most 46(d+1)eta<theta. Contradiction. Thus

       d+1 >= theta/(K eta),
       log_m n >= theta/(3K eta),               (L1)

using d+1<=ceil(log_m n)+1<=3log_m n since n>=m.

## 7. Second lower bound: inverse moments and the tail-probability cost

Here is a precise upgrade of the stopping argument from Section F of the prior note. For any contiguous weighted list with weight ratio <=2, relative mean oscillation <=alpha on all subranges, and alpha<=1/1000, its normalized mean-one random density X (under weight probabilities) satisfies

       E X^(-lambda) <= exp(10000 lambda(lambda+1) alpha^2)
       whenever lambda>=0 and lambda*alpha<=1/1000.        (M1)

Indeed the same maximal stopping nodes at deviation 2alpha have disjoint total weight <=1/2 the current node, each stopped mean ratio in [1-9alpha,1+9alpha], and each exit ratio in [1-2alpha,1+2alpha]. Hence there is a nonnegative integer T with P(T>=t)<=2^(-t) and

       |log X| <=18alpha(T+1),
       |X-1| <=18alpha(T+1) exp(18alpha(T+1)).

Taylor's theorem for f(x)=x^(-lambda) at 1 bounds the remainder after the linear term in absolute value by

       lambda(lambda+1)/2 * (X-1)^2 * exp((lambda+2)|log X|)
       <=162 lambda(lambda+1) alpha^2 (T+1)^2
                  exp(18alpha(lambda+4)(T+1)).

The exponent coefficient is <=.09, so exp(.09)<=4/3. Bounding P(T=t)<=2^(-t), the expectation of the final (T+1)^2 exponential factor is at most (4/3)sum_{t>=0}(t+1)^2(2/3)^t=60. The linear term has expectation zero by E X=1. Thus E X^(-lambda)<=1+9720 lambda(lambda+1)alpha^2, proving (M1).

Apply (M1) conditionally at every internal split with alpha=C_A eta (indeed alpha<=1/1000), padding shorter branches with ratio 1. Iterated conditional expectation yields

       E M^(-lambda) <= exp(C_M d lambda(lambda+1) eta^2),
       C_M=10000 C_A^2.                         (M2)

If theta>=2K eta, the terminal good ratio >=1-K eta implies that an entry with normalized density <1-theta has M<1-theta/2. The exceptional terminal probability is <=38eta<=theta/2, so P(M<1-theta/2)>=theta/2. Markov's inequality and (M2) imply

       theta/2 <= exp(-lambda theta/2+C_M d lambda(lambda+1)eta^2).

Write L'=log(2/theta). If theta/eta>=4000 C_A L', choose lambda=4 L'/theta>=1, which obeys lambda alpha<=1/1000 and the terminal requirement. Taking logs and using lambda+1<=2lambda gives

       d >= theta^2/(32 C_M eta^2 L').            (L2)

Since d<=2log_m n and L'<=2log(1/theta), this implies the quadratic term in the theorem. If instead theta/eta<4000 C_A L', the quadratic term is bounded by an absolute multiple of theta/eta, already covered by (L1). Combining the bounds proves the asserted lower order for all m>=3.

## 8. The m=2 and larger-eta regimes

For m=2 and epsilon>1/2, every adjacent pair of equal-width blocks must have both entries heavy, so their mass ratio is <=R=(1+eta)/(1-eta). Any three consecutive equal-width blocks have max/min<=R^2. Therefore no grouping into 3 is epsilon'-sparse for epsilon'=1/R^2, eta'=1-epsilon'<=4eta. As delta<=epsilon, n=2 is impossible, so n>=3. For theta>=4eta we have delta<=epsilon', and the m=3 lower bound gives both terms with eta' in place of eta, losing at most absolute factors. For theta<4eta both terms are bounded absolute constants and log n>=log 2 suffices. If eta'>10^(-10), eta is bounded below by an absolute positive constant, and again the entire target coefficient is bounded. The same observation handles larger eta for m>=3.

This completes the full logarithmic-order parameter diagram. In particular at theta/eta comparable to log(1/theta) the two near-one costs match. We have not optimized absolute constants or the exact finite minimum outside the elementary regimes. [Regression diagnostics](../sims/check_weak_near_one_delta_agent93.py) check the new geometric count transfers, inverse-moment estimates, and tilted-binomial calculation. They are not dependencies of the analytic proof.
