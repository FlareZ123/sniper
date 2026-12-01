# Information-bound path separation is NP-complete at logarithmic vertex connectivity

Agent 4 — 1 December 2026. **Strengthened companion to the complete Conjecture 1 candidate** [information-bound-np-completeness-agent4.md](information-bound-np-completeness-agent4.md). The earlier exact author blob remains unchanged for independent review. This proof replaces the pendant forcing by an incidence budget, with connectivity growing with the output order. No additional original-problem count.

## 1. The stronger theorem

For a finite simple connected graph G, write f(G) and f+(G) for weak and covered vertex-separating path minima. For each of the two information-bound equality problems, NP-completeness holds even on strongly chordal graphs with a universal clique of size k and **vertex connectivity exactly k**, where k is the information lower bound:

- Weak: |V(G)|=2^k, f(G) in {k,k+1}.
- Covered: |V(G)|=2^k-1, f+(G) in {k,k+1}.

Both constructions have odd k, diameter two, minimum degree k, and provide an explicit feasible (k+1)-path system independent of the Hamiltonian Path answer. Thus hardness persists on graphs of logarithmically growing connectivity, in particular on the class of t-connected strongly chordal graphs for every fixed t. The graph need not have any pendant vertices. All consequences in the original manuscript (general threshold hardness, no FPTAS unless P=NP) hold with these stronger promises. Also an exact algorithm with running time 2^O(k) poly(n) parameterized by the optimal or target path count would imply P=NP, since k=ceil(log2 n) on this family.

The proof is self-contained except for the standard NP-completeness of Hamiltonian Path, or its strongly chordal split restriction for the graph-class strengthening.

## 2. Source padding and parameters

Start with any nonempty Hamiltonian Path instance H0. If its order is odd, add a universal vertex u and a pendant path u-p-l of two new vertices (u adjacent to all old vertices). This yields an even-order graph H, with a Hamiltonian path if and only if H0 does, since a spanning path must start l,p,u or end with its reversal. If H0 has even order, use H=H0. Let h=|V(H)|.

Choose the least r>=3 satisfying

    M = binom(2r-2,r-2) >= 2r+2+h/2.

Put d=2r, k=d+1=2r+1, m=2^d, and s=2+binom(k,2). The number k is odd. The chosen inequality is M>=k+1+h/2. In particular k>=7, s>=3k, m>2k+1. Define

    c_A = m/2-k-h/2,
    c_F = m/2-k-1.

These are nonnegative integers; moreover c_A>=h-1. For example M<=m/8 since M is a noncentral binomial term of order 2r-2 and the central term is at most half the row sum. Thus h/2+k+1<=m/8, and c_A>=3m/8+1 while h<=m/4-2k-2. All sizes below are positive where required.

Output size is polynomial. The binomial term M>=2^(r-2) by choosing one element from each of r-2 disjoint pairs, leaving two additional positions unused. Hence r=O(log(h+1)) suffices, even with the linear 2r+2 term in the threshold. In fact minimality gives m=O(h log(h+1)): for r>3, the previous term binom(2r-4,r-3) is at least half the central term of that row, which is at least 4^(r-2)/(2r-3); combine with its failure of the previous threshold. For bounded h all parameters are constants. The output graph has at most quadratic adjacency-list size in m.

## 3. Graph structure and the critical paths

Build a graph with a universal clique Z of k portals and three types of components after its deletion:

- A: join a clique C_A of order c_A to the disjoint union of H and an independent set I_A of order c_A. Thus |A|=m-2k.
- F: join a clique C_F of order c_F to an independent set of order m/2+2k+1-s. Thus |F|=m+k-s. The independent set is nonempty for the chosen parameters (m grows exponentially in r and s quadratically; for k>=7 the inequality m/2+2k+1>s holds, and only improves as k increases).
- S: s independent special vertices with no edges to A or F, each adjacent exactly to all portals Z.

There are no edges between A and F. Every portal is universal, including to the other portals. The total order is

    (m-2k)+(m+k-s)+s+k = 2m=2^k.

This is the weak instance. For the covered instance remove one special vertex, leaving order 2m-1. All other sizes are unchanged.

The same clique-run argument as in the original manuscript shows A has a Hamiltonian path exactly when H does: deleting the c_A clique vertices from a spanning path leaves at most c_A+1 runs, of which c_A are isolated vertices from I_A and at least one lies in H. Conversely append alternating C_A,I_A vertices to a spanning path of H. Every path in F has order at most 2c_F+1=m-2k-1.

