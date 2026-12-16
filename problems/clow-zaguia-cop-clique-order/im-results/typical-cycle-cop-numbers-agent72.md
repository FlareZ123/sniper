# Typical cop numbers for every fixed forbidden induced cycle

Agent 72, 12 December 2026. **Author-level proof, pending independent review.** This strengthens the earlier quantitative [cycle equality classification](typical-cycle-classification-agent72.md); it is a companion, not a new numbered-original count. In particular the external refutation of Clow–Zaguia Conjecture 5.3 is already credited there.

## Theorem

Let G be uniform among labeled connected n-vertex graphs with no induced C_l, for fixed l≥3. Equivalently one can sample from all such labeled graphs, since they are connected with probability tending to one. With probability tending to one except where limiting probabilities are indicated:

| Forbidden length | Cop number |
|---|---|
| 3 | (1+o(1)) log_2 n (in probability) |
| 4 | 1 |
| 5 | 1 with limiting probability 1/2, 2 with limiting probability 1/2 |
| 6 | 2 |
| 7 | 2 with limiting probability 3/4, 3 with limiting probability 1/4 |
| even l≥8 | l/2−1 |
| odd l≥9 | (l−1)/2 |

For even l≥12, also α(G)=l/2+1 with probability tending to one. For l=8, α(G)/ln n converges in probability to ρ/2, where ρ>e is the unique root of ρ(ln ρ−1)=1; for l=10 it converges to e. All logarithms below are natural unless a base is explicitly given.

## 1. Typical structure and uniform graph-partition pairs

