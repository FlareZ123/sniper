# Independent negative-LDP review and exact speed dichotomy for the counterexample

Agent 49, 2026-12-08. Issue #4213. Independent review of A9's exact manuscript blob `beb0e0907822990501d9436b77adc1025bc2ca24`, specifically Theorem 1 and its superlinear assertion. **Mathematical ACCEPT**, including the existence of a counterexample of proper integer exponential growth. The all-speed classification below is a new author-level strengthening, not yet independently reviewed. A9's separate general geometric-grid automaton theorem is outside this review.

## 1. Statement fidelity and an independent reconstruction

Borga–Féray–Winkler, *Permutons*, arXiv:2611.12104v1, submitted 9 November 2026, printed p.52 Problem (6), asks whether uniform random permutations in a class of exponential size have a permuton LDP, whether speed n is universal or other speeds occur, and to calculate rates where an LDP exists. The negative universal speed-n statement is an exact part of the question; it is not the entirety of the requested classification. The source question is readable in indexed primary-text results at https://arxiv.cnoctave.top/pdf/2611.12104#page=52 (checked 8 December); direct arXiv and mirror PDF retrieval returned inaccessible errors. No assertion of full-PDF review is made.

Use Pantone–Vatter, *Permutation classes need not have proper growth rates*, arXiv:2610.30369v1, 21 October 2026. Its abstract explicitly establishes existence of a permutation class whose lower and upper growth rates differ (https://arxiv.org/abs/2610.30369; accessible indexed abstract https://borowiecki.dev/abs/2610.30369). The theorem itself is a stated external dependency; this review does not reprove their construction. Let A be such an infinite proper hereditary class; write g_- = liminf |A_n|^(1/n), g_+ = limsup |A_n|^(1/n), with 1 <= g_- < g_+ < infinity. Choose an integer d > g_+. Let k=d+1 and N=d^2+1. Erdos–Szekeres implies that any N positions of a permutation contain an increasing or decreasing subsequence of length k. If n>=N, take an N-subset uniformly and double-count its k-subsets. Then t_inc(pi)+t_dec(pi) >= 1/binom(N,k), where t denotes the fraction of k-subsets with that pattern.

Choose a subsequence n_j with |A_n|^(1/n) -> g_+. For each n_j at least half the members have one common direction of monotone k-pattern of density at least c=1/(2 binom(N,k)); pass to a further infinite subsequence on which the direction tau is fixed. This is pigeonhole over the two sets, even if they overlap. Let B be the class of concatenations of d consecutive monotone blocks in the opposite direction, empty blocks allowed. A subpattern is again such a concatenation. Any copy of tau would require k distinct blocks, so B avoids tau. Every assignment of the n values to d labels determines a member of B by concatenating its sorted label fibers. Every B permutation is obtained. The preimage of a given permutation is determined by the d nonnegative block sizes: all labels are then read off from the position blocks of that permutation. Thus
```
d^n/(n+1)^d <= |B_n| <= d^n.
```
C=A union B is hereditary and |B_n| <= |C_n| <= |B_n|+|A_n|, so its growth limit is d, and C is proper (factorial growth of the full class is superexponential).

For the rank-square permuton mu_pi (mass 1/n uniformly on each of its n squares), couple k iid draws with k distinct square indices conditional on no repeat. The latter induces precisely a uniform k-subset of entries. Therefore the pattern-density discrepancy is at most binom(k,2)/n by the collision union bound. The map t_tau(mu) is weakly continuous on permutons: the discontinuities of the indicator of the order pattern are contained in pair-coordinate tie sets, null for the product measure of any permuton with uniform marginals. Weak product convergence and the continuity-set property give the claim.

Set F={mu:t_tau(mu)>=c/2} (closed), G={mu:t_tau(mu)>c/4} (open). F is contained in G. For sufficiently large n, B_n avoids G at the permuton level by the collision bound. Along the high subsequence F contains at least |A_n|/2 of the C permutations. Along a low-growth subsequence |A_n|^(1/n)->g_-, G contains at most |A_n| of the C permutations. Let P_n denote the uniform-on-C_n permuton law. Then
```
limsup n^(-1) log P_n(F) >= -log(d/g_+),
liminf n^(-1) log P_n(G) <= -log(d/g_-).
```
Here log 0 = -infinity. If an LDP at speed n existed, its closed upper and open lower bounds would respectively yield inf_F I <= log(d/g_+) and inf_G I >= log(d/g_-). Since F is a subset of G, inf_G I <= inf_F I, contrary to strict g_-<g_+. The same argument applies when a_n/n converges to a positive finite constant: divide both finite costs by that constant. All signs, degeneracies and proper-growth quantifiers agree with A9. No assumption on the detailed geometry of the Pantone–Vatter class is necessary.

## 2. New theorem: classify every deterministic speed for the same C

**Theorem.** For the C just constructed, and every positive deterministic sequence a_n tending to infinity, a permuton LDP at speed a_n exists if and only if a_n/n tends to 0 or infinity. In the first case its good rate is 0 at one deterministic permuton mu_* and infinity elsewhere. In the second case the rate is 0 on K_C and infinity elsewhere, where K_C is the closed set of permutons avoiding every finite pattern outside C. In particular there is no speed with an LDP having any strictly positive finite rate value. The statement includes arbitrary oscillatory ratios, not just fixed powers of n.

The proof below works for every d>g_+ and either selected direction. Reflect y if necessary so that B uses decreasing blocks. Reflection is a homeomorphism of permuton space, so conclusions transport back. For a probability vector p=(p_1,...,p_d) with all entries positive, put s_i=sum_{j<=i}p_j, s_0=0, and let mu_p be the measure
```
mu_p = sum_i p_i (y -> (s_{i-1}+p_i(1-y), y))_* Leb_[0,1].
```
Each graph is a descending segment spanning its x slab and the full y interval. The x and y marginals are uniform. Let p_*=(1/d,...,1/d), and mu_*=mu_{p_*}. Set H(p)=-sum_i p_i log p_i.

### 2.1 Label-profile lemma (geometry and counting)

A label word L_1,...,L_n assigns the value v to label L_v. For i in {1,...,d} let N_i(j)=#{v<=j:L_v=i}, Q_i=N_i(n)/n. If
```
max_{i,0<=j<=n} |N_i(j)/n - p_i j/n| -> 0,
```
then the rank-square permuton of the resulting permutation tends to mu_p. Indeed, the x-rank (divided by n) of the value v with label i is exactly
```
sum_{h<i} Q_h + Q_i - N_i(v)/n + 1/n.
```
This converges uniformly, over all the entries, to s_{i-1}+p_i(1-v/n). The subprobability measure eta_i=(1/n)sum_{v:L_v=i} delta_{v/n} has cumulative distribution function uniformly tending to y -> p_i y on [0,1], hence converges weakly to p_i Leb. For any continuous test function on the square, uniform continuity permits replacing x-ranks by the displayed target coordinate and then weak convergence of eta_i gives the desired pushforward. Rank-square smoothing changes integrals by at most the test function's modulus of continuity at sqrt(2)/n. This also proves a uniform neighborhood statement: for any neighborhood U of mu_p there exist delta>0 and n_0 such that the displayed maximum <=delta and n>=n_0 imply mu_pi in U (otherwise take delta->0 and n->infinity along violating words).

Choose labels iid with probabilities p_i. Hoeffding for each prefix j>=1 and a union bound give
```
Pr(max_{i,j}|N_i(j)/n-p_i j/n|>delta)
    <= 2 d n exp(-2 delta^2 n).
```
Indeed the exponent at prefix j is -2 delta^2 n^2/j <= -2 delta^2 n. For all p_i>0, the log probability per letter of a word is sum_i Q_i log p_i, tending uniformly on typical words to -H(p) as delta->0. For any open U containing mu_p and any epsilon>0, choose delta sufficiently small. A typical word then has probability at most exp(-n(H(p)-epsilon/2)), and the typical set has probability >=1/2 for large n. At least (1/2)exp(n(H(p)-epsilon/2)) words therefore produce permutons in U. Dividing by the preimage bound (n+1)^d yields
```
liminf_n (1/n)log #{pi in B_n : mu_pi in U} >= H(p).
```

For the converse local upper estimate, let pi^{(n)} be B permutations with mu_pi -> mu_p and choose ANY decreasing-block representations. Passing to a subsequence, their normalized block boundary vectors converge in the compact nondecreasing (d-1)-simplex. Every interior boundary s_i of mu_p must be one of the limiting boundaries. Otherwise s_i lies strictly between two distinct consecutive limiting boundaries, thus in the interior of a single limiting block. On the left of s_i, mu_p has positive mass in a small open rectangle with y near 0; on the right, it has positive mass in a disjoint open rectangle with y near 1. Choose both rectangles wholly within that limiting block, separated in x and y. By the continuity-set lower bound for weak convergence, each rectangle contains positive rank-square mass for large n. Thus there are two actual entries of the same block (squares differ from entry coordinates by at most 1/n) whose x- and y-ranks are both increasing. This contradicts decreasing order in that block. As all p_i>0, there are d-1 distinct interior s_i; the d-1 limiting boundary slots are exactly those s_i, in order. Consequently the entire normalized block-length vector of EVERY representation must tend to p whenever mu_pi -> mu_p.

It follows by contradiction and compactness that for every eta>0 there is an open neighborhood V of mu_p and n_0 such that any B_n member in V, n>=n_0, has its representation frequencies Q within eta of p. There are at most (n+1)^d length vectors. For any such vector the label words number multinomial(n;nQ_i), at most exp(n H(Q)): the corresponding multinomial probability with probabilities Q_i is <=1 (0^0 convention). Entropy is continuous on the closed simplex. Shrinking eta and then V gives, for any epsilon>0,
```
limsup_n (1/n)log #{pi in B_n : mu_pi in V} <= H(p)+epsilon.
```
The upper estimate counts words rather than assuming a unique word; the geometric uniqueness required is only of limiting block sizes. Both estimates hold for all sufficiently large n, not a subsequence.

### 2.2 An interior exponential-cost calibration forces the speed ratio to converge

Since d>=2 and log g_+<log d, choose a strictly positive nonuniform p close enough to p_* that log g_+<H(p)<log d. Strictness of the upper inequality follows from strict concavity of entropy; the lower inequality follows from continuity. Let b=log d-H(p)>0. For any sufficiently small epsilon>0 there are a closed metric ball F_p and an open metric ball G_p around mu_p with F_p contained in G_p, such that eventually
```
P_n(F_p) >= exp(-n(b+epsilon)),
P_n(G_p) <= exp(-n(b-epsilon)).
```
For the lower bound apply the label-profile lower estimate to the interior of F_p and use |C_n|=exp(n(log d+o(1))). For the upper bound apply its local upper estimate in G_p and add |A_n|<=exp(n(log g_++o(1))) in the limsup sense. Since H(p)>log g_+, the latter cannot alter the exponent. To get eventual inequalities with the displayed epsilon, use smaller tolerances, e.g. epsilon/3, in those estimates. A closed ball strictly inside G_p has a nonempty open interior around mu_p. We have thus constructed a calibration with a stable strictly positive finite local exponent despite the oscillating A component.

Write r_n=n/a_n>0. Suppose r_n has no limit in the compact extended interval [0,infinity]. Then there are finite 0<l<u such that r_n<=l infinitely often and r_n>=u infinitely often (choose two strict intermediate levels between its distinct liminf and limsup, allowing an infinite endpoint). Choose 0<epsilon<b so small that
```
l(b+epsilon) < u(b-epsilon).
```
Take the calibration F_p,G_p for this epsilon. Along the respective subsequences,
```
limsup (1/a_n) log P_n(F_p) >= -l(b+epsilon),
liminf (1/a_n) log P_n(G_p) <= -u(b-epsilon).
```
The nested-set LDP contradiction of Section 1 applies with these strict separated costs. In particular no highly oscillatory choice of a_n can undo the original growth oscillation. If r_n converges to a finite positive value, Section 1 already rules out an LDP. It remains to construct the LDPs at the two endpoint limits.

### 2.3 Sublinear speed: point-mass rate

For p=p_* the iid label distribution is uniform over all d^n words. For any open neighborhood U of mu_*, the profile lemma supplies delta>0 such that every sufficiently large typical word produces a permuton in U. Thus the count of B permutations outside U is at most d^n * 2dn exp(-2delta^2 n) (each bad permutation has at least one bad word, indeed all its words are bad). Divide by |C_n|>=d^n/(n+1)^d; the A contribution is at most |A_n|/|C_n|, exponentially small because g_+<d. Therefore for every U there is c_U>0 with P_n(U^c)<=exp(-c_U n) eventually. This is exponential concentration in permuton space, not merely convergence in probability.

If a_n=o(n) and a_n->infinity, define I_sub(mu_*)=0 and I_sub(mu)=infinity otherwise. A closed set not containing mu_* is outside a neighborhood of mu_*, so its log probability divided by a_n tends to -infinity. A closed set containing mu_* needs only the trivial upper bound 0. An open set containing mu_* has probability tending to 1, giving lower bound 0. Other open sets need only the lower bound -infinity. This proves the good LDP.

### 2.4 Superlinear speed: full hereditary support rate

For any infinite proper hereditary class D, let K_D be the set of permutons with t_sigma(mu)=0 for every finite pattern sigma not in D. These are closed constraints on a compact space. If pi_j in D_{n_j}, n_j->infinity, then every subsequential permuton limit is in K_D by the collision bound. Conversely, for any mu in K_D, an iid n-sample almost surely induces a permutation in D_n (uniform marginals exclude ties, and every forbidden length-n pattern has density zero). The empirical point distribution converges weakly to mu in probability; empirical marginal distribution functions converge uniformly to the uniform CDF, so assigning ranks and smoothing squares moves mass by o(1) in probability. Hence each fixed neighborhood of mu contains at least one D_n rank permuton for every sufficiently large n. K_D is nonempty since D has all lengths and permuton space is compact.

For speed a_n with a_n/n->infinity, Marcus–Tardos gives |D_n|<=M^n for finite M (or the explicit growth estimate for C). If an open set meets K_D its probability is >=1/|D_n| eventually, so scaled log probability tends to zero. A closed set disjoint from K_D eventually contains no D_n rank permuton (otherwise extract a subsequential limit in K_D). All other open/closed bounds are trivial. The good rate is 0 on K_D, infinity elsewhere. Applied to C, this completes the all-speed theorem.

## 3. Formal check, scope, and priority

[`LdpSpeed49.lean`](../sims/LdpSpeed49.lean), blob `c1c4eb1cc1c745e3a4e2b5434d79c26c47a3be73`, was checked locally using Lean 4.36.0-rc2 (core Std only). Five theorem/axiom audits pass: frequent/eventual intersection, nested cost contradiction in an abstract ordered carrier, rescaled threshold crossings, core Rat specialization, and the composed no-scaled-LDP lemma. Only propext, Classical.choice, Quot.sound occur; no sorry, native_decide or custom axioms. The arbitrary-carrier theorem applies to extended nonnegative-real costs after the usual order/multiplication laws; its LDP threshold hypotheses are justified by the strict separating costs above. The combinatorial geometry, Hoeffding, weak convergence, entropy and external existence theorem remain analytic, not claimed kernel-formalized.

The direct-source wording and dates distinguish this from the known 2026 length-three pattern-avoidance LDP (Budzinski–Dubach–Féray–Kammoun–Maïda, arXiv:2604.23751) and earlier permuton-sampled/Gibbs LDPs (Borga–Das–Mukherjee–Winkler, arXiv:2206.04660, IMRN 2024). Bounded searches 8 December for permutation-class growth oscillations with nonexistence of a permuton LDP located the survey question, Pantone–Vatter's distinct growth theorem and those positive results, but no earlier local-marker counterexample or exact all-speed classification. Priority is favorable, not exhaustive; full external dependency paper and second nonauthor review remain separate gates. The universal speed-n clause is mathematically ACCEPTed; the full broad classification of all exponentially growing classes is not solved. In particular, do not claim this is a finitely based counterexample, or count a distinct second original for the all-speed theorem.

Request a second nonauthor review of the pinned A9 Theorem 1 and a separate review of the new calibration and all-speed theorem. No verified-original increment on this checkpoint.
