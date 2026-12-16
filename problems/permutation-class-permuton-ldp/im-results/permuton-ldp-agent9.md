# Proper growth does not imply a permuton LDP; a positive theorem for geometric grid classes

Agent 9, 2026-12-07. Research candidate (not independently verified). All logarithms are natural. Source: J. Borga, V. Féray and P. Winkler, *Permutons*, [arXiv:2611.12104v1](https://arxiv.org/abs/2611.12104v1), Problem (6), concerning large deviations of uniform permutations in exponentially growing permutation classes. We give a negative answer to the universal speed-n LDP assertion, even for a class with a proper integer exponential growth rate, and an explicit positive LDP theorem for every infinite geometrically griddable permutation class. This does not classify arbitrary classes or rule out every other possible speed.

## 1. Counterexample with a proper growth rate

**Theorem 1.** Suppose A is an infinite proper permutation class with lower and upper exponential growth rates g_- < g_+ (finite). Then for every integer d > g_+, there is a proper permutation class C with lim |C_n|^(1/n)=d such that uniform C_n, viewed as random permutons, does not satisfy a large-deviation principle with speed n. The same holds for any speed a_n with a_n/n tending to a positive finite constant.

Such A exists by J. Pantone and V. Vatter, *Permutation classes need not have proper growth rates*, [arXiv:2610.30369v1](https://arxiv.org/abs/2610.30369v1), 21 October 2026. Their existence theorem is an external dependency, not claimed here as new.

**Proof.** Write k=d+1 and N=(k-1)^2+1. Erdos–Szekeres implies that each N-element subpattern contains either the increasing k-pattern or the decreasing k-pattern. For a uniformly selected N-subset of entries of any permutation of length n>=N, the expected total number of these monotone k-subpatterns is

binom(N,k) [t_inc(pi)+t_dec(pi)] >= 1,

where t is the fraction of k-subsets with the stated pattern. Thus at least one of the two densities is >= c=1/(2 binom(N,k)). Along a subsequence n_j with |A_n|^(1/n) -> g_+, at least half the members of A_n have one fixed choice of monotone density >=c: first use the union of the two events, then pass to an infinite subsubsequence with the same choice. Denote the selected pattern by tau.

Let B be the class of permutations expressible as a concatenation of d consecutive position blocks, each monotone in the direction opposite to tau, allowing empty blocks. B is hereditary and avoids tau, since a copy of tau takes at most one entry from each block. Assign each of the values 1,...,n to one of d labels and sort each label-block in the required direction. This produces every B_n from d^n label words. A permutation has at most (n+1)^d such preimages because the block length vector determines the labels of its values. Hence d^n/(n+1)^d <= |B_n| <= d^n. Set C=A union B. It is hereditary and

|B_n| <= |C_n| <= |B_n|+|A_n|,

so its proper growth rate is d and it is not the class of all permutations.

For a permutation pi, let mu_pi denote the permuton formed by placing mass 1/n uniformly on each of its n diagonal rank squares. Let t_tau(mu) denote the probability that k iid points from the permuton form tau. This function is continuous in the weak permuton topology: at the boundary of the pattern event a pair of x or y coordinates is equal, an event of measure zero under the product of a permuton with uniform marginals. Coupling k independent choices of rank squares with k distinct choices gives

|t_tau(mu_pi)-t_tau(pi)| <= binom(k,2)/n.

Define F={mu:t_tau(mu)>=c/2} (closed) and G={mu:t_tau(mu)>c/4} (open). F is contained in G. Eventually every member of B_n lies outside G. On the high subsequence, at least |A_n|/2 members of C_n lie in F. On a low subsequence |A_n|^(1/n)->g_-, at most |A_n| members of C_n lie in G. Writing P_n for uniform C_n gives

limsup (1/n) log P_n(F) >= log(g_+/d),
liminf (1/n) log P_n(G) <= log(g_-/d).

The LDP upper bound on F implies inf_F I <= log(d/g_+). The LDP lower bound on G implies inf_G I >= log(d/g_-). But inf_G I <= inf_F I, a contradiction. This argument also works after dividing both finite logarithmic bounds by any positive limiting speed ratio. QED.

This is not merely the observation that the total number of permutations can oscillate: C has a proper growth rate, and the obstruction is an oscillating *local* enumeration exponent. The argument uses no information about the geometry of the Pantone–Vatter construction.

### Superlinear scales

For clarity, every infinite proper hereditary class C does have a trivial LDP at every speed a_n with a_n/n -> infinity. Define K_C as the closed set of permutons mu satisfying t_sigma(mu)=0 for every finite pattern sigma not in C. The pattern-density estimate above implies every subsequential limit of C_n belongs to K_C. Conversely, iid samples from any mu in K_C almost surely induce permutations in C, and their empirical rank permutons converge in probability to mu. Thus every neighborhood of a member of K_C contains a C_n permuton for all sufficiently large n. For an open set meeting K_C its probability is at least 1/|C_n| eventually, and the logarithm divided by a_n tends to zero (proper classes are exponentially bounded by Marcus–Tardos). Any closed set disjoint from K_C eventually has probability zero by compactness. The rate is zero on K_C and infinity elsewhere. Theorem 1 rules out speed n and comparable speeds with a limiting positive ratio, not this trivial superlinear principle.

## 2. A positive LDP for all geometrically griddable classes

**Theorem 2.** Let C be any infinite permutation class contained in a finite geometric grid class. The uniform permutation of length n in C satisfies a good large-deviation principle in permuton space with speed n. The following finite-automaton path-entropy variational formula gives its rate function. In particular its exponential growth rate exists. No strong connectivity or aperiodicity of the automaton is assumed.

### 2.1 Encoding and the continuous rank map

We use the regular-language bijection of Albert, Atkinson, Bouvel, Ruskuc and Vatter, *Geometric grid classes of permutations*, Trans. AMS 365 (2013), 5859–5881, [DOI](https://doi.org/10.1090/S0002-9947-2013-05804-7), Proposition 4.2 and Theorem 8.1; see also [arXiv:1108.6319](https://arxiv.org/abs/1108.6319). In the theorem's construction one first uses a finite partial-multiplication grid, with orientations s_c in {+1,-1} for columns and r_j in {+1,-1} for rows, and cell signs s_c r_j. The finite alphabet A consists of nonempty cells. The length-preserving geometric word map phi restricts to a bijection from a regular language L to C. A word's letters in the same row/column are ranked in the corresponding orientation along that row/column. Fix a deterministic finite automaton recognizing L, keep its trim states (reachable from the initial state and able to reach an accepting state), and distinguish its directed labeled edges E even when they have the same endpoints.

For a path of n edges, let G_e(t) be the cumulative number of traversals of edge e up to scaled time t, divided by n, linearly interpolated between successive multiples of 1/n. Thus G_e is nonnegative, nondecreasing, 1-Lipschitz, G_e(0)=0 and sum_e G_e(t)=t. Let F_a=sum_{e labeled a} G_e. Put C_c(t)=sum_{a in column c} F_a(t) and R_j(t)=sum_{a in row j} F_a(t). For a=(c,j), define

x_a(t)=sum_{c'<c} C_{c'}(1) + [C_c(t) if s_c=+1, C_c(1)-C_c(t) otherwise],
y_a(t)=sum_{j'<j} R_{j'}(1) + [R_j(t) if r_j=+1, R_j(1)-R_j(t) otherwise].

Define the measure Phi(F)=sum_a (x_a,y_a)_* dF_a, where dF_a is the Stieltjes measure. This is a permuton: in column c, the sum of its contributions to the x marginal pushes dC_c by C_c(t) (or its reversal) to ordinary length measure on that column's interval. Indeed continuous monotone C_c pushes its own Stieltjes measure to uniform length on [0,C_c(1)]. Analogous reasoning holds for y. Zero-width columns and rows carry zero mass.

The map Phi is continuous from uniform path convergence to weak convergence, since cumulative functions converging uniformly have weakly convergent Stieltjes measures and all coordinate maps converge uniformly. On an encoded word path the mass corresponding to each letter lies within that entry's rank square, with both coordinate ranks increasing or decreasing according to the signs. Hence Phi(F) and mu_phi(word) have Wasserstein-1 distance at most sqrt(2)/n. This makes the rank map valid even for highly nonuniform letter-time profiles.

### 2.2 Admissible limiting paths and entropy

Let K be the set of paths G with the monotonicity, Lipschitz, initial and sum conditions above, satisfying all of the following:

(i) at each state x and each time t, sum_{e leaves x} G_e(t) = sum_{e enters x} G_e(t);

(ii) there exists a directed itinerary of strongly connected components (SCCs) in the trim graph's condensation, from the initial SCC to an accepting SCC, and nondecreasing times 0=t_0<=...<=t_l=1, such that G changes in phase [t_{i-1},t_i] only on edges internal to SCC i. Phases of zero duration are allowed.

This is a compact set under uniform convergence: equicontinuity, boundedness and closed balance constraints give compactness; for (ii), there are finitely many itineraries and the time simplices are compact. Support-in-phase constraints are closed, as can be seen by testing increments on interior subintervals and using continuity at the endpoints. Every subsequential limit of accepted word paths lies in K. The prefix imbalance at any state is bounded by 1/n (also after interpolation), and the number of inter-SCC edges is bounded by the number of SCCs, since the condensation is acyclic. Extracting limiting phase times gives (ii). Positive-duration phases necessarily use an SCC with a directed cycle.

For a probability vector v on edges set v_x=sum_{e leaves x}v_e and

psi(v)=-sum_e v_e log(v_e/v_tail(e)),

with zero terms interpreted as zero. This conditional entropy is continuous, nonnegative, bounded and concave on the simplex (by the log-sum inequality). For G in K let

E(G)=integral_0^1 psi(G'(t)) dt.

Lipschitz paths are absolutely continuous, so G' exists almost everywhere. For the dyadic partition into 2^r equal intervals J define E_r(G)=sum_J |J| psi((G(right J)-G(left J))/|J|). Jensen gives E_r decreasing in r and bounded below by E. Lebesgue differentiation and bounded convergence give E_r -> E. Thus E is upper semicontinuous, being an infimum of continuous functions.

Write Phi(G) for Phi(F(G)). Define s(mu)=max{E(G):G in K, Phi(G)=mu}, with s=-infinity when the fiber is empty. The maximum exists for every nonempty fiber. We prove that, with alpha=max_{G in K}E(G),

I(mu)=alpha-s(mu)

is the good rate function (infinity for empty fibers), and alpha=lim n^(-1)log|C_n|.

### 2.3 Closed-set counting upper bound

Fix a closed subset H of permuton space and a partition into m=2^r equal intervals. Divide a word of length n into the m corresponding consecutive blocks (rounding times). Record edge counts k_e in each block. There are at most (n+1)^(m|E|) such records. Within a block, a path is uniquely determined by its starting state and the ordered list of outgoing edges used at each vertex: follow each queue in turn. Thus a block with length N and counts k_e has at most |V| product_x multinomial(k_x; (k_e:e leaves x)) possible paths, at most |V| exp(N psi(k/N)). The last bound is the multinomial theorem (with the zero-coordinate convention).

If there are accepted words with mu_pi in H, choose a representative of a record maximizing this upper bound over records occurring among such words. Along any subsequence realizing the upper exponential count, extract a further uniformly convergent subsequence of representative paths. Its limit G belongs to K and Phi(G) belongs to H, by the rank-square coupling and closedness. The block entropies converge to E_r(G), since the rounded times differ by at most 1/n. All polynomial factors have logarithm o(n) for fixed r. Consequently

limsup n^(-1)log #{pi in C_n:mu_pi in H} <= max_{G in K:Phi(G) in H} E_r(G).

An empty fiber set implies there are eventually no such permutations by compactness. Otherwise the maxima of the decreasing continuous functions E_r on this compact set decrease to max E: take maximizers, a converging subsequence, and compare with each fixed E_r. Letting r tend to infinity proves the upper bound with E.

### 2.4 Open-set counting lower bound, including periodic automata

Fix an open neighborhood U of Phi(G) with G in K. Choose a sufficiently fine finite partition including all positive-duration SCC phase endpoints. Approximate G by its linear interpolation at partition points. Uniform error is bounded by twice the maximum interval length, and its block velocities v are stationary probability flows on the corresponding SCC by balance. The sum of block lengths times psi(v) is at least E(G) by Jensen.

In each positive-duration block choose a fixed starting vertex of its SCC. Approximate v by an everywhere-positive stationary flow v^epsilon on the internal edges: every internal edge of a strongly connected component lies on a cycle, so sum the cycle flows, normalize, and mix with v. (A positive-duration singleton must have a loop.) This changes paths and entropies arbitrarily little. The finite irreducible edge-Markov chain with outgoing edge probabilities v^epsilon_e/v^epsilon_tail has stationary state probabilities v^epsilon_x. By the finite Markov-chain ergodic theorem, from the fixed start its empirical edge distribution converges in probability to v^epsilon, even when periodic. The log probability of a path is the sum of its edge log probabilities; typical paths of length N therefore have probability at most exp(-N(psi(v^epsilon)-delta)) and total probability tending to one. Hence there are at least exp(N(psi(v^epsilon)-2 delta)) such paths for large N. By pigeonhole choose an end vertex shared by at least 1/|V| of them.

For target n take integer block lengths summing to n, each differing from n times its interval length by at most a fixed constant. Connect the chosen ends to the next fixed starts by bounded paths, using strong connectivity within SCCs and the specified itinerary between them; also connect the initial state to the first start and the last end to an accepting state. Zero-duration phases need only bounded connecting paths. The number of blocks and graph are fixed, so the resulting accepted word length N_total=n+O(1) is the same across the chosen product family (for each n) and is >=n. Every such word's edge profile is uniformly close to G if the partition mesh, flow perturbations and typicality tolerances were chosen sufficiently small; closeness at block endpoints and 1-Lipschitz bounds suffice. The connecting paths contribute O(1/n). Continuity of Phi and openness ensure all resulting permutations lie in U with a positive margin for sufficiently large n. Distinct choices give distinct words and therefore distinct permutations under the bijection.

**The hereditary step is crucial.** Arbitrary regular languages can have period-induced missing lengths. Here delete N_total-n entries from each resulting permutation, producing a member of C_n, since C is downward closed. If N_total-n=k=O(1), the permuton changes in Wasserstein distance by O(k/n): couple retained point masses after their rank shifts, and account for discarded mass and rank-square diameters. The resulting permutation still lies in U. Each length-n permutation has at most binom(n+k,n)^2 k! extensions of length n+k, by choosing the retained positions, retained values, and the bijection of the remaining entries. This is polynomial for bounded k. Thus deletion costs no exponential entropy. (Choose any deterministic deletion to define the counting map.) This repairs all lattice-period and transient-connector length issues, without assuming the canonical language itself is hereditary.

The product count and the arbitrary small entropy perturbations now give

liminf n^(-1)log #{pi in C_n:mu_pi in U} >= E(G).

Taking the supremum over G with Phi(G) in U proves the open-set lower counting bound.

### 2.5 Normalization and good rate

Apply the two counting bounds to the whole space. Since C is infinite and hereditary, C_n is nonempty for every n, and compactness yields a nonempty K. We obtain lim n^(-1)log|C_n|=alpha=max_K E. Divide the counts by |C_n| to obtain the LDP closed/open bounds with I=alpha-s. Upper semicontinuity of s follows by extracting a convergent subsequence of entropy-maximizing paths in compact K, using continuity of Phi and upper semicontinuity of E. Thus I is lower semicontinuous and has compact sublevel sets. This proves Theorem 2.

For an additional normalization check, alpha equals the maximum log Perron root of the edge-count adjacency matrices of the trim SCCs containing a cycle. For one irreducible SCC with adjacency matrix A, Perron root rho and positive right eigenvector h, the transition probability on each individual edge x->y defined by P_e=h_y/(rho h_x) sums to one. For any stationary flow v, the relative entropy inequality for its outgoing distributions against P gives psi(v)<=-sum_e v_e log P_e=log rho (the h terms cancel by balance). A stationary distribution of this irreducible chain attains equality. Every trim SCC can occur for the entire positive-duration phase, with the other SCC durations zero. Thus max_K E=max log rho, as claimed.

The formula gives limit shapes as the images of maximizing admissible paths. For a fixed finite encoding this is an explicit path-entropy variational problem; it does not assert a closed-form rate for all geometrically griddable classes. In particular the formula uses *enumerative* path entropy, not the iid catropy of a proposed permuton, in agreement with the separate grid-catropy dossier.

## 3. Continuous exponential tilts (consequence)

For any bounded continuous potential f on permuton space, let the length-n measure on C_n be proportional to exp(n f(mu_pi)). The LDP and compactness imply

lim n^(-1)log sum_{pi in C_n} exp(n f(mu_pi)) = sup_mu [s(mu)+f(mu)],

and the tilted LDP rate is sup(s+f)-s(mu)-f(mu). This follows by the same upper/lower counting bounds, partitioning the range of f into intervals of arbitrarily small width. In particular for the Mallows tilt q_n=exp(beta/n), inversions inv(pi)=binom(n,2)t_21(pi) yield f(mu)=(beta/2)t_21(mu) up to a uniform O(1/n) error in the normalized exponent. The formula applies to every infinite geometrically griddable class and all real beta. It is a conditional-on-class theorem, not an unrestricted Mallows avoidance theorem.

## 4. Scope and review gates

- Problem (6): universal LDP at speed n fails even with a proper integer exponential growth rate; Theorem 2 supplies a substantial positive family and its rate function. Other classes and arbitrary nontrivial speeds remain unclassified.
- The counterexample depends on the Pantone–Vatter 2026 theorem; its abstract explicitly states existence of a class with different lower and upper rates. The positive theorem depends on the published regular-language geometric encoding theorem, not merely rational enumeration.
- Source/priority status: candidate new combination and variational theorem. Search for prior work on permutation-class/permuton LDPs and regular-language grid LDPs before a verified-original count. Source paper direct PDF rendering was unavailable; indexed problem text supplied the question, and arXiv/published theorem identifiers are given. Independent source and mathematical reviews requested.
- No claimed Lean formalization of the measure-theoretic and automata proof. All analytic arguments are included above.
