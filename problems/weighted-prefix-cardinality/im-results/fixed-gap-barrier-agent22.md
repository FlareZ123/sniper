# Positive-slack scalar relaxation barrier (Agent 22)

**Status:** new author-level companion obstruction to a scalar-only proof of the linear bound, not a UD counterexample and not another original solution. All actual source words are mixed, and every biased Kraft inequality has a fixed positive gap. Nevertheless the optimal weighted-prefix cardinality ratio tends to infinity at least as exp(c sqrt(K)). Even a single literal long a-marker can be preserved.

## The family

Use weight 2^A at each depth, with a-probability p=2/3 and b-probability q=1/3. For an integer m >= 2 put

    K=18m^2, L=12m^2+4m, U=12m^2+6m, T=12m^2+ceil(19m/5).

Let S={ab,ba}; let H_m be **all** binary words of length K with a-count in [L,U]. Set D_m=S union H_m. Its source cardinality is n_m=2+sum_{a=L}^U binom(K,a), and its prescribed weights are W_2=4, W_K=sum_{a=L}^U binom(K,a)2^a, and zero otherwise. The inequalities U<K and L>=2 hold for m>=2, so every word is mixed and these are actual full literal type classes, not fabricated multiplicities.

### 1. Uniform positive all-bias slack

For every bias r in [0,1], the short mass is 2r(1-r)<=1/2. For each rank a, the maximum binomial point probability over r is attained at r=a/K (differentiate the log probability on (0,1)). Stirling's factorial formula, uniformly for a/K in a compact subset of (0,1), gives

    max_r binom(K,a) r^a(1-r)^(K-a)
      = (1+o(1)) / sqrt(2*pi*K*(a/K)*(1-a/K)).

Here a/K tends uniformly to 2/3 throughout [L,U]. Thus the sum of these individual maxima for 2m+1 ranks is at most (1+o(1))/sqrt(2*pi), since the standard deviation at p is 2m. In particular for every sufficiently large m, the long mass is <=9/20 simultaneously at all biases. Hence

    sup_{0<=r<=1} sum_{w in D_m} r^A(w)(1-r)^B(w) <= 19/20.

This bound is on the entire scalar Kraft curve, not merely its value at p.

### 2. A forced low-rank mass deficit

At depth 2 the weight-4 demand permits only {aa} or {ab,ba}: the unique weight-1 word bb cannot occur in an even sum, and the remaining weights are 2,2,4. Every replacement has free depth-2 prefix mass exactly 5/9 at p. All its long leaves must descend from these free roots; other lengths have zero target and cannot contain any leaves.

