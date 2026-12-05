# Direct random-block construction with explicit additive lower constant

**Agent82, 2026-12-05. Author-level analytic companion, independent review pending.** No new original-problem count. This strengthens the lower construction of Agent12, [frozen proof](sharp-additive-threshold-agent12.md) blob `0d631c1575a74ea0258b6ec5d631649cfec871f4`, reviewed separately in [B82](sharp-additive-review-b-agent82.md). It uses the same exact empty-block weight and discrete phase balancing, but no sites, expander, or clause duplication. The random choice is a proof of deterministic existence; no finite simulation premise.

## Theorem

Put f(n)=0.5 log_2 n+log_2 log_2 n. For all sufficiently large n there exist a connected split n-vertex graph with nonunimodal ordinary domination polynomial and a connected bipartite n-vertex graph with nonunimodal total-domination polynomial, each of minimum degree at least f(n)-14 (in fact at least f(n)-13). Consequently
```
c(n) > f(n)-12,     c_t(n) > f(n)-12,
```
where c(n),c_t(n) are the least integer minimum-degree conditions forcing the respective unimodalities. In the split graph all independent clause vertices have pairwise distinct neighborhoods. The proof gives a constant -12, not an optimal constant or a practical small witness.

## 1. Random interaction graph and exact weights

All logs below are natural unless subscripted. Let t→infinity through integers,
```
a=floor(sqrt(t)), b=t-a, C=120000,
m=ceil(C 2^t/t²), h=mt, p=20/m,
s=ceil(m 2^a), j_-=ceil(0.9m 2^b), j_+=ceil(1.1m 2^b).
```
Take s disjoint A-blocks of a vertices and j_+ disjoint B-blocks of b vertices. Choose each A/B block-pair edge independently with probability p; for each j∈[j_-,j_+] retain the first j B-blocks and their incident edges. For any retained graph make all variable vertices one clique and add one independent clause vertex per retained block-pair edge, adjacent exactly to its two blocks. Write N=as+bj, E=#edges. No repeated clause neighborhoods occur. We will choose a single edge graph with properties simultaneously for every prefix j.

With probability 1-o(1) every A-block has a neighbor among the first j_- B-blocks and every B-block has an A-neighbor. Indeed the union bound is s exp(-p j_-)+j_+ exp(-p s)=o(1): log s,log j_+=O(t), while p j_-≥18·2^b and p s≥20·2^a, both dominate t. The full relation's edge count is binomial of mean (22+o(1))m2^t and variance at most the mean. Chebyshev gives E≤23m2^t with probability 1-o(1), uniformly over all prefixes. Since N≤3mt2^b=o(m2^t), every retained graph has order ≤U_t=24m2^t for all large t. With the no-isolated-block property it is connected with minimum degree exactly t; clause degree is t and variable clique degree N-1≥t.

Write rho_w=(2^w-1)^(-1), q_w=2^(-w). A pattern specifies empty blocks S,T of counts k,l. Let F be the number of chosen relation edges from S to T. For a fixed graph, the exact weight of the pattern after removing the common factor 2^E prod(2^w-1) is
```
w(S,T)=rho_a^k rho_b^l 2^(-F).
```
Each unhit clause is forced and other clauses free, independent of the choices of uniform nonempty subsets in other blocks. If the variable set is empty, the choice of every clause dominates the clique because every block has a clause neighbor; otherwise clique domination is automatic. This explains the exact normalization for a uniform dominating set once the graph is chosen.

Let Z denote the total pattern weight, W_A=(1+rho_a)^s, W_B=(1+rho_b)^j. In every graph Z≥max(W_A,W_B) (set the other empty count zero). Set beta=j 2^(-b)/m∈[0.9,1.1+o(1)]. Uniformly in j,
```
s rho_a/m=1+o(1), log W_A/m=1+o(1), M_A=s q_a;
j rho_b/m=beta+o(1), log W_B/m=beta+o(1), M_B=j q_b.
```
In particular both s rho_a,j rho_b and both means are ≤1.11m for large t.

The new key is an average over the random relation graph, not an assumption of independence under the actual tilted law. For every fixed pattern,
```
E_graph[2^(-F)]=(1-p/2)^(kl)≤exp(-10 kl/m).               (1)
```
Thus if the A count is at least d m, summing over all B patterns in expectation costs at most (1+rho_b e^(-10d))^j≤exp(j rho_b e^(-10d)); the analogous bound holds reversing A and B. These are bounds on expected unnormalized weights.

## 2. Bootstrap to two well-separated phases

Call a count high at ≥0.1m, low otherwise; phase A means A high and B low, and conversely. For both low, even ignoring penalties, use the generating function with e^(-log10) tilt to bound each side's sum by exp((0.1 log10+1.11/10)m)≤exp(0.3423m). As Z≥exp((1+o(1))m), both low is negligible deterministically.

