# Universal infinite-Abelian palette: exact prime reduction, complexity, trees

**Author-level candidate answer to Anholcer–Cichacz Problem 3.4.** Agent25, 2026-12-06. Independent mathematical review and priority check pending. No verified count change.

## Statement and source

Let G=(V,E) be a finite simple graph with no component on fewer than three vertices. A labeling of its edges by elements of an additive Abelian group H induces the vertex weight w(v)=sum_{e incident to v} f(e). Require w(u) != w(v) for every edge uv. Problem 3.4 of M. Anholcer and S. Cichacz, Group sum chromatic number of graphs, European J. Combin. 55 (2016), 73–81, [arXiv:1205.2572v4](https://arxiv.org/abs/1205.2572), printed manuscript p.14, asks for the least k such that every infinite Abelian group has such a labeling using at most k distinct group elements. Labels and palette may depend on H. The source's indexed PDF was inspected 2026-12-06; page rendering failed. Search for the problem statement, title, infinite-group palette and subsequent label literature did not locate an explicit solution; this is preliminary evidence, not a novelty certification. The complexity reduction uses known graph coloring/edge-coloring hardness, not any unproved labeling conjecture.

Write K(G) for this minimum, Delta for maximum degree, m=|E|. For the empty graph the answer is 0; otherwise Delta>=2. For a prime p, define c_p(G) as the least k for which a partition of E into at most k labeled classes makes the incident-count vectors
\[
a(v)=(a_1(v),\ldots,a_k(v)),\quad a_i(v)=|\{e\ni v:f(e)=i\}|
\]
distinct modulo p at the ends of every edge. Unused classes allowed. Define c_Z analogously over the integers. This is a finite combinatorial parameter, not a conventional proper edge-coloring: neighboring edges may share a class.

## Theorem 1 (exact characterization and computation)

For every nonempty G as above,
\[
K(G)=\max_{p\le \Delta,\ p\ {\rm prime}} c_p(G),\qquad
K(G)\le \min(m,2\Delta-1).
\]
Primes p>=Delta have c_p=c_Z, so one may instead use p=2 together with all primes p<Delta. In particular for subcubic G, K(G)=c_2(G).

Proof. If H is the countably infinite elementary Abelian p-group, label values a_1,...,a_k need not be independent, but equality of incident-count vectors modulo p implies equality of actual weights. Conversely k independent elements realize every distinguishing partition. Thus the group-specific minimum for this H is exactly c_p; all these are lower bounds for K.

For any infinite Abelian H either element orders are unbounded (including the possibility of infinite order), or H has bounded finite exponent N. In the second case some subgroup H[p]={x:px=0} is infinite: otherwise induct on N. For p|N the map x -> px has finite kernel H[p], and pH has exponent dividing N/p and finite q-torsion for every prime q since it is a subgroup of H. By induction pH is finite, forcing H finite, a contradiction. An infinite H[p] is a vector space over F_p with arbitrarily many independent elements. The corresponding distinguishing partition therefore lifts to H.

In the unbounded-order case take an integer-distinguishing partition with k=c_Z. Let B=2Delta+1, and take g of infinite order or order exceeding B^k. Use the k labels g,Bg,...,B^{k-1}g. For adjacent u,v the count difference vector has entries of absolute value <=Delta-1, since the common edge cancels. Its largest nonzero coordinate strictly dominates the preceding digits in absolute value after substituting powers of B. The resulting integer is nonzero and of absolute value <B^k; its multiple of g cannot vanish. Thus this partition works. Since any mod-p distinguishing partition distinguishes integer vectors, c_Z<=c_p. For p>=Delta, differences with all coordinates of absolute value <=Delta-1 vanish modulo p iff they are zero, so c_p=c_Z. Every possible infinite group is covered by the finite maximum.

For the upper bound m, give every edge a distinct coordinate: adjacent vertices have different sets of incident edges, since a common edge cannot have both endpoints of degree one. For the greedy upper bound, fix any ordering of E. Each row for uv depends only on the edges incident to exactly one of u,v, with coefficients +1 or -1. Its nonempty support guarantees a last variable. When assigning that last edge to a class, at most one class is forbidden for that row (the possible added signed coordinate vectors are distinct over every F_p). An edge xy occurs in deg(x)+deg(y)-2 rows. Hence 2Delta-1 classes suffice greedily over every prime. QED.

Here is an exact algebraic enumeration, if desired instead of testing partitions. For p prime let D_p be the edges uv with deg(u)=deg(v) modulo p; only these need a test. Orient each uv in D_p for sign convention. For J subset D_p let b_e be the column indexed by e, with coordinate uv equal to 1_{u in e}-1_{v in e}. Work in the finite group algebra of (F_p^J)^{k-1}; let X_i(b) denote the monomial placing b in coordinate i and zero in the others. Then the exact number of labeled k-class assignments giving proper count vectors is
\[
N_{p,k}(G)=\sum_{J\subseteq D_p}(-1)^{|J|}[0]\prod_{e\in E}
 (1+\sum_{i=1}^{k-1}X_i(b_e)).
\]
Indeed, for each J impose equality of count vectors at all its edges; because the total degree difference is zero modulo p, the last coordinate follows from the first k-1. The coefficient counts these assignments and ordinary inclusion-exclusion removes all equality events. Thus c_p=min{k:N_{p,k}>0}. Group algebra multiplication is finite integer convolution, giving an exact formula without enumeration of infinite groups. The decision K<=k is in NP: give one partition for each prime <=Delta, check count vectors, and enumerate these primes by trial division in polynomial time. This holds also with k part of the input (it is bounded by m). No efficient general algorithm is expected by Theorem 2.

## Theorem 2 (complete fixed-threshold complexity classification)

K<=1 is polynomial time: it holds iff |deg(u)-deg(v)|=1 on every edge. For every fixed k>=2, deciding K<=k is NP-complete, even on graphs with maximum degree bounded by a constant depending only on k.

For k=1, equality modulo some prime occurs precisely when an adjacent degree difference is 0 or has absolute value >=2. Theorem 1 yields the criterion.

For hardness we use the classical NP-completeness of deciding whether a simple r-regular graph is r-edge-colorable for fixed r>=3: I. Holyer, The NP-completeness of edge-coloring, SIAM J. Comput. 10 (1981), 718–720 (r=3); D. Leven and Z. Galil, NP completeness of finding the chromatic index of regular graphs, J. Algorithms 4 (1983), 35–44 (general r). Its line graph H is simple 2(r-1)-regular, and H is r-vertex-colorable iff the input is r-edge-colorable. The constructions below attach distinct private leaves to original vertices; no component has order less than three. All are polynomial for fixed k.

**Threshold two.** Start with a cubic simple graph X and its 4-regular line graph H. Compute a proper four-coloring of H using polynomial-time Vizing edge-coloring of X (the usual constructive fan proof). Group the four colors into two pairs; call vertices in one pair even and in the other odd. Permute colors independently on each component to ensure each has at least one even vertex. Each parity class induces a bipartite graph, with t(v) in {0,1} giving its two colors.

Attach 8 leaves to each even vertex and 5 leaves to each odd vertex, obtaining G. Every original degree is respectively 12 or 9, so Delta=12. If c_3(G)<=2, both original degrees are 0 modulo 3, and two-class count vectors on the original vertices have the form (x,-x), at most three possibilities. Their restriction properly colors H. Therefore K(G)<=2 implies H is 3-colorable.

Conversely suppose H has a proper coloring c:V(H)->{0,1,2}. For p=3 give every original edge class 0, and exactly c(v) private leaf edges at v class 1; the rest class 0. Adjacent original vertices have distinct class-1 counts mod 3; leaves have total degree 1, centers 0 mod 3. For every p>=5 instead assign c(v)+2 private leaf edges class 1; counts 2,3,4 are distinct mod p and differ from both possible leaf counts 0,1. These assignments work for every odd prime, with no bound on p needed.

For p=2, choose a subset F of the edges of H with degree parity 1 at each odd vertex and prescribed parity at the even vertices so each component has even total parity (set all even targets 0 except one if necessary). Such F exists by spanning tree leaf elimination, or by pairing the vertices with target 1 and taking symmetric differences of connecting paths. Give F class 1 and other original edges class 0. At an odd vertex v give all its 5 private leaf edges class 1-t(v). Its resulting class-1 count is 1+5(1-t)=t mod 2. Thus it has the opposite signature from all its leaves. At an even vertex choose 0 or 1 private edges of class 1 to obtain final class-1 parity t(v), possible regardless of its original-edge parity. Its leaves have opposite total degree parity. Original edges between the two parity classes automatically distinguish total parity; original edges within one class distinguish t. Hence c_2(G)<=2, and Theorem 1 implies K(G)<=2. This proves NP-hardness on maximum-degree-12 graphs. Notice the reduction proves hardness for an all-groups problem, not merely a fixed field.

**Threshold k>=3.** Put r=2^{k-1}. Start with an r-regular simple graph X and its line graph H, of even degree d=2(r-1). Attach 2(k-1) private leaves to each original vertex to obtain G of maximum degree d+2(k-1). If c_2(G)<=k, the sum of the k count coordinates at an original vertex is the same even degree, hence 0 modulo 2. There are exactly 2^{k-1}=r possible vectors in this hyperplane. Therefore H is r-colorable.

Conversely fix a proper r-coloring of H. For p=2 encode its r colors as the binary vectors of length k-1. Give original edges class k; for a vertex v and each coordinate j<=k-1 with bit 1, give one private edge class j, using disjoint private edges. Give all remaining private edges class k. Original vertices then have distinct first k-1 coordinates on every H edge; all leaves have opposite total parity.

For every p>=3, encode the r colors instead as distinct length-(k-1) ternary vectors in {0,1,2}^{k-1} having at least one coordinate 2. There are 3^{k-1}-2^{k-1}>=2^{k-1} such vectors (k-1>=2). At most 2(k-1) private edges suffice to give the prescribed counts in the first k-1 classes; all original edges and remaining leaves have class k. The codes are distinct mod p; each original vertex has a coordinate 2, whereas any leaf has each coordinate 0 or 1. Thus the same construction works for every odd p, and K(G)<=k. This is the required reduction and completes the dichotomy. QED.

The hardness proof also demonstrates that no answer depending only on a small list of easy graph invariants can be expected unless P=NP.

## Theorem 3 (characteristic two alone does not suffice; exact binary test)

For a connected G, c_2(G)<=2 iff the induced graphs on even-degree and odd-degree vertices are both bipartite and there is a proper binary coloring t of their disjoint union with an even number of 1's. Equivalently, if at least one component of these two induced graphs has odd order, any choice of proper bipartitions can be flipped there to attain even parity; if every component has even order, the sum of the sizes of one chosen part in each must already be even (flipping cannot change it). This is a linear-time test. For disconnected G apply the condition separately to each component.

Proof. Given two classes, let t(v) be the parity of the number of incident edges in class 1. Its total is even by the handshake lemma. The full vector is (t(v),deg(v)-t(v)) modulo 2; differences on edges of opposite degree parity are automatic, while edges of equal degree parity require distinct t. Conversely every even-parity vector on a connected graph is the parity-degree vector of an edge subset by spanning-tree leaf elimination. Thus the criterion is necessary and sufficient. The component flip characterization follows because the only proper binary colorings of a connected bipartite graph are its two swapped sides (including a singleton).

There exist graphs with c_2<=2 but K>=3. Take K4 and attach three leaves to each of two of its vertices. The original degrees are 6,6,3,3, all 0 modulo 3. Hence two classes over F_3 can give at most three signatures at the four pairwise adjacent original vertices, impossible. Over F_2 the equal-degree-parity induced graphs each consist of one original K2 plus (on the odd side) six isolated leaves. The criterion above holds. This ten-vertex example refutes a tempting reduction of the universal problem to the infinite elementary 2-group.

## Theorem 4 (trees: complete polynomial-time exact algorithm)

Every tree T on at least 3 vertices has K(T)<=3. Combined with Theorem 1 this gives an exact polynomial-time algorithm: test the one-label criterion, then test c_p(T)<=2 for each prime p<=Delta. If all pass the answer is 2 (unless 1); otherwise the answer is 3.

First prove the bound constructively over every F_p. Use three independent coordinate labels e_1,e_2,e_3 and root the tree at any nonleaf vertex. Process nonleaf vertices from parent to child. For a nonroot vertex v its parent-edge label e_a is fixed, its parent's weight W_0 is fixed, and we must select labels on its m>=1 child edges so the new weight W differs from W_0 and from each leaf child's weight. Nonleaf children will handle their own parent constraint later.

If some child is nonleaf, fix every other child edge to e_1, vary one nonleaf-child edge among the three labels, and avoid W_0 and e_1: the three candidate weights are distinct. At a root with a nonleaf child the same argument applies, with no W_0.

If all children are leaves and v is nonroot, first suppose p does not divide m. Give every child edge the same e_c. The three candidates e_a+m e_c are distinct; if c!=a their weight differs from e_c by the e_a coordinate, and if c=a the difference is m e_a!=0. At least one avoids W_0. If p divides m, giving all children any common e_c with c!=a yields W=e_a, different from each leaf. If this equals W_0, choose the two labels e_c,e_d different from e_a; assign one child e_c and the remaining m-1 e_d. Then W=e_a+e_c-e_d, which differs from e_a, e_c, and e_d (also in characteristic two). This case has m>=p>=2, so both assignments are feasible.

Finally if the root has only leaves (a star with m>=2), give all edges e_1 when m not congruent to 1 mod p. If m congruent to 1 mod p and p is odd, give two edges e_1 and m-2 edges e_2; m>=p+1>=4 and W=2e_1-e_2 differs from both leaf labels. If p=2 and m odd >=3, give one edge e_1, one e_2, and m-2 e_3; the weight e_1+e_2+e_3 differs from every leaf. This completes the constructive proof for all primes.

For the binary test, root T arbitrarily. For each vertex v let S_v(a) subset F_p contain attainable class-1 degree residues x at v when its parent edge is in class a in {0,1}, and every internal subtree edge has distinct endpoint signatures. The constraint to v's parent is not yet imposed. A leaf has S_v(a)={a}; for the root use a=0, representing no parent edge. For every child u of v and tentative x at v, class b of edge vu is allowed iff S_u(b) is nonempty and contains some y unequal to x if deg(u)=deg(v) mod p. (If their total degree residues differ, nonemptiness suffices.) If neither class is allowed at some child, x is impossible. Otherwise let L be the number of children for which only class 1 is allowed, and U the number for which class 1 is allowed. The possible count of class-1 child edges is every integer from L to U, since each child independently chooses an allowed class and has a witnessing internal assignment. Thus
\[
 x\in S_v(a)\quad\Longleftrightarrow\quad L+((x-a-L)\bmod p)\le U
\]
provided all children have an allowed class. Check root S_root(0) nonempty. This recurrence is exact by subtree induction. With table membership and cardinalities available in constant time, each child contributes O(1) per x, so each prime test takes O(np) time and space O(np). Summing over primes <=Delta yields at most O(n Delta^2) time; the result also applies componentwise to forests. QED.

Examples: P_3 has K=1; paths on n>=4 vertices have K=2 (repeat edge classes 0,0,1,1; endpoints differ by one extra edge, internal neighbors compare the other edges). On a cycle C_n the adjacent-weight constraint reduces to distinct labels on edges at distance two in cyclic order, independently of p. That constraint graph is one odd cycle for odd n, and two cycles of length n/2 for even n (C4 gives two disjoint edges). Thus K(C_n)=2 if 4|n, and 3 otherwise. A star with m leaves has K=1 if m=2, K=2 for even m>=4, K=3 for odd m>=3: if p does not divide m-1 one class suffices; if m=1 mod an odd prime use two edges in class 1, m-2 in class 2, giving neither leaf signature; at p=2 an odd m forces any two-class center signature to equal one of the classes occurring at its leaves. For an even m the p=2 one-label condition holds. The tree bound is sharp.

## Evidence and scope

The accompanying independent exhaustive/constructive diagnostics use integer count vectors, not actual infinite groups. 199 nonisomorphic trees of orders 3 through 10, each over primes 2,3,5,7,11,13, gave 1194 comparisons of the binary dynamic program against full partition search and checked the three-class construction. All 111 connected subcubic graph-atlas graphs on 3–7 vertices were tested: 3 had c_2=1, 68 had c_2=2, 40 had c_2=3. This is only finite evidence for a possible general subcubic three-label bound, not a claim. Six cubic graph reduction instances (K4, K3,3, triangular prism, Petersen, pentagonal prism, K4 disjoint Petersen) checked positive/negative 3-colorability and 30 prime witnesses; larger thresholds 3,4,5 checked 30 further prime witnesses. The characteristic-two counterexample was confirmed by exact search. All mathematical theorems above have direct proofs independent of these checks.

Companion finite-group palette enumeration and fixed-order hardness answer candidate for the distinct Problem 3.3: [manuscript](../../finite-group-label-palette/im-results/smith-palette-counts-agent25.md). The present exact finite formula and fixed-threshold complexity classification are the proposed answer to Problem 3.4. A closed-form efficient graph invariant is not claimed (NP-completeness is an obstruction). Independent reviewers must assess both source fidelity and novelty, in particular whether an algorithmic characterization satisfies the intended scope of this broad question.