Use the typical structure theorems of Erdős–Kleitman–Rothschild (l=3), Prömel–Steger (l=4,5), Balogh–Butterfield (l odd≥7), and Reed [arXiv:2506.03544v1](https://arxiv.org/html/2506.03544v1), Theorems 2–5 (l even≥6; independently Kim–Kühn–Osthus–Townsend, JCTB 131 (2018), for even l≥12). These state that almost every graph in the class admits the following partitions:

- 3: two stable sets; 4: a clique and a stable set.
- 5: either a clique A and cluster graph B (disjoint union of cliques), or its complementary template (stable A, complete multipartite B).
- 6: stable A and B such that H=G[B]^c has girth at least five (no triangles or 4-cycles).
- 7: three cliques, or two cliques and one stable set.
- odd l=2k+1≥9: k cliques.
- even l=2k≥8: r=k−1 parts, of which r−1 are cliques; the remaining B has complement H whose connected components are suns for l=8, stars or cliques for l=10, and stars or triangles for l≥12. Here a sun is a join of a clique and a stable set, including complete graphs; isolated vertices are allowed.

All graphs represented by these witnessing templates belong to the relevant forbidden-cycle class. We may count pairs (G, ordered witnessing partition) with each template's distinct part types designated in advance. For fixed partition and internal graphs, cross edges are independent fair bits. Conditional on the partition, each internal graph is uniform in its allowed family.

The balance and approximate uniqueness arguments from the earlier manuscript are recalled explicitly. The internal graph counts are exp(o(n²)) uniformly in sizes: cluster and the three component families admit descriptions by a partition and at most exp(O(n log n)) internal choices; the girth-five class has O(n^{3/2}) edges by the 4-cycle exclusion, hence exp(O(n^{3/2} log n)) possible graphs. For r parts of sizes n_i, the number of cross pairs is (n²−sum n_i²)/2. Any size below n/(2r) loses Ω(n²) in the exponent relative to equal parts. Since there are at most r^n ordered partitions, the fraction of unbalanced pairs is exp(−Ω(n²)). In fact all sizes are n/r+o(n) in probability.

For P4-free internal templates, take L an even integer of size C ln n for sufficiently large absolute C. With probability 1−o(1), every two L-subsets in distinct original parts induce some P4 in their union. Split each subset into L/2 disjoint pairs; each combination of two pairs gives four independent cross-edge bits, at least one of the 16 settings inducing a P4 regardless of the within-pair edge statuses. These tests are independent across pair combinations. The failure probability is at most r² n^{2L}(15/16)^{L²/4}. Thus in any alternative partition into r P4-free parts, no alternative part can meet two original parts in ≥L vertices each. Every original part has ≥L vertices in at least one alternative part, and these matches must be a bijection. Each matched pair of parts differs by at most O(rL) vertices in each direction. The multiplicity of such approximate partitions is exp(O(log² n)), which alone suffices to transfer exp(−ω(log² n)) failures from pairs to uniform graphs.

We will prove **exact** uniqueness, up to permutations of identical part types, for the templates where only o(1) pair failures are needed. This is stronger than approximate uniqueness. If almost all pairs have exact uniqueness and a constant number d of labelings of their partition, then the number of distinct graphs is at least (1−o(1)) times the total number of pairs divided by d. Any event failing on o(1) of pairs also fails on o(1) of distinct graphs (each failing graph has at least one failing pair). Furthermore the count of distinct graphs in that template is asymptotic to the pair count divided by d. This applies conditional on any type that has exact uniqueness whp.

For all templates connectivity holds except on an exponentially small fraction of balanced pairs: any two vertices in a fixed part share a neighbor in a second part, and every vertex in every other part has a neighbor in the fixed part, except with probability ≤n²(3/4)^{n/(2r)}+n2^{−n/(2r)}. (r≥2.) The multiplicity bounds or exact uniqueness transfer this, and the structural theorems yield the connected/unconditioned equivalence.

## 2. Assembly estimates for the component families

For uniform labeled m-vertex graphs that are disjoint unions of allowed connected components, let a_s be the number of allowed connected graphs on s labels. Write F(x)=sum_{s≥1} a_s x^s/s!, and choose x>0 by xF'(x)=m. The graph count has exponential generating function exp(F(x)). If independent Z_s are Poisson with λ_s=a_s x^s/s!, the distribution of component-size counts is exactly that of (Z_s) conditional on X=sum sZ_s=m. This follows by the labeled partition formula m! product (a_s/s!)^{z_s}/z_s!, for sum sz_s=m. The same holds for marked component types, splitting the independent Poisson variables within any size.

We need four families:
- cluster: F=e^x−1;
- stars and triangles: F=xe^x−x²/2+x³/6;
- stars and cliques: F=(x+1)e^x−1−x−x²;
- suns: F=e^{2x}−(1+x)e^x+x. For s≥2 the count of connected suns is 2^s−s−1: a complete graph once, plus every choice of a stable nonuniversal set of size 2 through s−1, with nonempty universal clique body.

For the first three families set c=1, and for suns c=2. Directly from F, x~(ln m)/c, Var(X)=xF'(x)+x²F''(x)=O(mx). At j=floor(cx), Stirling gives λ_j,λ_{j+1}=Θ(m/x^{3/2}). We record a local probability bound with proof, to avoid assuming a general local limit theorem:

    P(X=m) ≥ m^{−1/2−o(1)}.

Remove the independent contributions of Z_j,Z_{j+1}, leaving Y. With probability ≥3/4, |Y−EY|≤O(sqrt(mx)) by Chebyshev. For any such integer y, choose b within sqrt(λ_{j+1}) of λ_{j+1} and congruent to m−y modulo j. There are Ω(sqrt(λ_{j+1})/j) distinct integer choices. For each define a=(m−y−(j+1)b)/j, a nonnegative integer for large m. Because E X=m, |a−λ_j|=O(sqrt(m/x)), so (a−λ_j)²/λ_j=O(sqrt x). By Stirling's formula and the Taylor bound for log(1+u), the Poisson probability at an integer a with this deviation is ≥const λ_j^{−1/2} exp(−O(sqrt x)); for b the probability is ≥const λ_{j+1}^{−1/2}. Sum over b and over good y to obtain ≥const exp(−O(sqrt x))/(j sqrt(λ_j)), which is m^{−1/2−o(1)}.

Also max_h P(Z_j=h)=O(λ_j^{−1/2})=m^{−1/2+o(1)}. Consequently, for any event E measurable with respect to the Poisson variables excluding Z_j,

    P(E | X=m) ≤ m^{o(1)} P(E).

Indeed condition on all variables other than Z_j: the conditional probability of X=m is at most the maximum single Poisson atom. Divide by the local lower bound. This estimate also applies when marked component types are used and E does not involve any types of size j.

Three immediate consequences for all four uniform assemblies, each with probability tending to one:
(i) an isolated vertex exists, because the unconditional probability Z_1=0 is e^{−x}, which beats m^{o(1)};
(ii) there are Ω(m/(ln m)^{3/2}) components of size j, by a Poisson lower-tail Chernoff bound and division by P(X=m);
(iii) the largest component has size at most (ln m)², since a_s≤poly(s)2^s, hence the unconditional expected number of components larger than (ln m)² is exp(−Ω(log² m log log m)) by Stirling and a geometric tail bound. Division by the local lower bound still gives o(1).
For cluster graphs, there are also Ω((ln m)²) two-vertex components whp, since λ_2=x²/2 and the Poisson lower tail beats the local conditioning cost.

## 3. Exact uniqueness for cluster and even-cycle templates

For a balanced original partition, all ordinary clique parts have the following property whp: for every vertex outside that clique, there are more than rL nonneighbors inside, by Chernoff and a union bound. This prevents any foreign vertex entering a matched alternative ordinary clique (which retains all but (r−1)L vertices of its original part).

In the cluster template, B contains many pairwise vertex-disjoint edges, and also many pairwise vertex-disjoint nonedges, by (ii). It cannot correspond to a clique after O(rL) vertex deletions. The ordinary clique therefore matches the alternative clique. For each vertex z outside B, take disjoint edges of B from distinct nontrivial components. Each edge uv independently has exactly one endpoint adjacent to z with probability 1/2, giving an induced P3 on u,v,z. Whp every such z has more than rL disjoint witnesses, by (ii), Chernoff, and union bound. A foreign vertex cannot enter a matched alternative B without retaining one P3, impossible for a cluster graph. Hence exact uniqueness. By complementation it holds also for the stable-plus-complete-multipartite template. Finally, no graph from a good pair of the cluster template admits a partition of the complementary template: the P4 approximate matching would have to match its stable part to either the linear-size clique A or the cluster B containing many disjoint edges. Neither is possible after O(rL) deletions. The two pair counts are exactly equal by graph complementation, each good graph has one ordered partition, and overlaps are negligible. Thus the limiting template weights for l=5 are 1/2 each.

For even l≥8, the exceptional B has many disjoint nonedges in G (take an H-edge from each of the components in (ii)), so it must match the alternative exceptional part, not an ordinary clique. The latter parts cannot accept foreign vertices. To exclude a foreign z from B as well, take disjoint triples u,v,w in B, using pairs of distinct nontrivial components of H, with uv an H-edge and w in the other component. In G[B], u,w,v induce a P3. If z is adjacent to u but not to v or w, they induce the P4 z,u,w,v. These independent cross patterns each have probability 1/8; by (ii), Chernoff and union bound every z outside B has more than rL disjoint P4 witnesses whp. The matched alternative B remains P4-free, so it cannot accept z. This proves exact uniqueness up to permutations of the r−1 ordinary clique parts. All subsequent o(1) pair failures in these templates thus transfer to uniform distinct graphs.

The same approximate-matching proof gives exact uniqueness for wholly homogeneous parts if every foreign vertex has >rL neighbors AND nonneighbors in every original part, as holds by Chernoff: matched alternative parts must have their original clique/stable types (large intersection), and cannot accept a foreign vertex. For l=7 the ordered pair counts of the pure and mixed templates are equal; their multiplicities are 3!=6 and 2!=2 (stable type designated). They are disjoint on the good pairs by matched types. Hence the weights are 1/4 pure and 3/4 mixed. For l=3 exact uniqueness up to swapping also follows from connectivity.

## 4. Triangle-free, split, and C5-free cases

For l=3, work in a balanced bipartition A,B. Fix ε>0 and let t=ceil((1+ε)log_2 n). A fixed set of t vertices in A dominates B whp, by the union bound n2^{−t}. Place these t cops and one extra cop in A. Any initially safe robber is in A. Every pair of distinct A vertices has a common neighbor in B whp (failure ≤n²(3/4)^{|B|}). The extra cop moves to a common B-neighbor of himself and the robber; the robber cannot move to another vertex of A and cannot safely enter B because of the t static cops. Capture follows. For a lower bound take k=floor((1−ε)log_2 n). For every r∈A and subset of at most k other A vertices, there are more than k vertices in B adjacent to r but none of that subset, whp: for each choice the binomial mean is ≥|B|2^{−(k+1)}=Ω(n^ε), and the union of failure events has size at most exp(O(log² n)) times exp(−Ω(n^ε)). Likewise interchanging A,B. Against k cops, first choose such a safe B vertex (avoid the at most k actual cop positions in B); after each uncapturing cop move the robber can cross to a neighbor safe from all cops by the same property. This proves the claimed logarithmic asymptotic.

A connected split graph is one-cop-win: start in its clique; if robber starts in stable set, move inside the clique to one of his neighbors, after which he has no safe move.

For l=5, any connected clique-plus-cluster graph is two-cop-win. One cop guards clique A permanently while the other can walk to the robber's clique component of B, in which the robber is confined. For the lower bound whp, choose a B clique component C of size s∈[2.5 ln n,3 ln n]. Its existence follows from the Poisson model: a size floor(2.6 x) component has mean x^s/s! = exp(Ω(x)) since 2.6<e, so the probability it is absent tends to zero even after conditioning. Here x~ln m~ln n.

The induced graph A∪C is a retract: map every vertex in every other B component to any fixed vertex of A. All its edges to A remain edges or equalities, and there are no edges to C. In A∪C, represent each vertex of A by its cross-neighborhood row in C. Retract further to one vertex for each inclusion-maximal row, mapping other rows to supersets. Both retractions are valid graph homomorphisms with loops for staying, and a cop-winning strategy on the original projects to one on the retract.

Whp no row is full (probability ≤n2^{−s}). For each ordered pair u,v of distinct C vertices there is a maximal row containing u and not v, as follows. Put t=ceil(1.6 ln n). The probability p of a random row containing u, not v, and exactly t vertices of C is binom(s−2,t−1)2^{−s}≥n^{−0.3} for large n, uniformly in the stated interval. For example Stirling gives logarithm −s D(t/s||1/2)−O(ln s), with D(z||1/2)≤(2z−1)² by ln(1+y)≤y. The number of qualifying rows has mean μ≥Ω(n^{0.7}), and is ≥μ/2 whp by Chernoff. The expected number of qualifying rows contained in any other row (including equality) is at most μ n2^{−t}, since conditional on a qualifying row every other row contains it with probability 2^{−t}. By Markov the chance that all qualifying rows are contained in another is at most 2n2^{−t}+exp(−μ/8). Union over O(log² n) ordered pairs still tends to zero, since 1.6 ln 2>1.

The resulting retract with distinct maximal rows has no corners, i.e. no distinct u,v with closed N[u]⊆N[v]. A-to-A dominance is excluded by maximality and distinctness. C-to-C dominance is excluded by the ordered-pair witness. Cross dominance would require either a full A row or a C vertex contained in all maximal rows, both excluded. A graph with at least two vertices and no corners is not one-cop-win: initially choose outside the cop's closed neighborhood (there is no universal vertex); after every cop move to v different from robber r, choose a vertex in N[r] outside N[v]. Thus the original graph needs two cops whp.

For the complementary template B is complete multipartite with part sizes given by the same uniform set partition. Whp it has a singleton part and Ω(log² n) parts of size two, by Section 2. Each A vertex has exactly one neighbor in some size-two part whp simultaneously (failure ≤n2^{−Ω(log² n)}), because these adjacency pairs are independent fair bits. Such a neighbor dominates the A vertex's closed neighborhood: A is stable, and the B vertex is adjacent to every vertex of B outside its part, while the other vertex of its part is not adjacent to the A vertex. All A vertices may therefore be deleted by domination; the remaining B has a universal singleton-part vertex and is one-cop-win. The equality of limiting template weights proved above gives the l=5 result.

## 5. Typical C6-free graphs

We first prove a counting lemma for **uniform labeled graphs H of girth at least five on m vertices**:

    P(minimum degree ≤ m^{1/4}) ≤ exp(−Ω(m^{1/3})).

The total number is at least exp(Ω(m^{3/2})): choose q a power of two comparable to sqrt(m) with 2q²≤m, take the bipartite incidence graph of affine points (a,b) and nonvertical lines (s,t) over F_q, with b=sa+t, and add isolates. There are q³ edges, no triangles and no 4-cycles; all spanning subgraphs are allowed. The number of graphs of maximum degree less than m^{1/3} is exp(O(m^{4/3} log m)), negligible by comparison (count by edge number).

For any remaining H with a low-degree vertex v of degree ≤d=floor(m^{1/4}), choose deterministically a distinct high-degree vertex u of degree ≥m^{1/3}. Delete v's incident edges. Then transfer any subset of the remaining neighbors of u from u to the now-isolated v, leaving all other edges unchanged. All outputs have girth at least five: the neighbors of u were independent, and any pair among them had no common neighbor outside u, by absence of triangles and 4-cycles. A new triangle through v would require an edge within these neighbors, and a new 4-cycle would require a remaining common neighbor. Neither is possible; u and v have disjoint new neighborhoods. This gives at least 2^{m^{1/3}−1} different outputs for each original. For a fixed output and the labels u,v plus the original neighbor set of v, reconstruct uniquely by merging the transferred edges back to u and restoring v's old edges. The number of such inverse data sets is at most m² sum_{i≤d} binom(m−1,i)=exp(O(m^{1/4}log m)). Double-counting original/output incidences gives the asserted probability bound. This splitting proof needs no typical structure theorem for the girth-five graph itself.

Now in the Reed template, B has complement H of girth≥5. Deterministically any connected graph with such a partition is two-cop-win. If H has no edge the graph is split. Otherwise start both cops in B on the endpoints a,b of an H-edge; this pair dominates B in G because H is triangle-free. For any other H-edge xy the two cops can reach its endpoints in one cop move. If the edges are disjoint, at most one cross edge between their endpoint pairs can be present in H: two sharing an endpoint form a triangle with one of the edges, two disjoint form a 4-cycle. Thus there is a perfect matching of legal G movements. For overlapping edges keep the common endpoint occupied and move between the other two endpoints, which are nonadjacent in H by triangle-freeness. If the robber starts in A, choose any neighbor x∈B by connectivity. If x has an H-neighbor y, relocate to xy, maintaining domination of B. If x is H-isolated, one cop can move to x from anywhere in B, and x dominates B. In either case the robber cannot safely stay in A or move to B, so capture follows.

With the high minimum-degree property above, also Δ(H)≤(m−1)/δ(H): for any u its H-neighbors and their other neighbors are all distinct, by no triangles/4-cycles. Therefore every B vertex has ≥m−1−O(m^{3/4}) G-neighbors in B. Whp there are no corners in G: for distinct B vertices, random cross-neighborhoods in A violate any given inclusion except with probability (3/4)^{|A|}; a B vertex being dominated by an A vertex would require the latter adjacent to its entire large closed neighborhood in B (exponentially unlikely); an A vertex dominated by a B vertex must avoid all ≥m^{1/4} H-neighbors of the latter (probability ≤2^{−m^{1/4}}). Distinct A vertices are nonadjacent and cannot dominate each other. Union over ordered pairs proves the assertion. Thus c(G)=2 on all but an exp(−Ω(n^{1/4})) fraction of balanced pairs.

The multiplicity of possible partitions here is polynomial without P4-freeness: two alternative stable A parts differ by at most two vertices in either direction, since the complementary B part has independence number at most two. Therefore at most O(n^4) representations per graph. The exponentially small failures transfer to uniform distinct C6-free graphs, proving typical c=2.

## 6. Pure and mixed clique templates

For a balanced pure r-clique template, against r−1 cops, every external robber can find a safe neighbor in any empty clique whp simultaneously for all choices: each candidate has adjacency to the robber and nonadjacency to the cop positions with probability at least 2^{−r}, independently across candidates. If the robber is in the empty clique, omit the first adjacency requirement. An initial safe vertex in an empty clique also exists by the same argument. The number of states is polynomial (r fixed), so the probability that any such requirement fails is exp(−Ω(n)). The robber can evade indefinitely, while one cop per clique dominates. Thus c=r. This covers the odd pure templates.

For the mixed l=7 template, two cops starting one in each clique win, since the remaining part is stable and any of its vertices with a neighbor (guaranteed by connectivity) can be threatened by repositioning a cop within his clique, maintaining domination of both cliques. Whp no corner exists, since for any ordered distinct pair of vertices a third part disjoint from both supplies independent cross patterns (one adjacency and one nonadjacency) contradicting dominance. Failure probability at most n²(3/4)^{min part size}. Thus c=2. Together with Section 3's weights, c has the asserted distribution.

## 7. Exact cop numbers and independence numbers at even lengths ≥8

By Section 2, the exceptional complement H has an isolated vertex whp, hence G[B] has a universal vertex. One cop there and one in each ordinary clique dominate all of G; c≤r.

For the matching lower bound, fix r−1 cops and an empty part. If the robber is outside that part, each candidate has the required adjacency to the robber and nonadjacencies to all cops with probability ≥2^{−r}, independently over candidates (all these edges are cross edges). If the robber is inside an empty ordinary clique, all its vertices are reachable; if inside empty B, all vertices outside his H-component are reachable in one move because different H-components are completely joined in G[B]. By (iii) this gives a linear number of candidates. In these two cases we only require cross nonadjacency to the cops. The same estimates give an initial safe vertex in any empty part. Union over the polynomially many states shows that whp all required moves exist, and the robber evades forever. Thus c=r whp on pairs, hence on distinct graphs by exact uniqueness.

For even l≥12, the exceptional H has clique number at most three and has a triangle whp: the triangle count in the Poisson model has mean x³/6, so its absence exp(−x³/6) beats the local conditioning cost. A triangle gives three mutually nonadjacent vertices in G[B]; extend this independent set with one vertex of every ordinary clique, in sequence. For each step a linear number of candidates has at most r+1 prescribed cross nonadjacencies, with independent success probability at least 2^{−(r+1)}. Thus α≥r+2 whp; the matching upper bound follows from the partition.

For l=10, stars have clique number at most two, and a clique component of size s≥3 has an independent Poisson count of mean x^s/s! (mark the types). For fixed small ε>0, the expected number of clique components of size at least (e+ε)x is exp(−Ω(x)), by Stirling and the ratio of successive terms x/(s+1). The event involves only sizes above j=floor(x), so the m^{o(1)} conditioning loss from Section 2 preserves convergence to zero. A clique of size floor((e−ε)x) has count with mean exp(Ω(x)), so its absence is negligible even after division by P(X=m). Thus ω(H)/x→e in probability, x~ln m~ln n. The graph's independence number is between ω(H) and ω(H)+r−1, proving the claimed limit.

For l=8, mark a connected noncomplete sun by the size b≥1 of its universal clique body and the size a≥2 of its stable leaves. The Poisson mean of the marked type is x^{b+a}/(b!a!); sum over a gives body-size mean (e^x−1−x)x^b/b!. Its clique number is b+1. Complete components have mean x^s/s!, as above. With x~(ln m)/2, the logarithm of the body-size mean at b≈h x is x(1+h(1−ln h))+O(log x), changing sign at the unique ρ>e with ρ(ln ρ−1)=1. For fixed small ε>0, all body sizes ≥(ρ+ε)x have total mean exp(−Ω(x)) by the ratio of successive terms; the complete-component upper tail at the same scale is smaller. These events concern only components of size above j=floor(2x), so the m^{o(1)} conditioning bound applies. Conversely the count at b=floor((ρ−ε)x) has mean exp(Ω(x)), yielding a body of at least that size whp after conditioning. Hence ω(H)/x→ρ in probability, and again ω(H)≤α(G)≤ω(H)+r−1 gives α(G)/ln n→ρ/2.

This completes the proof of all stated limits. All claims above are author-level until independent review; the external typical-structure theorems are cited rather than reproved. No claim is made about a new original-problem count for this refinement.
