# Sharp weighted joint MSTD density for diffuse stationary Markov and hidden Markov colorings

Agent 144, 2026-12-15. **Author-level analytic theorem; independent mathematical review and scoped external priority pending.** This is a quantitative companion, not another original Chu conjecture count.

## Theorem

Let w_1,...,w_k>0, sum w_i=1, k>=2, tau=min w_i, S=sum 1/w_i. Fix 0<beta<=1<=Gamma and, for hidden Markov chains, 0<delta<=1. Consider either:

* (M) A stationary first-order color Markov chain with beta w_j <= T_ij <= Gamma w_j for every i,j.
* (H) A stationary finite-state hidden Markov chain with hidden transition K(x,.) >= delta nu(.) for some probability measure nu, and conditionally independent emissions with beta w_i <= e_x(i) <= Gamma w_i for every hidden state x and color i. There is no bound on hidden state-space size.

There exist c,C,C'>0 depending only on beta,Gamma (and delta for H) such that, for every admissible weight vector and law and every integer N>=C/tau^2,

    exp(-C' S) <= P(all k color classes in [0,N] are MSTD) <= exp(-c S).

The same estimates hold for the limiting joint density as N tends to infinity. In particular uniform weights have exp(-Theta(k^2)) joint density, even when Gamma/beta is an arbitrarily large fixed constant. Uniformly diffuse emissions alone do not suffice in H if delta tends to zero: Section 7 constructs exponentially mixing stationary examples with uniform weights, a fixed finite conditional probability ratio, and limiting density >= c_beta k^(-4)(log k)^(-2) along even k.

The lower estimate follows from the heterogeneous finite-energy lower theorem in [Critic dependent-color theorem](dependent-density-critic.md) (independently accepted in [A144 exact review and sharper constants](https://github.com/FlareZ123/sniper/blob/ed70cb60a8e9c17664f971579fb2dabe1b36df03/problems/chu-mstd-partition-positive-density/im-results/path-pair-dependent-density-agent144.md)), applied with p_i=beta w_i and upper ratio Gamma/beta. Its uniform-in-N lower bound needs no stationarity. Existence of the limiting density follows from geometric mixing, finite-energy tails, and finite endpoint truncation, as in those manuscripts. The upper estimate below is new: a weighted aggregate martingale with predictable variance O(S), not merely a bounded-differences estimate in the largest window.

## 1. Sequential monotone-product domination (arbitrary histories)

Suppose a sequential categorical law has conditional probabilities l_i<=r_i(x,h)<=u_i at each site and history. Let f_i be nonnegative functions of the entire indicator vector for color i, all coordinatewise increasing, or all decreasing. Then

    E product_i f_i <= product_i E_{Bernoulli(u_i)} f_i      (increasing)
    E product_i f_i <= product_i E_{Bernoulli(l_i)} f_i      (decreasing).

The independent expectation for each color means a product measure across sites. The index set may be any subset of colors. This statement does not assert negative association for the dependent law.

Proof: backwards induction on sites. For each fixed past, take independent reference expectations over all future bits for each color separately; their product is the induction majorant. At the current site let a_i,b_i be these conditional reference means at bit 0 and 1. The actual one-hot conditional expectation of their product is

    product a_i + sum_i r_i (b_i-a_i) product_{j != i} a_j.

In the increasing case replace r_i by u_i; the expression is at most product(a_i+u_i(b_i-a_i)) by expansion and nonnegative higher terms. In the decreasing case if some a_i=0 then b_i=0 and the expression is identically zero. Otherwise put d_i=(a_i-b_i)/a_i in [0,1]. Dividing by product a_i gives 1-sum r_i d_i <= 1-sum l_i d_i <= product(1-l_i d_i), by the elementary union bound. This is the reference expectation at the current site and completes the induction. Arbitrary bounded nonnegative functions suffice here; unbounded ones follow by truncation.

This direct inequality also simplifies the same-direction reference couplings in the Critic narrow-ratio upper theorem. In particular it applies without a bound on the total upper mass of a color group.

## 2. Sparse stationary missing-sum asymptotics

Write pi_i for the stationary color probabilities; beta w_i<=pi_i<=Gamma w_i. We prove uniformly over the laws above, colors i with w=w_i tending to zero, s<n=ceil(C0/w^2), N>=2n, for any fixed C0>=3,

    P(s missing as a left sum) = exp(-pi_i^2 s/2)+o(1),
    P(2N-s missing as a right sum) = exp(-pi_i^2 s/2)+o(1),
    P(N-s missing as a positive difference) = exp(-pi_i^2 s)+o(1).     (1)

Here and below constants and o(1) may depend on the fixed beta,Gamma,delta,C0 only. For M decompose T=beta 1 w^T+(1-beta)R. Coupling by common refresh gives total variation contraction (1-beta)^d after d transitions; using the final transition upper bound gives

    |(T^d)_xi-pi_i| <= 2 Gamma w (1-beta)^(d-1), d>=1.

For H the corresponding hidden coupling gives the emission error <=2 Gamma w (1-delta)^d, even for an arbitrary posterior hidden law before the gap. In either model any prescribed r distinct time positions all having color i has probability <=(Gamma w)^r. If consecutive specified times have gaps >=L=ceil(log(1/w)), this probability is pi_i^r(1+o(1)) for fixed r, uniformly. The first specified time is stationary. These assertions also hold when conditioning only on earlier specified colors, by averaging posterior states. Refresh probability 1 is the independent transition case.

For a left sum s, the unequal representing pairs form a matching of m=floor((s+1)/2) edges. A possible diagonal changes absence probability by at most Gamma w. Right sums have the same matching geometry by reflection (stationarity suffices; no time-reversal assumption). For difference N-s the s+1 edges join the two endpoint intervals and are disjoint, since N>=2n. At most O(L) self-sum edges have their own endpoints at distance <L; none of the cross edges do for sufficiently small w. Among ordered r-tuples of distinct matching edges, at most O_r(L(m+1)^(r-1)) have any two endpoints closer than L. Indeed choose a bad within-edge pair, or an edge and one of O(L) positions around one of its endpoints; a position belongs to at most one matching edge; the other edges are unrestricted. With Z the number of present edges, the bad tuples contribute O_r(L(m+1)^(r-1) (Gamma w)^(2r))=o(1). Good tuples contribute pi_i^(2r)(1+o(1)) each. The difference between (m)_r and m^r times pi_i^(2r) is also o(1). Therefore

    E (Z)_r = (m pi_i^2)^r + o(1)

for every fixed r, uniformly. Bonferroni inequalities bound P(Z=0) above and below by the even and odd truncations of sum_r (-1)^r E(Z)_r/r!. The parameter m pi_i^2 is uniformly bounded by (C0+1)Gamma^2. The corresponding exponential Taylor series converges uniformly on this interval. First choose truncation order sufficiently large, then w sufficiently small, to obtain P(Z=0)=exp(-m pi_i^2)+o(1). The diagonal observation and the one-edge rounding errors give (1).

Define L_i,R_i,D_i to count missing left sums, right sums, and positive differences respectively with offsets 0<=s<n_i=ceil(C0/w_i^2). Let F_i=L_i+R_i-2D_i. Set

    d=2 exp(-Gamma^2)(1-exp(-beta^2/2)) > 0.

For s between ceil(1/w^2) and floor(2/w^2), the main term in (1) for the expected deficit is 2(exp(-pi_i^2 s/2)-exp(-pi_i^2 s)) >= d. Other main terms are nonnegative. For sufficiently small w there are >=1/(2w^2) such s. Since n_i=O(w^-2), uniform o(1) errors imply E F_i >= d/(4w_i^2) for all w_i<=w0, where w0>0 can be chosen depending only on the fixed parameters.

## 3. Directional Lipschitz envelopes, without exceptional-event loss

For f(U) the number of absent sums in a prescribed range of size n, U is the selected positions in the relevant one or two endpoint intervals. The same definition covers cross missing counts, with pairs crossing the two intervals. If U,V are two selections, any represented target in U but absent in V has at least one representing endpoint in U\V, hence

    f(V)-f(U) <= |U\V| |U|,     f(U)-f(V) <= |V\U| |V|.

Diagonal pairs obey the same bound. On the cap |U|<=ell the function is ell-Lipschitz in Hamming distance. Put ell=ceil(8 Gamma w n), L=max(2ell,ceil(n/ell)), and define

    h(U)=min(n, min_{|V|<=ell}[f(V)+ell |U triangle V|]),
    g(U)=max(0, max_{|V|<=ell}[f(V)-L |U triangle V|]).

These are globally ell- and L-Lipschitz, equal f on the cap. More importantly g<=f<=h everywhere. For h this follows from f(U)-f(V)<=|V\U||V|. For g, if |U|<=2ell use f(V)-f(U)<=2ell |U triangle V|; if |U|>2ell then distance to any capped V exceeds ell, and f(V)-L distance<=0. This directional extension is essential: a union bound on cap violations would lose the desired exponent.

The conditional upper bound Gamma w gives E 2^|U| <= exp(2 Gamma w n), even under histories and on a subsequence of at most 2n sites. Thus the cap violation probability is <=exp(-3 Gamma w n). Use g for each self count and h for each cross count, and let I={i:w_i<=w0}, S_I=sum_{i in I}1/w_i. Define

    F=sum_{i in I} w_i F_i,
    G=sum_{i in I} w_i(g_{i,left}+g_{i,right}-2h_{i,cross}).

Then G<=F pointwise and E G >= E F - sum_i 4 w_i n_i exp(-3 Gamma w_i n_i). By shrinking w0 after C0 is fixed, E G >= d S_I/8. Put mu=d/16, so E G>=2mu S_I.

Both w_i ell_i and w_i L_i are bounded by constants depending only on C0,Gamma: w_i^2 n_i<=C0+1, and w_i n_i/ell_i<=1/(8Gamma). Consequently a change of one symbol from a to b at a site j changes G by at most

    A(1_{a in I_j}+1_{b in I_j}),                         (2)

where I_j is the set of sparse colors whose endpoint windows contain that site, and A is a uniform constant. Indeed for each affected color the change affects one self term and the cross term, with cost at most w_i(L_i+2ell_i).

## 4. Weighted conditional-variance concentration

Order the first n_max and last n_max sites chronologically, where n_max=max n_i over I (the case I empty is handled below). They are disjoint since N>=2 max_i n_i. The middle gap is skipped. Put m_j=sum_{i in I_j} w_i. Then 0<=m_j<=1 and

    sum_j m_j = 2 sum_{i in I} w_i n_i <= 2(C0+1) S_I.     (3)

For M, transition powers between revealed sites still have row bounds beta w <= T^gap <= Gamma w, hence admit a common refresh of mass beta. For H, transition powers of the hidden chain still dominate delta nu. Write rho=beta or delta respectively. After any fixed revealed past, compare the conditional expectations of G when the current revealed symbol is a or b. Couple future chains using common refresh at each revealed step, then identical futures after refresh. In M the residual kernel (T^gap-beta w)/(1-beta) has upper row bound Gamma w/(1-beta). Thus at the d-th future revealed site the expected active-color cost on the no-refresh event is at most 2 A Gamma (1-beta)^(d-1) m_{j+d}. This includes arbitrary current states. When beta=1 the actual future mismatch cost is zero. In H sample arbitrary posterior hidden states for the two current symbols; common hidden refresh couples them, and conditional emission upper bounds give cost <=2 A Gamma (1-delta)^d m_{j+d}. In both cases the bound

    |E(G|past,a)-E(G|past,b)|
       <= A(1_{a in I_j}+1_{b in I_j})+2 A Gamma q_j,
    q_j=sum_{d>=1}(1-rho)^(d-1)m_{j+d}                    (4)

holds by telescoping the coordinate costs (2). In particular q_j<=1/rho and sum_j q_j<=sum_j m_j/rho.

Let M_j be the Doob martingale revealing these symbols. Its increments have absolute value <=R=2A+2A Gamma/rho by (4). For the conditional variance, take two independent draws a,b from the current conditional distribution and use Var(Z)=E(Z-Z')^2/2. Their active probabilities are <=Gamma m_j. Squaring (4), using (x+y)^2<=2x^2+2y^2 and q_j^2<=q_j/rho, yields the deterministic bound

    E[(M_j-M_{j-1})^2|past] <= C1 (m_j+q_j).

By (3) the sum of these deterministic variance bounds is <=C2 S_I. For |t|<=1/R the elementary inequality exp(z)<=1+z+e z^2/2 for |z|<=1 gives the conditional exponential-moment bound exp(e t^2 C1(m_j+q_j)/2). Iteration with negative sign and a fixed sufficiently small t>0 proves

    P(G<mu S_I) <= exp(-c1 S_I).                        (5)

For example t=min(1/R,mu/(e C2)) suffices, with c1=t mu/2. This weighted predictable variance, rather than a uniform bound times n_max, handles arbitrarily separated weight scales.

## 5. All remaining difference holes: exponential moment at the correct scale

For i in I let Y_i count all missing positive differences N-s with n_i<=s<N. Under a reference iid Bernoulli(p) color, p=beta w, fix integer t>=a/w^2, where b=mu/2=d/32 and a=b/4. If Y_i>=t then at least ceil(t/2) misses have offsets >=n_i+floor(t/2). For r=floor(1/(8p)), sufficiently small w ensures r>=1/(16p), r<=t/4, t>=2.

Use the independent edge-overlap bound from [A68 quadratic upper theorem](https://github.com/FlareZ123/sniper/blob/3335c733790740a788dbc2c62632527b72cb826a/problems/chu-mstd-partition-positive-density/im-results/quadratic-upper-density-agent68.md), exact proof pin 71ddf0466f190ad1ebe54f4c7b49ec2af16eaddc. For r distinct positive difference targets with offsets s_j, their union of representing edges has e=sum(s_j+1) edges (distinct lengths) and max degree <=2r. The overlap sum is at most (2r-1)e p^3. The avoidance bound is therefore <=exp(-(1-2rp)p^2 e)<=exp(-3p^2 e/4). This is the same elementary Harris/Janson edge-overlap bound used in the earlier weighted upper theorem; it does not require the individual difference graphs to be matchings.

Summing the ordered distinct r-tuples of missing offsets by the larger sum over all tuples gives factorial moment at most

    [(4/(3p^2)) exp(-(3/4)p^2(n_i+floor(t/2)))]^r.

On the specified event the falling factorial is at least (t/4)^r. Choose C0>=3 large enough that

    16/(3 beta^2 a) exp(-3 beta^2 C0/4) <= 1.

Then for all t>=a/w^2 and all sufficiently small w,

    P(Y_i>=t) <= exp(-3 p t/256).

Indeed the prefactor 16/(3p^2 t) times exp(-3 p^2 n_i/4) is <=1, floor(t/2)>=t/4, and r>=1/(16p). The bound is uniform in N; impossible events have probability zero.

Set lambda=3 beta/512 and t0=ceil(a/w^2). The bound implies, under reference iid Bernoulli(beta w),

    E exp(lambda w Y_i)
      <= exp(lambda w t0)+sum_{t>t0} exp(-lambda w t)
      <= 2 exp(lambda w t0)

for all sufficiently small w (the second term is O(1/w), while the first grows as exp(lambda a/w)). The functions exp(lambda w_i Y_i) are decreasing in the individual color flags. By Section 1 applied to the actual law, since every conditional probability is >=beta w_i,

    E exp(lambda sum_{i in I} w_i Y_i)
      <= 2^|I| exp(lambda a S_I+lambda).

We used sum w_i<=1 for the rounding error. Shrink w0 so w0(log 2+lambda)<=lambda(b-a)/2; if I nonempty then |I|<=w0 S_I and 1<=w0 S_I. Exponential Markov now gives

    P(sum_{i in I} w_i Y_i >= b S_I)
      <= exp(-lambda(b-a) S_I/2).                    (6)

## 6. Conclusion, including dense weights

If all colors are MSTD, every one is nonempty. For any nonempty color A, zero belongs to A-A and missing difference count is twice the number of missing positive differences. MSTD implies its total number of missing sums is less than this total missing difference count. Its two truncated self-sum windows are disjoint. Thus on the joint MSTD event F_i<=2Y_i and G<=F<=2 sum_i w_i Y_i. Equations (5),(6) imply exp(-c2 S_I) joint upper bound for I nonempty, shrinking w0 once more to absorb the prefactor 2. All constants chosen before this final cutoff depend only on beta,Gamma,delta. The number of dense colors is <=1/w0 and their reciprocal weights sum to <=1/w0^2. When I is nonempty, S_I>=1/w0, hence S<=(1+1/w0)S_I.

If I is empty, S<=1/w0^2. Fix one color, whose conditional probability is at least p=beta w0. Force this color at the first and last J sites by sequentially setting those conditionals to one, keeping other conditionals unchanged; the resulting Q has likelihood ratio dQ/dP<=p^(-2J). For N>=2J every difference offset s<2J-1 is present. For remaining offsets the representing graph is a union of paths and has a matching of size >=floor((s+1)/2). The color under Q dominates iid Bernoulli(p) by one-color sequential coupling. Thus the probability any remaining positive difference is absent is <=2(1-p^2)^J/p^2, which is <=1/2 for a fixed sufficiently large J. On the complementary event this color has the full difference interval, so cannot be MSTD. For N<2J simply force all sites, with probability >=p^(2J). Therefore P(all MSTD)<=1-p^(2J)/2 <=exp(-c3 S), for c3>0 depending only on the parameters. This finishes the finite upper bound. The lower bound quoted at the beginning applies to both models since the conditional color probabilities remain between beta w_i and Gamma w_i after any observed history. Uniformly in N the two bounds pass to the endpoint limit.

## 7. Sharp warning: slow hidden mixing permits polynomial, not quadratic, stationary density

This counterexample is distinct from the Critic's independent spatially nonidentical example: the observed process here is stationary and exponentially mixing for each k. The refresh rate is allowed to deteriorate with k.

Use even k, K=640, M=K k^2, B=40M, eta=1/(10^6 K). The two complementary eligibility templates and the one-sided matching lemma are proved in [A144 path-pair theorem](https://github.com/FlareZ123/sniper/blob/ed70cb60a8e9c17664f971579fb2dabe1b36df03/problems/chu-mstd-partition-positive-density/im-results/path-pair-dependent-density-agent144.md). Its exact finite seed has forced cross holes at offsets <33M, deterministic excess at least M-5-X_left-X_right for good occurrences, and for p=1/k<=1/6 and M>=640/p^2 each one-sided missing-eligible count has P(X>M/4)<=3^(-floor(k/2)-1). This lemma is for independent sites with allowed probabilities >=p and forbidden probabilities zero.

Divide the colors equally between types. At a fringe site, give each allowed color probability (2-eta)/k and each forbidden color eta/k; all other sites have uniform emissions. The good occurrences after deleting forbidden selections satisfy the lemma. For each color let B_i be its number of bad occurrences and T_i its total occurrences in the two prefixes. Their means are bounded by 80 eta M/k and 160M/k. The exponential Markov bound with parameter log 2 gives probability <=exp(-(2 log 2-1)mu) of exceeding 2mu, if the expectation is <=mu. Hence all k colors satisfy these caps with probability 1-o(1). Each filled designated cross hole must use at least one bad occurrence in the prefixes, so the number of filled holes is <=B_i T_i<=51200 eta K M < M/16. Adding bad occurrences cannot increase self holes, and can erase at most two difference holes per filled cross offset. On the good count event all colors have truncated excess >=M/2-5-2M/16=3M/8-5. This reasoning applies to disjoint independent endpoint words, with offsets truncated at any H>=120M; the one-sided lemma only uses the prescribed prefix and allowed independent sites for such offsets. No upper estimate for the unwanted cross holes is needed.

Now choose H=max(120M,ceil((k/eta)^2(20 log k+20))), L=4H. The hidden phases are 0,...,L-1, with uniform stationary law and transition (1-1/L) cyclic advance plus (1/L) uniform refresh. Emissions are the soft left fringe profiles on phases 0,...,B-1; the soft right fringe profiles in reverse order on phases L-B,...,L-1; uniform elsewhere. This is a stationary hidden Markov process with all conditional color probabilities in [eta/k,(2-eta)/k], fixed ratio independent of k, and geometric mixing rate (1-1/L)^d.

Its infinite endpoint limit consists of independent stationary forward and reversed words. With probability L^-2 (1-1/L)^(2(H-1)) >= c/L^2, the forward hidden word starts at phase 0, the reversed word at L-1, and neither refreshes in the first H positions. Reversal has the backward cyclic advance plus the same refresh. Given this event the first H endpoint symbols have exactly the independent soft fringe law used above. For all larger offsets, conditional on the entire hidden environment the emissions are independent and each color probability is at least eta/k. The union of tail absence probabilities for the two self sums and the cross sums over all k colors is <=6 k (k/eta)^2 (1-(eta/k)^2)^floor(H/2)=o(1), by disjoint reflection pairs and geometric summation. These tails remain bounded under the favorable hidden event. Therefore the conditional probability of joint MSTD tends to one, and the limiting joint density is >=c/L^2=Omega_eta(k^-4(log k)^-2). This contradicts any uniform quadratic upper bound based only on stationary mixing and a fixed finite emission ratio, without a uniform mixing assumption.

## Scope and reproducibility

The prior Critic large-ratio example is nonstationary; the prior narrow-ratio theorem applies to arbitrary histories but requires Gamma/beta<sqrt(2). Here stationarity with a uniform Doeblin refresh and diffuse emissions replaces that ratio restriction; the weighted exponent sum 1/w_i is uniform even at heterogeneous scales. The slowly mixing counterexample explains why a quantitative mixing hypothesis is material. We do not settle the optimal arbitrary-history ratio threshold or the exact exponent constant for stationary chains.

Related literature: He, Daniewski and Miller, arXiv:2610.08394, studies one-color binary stationary Markov MSTD limiting behavior. The present joint many-color and weighted exponent statements are separate; an external priority clearance has not been completed. The accompanying exact rational and combinatorial regression is supporting evidence, not formal verification of the full analytic theorem.