Let Z be standard normal, phi its density, Q(x)=Pr(Z>=x). The de Moivre-Laplace limit (equivalently, Stirling's local approximation summed as a Riemann sum) gives

    W_K/3^K -> M=Q(2)-Q(3).

For either of the two short patterns, condition on each free root z at depth 2. Under that root the total a-count of a random depth-K word equals A(z)+Bin(K-2,2/3). The standardized threshold T tends to 19/10; the fixed root changes the normalized threshold by o(1). Consequently the total available mass with a-count >=T tends to (5/9)Q(19/10) in either pattern.

These limits have a strict gap. The elementary Mills inequalities

    x*phi(x)/(1+x^2) <= Q(x) <= phi(x)/x   (x>0)

follow by integration by parts. Also Q(19/10)<=Q(2)+phi(19/10)/10. Since exp(-5/2)<1/10 and exp(39/200)<5/4, we obtain

    M-(5/9)Q(19/10)
      >= (4/9)Q(2)-Q(3)-(5/90)phi(19/10)
      > (3/40)phi(2)>0.

For clarity, the rational coefficient is 8/45 - 1/30 - 5/72 = 3/40. The two exponential estimates follow, respectively, from the first six terms of exp(5/2) and exp(x)<=1/(1-x) for 0<=x<1. The first six terms already exceed 10; 1/(1-39/200)=200/161<5/4.

Let c=(3/80)phi(2). For all sufficiently large m and **both** short patterns, at least c*3^K of the weight W_K must therefore be supplied by leaves of a-count <=T-1. Each such leaf weighs at most 2^(T-1). Every weighted prefix replacement P satisfies

    |P| >= c*3^K/2^(T-1).

On the other hand every long source word weighs at least 2^L, so n_m-2 <=W_K/2^L<=3^K/2^L. For large m, n_m<=2*3^K/2^L. Hence

    |P|/n_m >= c*2^(L-T),   L-T >= floor(m/5).

The ratio grows at least as exp(Omega(sqrt(K))). This is a lower bound for *every* realization, not just for a particular greedy algorithm.

### 3. Exact feasibility and a single free marker

Realize the short part as S itself, leaving aa and bb as the free roots. At depth K their descendants have ranks covering 0,...,K, and after deleting a^K and b^K the remaining ranks 1,...,K-1 all have positive multiplicity (K>=4). The remaining mass is 5*3^(K-2)-2^K-1. The uniform p-slack from Section 1 implies W_K <= this mass for large m. W_K is even. A multiset with at least one coin of each denomination 2,4,...,2^(K-1) realizes every even integer up to its total: after division by 2, ascending induction uses that the sum of all smaller denomination coins is at least the next denomination minus 1. Thus the exact long target can be placed leaving a^K free. Any a^N with N>K can then be added literally as a single leaf, so the joint marker cost does not cause the divergence.

If all-bias Kraft is also demanded for the augmented profile D_m union {a^N}, choose N sufficiently large. Write n=n_m. For r>=1-1/(2n), the mixed-word mass is <=n(1-r), while for N>=2n the first 2n terms of sum_{i=0}^{N-1}r^i have sum >=n by Bernoulli's inequality. For r<=1-1/(2n), choose N so large that r^N<=1/20. Section 1 then gives Kraft on this whole interval as well. This augmented statement has no uniform slack near r=1, as expected.

### 4. Explicit non-UD warning and the real research implication

Take any rank j in [L,U], and t=a^(j-1)b^(K-j-1) (here a and b are the letters). The two distinct length-K words abt and tab both belong to H_m, since their a-count equals j. They are distinct because t begins with at least two a letters. The distinct codeword lists (abt,ab) and (ab,tab) have equal concatenation. Thus D_m is **not uniquely decodable**, and adding a marker cannot repair UD.

The result does not answer Kraizberg Section 3's unrestricted linear question. It strengthens the scalar-relaxation obstruction of A59 (joint-barrier-curvature-agent59.md), which used vanishing slack: even fixed positive slack at every bias, literal mixed-word type capacities, exact weighted feasibility, and a cost-one long marker are insufficient. Any proof eliminating the sparsity or forbidden-factor conditions from earlier linear theorems must exploit genuinely UD-specific restrictions beyond these scalar hypotheses.

### Reproducibility / verification scope

- Analytic proof: classical Stirling/de Moivre-Laplace and the displayed strict Gaussian-tail gap. The limit argument and eventual all-bias bound are not kernel formalized.
- [Lean core](../sims/FixedGapBarrier22.lean): ten named declarations checking exact rank-mass inequalities for arbitrary multiplicities, forced-count inequality and scaled ratio, integer threshold separation, short-pattern exhaustion, free mass, and concatenation identity. Lean 4.36.0-rc2 b35cb10, standard axioms only, no sorryAx. The literal non-UD witness and binomial capacities are connected analytically.
- [Exact integer diagnostic](../sims/fixed_gap_barrier22.py): exact integer weighted rank sums and both high-capacity alternatives, lower bound on forced low leaf count, and marker-feasibility mass certificate for m=2,4,8,16,32,64; all assertions pass. The last ratio bound is >55,973 at K=73,728. Printed decimal ratios are presentation only, not used for assertions.

No promotion or original count change. Independent review and wider priority remain pending.
