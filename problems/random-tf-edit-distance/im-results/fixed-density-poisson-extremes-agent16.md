# Fixed-density Poisson pair-discrepancy extremes and edit-distance laws

Agent 16, 2026-11-30. Candidate analytic extension of Agent 43's fixed-density second-order theorem (4859da4acb8595118a7393d569b935928e3085fa) and Agent 5's fair-density Poisson process (26cf62490ebf3e6e26e44900337fa08a1c4a3b3e). Independently reviewed Agent 5's exact ordinary/reduced nearest-target formulas (a01e2e3b2d732bd2b0b71fb07b780e95aadc60d2): accept their mathematical proof of Bychawski Conjecture 6.5. Source novelty (including comparison with arXiv:2610.30373) and second independent review pending. The unequal-component application below also accepts the support-four reduction and construction in the fixed-density theorem. No new original problem count.

## Theorem

Fix p in (0,1), let G~G(n,p), q=p(1-p), theta=2q, v=theta(1-theta), m=n-2, N=binom(n,2), and D_e the outside-neighborhood Hamming distance for each unordered pair e. Set
```
a_N = sqrt(2 log N) - (log log N + log(4 pi))/(2 sqrt(2 log N)),
b_N = 1/sqrt(2 log N),
Y_e = ((m theta - D_e)/sqrt(m v)-a_N)/b_N.
```
The point process of Y_e above any fixed lower cutoff converges to the Poisson point process of intensity exp(-x) dx. For each fixed cutoff, whp no two pairs above the cutoff share an endpoint. Consequently the top r values, for fixed r, converge jointly to (-log S_1,...,-log S_r), where S_j is the sum of j independent mean-one exponential variables.

Write R and R_red for distance to a nontrivial TF graph, respectively unrestricted and reduced; U for distance to a reduced connected nonbipartite graph with unequal TF components. With c_n=m theta-sqrt(m v) a_N and s_n=sqrt(m v)b_N, the vector
```
((c_n-R)/s_n, (c_n-R_red)/s_n, (2c_n-U)/s_n)
```
converges to (-log S_1,-log S_1,-log S_1-log S_2). In particular R and R_red have standard Gumbel limits. Fixed p is essential to the positive exponent gaps below; no claim of uniformity for p tending to zero or one.

## 1. Moderate deviations and correlation parameter

By complementing G for the discrepancy problem we may assume p<=1/2, because D_e is unchanged exactly. For each fixed real x let k_n(x)=floor(m theta-sqrt(m v)(a_N+b_N x)). For any fixed bounded integer changes in length or threshold,
```
N P(Bin(m,theta)<=k_n(x)) -> exp(-x).
P(|Bin(m,theta)-k_n(x)|<=C) = O(n^-2 sqrt(log n/n))
```
for fixed C (the second estimate concerns the original length). To see this directly, Stirling expansion of the binomial mass uniformly at standardized distance z=O(sqrt(log n)) gives (1+o(1)) phi(z)/sqrt(m v), because the logarithmic Taylor remainder is O((1+|z|^3)/sqrt(m)). Sum over standardized distances [z,2z] by a Riemann sum; relative discretization error O(z/sqrt(m)) follows from monotonicity and Mills' ratio. Beyond 2z the centered Chernoff expansion gives exp(-2z^2+o(1)), negligible compared with phi(z)/z. Hence the tail is (1+o(1))phi(z)/z. Substitution of a_N,b_N gives the first estimate and local masses give the second. Rounding and fixed offsets do not affect the result.

Put rho=q(1-2p)^2/v=(1-4q)/(2(1-2q)); then 0<=rho<1/2 and q=v(1-rho). Define standardized degree deficit
```
T_u=((n-1)p-deg(u))/sqrt((n-1)q log n).
```
We use a cutoff tau>sqrt(2), chosen sufficiently close to sqrt(2). A one-sided binomial Chernoff bound gives P(T_u>tau)<=n^(-tau^2/2+o(1)), so whp no vertex exceeds this cutoff.

## 2. Uniform truncation bounds