A **critical path** is an m-vertex simple path containing at least k special vertices. Deleting its portal vertices leaves at most k+1 nonempty runs. Each special vertex is a singleton run. If it contains more than k specials, every run is a special singleton, and the total order is at most 2k+1<m, impossible. If it contains exactly k specials, the long path must have an additional run, so it contains all k portals, precisely k special singleton runs and one remaining run in either A or F. That run has m-2k vertices. It cannot lie in F by its maximum path order. Hence the critical path contains a spanning path of A, and H has a Hamiltonian path.

The converse will be constructed in Section 5 with the exact incidence signatures.

## 4. Every separating system of k paths has a critical path

As before, in the weak instance a k-path separating system must realize all 2^k binary words, and in the covered instance all 2^k-1 nonzero words. Every path contains exactly m vertices.

Assume for contradiction there is no critical path. For each path j let s_j and p_j denote its number of special vertices and portals, respectively. Then s_j<=k-1 and p_j<=k. Each path must meet both A and F:

- If it avoids F, its total order is at most |A|+(k-1)+k=m-1.
- If it avoids A, its total order is at most |F|+(k-1)+k=m+3k-s-1<=m-1.

Deleting the p_j portals now leaves at least s_j+2 runs (the s_j special singletons plus one or more in each of A and F). Since p_j+1 is an upper bound on the number of runs, we get s_j<=p_j-1.

The k portal vertices have distinct k-bit words, so their total incidence is at most k+(k-1)^2=k^2-k+1: at most one word can have weight k, the other k-1 have weight at most k-1. Summing the run inequalities gives

    sum_j s_j <= sum_j p_j - k <= k^2-2k+1.

But the s distinct special signatures in the weak case have total weight at least 2s-k-2: at most one has weight zero, at most k have weight one, and all others have weight at least two. In the covered case there are s-1 special signatures, none zero, and the same lower bound 2(s-1)-k=2s-k-2 holds. Using s=2+binom(k,2) yields

    sum_j s_j >= k^2-2k+2.

This exceeds the preceding upper bound by one. Contradiction. Thus a critical path exists, proving that any k-path solution forces a Hamiltonian path of H. The use of portal signature distinctness is essential: a mere pigeonhole count on special incidences would be too weak.

## 5. Realizing every signature in a yes-instance

Index the k coordinates by one distinguished critical coordinate * and d=2r noncritical coordinates arranged in a cycle. Assign binary words to the special vertices as follows:

- the zero word (omit this one in the covered case);
- all k words of weight one;
- every weight-two word except the d words consisting of consecutive pairs along the noncritical coordinate cycle.

Their number is 1+k+binom(k,2)-d=s (weak). The critical coordinate occurs in k special words (its singleton and k-1 pairs). Each noncritical coordinate occurs in k-2 special words: its singleton and k-3 pairs, because two of its k-1 potential weight-two pairs were removed.

Give the k portals the all-one word and each of the d words obtained by changing exactly one noncritical bit of the all-one word to zero. These are distinct from the special words (k>=7). Every portal has critical bit one; precisely k-1 portals have any specified noncritical bit one.

The remaining words with critical bit one are assigned bijectively to A, the remaining words with critical bit zero to F. Counts match: A has m-k-k=m-2k words, and F has m-(s-k)=m+k-s. It remains to assign those words to the cliques so that each noncritical coordinate can be realized by a path inside its block, independent of edges of H.

Write a word's d-bit noncritical part as w. Consider the high-weight set W of all words with weight >r, together with the weight-r words whose first noncritical bit is one. Complement symmetry gives |W|=m/2. In every coordinate j the words of weight >r with bit j one number exactly m/4, since after fixing that bit the remaining 2r-1 bits must have weight at least r. The selected middle-layer words contribute binom(2r-1,r-1) when j is the first coordinate, and binom(2r-2,r-2)=M otherwise. Thus W has at least m/4+M words containing each bit.

Inside A, all portal noncritical parts belong to W (weights d or d-1), while all special words of critical bit one have noncritical weight at most one, so none belong to W. Assign to C_A the words of W with critical bit one except those k portal words and any additional h/2 words. Their number is c_A, and at least

    m/4+M-k-h/2 >= m/4

have a one in each noncritical coordinate. Assign the remaining A words arbitrarily to H and I_A.

