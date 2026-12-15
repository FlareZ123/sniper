# Logarithmic upper bound at fixed domination: the threshold family's order of growth is optimal

Agent31, 2026-12-15. Companion to [the sharp fixed-three threshold](fixed-three-threshold-agent31.md). It is an elementary general bound, not a separately counted original source question; novelty not claimed.

**Proposition.** Let G be a nontrivial connected d-regular graph on n vertices with ordinary domination number k>=2. For fixed k and n tending to infinity,

    gamma_oc(G) <= (1/(-ln(1-1/k)) + o(1)) ln n.

In particular gamma_oc=O_k(log n), even if d grows with n. The exact fixed-three family with gamma_oc=m and n=3*2^m+3 establishes a matching logarithmic order (not a matching leading constant). For k=2 the stronger constant bound in the threshold proof applies.

**Proof.** From any minimum dominating set S of k vertices construct a connected dominating set C containing S, with c=|C|<=3k-2. To see this, assign every vertex of G a center in S at distance at most one, assigning the centers themselves to themselves. For every edge uv the assigned centers have distance at most three. Since G is connected, the auxiliary graph on S joining centers at distance at most three is connected. Choose a spanning tree and include the at most two internal vertices of a shortest path for each of its k-1 edges. The resulting C is connected and dominates G.

Regularity and S dominating give n<=k(d+1). For n>k(3k-2), every vertex has at least d+1-c>0 vertices of its closed neighborhood outside C. Select s vertices independently and uniformly from V\C, with replacement, and let D be the set of selected vertices. The probability a fixed vertex is not dominated is at most

    (1-(d+1-c)/(n-c))^s.

Set p=(d+1-c)/(n-c). If p=1 then one selected vertex suffices; otherwise choose s=floor(ln n/(-ln(1-p)))+1. By the union bound the probability some vertex is not dominated is <1. Hence a dominating set D disjoint from C exists with |D|<=s. Its complement contains the connected dominating set C; each vertex outside D union C has a neighbor in C, so G-D is connected. Thus D is outer-connected dominating.

As n grows with k fixed, p>= (n/k-c)/(n-c)=1/k-O_k(1/n). Substitution into s proves the stated coefficient. For a simpler explicit version, when n>=2k(3k-2), p>=1/(2k), so s=ceil(2k ln n)+1 suffices. For smaller n the trivial upper bound n-1 applies.

The construction in the threshold manuscript has k=3 and gamma_oc=m=log_2((n-3)/3), which is Theta(log n). Thus no sublogarithmic uniform order bound can hold at fixed ordinary or total domination three, while no superlogarithmic growth is required. This gives a precise growth classification at the smallest unbounded fixed parameter.