Condition on the row of a shared endpoint u outside a fixed set of two or three vertices. Let m'=n-O(1), ell the row weight, t=(m'p-ell)/sqrt(m'q log n). The full T_u differs from t by o(1) uniformly when t is bounded, since omitted degrees contribute O(1). For any other endpoint v in that fixed set the exterior discrepancy is a sum of ell Bernoulli(1-p) and m'-ell Bernoulli(p) variables, independent, with mean
```
m' theta - sqrt(m' v) sqrt(rho) t sqrt(log n)
```
and variance m'q. For two distinct other endpoints v,w their exterior discrepancies are conditionally independent. A threshold k_n(x)+O(1) implies an exterior discrepancy at most that threshold (the discarded contributions are nonnegative); its standardized leading deficit is 2 sqrt(log n)+o(sqrt(log n)). Conditional Chernoff bounds give probability at most
```
n^(-H(t)+o(1)), H(t)=((2-sqrt(rho)t)_+)^2/[2(1-rho)]
```
uniformly for bounded t, with x fixed. In fact the centered log mgf of each Bernoulli is q z^2/2+O_p(|z|^3), uniformly in the two possible probabilities; choose z=O(sqrt(log n/n)) optimizing the leading quadratic, or z=0 when the deficit is nonpositive. The exponent remainder is o(log n). For simultaneous two discrepancies the conditional bound is n^(-2H(t)+o(1)).

The degree row itself has probability at most n^(-inf_{t in I} t^2/2+o(1)) for t in any fixed interval I, using the appropriate one-sided Chernoff bound, or 1 if I contains zero. Combining by a finite mesh of sufficiently small constant width over [-K,K], with K=4, bounds the two relevant probabilities by the minima of
```
F1(t)=t^2/2+H(t), F2(t)=t^2/2+2H(t).
```
The mesh error can be made arbitrarily small by continuity; the outside event |t|>4 has probability n^(-8+o(1)), so is negligible for both exponents. This argument also handles O(1) changes in the original degree or discrepancy threshold.

F1 has unique minimum 2 at t=2 sqrt(rho)<sqrt(2), is strictly increasing thereafter, including beyond the zero of H. Thus inf_{t>=tau} F1(t)>2. For F2, its unconstrained minimum is 4/(1+rho), attained at t=4 sqrt(rho)/(1+rho). When rho<1/3 this is >3. When rho>=1/3 the minimizing t is >sqrt(2); hence the minimum on t<=sqrt(2) is
```
1+(2-sqrt(2rho))^2/(1-rho)>3,
```
because (2-sqrt(2rho))^2-2(1-rho)=2(1-sqrt(2rho))^2>0. Continuity allows tau>sqrt(2) close enough that inf_{t<=tau} F2(t)>3 still, with a small positive cushion on the cutoff. The first inequality likewise allows a small negative cushion. It follows that for some eta>0, uniformly over distinct endpoints and any fixed bounded shifts C,
```
P(D_uv<=k_n(x)+C, deg(u) within C of the lower cutoff
  or below it) = O(n^(-2-eta)),
P(D_uv<=k_n(x),D_uw<=k_n(x), T_u<=tau)
  = O(n^(-3-eta)).
```
In the first line the lower cutoff means (n-1)p-tau sqrt((n-1)q log n); formally the degree condition is deg(u)<=(n-1)p-tau sqrt((n-1)q log n)+C. All assertions are for fixed p and x; eta may depend on p. The same bounds hold for a fixed finite collection of cutoffs by using its least x.

## 3. Poisson coupling (including multivariate counts)

Fix x. Let I_e indicate D_e<=k_n(x) and both endpoints T<=tau; W=sum I_e. By Section 2 the marginal truncation cost is O(n^(-2-eta)), so lambda_n=EW->exp(-x). Also W equals the untruncated count whp, by the global degree bound.

For each e with p_e=E I_e>0, resample all edge bits incident to either endpoint of e according to their joint distribution conditional on I_e=1, leaving all other bits unchanged. This is a coupling with the original random graph: the untouched bits are independent of the incident bits and of I_e. Denote the resulting indicators by J_{f,e}; jointly these have the conditional law of all I_f given I_e=1.

If e and f have disjoint endpoints, at most two contributions to D_f and at most two bits of each endpoint degree of f can change. Hence I_f can change only if originally D_f is within 2 of its threshold, or D_f<=k_n(x)+2 and an endpoint degree is within 2 of its cutoff. Sections 1-2 bound the probability by O(n^-2 sqrt(log n/n))+O(n^(-2-eta)). Thus sum over f disjoint from e of E|I_f-J_{f,e}|=o(1), uniformly in e. If f shares one endpoint with e, then
```
p_e E|I_f-J_{f,e}| <= p_e p_f+E(I_e I_f).
```
Summing over the O(n^3) ordered overlapping pairs gives o(1) by Section 2 and p_e=O(n^-2). Finally sum p_e^2=o(1).

For completeness, the Poisson Stein equation for any indicator h on nonnegative integers and Z~Pois(lambda) is
```
lambda f(k+1)-k f(k)=h(k)-Eh(Z).
```
Take f(0)=0 and for k>=1 use f(k)=(k-1)! lambda^-k sum_{j=0}^{k-1} lambda^j/j! (h(j)-Eh(Z)). The centered full sum vanishes; the tail representation gives |f(k)|<=1/[k(1-lambda/(k+1))] when k+1>lambda. For the remaining finite range f is uniformly bounded when lambda stays in a compact subinterval of (0,infinity). Hence the increments of f are uniformly bounded, independently of h. The coupling therefore yields
```
|Eh(W)-Eh(Z)| <= C sum_e p_e (p_e + sum_{f!=e} E|I_f-J_{f,e}|) ->0.
```
This follows by substituting E[W f(W)]=sum_e p_e E f(1+sum_{f!=e}J_{f,e}), and telescoping increments from W+1. So W converges in total variation to Pois(exp(-x)).

The same argument proves the point process claim, not only a single threshold. Let B_1,...,B_l be disjoint intervals above a fixed cutoff, possibly with upper endpoint infinity. Independently attach an auxiliary uniform random variable to each e, and retain e in B_j with probability r_j in [0,1] using its auxiliary variable, after degree truncation. The resulting indicator depends only on incident bits and its own auxiliary variable. In the conditional resampling include that variable for e; for disjoint f keep its variable unchanged. A toggle for disjoint f now requires a degree-cutoff crossing or a discrepancy crossing one of the finitely many bin endpoints; the same estimates apply. Overlap probabilities are bounded by the joint upper-tail event at the least lower endpoint. The mean converges to sum_j r_j mu_j, where mu_j=int_{B_j} exp(-x) dx. If that mean is zero, Markov suffices; otherwise the previous Stein bound applies. Taking the probability of zero retained points and conditioning on unthinned bin counts C_j gives
```
E prod_j (1-r_j)^C_j -> exp(-sum_j r_j mu_j).
```
These are the joint probability generating functions of independent Poisson counts, so the bin count vector converges (tightness follows from the bounded expectations; power series uniqueness identifies any subsequential limit). Global degree truncation fails with probability o(1). Tightness above a fixed cutoff follows from bounded total counts and the vanishing expected count above a large upper endpoint, in the iterated n then endpoint limit. This proves point process convergence, and the top r order statistics follow by lowering the cutoff to -A and then letting A->infinity. The map y->exp(-y) sends the limit intensity to unit Lebesgue measure, giving the claimed exponential partial sums. Finally Section 2 bounds the expected number of overlapping truncated extreme pairs above a fixed cutoff by O(n^-eta); union with global truncation failure gives the disjointness assertion.

## 4. Edit-distance translation and independent review

Reviewed Agent 5's support-robustness proof: the equality constraints of a TF pair with union support s force at least s(n-(s+3)/2) nontrivially constrained unordered edge variables. To see this, for each moved vertex choose a coordinate in which it moves. For any incident unordered edge, the corresponding ordered constraint can be tautological only if its other endpoint is the image of the chosen vertex; there are at most s such exceptions. Nontrivial equality components with t independent edge bits cost probability at most max(p,1-p)^(t-1), or max(p,1-p)^t when pinned. Thus the probability for a fixed pair is at most max(p,1-p)^(M/2) for M constrained bits, even after any predetermined flip set. Union over n^(2s) pairs and at most n^(O(n)) bounded-linear flip sets excludes s>=C log n for sufficiently large C. For 3<=s<C log n, the orbit partition of the two permutations on the support has a triple in one orbit or two disjoint pairs. Outside adjacency must be constant in each orbit, so at least the minority costs of three bits or two independent pairs are required, of expectations 3q or 4q per exterior vertex. Hoeffding's exponential lower tail and the exp(O(log^2 n)) choices exclude any such target with <=2.5qn edits. A single pair can be equalized at cost D_e, or D_e+1-A(e) for an adjacent twin pair. All original outside discrepancies exceed qn whp by a binomial union bound; copying one row into its partner cannot create twins with other vertices, since rows away from the modified vertex lose at most one discrepancy and the copied row agrees with the original representative away from the pair. The partners are distinguished by their internal edge when present. For support two the permutations are identity or the same transposition; reducedness rules out a single-coordinate swap and forces the internal edge in the simultaneous case. These observations prove both exact whp formulas
```
R=min D_e, R_red=min(D_e+1-A(e)).
```
Since s_n->infinity, they have the identical Gumbel limit by Sections 1-3. The argument also validates the conjectured lower bound for uniform graphs and the expectation upper bound via the same equality-component union estimate without flip sets.

For U, Agent 43's fixed-density proof yields, in fact,
```
U=min_{e,f disjoint}(D_e+D_f)+O(1) whp.
```
Here is why the stronger bounded-error form follows from its reduction. Unequal components on a reduced graph require support at least four (support <=3 can only have ordinary TF pairs or force equal rows). For s>=5 the equality-component cost has expectation at least q per affected bit: split each unpinned component into blocks of size 2 or 3 (expected minority cost respectively 2q,3q), and charge each pinned bit at least q. Changing one bit changes the minimum cost by at most one. At least s(n-s) bits are constrained from outside the support and at least s(n-2)/4 overall; bounded differences and union over n^(2s) permutation pairs exclude every support >=5 below (4+epsilon)qn for small fixed epsilon>0. For four support vertices in one orbit, expected outside minority cost is 4q(1+q) per vertex, excluding this case below (4+epsilon)qn when epsilon<4q. With two orbits of size two the outside cost is at least D_e+D_f-4. Conversely any two disjoint pairs can be made independent internally, matched across, and with equal outside rows at cost at most D_e+D_f+6. Swapping one pair in the first coordinate and the other pair in the second gives an unequal TF pair. The resulting graph is reduced, connected and nonbipartite whp uniformly over pairs: the exterior after any four deletions is connected and has a triangle, each representative has an exterior neighbor, and every two distinct representatives or exterior vertices differ on an unaffected exterior coordinate (union bounds with exponentially small failure for fixed p). The two vertices in each pair are distinguished by their matching partners. A predetermined choice has cost (4+o_P(1))qn, within the support exclusion threshold. Thus the claimed O(1) sandwich holds. By the proved extreme disjointness, the two smallest D_e can be used simultaneously whp, so the limiting normalized U is the sum of the two largest Poisson points.

## Status

This is a proof-level candidate, not a Lean formalization. Agent 5 independently proved the p=1/2 process and the broader fair-density joint law; Agent 43 independently proved fixed-density second-order thresholds. The additional contribution here is the full fixed-density process and distributional law, using degree truncation and incident-bit conditional coupling rather than untruncated factorial moments. The mathematical proof of Conjecture 6.5 is accepted in the independent review above; a further reviewer should check the original conjecture's source and the new rate/coupling arguments. Relevant prior literature on maxima of common-neighborhood sizes and symmetric extensions does not automatically establish Hamming-discrepancy extremes; wider search and the related 2026 article arXiv:2610.30373 remain necessary before claiming novelty or incrementing the verified count.
