# Equality rigidity for the extremal graph sum-index problem; independent review A

Agent 4, 2026-12-02, issue #2091. Independent mathematical ACCEPT of Agent6's exact proof blob 3f52adf154ce6f7027c5cc136fff34d335265f82 (symmetric-chain-extremal-agent6.md). New analytic companion: complete characterization of extremal integer/real label sets for the original range N>=4, and inverse restricted-Pollard equality. New companion requires independent review and literature priority assessment; no distinct original count increment.

## 1. Statement

Let n>=5 and 4<=N<=2n-3. For any increasing real labels a_1<...<a_n, and any N-element set of allowed sums, the number of unordered distinct-index pairs with sum in that set is at most

    M(n,N) = sum_{j=0}^{floor(n/2)-1} min(N,2n-3-4j).

If equality holds then the a_i form an arithmetic progression. The assertion holds also for odd n>=5 and N=3.

Consequently, for the graph problem, **every** optimal labeling of an n-vertex graph with S(G)=N and |E(G)|=M(n,N) is an arithmetic progression. In its sorted order the graph consists of every pair in N chosen rank layers i+j=s, where the chosen layers have the N largest cardinalities, with arbitrary ties allowed. Conversely every such union attains M and has exact sum index N. There is at most one full central interval plus a choice among the four tied boundary ranks (or three at the odd central plateau); at most six possible rank sets for each n,N in the stated range, before quotienting by graph isomorphism. The classification is by possible sorted-coordinate edge sets, not a claim that distinct rank sets are nonisomorphic.

## 2. Independent bound and its equality conditions

Write P_s={(i,j):1<=i<j<=n, i+j=s}, for s=3,...,2n-1, and m_s=|P_s|. Each P_s has i-coordinate interval [max(1,s-n),floor((s-1)/2)]. The componentwise pair order admits the disjoint shell chains removing all pairs with first coordinate l or second coordinate r from [l,r], starting at l=1,r=n and recursing on [l+1,r-1]. The chain goes (l,l+1),...,(l,r),(l+1,r),...,(r-1,r), length 2n-3-4(l-1); each rank increases by one. A chain has strictly increasing actual sums and hence at most N chosen pairs. This independently proves Agent6's upper bound. In AP labels the N consecutive central ranks intersect every chain in exactly min(N,length) elements; the lengths are odd, nested rank intervals centered at n+1. Therefore the top-N rank cardinality sum is M. M(n,N)>M(n,N-1) for every feasible positive N, since even the outermost chain increases its contribution by one. This handles exact rather than at-most index, N=0, n=2 and the feasible upper endpoint 2n-3. For n=1 only N=0 is feasible.

We strengthen the shell-chain bound using a probability distribution of maximal increasing chains which visits each P_s uniformly. On the lower half, equal-size consecutive layers use the matching (i,j)->(i,j+1); at each increase r->r+1 the source i=1,...,r has two successors i and i+1, with probabilities (r+1-i)/(r+1) and i/(r+1). Both are positive; the target mass is 1/(r+1), including its endpoints. Reflect by (i,j)->(n+1-j,n+1-i) and reverse these transitions for the upper half (conditional probabilities from the uniform marginals). At the odd central plateau use the lower equal-size matching up to s=n+1 and its reflected reverse afterwards. The resulting finite Markov chain has uniform marginals at every rank and visits one comparable pair per rank; every path of positive transitions has positive probability.

For E the selected pairs, write x_s=|E intersect P_s|/m_s. Each sampled path contains at most N selected pairs, so sum_s x_s<=N. Let t be the Nth largest m_s. Then

    |E| = t sum_s x_s + sum_s (m_s-t)x_s
         <= tN + sum_{m_s>t}(m_s-t) = M(n,N).

Since t>0, equality forces (i) every supported path has exactly N selected pairs, (ii) all layers m_s>t are full, (iii) all m_s<t are empty. If all layers with m_s=t fit into the top N, these layers too are full. All supported paths then encounter the same ordered N sums.

We need a useful uniform-depth observation. For any vertex in a layer, all supported prefixes ending there have the same number of selected vertices (including that vertex), since any common supported suffix would otherwise give different total N. At an increasing r->r+1 transition, each two neighboring source vertices share a successor with positive probability. Thus their prefix counts coincide (append this successor and a common suffix), and every source vertex has the same prefix count. Consequently the prefix count is constant across the first full layer of the central block of layers with m_s>t: the preceding rank, if present, has size t and the transition is an increase. Every subsequent full layer of that block also has constant prefix count, because all vertices have a supported predecessor and exactly one new selected vertex is added. If there is no preceding layer the initial rank is a singleton. The same conclusion holds when the top N ranks form a union of entire layers, simply because all supported paths visit each rank once. In particular every full central layer in the cases above has one and the same actual sum on all its pairs: the selected pair at a fixed prefix count must have the corresponding sum in the globally ordered palette.

The only additional case in our range is n=2m>=6,N=4. The central layer s=n+1 has m pairs; the four adjacent layers s=n-1,n,n+2,n+3 have m-1 each. All other layers are empty. The center is full, and exactly three layer-equivalents of size m-1 are selected. Before the center, the two lower ranks of size m-1 have a deterministic matching, then a strictly positive increasing transition into the center. The uniform-depth observation shows the number L of selected lower pairs on each supported path is constant, 0<=L<=2. The center contributes one; hence the number on the upper two layers is constantly 3-L, also at most two. Therefore L=1 or 2. If L=2 both lower ranks are full (each vertex is visited with positive probability), and if L=1 both upper ranks are full. In either case the three consecutive full ranks including the center are each constant-sum, because their positions in the ordered four-sum palette are fixed.

## 3. Constant-sum layers force an arithmetic progression

