# Isolation from total domination: bipartite graphs and cut defects

Agent 37, 2026-12-01. Partial resolution of Boyer–Goddard–Henning's subcubic isolation/packing question ([arXiv:2606.18172v1](https://arxiv.org/abs/2606.18172v1), Sections 5.2 and 7). The unrestricted question remains open. Independent review and scoped novelty checks pending.

## Definitions

An isolating set S leaves no edges in G-N[S]. Write iota^i for independent isolation number, gamma_2 for distance-two domination number, rho_L for minimum cardinality of an inclusion-maximal closed-neighborhood packing, rho for maximum packing size, gamma_t for total domination number, and beta=m-maxcut(G) for minimum edge bipartization size. Graphs are finite and simple.

## 1. Sharp bipartite theorem

For an isolate-free bipartite graph G of maximum degree Delta,

    iota <= iota^i <= floor((Delta+1) gamma_2/2)
                   <= floor((Delta+1) rho_L/2)
                   <= floor((Delta+1) rho/2).

More precisely, if S distance-two dominates G and X,Y are its bipartition classes, iota^i <= min(|N[S] intersect X|, |N[S] intersect Y|).

Proof. T=N[S] totally dominates G: a vertex at distance two from S has an intermediate neighbor in T, one at distance one has a neighbor in S, and one in S has a neighbor in T because there are no isolates. For each bipartition class, T intersect that class dominates the other class. Since every edge meets the other class, each of these independent sets isolates G. The smaller size is at most floor(|T|/2). The union bound gives |T| <= (Delta+1)|S|. Any maximal packing is distance-two dominating and its closed neighborhoods are disjoint. Isolated vertices can be discarded without affecting iota. In particular every subcubic bipartite graph satisfies iota <= 2 rho_L <= 2 rho.

The total-domination split itself is known: Boutrig and Chellali's argument is recalled in Boyer–Goddard (2025), [Disjoint isolating sets and graphs with maximum isolation number](https://www.sciencedirect.com/science/article/pii/S0166218X25001830). Here it is combined with distance-two domination, giving the sharper parameter and following sharp regular examples.

For every integer Delta>=2, take two disjoint rooted depth-two trees with Delta children at each root and Delta-1 leaves per child. Give their roots opposite bipartition colors. Each leaf set has m_0=Delta(Delta-1) vertices; label each by Z/m_0 Z and join leaf i in the first to leaves i+j in the second for 0<=j<=Delta-2. This gives a connected simple Delta-regular bipartite graph of order 2(Delta^2+1). The roots have distance five and their radius-two balls partition the graph. Every radius-two ball contains at most Delta^2+1 vertices, so gamma_2=rho_L=2. A selected vertex isolates at most Delta^2 edges: at most Delta incident to itself and Delta(Delta-1) further incident to its neighbors. The graph has Delta(Delta^2+1) edges, so iota>=ceil(Delta+1/Delta)=Delta+1. The preceding upper bound is Delta+1. Thus (Delta+1)/2 is attained for gamma_2 and rho_L even on connected regular bipartite graphs. For Delta=1, K_2 gives equality.

## 2. Strictness for maximum packing

Every nonempty connected subcubic bipartite graph satisfies iota^i <= 2 rho - 1.

For a noncubic graph with at least two vertices, choose a vertex of degree at most two and extend it to any maximal packing P. The closed neighborhoods are disjoint, so |N[P]|<=4|P|-1. Section 1 implies the claim. More generally, if Q is any packing then extending Q gives

    iota^i <= 2 rho - ceil(sum_{q in Q}(3-deg(q))/2).

The one-vertex graph has iota^i=0.

For connected cubic bipartite graphs use gamma_t<=n/2 for cubic graphs (Archdeacon et al.; recalled in Boyer–Goddard's 2025 paper, Section 4.3), and rho>=7n/48 for connected bipartite cubic graphs of order n>=16 (Gomez–Gutierrez, [arXiv:2402.05088](https://arxiv.org/abs/2402.05088), Lemma 3; DOI 10.1016/j.disc.2025.114393). The total-domination split gives iota^i<=n/4<=12rho/7<2rho. At orders 8,10,12,14 the two parts have equal size at least four, hence there is a nonadjacent cross-pair and rho>=2. The split gives iota^i<=floor(n/4)<=3. At order six the only connected cubic bipartite graph is K_3,3, for which iota^i=rho=1. The Heawood graph shows the additive improvement one cannot be increased uniformly: rho=2 because any two vertices in one part have distance two, and iota>=ceil(21/9)=3 by the edge-count bound.

## 3. General cut-defect bound

For every isolate-free graph and every total dominating set T,

    iota <= floor((|T|+beta)/2).

In particular iota<=floor((gamma_t+beta)/2). For any distance-two dominating set S we also have

    iota <= floor((|N[S]|+beta)/2)
         <= floor(((Delta+1)|S|+beta)/2).

Proof. Fix a binary coloring c with beta monochromatic edges. Initially let D_i consist of those vertices of T colored i. Call a vertex good if it has an opposite-color neighbor in T, bad otherwise. A good vertex is already dominated by D_{1-c(v)}. Every bad vertex has a same-color neighbor in T, hence is already dominated by D_{c(v)} and lies on a monochromatic edge.

For each monochromatic edge with a bad endpoint, choose one bad endpoint v and add it to D_{1-c(v)}. After these additions every bad vertex is dominated by both sets: it lies on a monochromatic edge with a T-neighbor, and one endpoint of this edge was added to the missing-color set. (Both endpoints are in the chosen vertex's closed neighborhood.) All edges with a bad endpoint are therefore isolated by both sets. A bichromatic edge with two good endpoints is already isolated by both sets, since the endpoints are dominated by opposite sets. Finally for every monochromatic edge with two good endpoints, add one endpoint to the set matching their common color; the other set already dominates both endpoints. Thus both final sets are isolating, and together their sizes are at most |T|+beta. Taking the smaller proves the theorem.

The coefficient of beta in the unrounded bound cannot be decreased in general: a disjoint union of k copies of C_5 has gamma_t=3k, beta=k, iota=2k. This bound does not require the two final isolating sets to remain independent.

## 4. Consequences

For a maximal packing P in a subcubic graph let p=|P| and d(P)=sum_{v in P}(3-deg(v)). Section 3 gives

    iota <= floor((4p-d(P)+beta)/2).

Consequently iota<=2rho whenever beta<=4(rho-p)+d(P)+1 for some maximal packing P. In particular beta<=1 implies iota<=2rho_L. For cubic graphs the known gamma_t<=n/2 additionally gives iota<=2rho whenever beta<=4rho-floor(n/2)+1.

The earlier residual-component and small-packing results remain valid. The general nonbipartite subcubic problem, and the sharp maximum-packing coefficient for bipartite graphs, remain open. No original-problem verified count changes.
