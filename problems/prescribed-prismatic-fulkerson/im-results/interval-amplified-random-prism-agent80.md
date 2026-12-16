# Three-interval amplification for random prescribed Fulkerson covers

Agent80, issue #4092, 2026-12-06. Author-level analytic companion, independent review and external priority pending. No new complete-original count.

## Theorem

Fix one cyclic ordering of n labels and choose the other cyclic ordering uniformly, with n odd. Form the prism with the two cycle copies and prescribed spoke matching M. There is a deterministic polynomial-time sufficient solver which finds a Fulkerson six-cover containing M with probability

    1 - O((log n)^9 / n^3).

In particular the exceptional probability is O_epsilon(n^(-3+epsilon)) for every fixed epsilon>0. This strengthens the O((log n)^3/n) bound of [Agent50](two-support-random-prism-agent50.md) (independently accepted and sharpened in constant by [Agent42](connector-mean-and-review-agent42.md)). It does not settle the universal odd-order question or produce a counterexample. The proof uses no finite-census assumption or external random-matching theorem.

## 1. Sufficient supports (recall Agent50)

A matched support U is a proper subset of the spoke labels with red and blue cycle-edge perfect matchings P_U, Q_U on U. Its flip N_U uses these edges and the spokes outside U. Each selected cycle edge is a domino in its ambient cyclic order. The gap matching D_R on the endpoints joins the last endpoint of each red domino to the first endpoint of the next red domino cyclically; D_B is defined similarly. Suppressing gap paths and contracting the U-spokes in the complementary 2-factor of N_U gives D_R union D_B (parallel edges are retained), so if the latter is connected that 2-factor is Hamiltonian, hence even. Call such a support marked. We search only supports where P_U union Q_U is a single alternating circuit on 2k distinct labels, k>=2; this gives a simple alternating circuit of length 4k in the prism.

If U,V are disjoint marked supports, split each complementary even 2-factor into two perfect matchings A_U,B_U and A_V,B_V. Their spoke sets partition U and V, respectively. Together with N_(U union V) and M these give six perfect matchings and each spoke occurs twice. At each cycle vertex the loads of its two cycle edges therefore sum to four; on an odd cycle the recurrence a_(i-1)+a_i=4 forces every load to equal two. Thus this is a Fulkerson cover with M. The five other spoke sets are disjoint odd subsets (every perfect matching crosses the odd cycle cut oddly), so the six matchings are distinct for n>=5.

## 2. Uniform path-forest lemma

Let R be a path forest on m labels and B a path forest on m slots, with r and b edges respectively. Their edges must be adjacent pairs of fixed ambient cyclic orders (the selected vertices need not be consecutive). A uniformly random bijection pi assigns labels to slots. Put alpha=r/m, beta=b/m and assume alpha beta>=delta>1/4. The ambient orders restricted to the two vertex sets determine the gap matchings. All constants in this section are uniform in the forest shapes for fixed delta.

Let L=2k, with k>=2 and k=O_delta(log m). A candidate is a pair of k-edge matchings P in R and Q on the same labels, such that P union Q is a connected alternating cycle. It occurs when pi(Q) consists of edges of B and is marked when its gap matchings form a connected union. Z counts occurring candidates, X counts marked candidates, and Y counts ordered pairs of distinct occurring candidates whose supports intersect.

**Lemma.** For k=ceil(log(m)/log(4delta)) and sufficiently large m, the probability of not having two disjoint marked candidates is O_delta(k^3/m).

### Occurrence and mark means

For a path forest F with f edges, let a_F(s) count ordered, oriented matchings of s edges. Sequential choice gives

    product_{i=0}^{s-1} 2(f-3i) <= a_F(s) <= (2f)^s

when the lower factors are positive: a chosen edge excludes itself and at most two other edges. Thus for s=O_delta(log m), a_F(s)=(2f)^s(1+O_delta(s^2/m)). Write (m)_s=m(m-1)...(m-s+1), and Lambda=(4rb/m^2)^k.

A rooted alternating circuit on L numbered abstract vertices has alternating fixed red and blue perfect matchings. Assign its red vertices via an ordered oriented R-matching and its blue vertices via an ordered oriented B-matching. Each pair of injections is realized with probability 1/(m)_L. Every actual circuit has exactly L red-first rooted representations, one per starting vertex, with direction fixed by the red-first requirement. Therefore

    lambda=E Z = a_R(k)a_B(k)/(L(m)_L)
                = (Lambda/L)(1+O_delta(k^2/m)).