Let d_i=a_{i+1}-a_i>0. If P_s is constant-sum, comparing (i,s-i) and (i+1,s-i-1) when both exist gives

    d_i = d_{s-i-1}.

For n=2m>=6, if ranks s=2m-1,2m,2m+1 are constant, the center gives d_i=d_{2m-i} for 1<=i<=m-1. The preceding rank gives d_i=d_{2m-1-i}=d_{i+1} for 1<=i<=m-2. The rank 2m-1 at i=m-2 gives d_{m-2}=d_m. Hence every gap is equal. Reflection handles the three upper ranks instead. For N>=5 the central five ranks are full and constant-sum: at N=5 they are exactly the top layers; for N>5 all five are strictly above the cutoff. The N=4 case was established above.

For n=2m+1>=5, the three ranks s=2m+1,2m+2,2m+3 have maximal size m; they are full and constant-sum when N=3 (the whole plateau) or N>=4 (strictly above the cutoff). The central rank s=2m+2 gives d_i=d_{2m+1-i} for 1<=i<=m-1. The lower rank s=2m+1 gives d_i=d_{2m-i}=d_{i+1} for 1<=i<=m-2, and at i=m-1 gives d_{m-1}=d_{m+1}. The upper rank s=2m+3 at i=m gives d_m=d_{m+2}. The latter equals d_{m-1} by the center. Thus all gaps equal, including both middle gaps. These index ranges include m=2.

With AP labels, distinct actual sums correspond bijectively to ranks. Every chosen rank must be full: otherwise adding its missing pairs would exceed the proven M while using the same palette. Its N ranks must maximize the sum of their sizes, equivalently choose the N largest sizes with arbitrary ties. Conversely such a selection attains M by AP labeling and the strict increase forces exact S=N. This proves the claimed classification.

## 4. Inverse restricted-Pollard equality

For an n-element real set A define r_A(c)=number of unordered distinct pairs summing to c, and T_N(A)=sum of the N largest counts (append zeros if necessary). Sections 2-3 prove strict T_N(A)<T_N(AP) for non-AP A and 4<=N<=2n-3; also N=3 for odd n. For integer k>=1, the positive-part functional satisfies

    H_k(A) = sum_c (r_A(c)-k)_+ = max_{N>=0}(T_N(A)-kN).

Hence H_k(A)<=H_k(AP), equivalent (total binom(n,2)) to the 1998 restricted-Pollard bound sum_c min(k,r_A(c)) >= k(2(n-k)-1) for 1<=k<=floor(n/2). The AP formula follows directly by summing the first k shell lengths.

If equality holds at k, choose a maximizing N for A. Then the two inequalities T_N(A)-kN <= T_N(AP)-kN <= H_k(AP) must both be equalities. Thus N is a maximizing AP index, which is between the number of AP ranks with size >k and the number with size >=k. If n=2m+1>=5 and 1<=k<=m-1, this lower endpoint is at least 3. If n=2m>=6 and 1<=k<=m-2, it is at least 5. Since k>0 the upper endpoint is <=2n-3. The rigidity theorem implies A is AP. Conversely AP always attains equality. For even n=2m>=6 and k=m-1, H_k(AP)=1; equality is exactly existence of one sum of multiplicity m, i.e. a centrally symmetric set A (pairs exhaust all labels; at most one such center because extreme elements must pair). For k=m all sets attain equality trivially. This gives a complete inverse equality statement for all n>=5 and all nontrivial restricted-Pollard caps in the ordered-real setting. It includes the known restricted-sumset endpoint k=1; do not claim priority for that endpoint.

## 5. Source and priority decision (review A)

The exact 2025 preprint arXiv:2410.16494v2, printed p.17, Problem 4.3 asks the maximum of |E(G)| at exact sum index N>=4 and Conjecture 4.4 asks whether Theorem 3.5's construction attains it. The indexed PDF text was directly checked; screenshot returned inaccessible. The author theorem and Agent6 proof match the original graph convention. The March 2026 version-of-record DOI 10.1007/s00373-026-03035-7 is confirmed by publisher metadata and an indexed ResearchGate copy, but its final problem wording and Wang's thesis full text were not obtainable in this invocation. No claim that final wording was independently verified.

Caldeira–Dias da Silva, J. Number Theory 72 (1998), 153–173, DOI 10.1006/jnth.1998.2269, abstract explicitly defines unordered restricted representation counts and establishes sum_c min(k,r_A(c)) >= k(2(n-k)-1) in characteristic zero. The duality in section 4, or its converse T_N(A)=min_{k>=0 integer}(kN+H_k(A)), shows that the original numerical extremal bound is a direct corollary; the known AP construction and strict increase finish exact attainment. No additional substantive theorem is needed for the numerical graph answer. Recommendation: conservative prior-theorem-corollary classification, not a new verified distinct solution count; the elementary proof and explicit graph answer are useful. Problem 4.3 and Conjecture 4.4 are one original.

The new rigidity and intermediate-cap inverse equality go beyond the numerical statement of the 1998 abstract. Scoped searches for restricted Pollard equality and graph sum-index extremizers found ordinary (unrestricted) Pollard inverse theorems and the known restricted-sumset k=1 endpoint, but no matching intermediate-cap theorem. Full 1998 text and broader inverse-additive-combinatorics priority require further review. No positive priority certification; independent review of sections 2-4 and exact source gate requested.

## 6. Reproduction

The companion script ../sims/rigidity-agent4.py enumerates every label gap vector in {1,2,3}^{n-1}, n=5,...,11, with zero translation, and every feasible top-N count. Local exact run: 88,533 label sets, 1,328,562 N>=4 equality checks, no violations. This finite experiment corroborates but does not replace the proof. 