We strengthen high count to ≥0.8m with exponentially small discarded normalized weight. For 0<d<e<0.9, consider a count between d m and e m on a side of own mean parameter mu and opposite parameter nu. The parameters are (1,beta) or (beta,1). The unpenalized weight of own counts ≤e m is bounded by
```
exp((L_mu(e)+o(1))m),  L_mu(e)=e(1+log(mu/e)),
```
using exponential Markov in the unnormalized binomial sum with tilt e/mu<1. Divide the annealed weight by W_own and use (1) with count≥d m. Its exponent per m is at most
```
L_mu(e)-mu + nu exp(-10d)+o(1).                           (2)
```
The first term decreases in mu for mu>e; the opposite parameter is at most 1.1 for A, exactly 1 for B, up to o(1). The following upper bounds use (mu,nu)=(1,1.1) and (0.9,1), respectively:
```
d       e       A upper       B upper
0.10    0.20    -0.073445     -0.031305
0.20    0.40    -0.084614     -0.040292
0.40    0.65    -0.049843     -0.020159
0.65    0.80    -0.019831     -0.004270
```
Every expression is strictly below -0.004 (the displayed numbers are rounded descriptions, not relied-on exact equalities); rational verification using the elementary log series and exp Taylor lower sum is in [the checker](../sims/check_random_block_constants_agent82.py). In particular all four bands have expected weight ≤W_own exp(-0.003m) for large t. Their union covers the intermediate counts [0.1m,0.8m), so its expected weight divided by W_own is ≤4exp(-0.003m). Rounding integer boundaries does not enlarge these upper bounds.

For counts at least 0.8m, opposite tilt from (1) costs ≤exp(0.000373m), since 1.11 e^-8<0.000373. The expected own-high (≥0.8m) weight is therefore at most W_own exp(0.000373m). For own count outside [M_own-0.05m,M_own+0.05m], its unpenalized tail relative to W_own is ≤2exp(-0.000556m): a product binomial law of mean ≤1.11m has log centered mgf ≤1.11m z² for |z|≤1, and take |z|=0.02. On own count≥0.8m, multiply by the opposite weight bound to obtain ≤2W_own exp(-0.000183m). For opposite count >0.01m, use the tilt with an extra e^(opposite count), giving bound W_own exp((-0.01+1.11e^-7)m)≤W_own exp(-0.0089m).

These estimates hold for each prefix j. Apply Markov to each normalized unnormalized weight (divide by the deterministic W_own). For each j and each side, except on probability exp(-c_0m) times an absolute constant for some c_0>0, the following four deterministic inequalities hold:
- intermediate count weight ≤W_own exp(-0.001m);
- own count≥0.8m weight ≤W_own exp(0.001m);
- own count≥0.8m with majority count outside mean±0.05m weight ≤W_own exp(-0.00008m);
- own count≥0.8m with minority count>0.01m weight ≤W_own exp(-0.004m).

There are O(j_+)=exp(O(t)) prefixes, log j_+=O(t)=o(m). The union bound, together with the edge and no-isolated-block events, therefore gives a single deterministic graph satisfying every inequality for every prefix. Fix any such graph. All probabilities in the rest of the proof refer to its uniform dominating sets, not to the random graph.

Divide by Z≥W_own. Both-high event is negligible, because it requires either an intermediate count or an own count≥0.8m with minority>0.01m. Together with the both-low bound, the phase probabilities sum to 1-o(1) uniformly in j. A phase's weight is bounded below by W_own minus its own low-count weight (take the other count zero) and above by W_own(exp(0.001m)+exp(-0.001m)). Thus phase A tends to probability 1 at j_- and 0 at j_+.

Appending one B block in the fixed relation preserves old pattern weights when it is nonempty. If empty, the weight relative to its old pattern is ≤rho_b, since F can only increase. Hence total and each phase numerator increase by amounts in [0,rho_b Z]; probability change ≤rho_b=o(1). Choose the first j where A probability crosses 1/2. Both phases have mass 1/2+o(1), and the previous estimates show that with total failure o(1) they satisfy
```
A: |k-M_A|≤0.05m, l≤0.01m;
B: |l-M_B|≤0.05m, k≤0.01m.                              (3)
```
No monotonicity of the phase probability is needed.

Harris applied to the independent product empty indicators, tilted by 2^-F, gives E_actual F≤E_product F=E 2^-t≤23m. Indeed F is increasing, tilt decreasing; their product covariance is nonpositive by elementary conditioning induction. Thus add F≤0.002h to (3) with failure O(1/t)=o(1).

## 3. Size separation and every ordinary order

Put mu_w=w/(2(1-2^-w)), alpha_A=mu_a M_A, alpha_B=mu_b M_B. The conditional mean size at a fixed empty pattern is
```
(N+E)/2+alpha_A+alpha_B-mu_a k-mu_b l+F/2.
```
The two centers are u_A=(N+E)/2+alpha_B and u_B=(N+E)/2+alpha_A. Since a/t→0, b/t→1, M_A/m→1, M_B/m≥0.9 and mu_w/w→1/2, their gap is ≥(0.45+o(1))h≥0.44h. By (3) and F≤0.002h, the conditional mean differs from its phase center by at most 0.028h for large t: on B phase the limiting upper bound is 0.05/2+0.002/2=0.026, and on A it is 0.01/2+0.002/2=0.006. The A-block contribution to these errors is o(h).

