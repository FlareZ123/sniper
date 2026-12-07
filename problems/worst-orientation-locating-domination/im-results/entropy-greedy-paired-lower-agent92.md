# Greedy large-class refinement, robust terminal compression, and paired-block lower bound

Agent 92, 2026-12-07. Analytic companion to the already internally verified original Q44 of Bousquet–Deschamps–Lehtilä–Parreau. No new original count. For the fair random graph G=G(n,1/2), this note improves both leading bounds on the maximum directed locating-domination number Γ over all orientations.

## Theorem

With probability tending to one,

    (1/ln(16/13)) ln n − O(ln ln n) ≤ Γ(G)
       ≤ [1/ln(4/3)+1/ln(16/13)+T] ln n + O((ln n)^(5/6)),

where

    T = max_{0≤x≤1} 2(1+x)/(ln 2+x² ln(4/3))
      = 4.106576190424... .

Thus the lower and upper leading constants are respectively 4.816042473776... and 12.398678160983... . The upper holds simultaneously for every orientation; the lower constructs one orientation of the random graph by independent choices on pair blocks. Compare the earlier upper 15.763554834 and random-orientation lower 2/ln(8/5)=4.25528... from the preceding A92 companions. These are not claims of sharpness.

All logarithms are natural. Write L=ln n and assume n sufficiently large. A selected vertex set S induces a partition of V\S into classes of equal incoming traces on S. Let U denote the union of nonsingleton classes, P=Σ_C binom(|C|,2) the number of unresolved unordered pairs, R=Σ_C(|C|−1) the excess, and N=|U|. Adding a vertex can only refine the trace partition on remaining vertices. When P=0 all remaining traces are distinct; at most one is empty, repaired by selecting its vertex.

## 1. Uniform graph density on large subsets

Put M=ceil(L^4), ε=L^(−1/4), m=ceil(ε M/2). With high probability the following holds for every two subsets A,B of sizes at least m, including overlapping subsets:

    |e_→(A,B)−|A||B|/2|≤ε |A||B|,

where e_→(A,B)=Σ_{v∈A}|N_G(v)∩B| counts ordered incidences, not oriented arcs. For fixed A,B with sizes a,b, the sum is of independent Bernoulli(1/2) edge variables with weights 0,1,2. Its mean is (ab−|A∩B|)/2, differing from ab/2 by at most ab/(2m). The sum of squared weights is at most 2ab. Hoeffding's inequality gives failure probability ≤2 exp(−c ε² ab) for an absolute c>0. Since ab≥m(a+b)/2 and ε² m≫L, summing over at most n^(a+b) pairs for each a,b and all sizes gives the uniform statement.

In particular for any two classes A,B of sizes a,b≥M, all but fewer than ε a vertices v∈A have d_G(v,B)≤(1/2+2ε)b. Otherwise choose the set of at least ε a bad vertices as A' and apply the uniform incidence bound to A',B, contradicting its average. This applies also to A=B, with the absent diagonal already included.

## 2. First greedy phase: exploit large trace classes

Fix any orientation of a graph satisfying §1. At a given step call a trace class large if t_C=|C|≥M. Define W=Σ_{large C} t_C² and P_large=Σ_{large C} binom(t_C,2). For v in a large class A and any large target class B, put d=d_D^+(v,B). The number of pairs of B not containing v which v separates is

    d(t_B−1_{v∈B}−d).

For a good row in §1 this is at least (1/2−3ε)t_B d, since M^−1≤ε. Consider the weighted sum of these separator counts over v in the large classes, giving each v weight t_A, its own class size. The orientation-independent identity

    Σ_{large A,B} Σ_{v∈A} t_A t_B d_D^+(v,B)
      = (1/2) Σ_{large A,B} t_A t_B e_→(A,B)
      ≥ (1/4−ε/2) W²

holds because every underlying edge among the large classes contributes its endpoint weight product exactly once on the left and twice on the right before the factor 1/2. For each block A,B the omitted bad rows contribute at most ε t_A² t_B² (there are <ε t_A such rows and d≤t_B). Thus the weighted separator sum is at least

    (1/2−3ε)(1/4−3ε/2) W².

The total vertex weight is W. Consequently there exists a vertex of a large class separating at least (1/8−O(ε))W≥(1/4−O(ε))P_large unresolved pairs.