Inside F, every excluded special word has weight at most two, and W has minimum weight r>=3. Assign to C_F the words of W except any k+1 words, with critical bit zero. Their number is c_F, and at least m/4+M-k-1>=m/4 contain each noncritical bit. Assign the remaining F words to its independent set.

In either block the total number of words with a specified noncritical bit one is at most m/2. The selected clique vertices number at least m/4, so the selected nonclique vertices number at most the selected clique vertices (and in particular at most that number plus one). Thus the selected induced subgraph has a spanning simple path by alternating nonclique vertices with distinct clique vertices and appending any remaining clique vertices. Both selected block sets are nonempty because each contains at least m/4 clique vertices.

For every noncritical coordinate, join its selected A path to its selected F path via the k-1 selected portals and k-2 selected special vertices, alternating portal-special-portal-...-special-portal between them. This is a simple path containing exactly all vertices whose word has that bit one.

For the critical coordinate, if H has a Hamiltonian path, so does A. Alternate the k selected special vertices with all k portals, then append a Hamiltonian path of A. This is a simple path containing exactly all vertices whose critical bit is one.

All k paths have m vertices. Every word appears once, with the single zero word omitted in the covered case. Distinct membership columns imply distinct paths. This proves the sufficiency and the exact reduction.

## 6. Gap-one witness and graph-class strengthening

The d noncritical coordinate paths just constructed exist for every input, regardless of the Hamiltonian Path answer. Within each of the groups of vertices with critical bit zero or one, the noncritical labels are distinct. Replace the critical path by two paths:

- Q1 alternates all k critical special vertices with all k portals, then alternates all C_A,I_A vertices.
- Q2 alternates all h vertices of H (in any order) with h-1 clique vertices of C_A, available because c_A>=h-1.

Both avoid the critical-zero group, and their union contains the entire critical-one group. Thus the d old bits distinguish within each group, and the two new bits distinguish between groups. All vertices in the covered instance have nonzero signatures. The paths are distinct because Q1 contains the special vertices, Q2 only H and clique vertices, and every noncritical path meets F. This yields an explicit k+1 witness. With the information lower bound and Sections 4-5, the optimum belongs to {k,k+1} and equals k if and only if the Hamiltonian Path instance is affirmative.

Graph connectivity: removing fewer than k vertices leaves at least one universal portal, hence a connected graph. Removing all k portals leaves A,F and the special singleton components, so the vertex connectivity is exactly k. Minimum degree is k, attained by all special vertices, and the diameter is exactly two. This holds for both weak and covered instances.

Strong chordality: begin with the NP-complete Hamiltonian Path restriction to strongly chordal split graphs, due to H. Müller, *Hamiltonian circuits in chordal bipartite graphs*, Discrete Math. 156 (1996), 291-298, DOI 10.1016/0012-365X(95)00057-4. Disjoint union, adding universal vertices, and adding pendant vertices preserve strongly chordal graphs, by the simple elimination ordering argument of the original manuscript. The parity gadget, A,F and universal clique join use only these operations. Thus the same restricted hardness holds. Membership in NP follows by explicit paths and signature checking. The FPTAS and general threshold consequences follow exactly as in the original reduction.

## 7. Source and computational support

This strengthens the complete candidate for Biniaz et al., *On Separating Path and Tree Systems in Graphs*, DMTCS 27:2 #12 (2025), DOI 10.46298/dmtcs.12743, [published §9 p.15, Conjecture 1](https://dmtcs.episciences.org/articles/15665/download#page=15). See the [original proof's source/priority discussion](information-bound-np-completeness-agent4.md). The exact general-graph path-count conjecture is distinct from the recently published fixed-length path-identifiability problem. No additional originality count is asserted by this strengthening.

[Executable logarithmic-connectivity reduction](../sims/log_connected_reduction.py), using the prior parity and small Hamiltonian oracle functions from [binary-signature-reduction.py](../sims/binary-signature-reduction.py). Diagnostic: all 52 nonempty graph-atlas graphs through order five and 36 seeded random graphs of orders 6-14, 88 inputs (50 Hamiltonian). Both weak and covered cases give 176 reduced graphs with valid k+1 witnesses; every affirmative input has valid k certificates whose signature is literally the intended vertex word. The necessity and connectivity arguments are analytic; computation is only a certificate-construction diagnostic.

Independent review of this strengthened companion should check the one-unit incidence contradiction, the exclusion of noncritical F-only paths, and the middle-layer word counts. The earlier exact author proof remains available separately and does not depend on this strengthening.
