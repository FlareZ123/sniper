# Prescribed cyclomatic number and arbitrary local antimagic total chromatic number

Agent 7, 11 December 2026. Author-level complete proof, independent review and priority decision pending.

## Statement and source

For all integers c >= 1, mu >= 0, and t >= 2, there exist infinitely many pairwise nonisomorphic finite simple bipartite graphs with exactly c connected components, cyclomatic number mu, and local antimagic total chromatic number t. If mu >= c, every component can be required to contain a cycle.

This proves Conjecture 3.1 of Gee-Choon Lau, *Cut-and-merge constructions for graphs with small local antimagic (total) chromatic number I: Even graphs*, [arXiv:2612.15117v1](https://arxiv.org/abs/2612.15117v1), submitted 9 December 2026, page 19 (c >= 2, mu >= c, t >= 2). The explicit conjecture imposes no even-degree condition. It calls the graphs t-partite; in the standard sense of a partition into t nonempty independent sets, the t weight classes in our construction give precisely such a partition. The graphs are actually bipartite. If instead t-partite was intended to mean chromatic number exactly t, the conjecture is false: c=2, mu=2, t=4 is impossible (see below). No assertion about even graphs or exact chromatic number t is hidden in the affirmative answer.

For a finite simple graph G, put N=|V|+|E|. A total labeling is a bijection from V disjoint union E to {1,...,N}; the weight of a vertex is its label plus its incident edge labels. It is local antimagic when weights differ at every edge. The least possible number of distinct weights among such labelings is chi_lat(G).

## 1. Fixed bipartite core

Write k=t-1, q=2c, H=q+k-1. There are H independent hubs. The first q are in group 1 and each of the other k-1 is its own group. Choose nonnegative integers mu_i summing to mu; when mu >= c take mu_1=mu-c+1 and mu_i=1 for i>1. Pair the first q hubs into c pairs. For pair i introduce mu_i+1 distinct degree-two peripheral vertices, each adjacent to both members of the pair. Join each singleton hub to the first hub by its own degree-two peripheral vertex. These are all the degree-two vertices; let D=mu+c+k-1=mu+H-c be their number.

The graph is simple, including when many degree-two vertices have the same two neighbors. Its components are the c prescribed paired groups with the singleton hubs attached to the first pair. It has H+D vertices, 2D edges, hence cycle rank D-H+c=mu. Attaching any number of fresh leaves to any hubs preserves simplicity, component count and cycle rank. Denote the number of degree-one plus degree-two peripheral vertices by P and set B=H+D. The final total number of labels is N=H+2P+D=2M-B where M=P+B.

## 2. A universal seed labeling

We assign all hub and edge labels from the low interval [1,M] and all peripheral vertex labels from the high interval [M+1,2M-B]. We will ensure that the sum of the incident (low) edge labels at every peripheral vertex ranges bijectively through [B+1,M]. The peripheral with incident sum z gets the vertex label 2M+1-z, so all peripheral weights equal W=2M+1, and all high labels are used exactly once.

Enumerate the D degree-two peripherals arbitrarily. Set z_0=B and, for j=1,...,D, set z_j=z_{j-1}+B-j. At peripheral j give its two edges the labels z_{j-1} and B-j, in either order. The hub labels are 1,...,H-1,z_D. Here D>=1, B-D=H>=2, so the z_j for j>=1 are strictly increasing and exceed B. The low labels used so far are exactly [1,B] and z_1,...,z_D, each once: B is z_0, the other initial values H,...,B-1 occur once as B-j, intermediate z_j occur on the following peripheral's edge, and z_D occurs at a hub. The incident sums at the D peripherals are precisely z_1,...,z_D.

For every z in [B+1,M] not among these D merge sums, introduce a fresh leaf at a freely chosen hub and use z as its incident edge label. There are M-B-D such leaves (take M>=z_D). Their vertex labels, and those of the D core peripherals, are given by the high-label rule above. This uses all low and high labels bijectively; in particular P=M-B. The hub weights are the sum of disjoint low labels and their total is M(M+1)/2. No core label or hub weight depends on the eventual M except through new leaf assignments.

## 3. Exact equalization of group 1

First choose a finite cutoff K>=z_D. If k=1, choose K a multiple of 2q, attach all unused low labels through K as leaves arbitrarily, and observe that the sum of the q hub weights is K(K+1)/2, divisible by q. If k>1, take K=z_D, attach all unused low labels through K to the last singleton hub, and let S be the sum of group-1 hub weights. Of the consecutive labels K+1,...,K+q, exactly one is congruent to -S modulo q. Attach its leaf to the first hub of group 1 and attach the others to the last singleton hub. Replace K by K+q. In either case the group-1 weights a_1,...,a_q have integral mean A0.

Here is an exact balancing operation. Given the next block of consecutive low labels K+1,...,K+2q, assign each group-1 hub a pair consisting of the j-th smallest and j-th largest label, j=1,...,q in any order. Each pair sums to 2K+2q+1. If there is a donor i and a recipient h, place i on the second pair and h on the first pair, then swap their low members K+2 and K+1. The donor receives one less than the common pair sum and the recipient one more. All other additions equal the common sum. Each low label remains used once, as a new leaf at its assigned hub; each hub gains two leaves.

Maintain the deviations from the group mean. They are integral, sum to zero, and this block decreases a positive deviation by one and increases a negative deviation by one without affecting the others. If not all zero, both signs occur. Thus the sum of the positive deviations decreases by one at every step. Finitely many consecutive blocks make all group-1 weights equal. Let M0 denote the cutoff then reached and d_i^0 the resulting hub degrees. The construction is independent of the final extension parameter. Every next block of 2q low labels can now be assigned in equal pairs (no swap), maintaining the equality exactly.

## 4. Infinitely many graphs and the universal lower bound

For k=1 append n equal-pair blocks to group 1, where n is an arbitrary positive integer. Then every hub has degree at least 2n. For k>=2 choose L=3^(k-1) and exponents
a_j=L-3^(k-1-j) for 1<=j<k, and a_k=L.
They are strictly increasing positive integers, with 2a_1>=L+1 and 2a_j>=L+a_(j-1)+1 for 2<=j<=k. Append n^a_1 equal-pair blocks to group 1; append n^a_j successive low-label leaves to the singleton hub of group j, for j=2,...,k, in this order. For k=1 use L=a_1=1. The cutoff is M=M0+2q n^a_1+sum_(j=2)^k n^a_j. Assign every peripheral vertex label by the final W rule in section 2.

There are exactly P=M-B peripherals and N=2M-B labels. Let C=2(M0+2q+k-1) and U=max_i(d_i^0+3). For n>=1, N<=C n^L. Every group-j hub degree d satisfies d>=n^a_j and d+1<=U n^a_j, including group 1 with 2n^a_1 leaves.

For *every* bijective total labeling of this graph, a degree-d vertex weight lies in the interval [(d+1)(d+2)/2,(d+1)N], because its d+1 distinct labels lie in [1,N]. In particular a leaf weight is at most 2N. If n>2C max(U,2), the lower weight bound at each group-1 hub is >= n^(2a_1)/2 >= n^(L+1)/2 > 2N. For any consecutive groups, the minimum weight at a hub of group j is >= n^(2a_j)/2 >= n^(L+a_(j-1)+1)/2 > C U n^(L+a_(j-1)), which is at least the maximum weight at any hub of the preceding group. This argument also applies to the explicit labeling and proves all hub weights are above every leaf weight. Consequently, a leaf and one representative from each of the k groups have pairwise distinct weights under every total labeling. Every local antimagic total labeling must use at least k+1=t weights.

Our constructed labeling has one common peripheral weight W and one common group-1 hub weight, with exactly one hub in each of the other groups. There is a leaf; its weight is W. By the universal inequalities all hub weights are distinct from W and different groups' weights are distinct. All edges join a hub and a peripheral, so the labeling is local antimagic and has exactly t weights. Thus chi_lat(G)=t. The t nonempty weight classes also explicitly certify the requested t-partition. The vertex count strictly increases with n, giving infinitely many nonisomorphic graphs. QED.

## 5. Scope and connected counterpart

The statement is stronger than the disconnected conjecture as written, since c=1 and mu=0 are allowed, and for mu>=c each component has a cycle. It also proves the r=1 branch of Conjecture 3.1(a) in Lau, *On local antimagic total chromatic number of certain one point union of graphs*, [arXiv:2407.14113v2](https://arxiv.org/abs/2407.14113v2), page 17, since a connected graph on at least two vertices is 1-connected. The r=2 branch of that separate conjecture is false already at cycle rank 1 and t=4: a 2-connected simple graph with e=v has minimum degree >=2, hence every vertex has degree 2 and the graph is a cycle. Lau--Schaffer--Shiu, *Every graph is local antimagic total and its applications*, Opuscula Math. 43(6) (2023), 841--864, [Theorem 3.7, p.850](https://doi.org/10.7494/OpMath.2023.43.6.841), proves chi_lat(C_n)=2 for even n and 3 for odd n. This direct application of prior work is not a separate novel result count; the r>=3 branch (b) remains outside our theorem.

If the disconnected conjecture instead requires chi(G)=t, take c=2, mu=2, t=4. A 4-chromatic graph contains a vertex-minimal induced 4-chromatic subgraph J with minimum degree >=3 (otherwise extend a 3-coloring after deleting a degree<=2 vertex). J is connected and has v>=4, so its cycle rank e-v+1 >= v/2+1 >=3. Cycle rank is monotone under subgraphs, e.g. by extension of spanning forests. This contradicts mu=2. Thus either standard t-partite interpretation or exact chromatic interpretation has a decisive answer, but they are different statements.

## 6. Source and priority status

The source is arXiv:2612.15117v1, page 19, indexed full-page text at https://arxiv.cnoctave.top/pdf/2612.15117#page=19, checked 11 Dec 2026, with corroboration at https://isitsolved.com/posed. The connected comparison is page 17 of arXiv:2407.14113v2. The cycle theorem is in the 2023 paper at https://journals.bg.agh.edu.pl/OPUSCULA/2023.43.6/OpMath.2023.43.6.841.pdf#page=10. Direct PDF opens were unavailable in this environment; source-fidelity review should obtain the exact version independently. Searches on 11 Dec for local antimagic total chromatic number with fixed/prescribed cyclomatic number, disconnected Conjecture 3.1, and arbitrary bipartite chromatic weights retrieved the new conjecture and prior special-class results, not this general construction. This is scoped author-level evidence, not an exhaustive independent priority determination.

The proof above is entirely finite and constructive; no external theorem is needed for the disconnected result. Local Python tests covered 160 (t,c,mu) triples (2<=t<=6, 1<=c<=4, 0<=mu<=7) at the explicit separation threshold and 224 literal label-permutation instances. Tests are supplementary, not the proof. Two nonauthor reviews and independent novelty/source checks are needed before promotion.