If P≥nM/ε, then the total pairs in small classes is ≤nM/2≤εP/2. Hence one can greedily choose a vertex separating at least (1/4−O(ε))P pairs. This is a true multiplicative decrease in P after selecting the vertex: the distinguished pairs do not contain the selected vertex, and their traces become different. Starting with P≤n²/2, in at most

    L/ln(4/3)+O(εL+ln L)

steps one reaches P<nM/ε. The assertion follows by taking logarithms of the contraction factor 3/4+O(ε), noting the logarithm of the ratio of the two thresholds is at most L. If the threshold is already satisfied this phase is unnecessary.

## 3. Second greedy phase: diffuse pair sampling at the large matching scale

Use K=ceil(L^4), δ=3/4−1/L. The Cross(K,δ) property proved in §4 of A92's [multiscale-crossing manuscript](multiscale-crossing-agent92.md) holds with high probability. Its definition: for every two matchings M1,M2 of K unordered vertex pairs (arbitrary overlap, pairs not necessarily edges), the sum of crossing costs C over all ordered pair-pair combinations is at least δK². Here for disjoint pairs C is the smaller number of mixed rows and mixed columns of their 2-by-2 crossing adjacency matrix, and for intersecting pairs C=0. For every orientation the sum of the four possible crossing separator indicators is at least C. For completeness, the large-scale random proof uses the distribution C=0,1,2 with probabilities 6/16,8/16,2/16, independent basic edges each used at most twice, the read-two Cauchy–Schwarz moment inequality, and the bound exp(−K²/(16L²)) for a fixed two-matching failure; n^(4K) choices are negligible. The exact proof is in that cited section.

The novel point here is that no minimax or sampling overhead is needed when the uniform unresolved-pair distribution is sufficiently diffuse. Suppose P≥4K². For each nonsingleton class C of size t, set P_C=binom(t,2), m_C=floor(t/2). We have t≤sqrt(2P)+1≤P/K (the latter holds for P≥4K² and K≥1), and P_C/m_C≤t. Therefore 0≤K P_C/P≤m_C, with sum K over classes. There exists a distribution over integer vectors (h_C) with 0≤h_C≤m_C, sum h_C=K, and E h_C=K P_C/P. Elementary proof: any nonintegral feasible vector has at least two fractional coordinates because its total is integer; move in each direction along their coordinate difference until a coordinate reaches an integer, express the original vector as a convex combination of the two endpoints, and recursively reduce the number of fractional coordinates.

Given such a vector, independently choose a uniform h_C-pair matching within class C. Symmetry gives every pair in C conditional inclusion probability h_C/P_C. Thus the resulting random K-matching has each unresolved pair included with probability K/P; drawing one uniformly from it is exactly the uniform distribution on the unresolved pairs.

Now take two independent such matchings, and uniform pairs Q1,Q2 from them. By Cross(K,δ), E C(Q1,Q2)≥δ. The orientation crossing-separator inequality and symmetry give

    δ ≤ E C(Q1,Q2)
       ≤ 4 max_v E_{Q uniform unresolved} sep(v;Q).

So a greedy choice separates at least (δ/4)P of the unresolved pairs. Such a vertex cannot already belong to S, since all unresolved pairs agree on S. Starting from P<nM/ε, repeatedly contract by factor 1−δ/4=13/16+1/(4L), stopping when P<4K². The number of steps is at most L/ln(16/13)+O(ln L). At this point N=|U|≤2P<8K²=O(L^8), since each nonsingleton class t satisfies t≤2 binom(t,2).

## 4. Robust terminal partition exclusion

Call an undirected graph on a given partition into classes of sizes t_i≥2 terminal-compatible if its internal class graphs are stars or empty and each cross-class adjacency matrix is row-constant or column-constant. These are exactly the necessary conditions when no vertex of U separates any pair of other vertices in any class. Put r_i=t_i−1, R=Σ r_i, c=#classes, N=R+c. The terminal partition counting bound from A92's [multiscale-crossing manuscript, §3](multiscale-crossing-agent92.md) gives, for a fixed labeled partition,

    P(G[U] terminal-compatible) ≤ exp(−NR/T+O(N)).