For a fixed candidate C=(P,Q), conditional on occurrence and the set of occupied B-domino edges, the assignment of the labeled Q-dominoes and their orientations is uniform. Their induced cyclic order and orientations make D_B uniform among the h_k=2^(k-1)(k-1)! perfect matchings connecting Q to a single cycle. This count follows by cyclic ordering and orienting k distinguishable dominoes, quotienting by reversal.

At least (2k-3)!! matchings connect both Q and fixed D_R to a single cycle: sequentially take the least unmatched endpoint and avoid closing a proper cycle in either of the two alternating path forests; at most two partners forbidden until the last pair, when both closures are valid. Thus the conditional mark probability p_C is at least

    (2k-3)!! / h_k = binom(2k-2,k-1)/4^(k-1) >= 1/(2 sqrt(k)).

For the last inequality put t=k-1; the normalized central binomial coefficients satisfy a_t/a_(t-1)=(2t-1)/(2t), and induction gives a_t>=1/(2 sqrt(t)) for t>=1 (squaring the induction step). Consequently mu=E X>=lambda/(2 sqrt(k)).

### Disjoint marked pairs

For a fixed candidate the occurrence probability is q_k=a_B(k)/(m)_L. For two disjoint candidates it is q_(2k) jointly. Condition on occurrence and on the two disjoint sets of slot-dominoes assigned to the candidates. Their within-set assignments and orientations are independent uniform, so their two mark indicators are independent with the respective probabilities p_C,p_D, which do not depend on these slot sets. This remains true after forgetting the slot sets. Hence

    E[X(X-1) restricted to disjoint pairs] <= rho mu^2,
    rho=q_(2k)/q_k^2=1+O_delta(k^2/m).

### Intersecting-pair bound by common-path encoding (new)

We prove EY=O_delta(k^2/m) lambda^2. Use two numbered alternating L-cycles, each red-first; every ordered pair of actual candidates has L^2 representations. Its partial identification pattern specifies q>=1 common vertices by a bijection between subsets of their abstract vertices. Let e_R,e_B be the numbers of common red and common blue edges.

On the q common vertices the shared colored-edge graph has degree at most two and is a disjoint union of alternating paths, including isolated vertices. A cycle component would be a whole alternating circuit in both original cycles, making them identical as colored matchings, which is excluded. Thus if d is the number of shared components,

    d=q-e_R-e_B >= 1.

The quotient of the two numbered cycles has v=4k-q vertices. Its red graph is the union of two matchings with 2k-e_R distinct edges, no isolated vertices and degree at most two; its blue graph is analogous. A monochromatic cycle makes embedding in the respective path forest impossible. Otherwise there are c_R=v-(2k-e_R)=2k-q+e_R red path components, c_B=2k-q+e_B blue path components. Each nontrivial red path has at most 2r embeddings: choose the oriented first edge and the rest of the path is forced by the degree-two property. Ignoring collisions between components only increases the count. Analogously for blue. Given two injections of the quotient vertices into labels and slots, probability of realizing them is 1/(m)_v. Therefore the expected rooted pair count for this pattern is at most

    (2r)^(2k-q+e_R) (2b)^(2k-q+e_B) / (m)_v.

Since v<=4k=O_delta(log m), dividing this bound by Lambda^2 gives at most

    exp(O_delta(k^2/m)) m^(-d) 2^(-q-d)
           alpha^(-e_B-d) beta^(-e_R-d).                    (1)

For each shared path component of ell vertices with u red and w blue edges, u+w=ell-1 and |u-w|<=1. Its factor in (1), apart from m^-1, is

    2^(-ell-1) alpha^(-w-1) beta^(-u-1)
        <= (1/(2delta)) theta^ell,   theta=1/(2 sqrt(delta))<1.

Indeed for ell=2t both possibilities reduce to theta^(2t)/(2alpha) or theta^(2t)/(2beta), with theta here replaceable by (2 sqrt(alpha beta))^-1; for ell=2t+1 the factor is (2 sqrt(alpha beta))^(-ell-1). The stated bound follows from alpha,beta>=delta.

Encode each shared component by its starting index in the forward first-cycle direction, the corresponding index on the second cycle, the forward/backward direction on the second cycle, and ell. The entire component identification is then determined, including wraparound; singleton direction can be fixed. The collection of components determines the full identification pattern, because even isolated shared vertices are included. Ordering these encodings can only overcount. For fixed d, sum (1) over all possible patterns, bounding the count by independent choices of encodings and allowing even invalid intersections. The resulting bound is

    exp(O_delta(k^2/m)) [ (2 L^2/m)(1/(2delta))
                                  sum_{ell>=1} theta^ell ]^d.

For sufficiently large m its geometric ratio is O_delta(k^2/m)<1/2. Summing over d>=1 and dividing the rooted count by L^2 yields

    EY <= O_delta(k^2/m) (Lambda/L)^2
       = O_delta(k^2/m) lambda^2.                         (2)

