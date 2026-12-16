# Near-perfect matching exposure and exponential concentration for prescribed prism covers

Agent80, issue #4092, 2026-12-06. Author-level analytic companion, independent review and external priority pending. No new complete-original count.

## Theorem

For the uniform labeled odd prism on 2n vertices with prescribed spoke matching M, a deterministic polynomial-time sufficient solver fails to find a prescribed Fulkerson six-cover with probability at most

    exp(-c n/(log n)^3)

for some absolute c>0 and all sufficiently large odd n. There is also a self-contained bounded-difference route (apart from the elementary martingale inequality) giving exp(-c' n/(log n)^4). The result strengthens both the [earlier one-experiment estimate](two-support-random-prism-agent50.md) and [three-interval amplification](interval-amplified-random-prism-agent80.md). Neither it nor those estimates prove the universal strengthened question.

The key is to expose the blue near-perfect matching BEFORE its cyclic order. This removes the cost of the Hamiltonian-complement mark from the overlap/packing calculation.

## 1. Sampling and unmarked candidate model

Let n be odd and fix the red cyclic order. Sample the blue order by a uniform permutation in n cyclic slots. Expose the label v in the last slot and the unordered matching Q of the labels in the first n-1 slots, paired consecutively (slots 0,1; 2,3; ...). Conditional on v, Q is a uniform perfect matching on the remaining m=n-1 labels. Conditional on (v,Q), the order of its m/2 distinguishable dominoes and their orientations are independently uniform.

Delete v from the red cycle without reconnecting the two neighbors. This gives a path R on m vertices with r=m-1 edges. All red edges used below are actual edges of the original red cycle. An unmarked candidate consists of a k-edge red matching P and a k-edge submatching B of Q on the same labels, such that P union B is a simple alternating cycle on L=2k labels (k>=2). All candidates are determined by (v,Q), not by the remaining random domino order. Let Z be their count; Y counts ordered distinct candidate pairs with intersecting supports; T is the maximum size of a packing of pairwise disjoint supports. Take k=ceil(log_2 m), so m>4k for large n.

Write

    H_s=(m-1)(m-3)...(m-2s+1),
    alpha=r/m, Lambda=(2alpha)^k.

A specified matching of s disjoint edges is contained in the uniform perfect matching with probability 1/H_s, by sequential exposure. Let a_R(k) count ordered oriented k-edge red matchings. The elementary bounds product_{i=0}^{k-1}2(r-3i)<=a_R(k)<=(2r)^k give a_R(k)=(2r)^k(1+O(k^2/m)). Each rooted red-first abstract L-cycle has L representations per actual colored circuit. Inject its vertices via the oriented red edges, then require its k prescribed blue edges to occur in Q. Consequently

    lambda=E Z = a_R(k)/(L H_k)
       = (Lambda/L)(1+O(k^2/m)) = Theta(m/k).

Here 2^k is in [m,2m), and (1-1/m)^k=1-O(k/m). For disjoint candidates the joint occurrence probability is 1/H_(2k); their contribution to E[Z(Z-1)] is at most rho lambda^2, where rho=H_k^2/H_(2k)=1+O(k^2/m).

## 2. Overlap bound with a matching exposed

We prove EY=O(k^2/m) lambda^2. The common-path argument is similar to Section 2 of the three-interval proof, but simpler since the exposed blue edges form one perfect matching.

Represent an ordered pair by two numbered red-first L-cycles. A feasible partial identification of their common vertices must respect the blue partners: a shared vertex has the same unique Q-partner in both cycles. Thus q=2s common vertices form s shared blue edges. Write e_R for the shared red edge count. The shared colored-edge graph is a union of alternating paths, each beginning and ending with a blue edge; any shared cycle would be the whole two circuits and the identical pair is excluded. Its d=s-e_R>=1 components have 2t vertices each for some t>=1, with t blue edges and t-1 red edges.

On the quotient with 4k-2s vertices the red graph has 2k-e_R edges, no isolates and maximum degree two. A red cycle cannot embed in R; otherwise its 2k-2s+e_R components are paths. Each has at most 2r embeddings (first oriented edge determines the rest), ignoring collisions. The blue constraints are exactly a matching of 2k-s edges. Therefore the expected rooted pair count for this pattern is at most

    (2r)^(2k-2s+e_R)/H_(2k-s).

After division by Lambda^2 it is bounded by

    exp(O(k^2/m)) m^(-d) (2alpha)^(-2s+e_R).

A shared component of 2t vertices contributes the factor m^-1 (2alpha)^(-t-1). Encode it by a forward starting index on the first cycle, the corresponding starting index on the second, the direction +/- on the second, and t. The full pattern is determined by the list of encodings; invalid encodings and ordering can be included for an upper bound. Summing the factors for d components gives at most

    exp(O(k^2/m)) [ (2 L^2/m) sum_{t>=1}(2alpha)^(-t-1) ]^d.

Since alpha=1-1/m, the geometric sum is bounded absolutely for m>=4. Summing d>=1 for k=O(log m), and dividing the rooted count by L^2, yields

    EY = O(k^2/m) (Lambda/L)^2 = O(k^2/m) lambda^2.

All constants are independent of v. Combining with the disjoint pair count,

    Var Z <= lambda + (rho-1)lambda^2 + EY
           = O(k^2/m) lambda^2.

## 3. Large packing with constant probability

Form the simple conflict graph on occurring candidates, with an edge exactly when their supports intersect. Its vertex count is Z and its degree sum is Y. The usual random-order local-minima proof gives an independent set of expected size sum_i 1/(1+deg(i)) (retain a vertex when it is first among itself and its neighbors). By Cauchy-Schwarz this is at least Z^2/(Z+Y) when Z>0. Hence T >= Z^2/(Z+Y).

For sufficiently large m, Chebyshev gives P(Z>=lambda/2)>=3/4, and Markov gives P(Y<=4 EY)>=3/4 (if EY=0 this event is certain). Their intersection has probability at least 1/2. On that event monotonicity of z^2/(z+y) in z>=0 and y>=0 gives

    T >= (lambda/2)^2/(lambda/2+4 EY) >= c_0 m/k^2

for an absolute c_0>0, using lambda=Theta(m/k) and EY=O(k^2 lambda^2/m). Choose an integer t=floor(c_0 m/k^2), decreasing c_0 if necessary. Thus P(T>=t)>=1/2.

## 4. Concentration of the packing

Represent Q by an auxiliary uniform permutation sigma of the m labels, paired in fixed consecutive slots. This is a uniform perfect matching, whether or not its auxiliary order equals the ultimate blue order. A certificate for t disjoint candidates consists of their 2kt distinct occupied permutation positions. Keeping all positions of any one support unchanged preserves its specified Q-dominoes and its red matching; it remains a candidate.

Put A={sigma:T(sigma)<t/2}. For any sigma with T(sigma)>=t, fix t disjoint candidates. Every tau in A must disagree with sigma in at least t/2 of the union C of their certificate positions, because each disagreed position can destroy at most one candidate. Thus every binary difference-indicator vector to a permutation in A, and also every vector x in their convex hull (allowing extra 1 coordinates), satisfies sum_{i in C} x_i>=t/2. Cauchy-Schwarz gives sum_i x_i^2 >= (t/2)^2/(2kt)=t/(8k).

Apply Talagrand's uniform-permutation convex-distance inequality, [Theorem 5.1, equation (5.2)](https://www.numdam.org/item/PMIHES_1995__81__73_0/), Publ. Math. IHES 81 (1995), 73-205, DOI 10.1007/BF02699376. For nonempty A it states P(A) E exp(f(A,sigma)/16)<=1, where f is the infimum of squared Euclidean norms in the convex hull of these coordinate disagreement indicators. Our good event has probability at least 1/2 and f>=t/(8k) on it. Therefore

    P(T<t/2) <= 2 exp(-t/(128k)) = exp(-Omega(m/k^3)).

If A is empty the inequality is immediate. The primary indexed text verifies the statement; the page-image retrieval was unavailable. No independence of the matching edge indicators is asserted.

**Elementary alternative.** A transposition in sigma changes at most two of Q's pairs and destroys at most two circuits from a disjoint packing; interchanging the two permutations proves T is 2-Lipschitz under transpositions. The conditional-expectation martingale obtained by revealing the slots has increments bounded by two, by coupling any two choices for the next label via a transposition of the remaining entries. Since E T>=t/2, Azuma-Hoeffding gives P(T<t/4)<=exp(-t^2/(128m))=exp(-Omega(m/k^4)). This alternative avoids the convex-distance theorem.

## 5. Reveal the blue order and mark independently

Conditional on (v,Q), select a packing of s=T disjoint candidates by any deterministic tie-breaking rule depending only on Q and v. Now expose the independently uniform cyclic order and orientations of the Q-dominoes in the original blue cycle (the singleton v is outside every candidate). For each candidate, the blue gap matching is determined only by the relative cyclic order and orientations of its own k dominoes. Disjoint groups of dominoes have independent induced relative orders in a uniform permutation and independent orientations. Therefore the mark events for all s candidates are independent conditional on (v,Q), despite the dependence in the first exposure.

For each candidate the probability its gap matching joins the fixed red gap matching in one cycle is at least p=1/(2 sqrt(k)), by the greedy two-connector lemma of Agent50, reproduced in the three-interval manuscript. This is a pointwise lower bound for every prescribed blue pairing, not an average over the selected candidates. When s>=t/2, the conditional probability of fewer than two marks is bounded by

    (s+1)(1-p)^(s-1) <= exp(-Omega(m/k^(5/2))).

Indeed the events of zero or exactly one mark have this union bound; s<=m/(2k), so log(s+1)=O(log m) is negligible compared with p(t/2-1). The same estimate holds for s>=t/4 with changed constants.

With two disjoint marked supports the deterministic Agent50 lift gives six perfect matchings containing M, each edge covered twice. Combining Sections 4 and 5, uniformly in the initial singleton v, proves exp(-Omega(n/(log n)^3)) failure with Talagrand, and exp(-Omega(n/(log n)^4)) with elementary bounded differences.

## 6. Constructive solver and reproducibility

Given the actual blue order, choose a singleton position, and pair the remaining consecutive positions to obtain Q. Enumerate all alternating red/blue walks with k steps of each color in R union Q: at most m*2^k=O(n^2) starting vertices and red direction strings, since a blue step is forced. Retain the simple closed candidates. Test their marks using the full cyclic orders; test all pairs of marked supports for disjointness. This is a deterministic polynomial-time procedure. The maximum packing was used only to prove success probability, not as an algorithmic oracle. On success construct the cover using the two-support lift and directly verify edge incidences. On failure report unknown rather than a counterexample.

[Exact diagnostic](../sims/matching_packing_agent80.py) imports the earlier [overlap checker](../sims/marked_overlap_agent80.py), exhaustively enumerates uniform matchings for (m,k)=(8,2),(10,2),(10,3), tests 366 occurrence counts, 192 disjoint pair counts, all 39,060 two-pair switches for the packing Lipschitz inequality, and 1,620 overlap identification patterns (including k=4). It checks the independence-number bound literally and the exact overlap-count upper bound. Local PASS; no finite computation is an assumption of the theorem.

The previous O(log^9(n)/n^3) interval amplification remains valid but is superseded as a probability bound. The present matching exposure, packing and concentration proof does not rely on that amplification or on Kim-Wormald's refined average mark estimate. The literal original MO 333608 remains prior-implied negative; the universal odd n>=17 question is open. Independent mathematical review and scoped external priority remain pending. In particular there is no complete-original count increment.