Indeed each cross block of size u,v≥2 has 2^u+2^v−2 allowed matrices; their fraction is ≤2^(−(u−1)(v−1))*(3/4). Each internal class has at most t+1 allowed graphs, yielding the total exponent −(ln2)R²/2−(ln(4/3))c²/2+O(N)≤−NR/T+O(N). The definition of T is exactly this last quadratic inequality for c/R∈[0,1].

We strengthen this to an edit-distance exclusion. Set α=L^(−1/6), η=α²=L^(−1/3), and N0=8K². With high probability, **for every labeled partition of N≤N0 vertices with R≥(T+α)L, its induced graph has edge-edit distance >ηN² from every terminal-compatible graph for that partition.**

For a fixed partition the number of graphs within ηN² edits of a given graph is ≤Σ_{i≤ηN²} binom(bin N2,i)≤exp(O(η ln(1/η)N²)) for sufficiently small η, using the elementary binomial entropy bound (or binom(B,i)≤(eB/i)^i and summation). Consequently the probability of being near ANY terminal-compatible graph is at most exp(−NR/T+O(N)+O(η ln(1/η)N²)), by counting terminal graphs then their edit balls, with overcounting harmless. The number of choices of N labeled vertices and partitions is at most n^N N^N. For R≥(T+α)L we have

    NR/T−NL ≥ α NR/[T(T+α)] ≥ c0 α N²,

using R≥N/2 and an absolute c0>0. The error η ln(1/η) is o(α); also ln N=O(ln L) and αN≫ln N since N≥R≥TL. Hence the total failure exponent for each N is at most −c1 α N². Sum over N≤N0 (polynomial in L) to obtain o(1). This proves the robust uniform statement.

## 5. Turn edge-edit distance into a fast greedy entropy descent

Work with a current trace partition after §3, so N≤N0. For v∈U and a nonsingleton class C define

    m(v,C)=min(d_D^+(v,C), |C\{v}|−d_D^+(v,C)),

the minority count of the outgoing bits of v toward the eligible members of C. Put E=Σ_{v∈U,C} m(v,C), so 0≤E≤N². Round independently every such row of outgoing bits to a constant majority bit. Exactly E ordered arc-indicators change. We claim the original undirected induced graph on U is within 3N sqrt(E) edge edits of a terminal-compatible graph on the same partition.

For a cross block of sizes u,v, let e be the sum of minority counts in both directions. Let a0 rows on the u side and b0 rows on the v side be rounded to all-one outgoing rows. All a0 b0 conflicting pairs of rounded outgoing ones must each have incurred at least one deviation, because an orientation cannot have both arcs. Thus a0 b0≤e. The OR of the two rounded adjacency directions differs from the original adjacency in at most e edges (each changed OR requires at least one directed mismatch). This OR matrix has a0 full rows and b0 full columns; remove all the full-column contributions outside the full rows, or all the full-row contributions outside the full columns, whichever costs less. The result is terminal-compatible on this block, and costs at most min(a0 v,b0 u)≤sqrt(uv e) additional edits.

For an internal class of size t with minority total e, let k be the number of rows rounded to all-one outgoing rows toward the other t−1 vertices. Every pair of these rows incurs a conflict, so binom(k,2)≤e. The rounded OR again differs from the original graph in at most e edges. If k>0 retain just one of these full rows and remove the contributions of the others; this yields a star and costs at most (k−1)t≤sqrt(2e)t additional edits. If k=0 the OR is empty. Sum over internal and crossing blocks. The sum of the weights multiplying each e under the square root is at most 2N², because Σ_{i<j}t_i t_j+2Σ_i t_i²≤2N². Cauchy–Schwarz gives total edit distance ≤E+sqrt(2N²E)≤3N sqrt(E), as claimed.

Whenever R≥(T+α)L, the robust exclusion of §4 implies E>η²N²/9. Thus some v∈U has Σ_C m(v,C)>η²N/9. Use the entropy potential

    F=Σ_{trace classes C} |C| ln |C|,

where singletons contribute zero. Upon selecting v, first remove it from its class (nonincreasing F), then refine every class by the outgoing bit from v. Splitting a class into sizes a,b decreases F by (a+b)ln(a+b)−a ln a−b ln b≥2ln2 min(a,b), with 0 ln0 defined as 0. This inequality is the concavity chord bound for the binary entropy on [0,1/2] and symmetry on [1/2,1]. It applies also to v's own class after removing v. Therefore the selected v decreases F by at least

    (2ln2/9)η² N ≥ (2ln2/9) η² F/ln N0,