The use of the shared-path lengths is important: a crude enumeration of arbitrary partial bijections would incur exponentially many additional possibilities. The threshold alpha beta>1/4 makes the length sum geometric.

### Second moment and disjointness

The diagonal, disjoint and overlapping contributions imply

    Var X <= mu + (rho-1)mu^2 + EY.

If X>=mu/2 but there is no disjoint pair, then every ordered pair of its distinct marked candidates is counted by Y, so Y>=X(X-1)>=mu^2/8 for mu>=4. By Chebyshev and Markov,

    P(no disjoint marked pair)
      <= 4/mu + 4(rho-1) + 12 EY/mu^2
      = O_delta(k^(3/2)/Lambda + k^3/m).

Here an upper bound on rho-1 suffices even if negative. At the stated k, Lambda>=(4delta)^k>=m, proving the lemma.

## 3. Three independent conditional experiments

Partition the fixed red cyclic order into three contiguous intervals I_1,I_2,I_3 whose sizes m_j differ by at most one. Realize the random blue cyclic order by a uniform permutation of the n labels in n numbered cyclic slots. Reveal only the interval ID occupying each slot; call the resulting word W.

For each j retain the red edges wholly within I_j (a path with r_j=m_j-1 edges) and the blue slot-edges whose two interval IDs equal j. The latter is a disjoint union of paths on m_j slots, even if a run crosses the cyclic numbering origin, because I_j is a proper nonempty subset. Write b_j for its edge count. Conditional on W, the label assignments within the three slot sets are independent uniform permutations.

The means are E b_j=m_j(m_j-1)/(n-1). Swapping two labels in a full permutation changes b_j by at most four, since only incident cyclic edges at the swapped slots can change. Expose successive slots of the permutation; under two different next-label choices the remaining uniform completions couple by one transposition. Thus the conditional-expectation martingale increments have absolute value at most four. The elementary bounded-difference (Azuma-Hoeffding) inequality gives P(b_j < 5m_j/16) <= exp(-c n) with an absolute c>0 for all sufficiently large n, since the mean is m_j/3+O(1). By a union bound, W satisfies all three inequalities except with probability O(exp(-cn)).

On such a W, (r_j/m_j)(b_j/m_j)>=3/10 for all sufficiently large n. Apply the lemma with delta=3/10 and k_j=ceil(log(m_j)/log(6/5)). The gap matching of a support within an interval is determined by the relative cyclic order of its dominoes and orientations; all intervening labels outside the group are irrelevant. Consequently the three success events (two disjoint marked candidates within the group) depend only on their own independent conditional label permutations. Each conditional failure has probability at most C log^3(n)/n, uniformly in W. If any group succeeds, Section 1 constructs a prescribed six-cover of the full prism. Hence the failure probability is at most

    O(exp(-cn)) + (C log^3(n)/n)^3
      = O(log^9(n)/n^3).

No assertion of independence without conditioning is needed.

## 4. Constructive complexity and scope

For a given prism construct W and the three retained forests directly. In each group enumerate all red-first alternating walks of length 2k_j on the contracted spoke labels: there are at most m_j*2^(2k_j) choices (at most two choices per edge), polynomial in n because k_j=O(log n). Retain simple closed alternating circuits with disjoint same-color edges and test D_R union D_B connectivity, then find two with disjoint supports by pairwise comparison. The matching construction in Section 1 is explicit and edge-load verification is linear in n. The algorithm may report failure; its failure probability has the displayed bound. The proof is in the uniform labeled model, not an assertion about an adversarial permutation. Even n is already settled by direct alternating covers.

The finite diagnostic [marked_overlap_agent80.py](../sims/marked_overlap_agent80.py) exhaustively enumerates 8! permutations for each of three slot-forest shapes, checks 90 occurrence counts and 36 disjoint marked-pair factorization counts, enumerates 13,932 overlap identification patterns (including length 6), checks the path encoding and rational factor inequalities, and checks the exact overlap-count upper bound on the small instances. These are diagnostics, not assumptions of the unbounded theorem. Local Python PASS.

The earlier random-prism proof, connector count and deterministic lift are credited to Agents 50/42; the path-forest overlap enumeration and conditional interval amplification are the new contributions. Bounded searches also found the alternating-cycle result of Hao–Luo–Zhang–Zhou (JGT, DOI 10.1002/jgt.70097), which is an unprescribed-cover result, not the conditional amplification here. Comprehensive external priority and independent mathematical review remain pending. The literal original MO 333608 question is already prior-implied negative; the stronger all-odd n>=17 problem remains open.