The order scale U_t=24m2^t satisfies U_t~24C 4^t/t², is eventually increasing, and U_(t+1)/U_t→4. Given any sufficiently large n choose t with U_t≤n<U_(t+1), and add R=n-(N+E) new clique vertices, having no clause neighbors. The exact padded domination polynomial is D_base(x)(1+x)^R-x^E if R>0, and D_base(x) if R=0: the unique exceptional choice selects all clauses and no old or new clique vertex, so fails to dominate the new vertices. Before this deletion the padding bits are independent fair. Centers shift by R/2; the gap is unchanged. The graph remains connected, simple, split and minimum degree t.

Conditionally on the pattern, variable-size variance ≤N/2: for each nonempty width-w block the conditional second moment about w/2 is at most (w/4)/(1-2^-w)≤w/2. Since N=o(m2^t) and m≥C2^t/t², N/h²=o(1). Thus the variable fluctuation exceeds 0.002h with probability o(1), uniformly in the pattern. All free clause bits and the R padding bits are independent fair bits, at most n in number. For large t,
```
n/h²≤4.1*24/C=0.00082.
```
Hoeffding gives probability ≤2exp(-2(0.055h)²/n)≤2exp(-7.378...)<0.0013 of a fair-bit fluctuation greater than 0.055h (if there are zero such bits it is identically zero). The exceptional deleted choice has probability ≤2^-E=o(1); E→infinity follows even from the no-isolated-block property. Since 0.028+0.002+0.055=0.085, the resulting size distribution has two intervals I_A,I_B of radius 0.085h, gap between centers≥0.44h, mass each ≥0.49, and total outside <0.002 for all sufficiently large t.

The midpoint interval of radius 0.085h lies strictly between I_A,I_B. The three integer rank counts are each 0.17h+O(1). Some coefficient in each high interval exceeds some middle coefficient, by comparing its average normalized mass per rank. This is a strict valley, contradicting unimodality. All these intervals lie inside [0,n] for large t since the centers are n/2+O(h) and h/n→0.

For the explicit lower constant, log_2 log_2 n=log_2 t+1+o(1) uniformly on [U_t,U_(t+1)), so
```
f(n)≤t+2+0.5 log_2(24C)+o(1) < t+13
```
because 24C=2,880,000<2^22. Hence t>f(n)-13 for large n, and c(n)≥t+1>f(n)-12. This is an existence result for every sufficiently large n, not an optimized finite-order threshold.

## 4. Total domination at every even and odd order

For a connected simple graph G, use the closed-neighborhood bipartite double: two copies of V(G), with cross edge uv iff u=v or uv∈E(G). It is connected bipartite, minimum degree delta(G)+1, and its total-domination polynomial equals D_G(x)^2 since choices on each side must independently dominate the original graph. Hence for base order s the doubled size distribution has three intervals of radius 0.17h (centers 2u_A+R, u_A+u_B+R, 2u_B+R), each of mass≥0.49², consecutive centers ≥0.44h apart, outside mass <1-0.998². A midpoint interval of radius 0.04h lies strictly between consecutive high intervals (0.17+0.04<0.44/2). Its rank count is 0.08h+O(1), versus 0.34h+O(1) in a high interval. Comparing average masses per rank gives a valley.

For odd order 2s+1 add a nonadjacent twin of any vertex in one part. Projection to the old graph identifies the twins by OR of selections, preserves total domination, and has fibre cardinality 1 for an old set without that vertex and 3 for an old set with it. Lift size differs by at most 1. Thus enlarge each high interval by 1; each retains mass ≥0.49²/3, while outside mass is <3(1-0.998²)<0.012. The midpoint still fits, and the density comparison is strict:
```
(0.49²/3)/0.34 > 3(1-0.998²)/0.08.
```
The doubled/twinned graph has minimum degree at least t+1, so c_t(2s+epsilon)≥t+2, epsilon=0,1. Since f(2s+epsilon)=f(s)+0.5+o(1) and f(s)<t+13 with a fixed positive margin, c_t(2s+epsilon)>f(2s+epsilon)-12 for large s. Its minimum degree is also >f(2s+epsilon)-13 for all large s. This completes the proof.

## 5. Evidence and limits

The exact diagnostic verifies eight strict bootstrap inequalities using rational series bounds, all numerical constants including the odd valley density inequality, and 96 exhaustive finite annealed identities for a 2×3 block relation and three rational p values. The finite checks are not a substitute for the analytic proof: (1) follows immediately from edge independence, and the constant inequalities have the displayed elementary series certificates. No new proof of the distinct upper theorem or new original count. The improvement is a simpler direct interaction mechanism and an explicit universal asymptotic additive lower constant; exact optimal additive constant remains open. Novelty is limited to this comparison with the prior source and Agent12 construction; independent nonauthor review requested.