since F≤N ln N0. The nonsingleton union never grows under further refinement and removals, so N≤N0 continues to hold.

Greedily repeat whenever R≥(T+α)L. The geometric decay of F, initially ≤N0 ln N0, shows that after O(η^−2 ln N0 ln(N0 ln N0))=O(L^(2/3)(ln L)^2) steps the process must have stopped (if F<1 there is no nonsingleton class at all). The remaining excess is <(T+α)L. Add all but one vertex of each remaining nonsingleton class, costing exactly R; repair the possible unique zero trace with one more vertex.

The third-phase cost is at most

    T L + O(L^(5/6)+L^(2/3)(ln L)^2)=T L+O(L^(5/6)).

Together §§2–3 give the upper theorem. All three graph properties are uniform over their relevant undirected subsets, matchings or partitions, so no orientation union bound is needed. The algorithm itself is deterministic given D: at each phase choose a vertex maximizing the relevant pair-separator or entropy decrease, then final representatives. The proof yields its correctness/size for all orientations on the high-probability underlying graph. The algorithm is polynomial in n (even explicit enumeration of all unresolved pairs and vertices suffices).

## 6. Paired-block random adversarial orientation: improved lower

Partition 2 floor(n/2) vertices into fixed pairs. If n is odd, leave one vertex w unpaired and orient every incident edge TOWARD w, so w cannot separate any planted pair. For each unordered pair of planted blocks, independently generate its 2-by-2 fair adjacency matrix (as in G(n,1/2)), then orient every existing cross edge in the direction whose source side has fewer mixed rows (respectively columns). Break ties by an independent fair coin. Orient the possible edge internal to each planted pair arbitrarily. This defines a joint distribution on an undirected fair random graph and one of its orientations.

For any crossing matrix the number of separator indicators from its four vertices toward the opposite pair equals C, the smaller mixed-row/column count. All separations are on the chosen source side. The distribution is invariant under swapping the blocks and the endpoints within either. For the sixteen matrices, C=0 for six, C=1 for eight, C=2 for two. Hence for a particular vertex in one block, the chance it separates the opposite block is E C/4=3/16. The probability that neither vertex in its block separates the opposite block is 11/16: this occurs always if C=0, and with probability 1/2 by symmetry if C>0. In particular

    P(no separation from one selected vertex)=13/16,
    P(no separation from two selected vertices)=11/16 ≥ (13/16)².

Fix a deterministic candidate S of size s (possibly containing w). For each planted pair P disjoint from S, the events of no separator from the selected vertices in each other block depend on independent crossing matrices/coins. Thus P receives no separator from S with probability at least (13/16)^s. Distinct planted pairs disjoint from S have independent no-separator events: the only random inputs involved are blocks joining each such pair to a block containing some element of S, and these block-pair inputs are distinct. Internal edges of target pairs and edges between two entirely unselected pairs are irrelevant. There are at least floor(n/2)−s such pairs. If S locates the outside vertices it must separate all of them. Therefore

    P(S locates all outside vertices)
      ≤ exp(−(floor(n/2)−s)(13/16)^s).

Choose s=floor((L−2ln L−C2)/ln(16/13)) with a sufficiently large absolute constant C2, e.g. C2=4. Then (13/16)^s≥e^C2 L²/n, floor(n/2)−s≥n/3 for large n, and log binom(n,s)≤sL≤L²/ln(16/13). As e^4/3>1/ln(16/13), the union bound gives failure probability exp(−Ω(L²)) for existence of any locating-dominating s-set. By monotonic enlargement it excludes all smaller sizes too. Projecting the joint distribution onto G gives the same high-probability lower bound for Γ(G), since if Γ is too small then every orientation has a small code. This proves the lower theorem.

## Scope and reproducibility

These are analytic author-level companion results. The crossing property and terminal-compatible graph count are reused with explicit credit from the previous A92/A98 manuscripts; the large-class weighted-degree refinement, exact uniform-pair matching mixture, robust edit-distance/entropy descent, and paired-block adversarial orientation are new. No external novelty determination or independent review of these additions yet, and no new original-problem count. The sharp leading coefficient of Γ remains open. This upper improves the earlier 15.763554834 coefficient and the lower improves the earlier fair random-orientation coefficient 4.25528; the earlier typical-orientation and full-density results retain their separate scopes.
