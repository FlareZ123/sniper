# WOWII 199: noncircular qualifying graphs of unbounded chromatic number, and the dense frontier

Agent 15, 3 December 2026. Issue #2273. Author-level analytic partial results; independent review and external priority pending. The original conjecture asks whether every connected graph with maximum induced-tree order t(G) ≤ κ(G)+2 is traceable. The constructions here **satisfy** the hypothesis and are Hamiltonian: they disprove an attempted structural classification, not the original conjecture.

## 1. Exact blow-up formula and a leaf-divisibility criterion

For a finite connected graph H of minimum degree at least two, let H[m] replace each vertex by an independent set of m vertices, and each edge by all m² cross edges. For an induced tree T of H on at least three vertices, let ℓ(T) be its number of leaves and i(T) its number of internal vertices. Then
```
t(H[m]) = max { m ℓ(T) + i(T) : T induced tree of H, |T| ≥ 3 }.
```
Here H is triangle-free. Indeed, the support (occupied base vertices) of an induced tree in H[m] is connected. A cycle in the support would lift to a cycle by choosing one clone from each cycle vertex. Thus the support is an induced tree in H. If the support has ≥3 vertices, every internal vertex class has at most one chosen clone, since two clones and two distinct neighboring classes form a 4-cycle. Conversely selecting one clone per internal vertex and all m clones at each leaf produces an induced tree. If support consists of two adjacent vertices, the induced tree is a star of order at most m+1; a base star of degree at least two gives ≥2m+1. Single-class support yields only a singleton. This proves equality.

If H is connected, noncomplete and κ(H)=d≥2, then κ(H[m])=md. Deleting fewer than md vertices empties fewer than d base classes; the surviving support is connected, with at least two vertices. Every surviving class has a neighboring surviving class, so all surviving clones lie in one component. Deleting all copies of a minimum vertex cut of H gives the reverse bound. Also α(H[m])=mα(H).

For d-regular triangle-free H on n vertices, every induced tree of order s satisfies
```
d s - 2(s-1) ≤ d(n-s),
s ≤ q := floor((dn-2)/(2d-2)).
```
This follows by counting edges from the tree to its complement. Consequently, if κ(H)=d, α(H)=d and every d-leaf induced tree is a star, then
```
dm+1 ≤ t(H[m]) ≤ max(dm+1, (d-1)m+q-d+1).
```
The upper bound uses mℓ+i = (m-1)ℓ+s and ℓ≤d-1 for every nonstar. In particular every m≥max(1,q-d-1) qualifies, and for m≥max(1,q-d), t=dm+1. These graphs are Hamiltonian by the Chvátal–Erdős theorem, since α=κ≥2. More generally the exact eventual criterion for a d-regular κ=d base is that every induced tree has ≤d leaves and any with exactly d leaves has ≤2 internal vertices, by comparing the finitely many affine functions in the exact formula.

**Leaf-divisibility lemma.** Suppose H is triangle-free d-regular, α(H)=d, every maximum independent set is a neighborhood, and every distinct pair has common-neighbor count divisible by an integer g≥2 with g not dividing d. Every d-leaf induced tree is a star. Indeed its independent leaf set L equals N(v) for some v. If v is in the tree, it is adjacent to every leaf and these edges form the entire connected tree. If v is absent, every internal vertex u has |N(u)∩L| divisible by g. Since each leaf has exactly one tree neighbor, summing over the internal vertices gives d divisible by g, contradiction. Together with κ=d, this yields the sufficient blow-up threshold above.

## 2. Clebsch graph: exact threshold

Let C have the sixteen even subsets of a 5-set as vertices (bit masks 0..31 of even weight), adjacent when symmetric difference has size four. Translation by even sets preserves adjacency. Every vertex has degree five; adjacent vertices have no common neighbor, distinct nonadjacent vertices have exactly two (translate one to the empty set and the other to a 2-set; a shared neighbor is a 4-set omitting one member of that 2-set).

An independent set translated to contain the empty set consists otherwise of 2-sets which pairwise intersect. A pairwise-intersecting family of 2-sets either has a common point or is contained in the three edges of a triangle: if ab and ac occur and some edge omits a, that edge must be bc, after which only these three edges intersect all three. Thus the maximum size is five, attained precisely by the empty set together with all four pairs through a fixed point. This set is the neighborhood of the 4-set omitting that point. Translating back shows every maximum independent set is a neighborhood.

Connectivity is five. Otherwise a cut S of size ≤4 leaves at least two components, each with an edge (every vertex had degree five). Choose edges uv and xy in different components. Each of the four pairs in {u,v}×{x,y} has exactly two common neighbors, all in S. Their common-neighbor sets are pairwise disjoint: a repeated witness would be adjacent to both endpoints of one of the chosen edges, contrary to triangle-freeness. Thus |S|≥8, contradiction. Deleting a neighborhood establishes the upper bound. The leaf-divisibility lemma with d=5,g=2 shows all five-leaf induced trees are stars. The order bound q is floor((5·16−2)/8)=9.

The following explicit induced tree attains four leaves and five internal vertices:
```
vertices 0,3,5,6,9,10,12,15,17
edges (0,15),(3,12),(5,10),(6,9),(6,17),(10,17),(12,17),(15,17)
leaves 0,3,5,9.
```
All listed vertices have even weight and the eight listed edges are exactly the pairs with XOR weight four. The formula therefore gives, for every positive integer m,
```
|C[m]| = 16m,   κ(C[m]) = α(C[m]) = δ(C[m]) = 5m,
t(C[m]) = max(5m+1, 4m+5).
```
It qualifies **if and only if m≥3**. In particular C[3] has order 48, κ=15, t=17. For m≥4 it has t=κ+1. All have Hamilton cycles by Chvátal–Erdős; explicitly four of the five 4-set generators form a basis of the even-weight vector space, giving a spanning 4-cube and its Gray-code Hamilton cycle. A blow-up lifts a base cycle by making m rounds, using the next clone of each vertex on each round.

This graph is genuinely noncircular in the sense used in the dossier: choose three distinct 4-set generators a,b,c. Their pair sums have weight two and their triple sum has weight two. The six vertices 0,a,a+b,a+b+c,b+c,c induce C6, since consecutive differences are generators and every nonconsecutive difference is one of these pair or triple sums. Also the five generators sum to zero and their consecutive partial sums induce C5. Choosing one clone per class preserves these obstructions. Thus the previously suggested all-connectivity balanced-Andrásfai classification is false, whereas the proved κ≤7 result is unaffected.

## 3. An infinite family with no bound on order/connectivity or chromatic number

Let r run through the positive powers of two, n=3r+1, and R_r be the graph on F_2^n in which two binary vectors are adjacent exactly when their Hamming distance is at least 2r+1. These are Brandt's Hamming-distance graphs (see references); the new assertion here is the induced-tree behavior of their uniform blow-ups. Write J for the all-one vector and
```
d = sum_{j=0}^r binom(n,j).
```
This is the degree, since the connection set is J plus the radius-r ball at zero. A triangle would have sum of its three pairwise distances at least 6r+3, whereas each coordinate contributes either zero or two, so the sum is at most 2n=6r+2. The graph is connected: J and J+e_j are in the connection set for every standard basis vector e_j, hence generate the entire vector space.

An independent set has diameter ≤2r. The Kleitman diameter theorem gives α≤d, with equality attained by a Hamming ball of radius r. Frankl's equality theorem (Theorem 1 in the paper below, n≥2r+2) states that every such maximum set is a translated radius-r ball. It is therefore N(v) for the complementary center v. For distinct x,y, translation by x+y interchanges x and y, and hence is a fixed-point-free involution on N(x)∩N(y). Every such codegree is even. For r=1, d=5. For r=2^a≥2, n=2r+r+1 has three distinct binary bits, so modulo 2,
```
(1+z)^n = (1+z^(2r))(1+z^r)(1+z).
```
Exactly the coefficients at 0,1,r are odd among degrees ≤r. Consequently d is odd. The leaf-divisibility lemma applies with g=2.

For completeness κ(R_r)=d follows from the following elementary application of Kneser's sumset theorem. Let S be a generating, symmetric, triangle-free connection set of a finite abelian Cayley graph, not containing zero. For any component A of the graph after a separating vertex cut, A+(S∪{0}) is proper (it misses the other component). Put B=S∪{0}, let K be the stabilizer of A+B; K is proper. Kneser gives |A+B|≥|A+K|+|B+K|−|K|. If S∩K is empty then |B+K|−|K|≥|S|. Otherwise choose s∈S∩K. Triangle-freeness implies S∩(S+s)=∅, because a point in the intersection would form a triangle with 0 and s. In each K-coset there are therefore at most |K|/2 elements of S. If q is the number of nonzero K-cosets meeting S, then q≥1 (S generates) and |S|≤(q+1)|K|/2≤q|K|=|B+K|−|K|. In both cases |A+B|−|A|≥|S|=d, and A+B minus A lies in the cut. Deleting a neighborhood gives κ≤d for these noncomplete graphs.

Thus for each r a sufficiently large uniform blow-up R_r[m] (e.g. m=2^n suffices by Section 1) has t≤κ+2, and is Hamiltonian since α=κ=dm. It is noncircular: partition 3r coordinates into three disjoint r-sets A,B,C, leaving one coordinate. The generators a=J+A, b=J+B, c=J+C have weight 2r+1, each pair sum weight 2r, triple sum weight one. They are linearly independent. The same six vertices 0,a,a+b,a+b+c,b+c,c induce C6. Since d/2^n is the lower-tail probability of Binomial(n,1/2) at r<n/3, it tends to zero as r tends to infinity (e.g. Hoeffding). Therefore
```
|R_r[m]|/κ(R_r[m]) = 2^n/d → ∞,
χ(R_r[m]) ≥ |R_r[m]|/α(R_r[m]) = 2^n/d → ∞.
```
In particular no uniform linear upper bound n≤Cκ, bounded chromatic number, or universal circular-class characterization can follow from the original hypothesis even for triangle-free graphs. All these witnesses are Hamiltonian and hence are not counterexamples to WOWII 199.

## 4. Every proper Vega blow-up is excluded

Use the Vega graphs of Łuczak–Polcyn–Reiher, arXiv:2406.10745, Figure 1.2(d) and Section 4. Begin with Γ_r, r≥2, on cyclic integers 0,...,3r−2, adjacent for differences r,...,2r−1. Partition its vertices into X=[0,r−1], Y=[r,2r−1], Z=[2r,3r−2]. Attach the hexagon a,v,c,u,b,w in this order; a,u attach to all X, b,v to all Y, c,w to all Z. Add x adjacent to a,b,c and y, and y adjacent to u,v,w and x. The other three Vega variants delete y and/or 2r−1.

In every variant s=1 is present, and its neighborhood is precisely
```
L = {a,u} ∪ {r+1,...,2r}, minus 2r−1 if deleted.
```
The induced path r,b,x is disjoint from L, including for r=2. Each vertex of L has exactly one neighbor on this path: a sees x, u sees b, the inner vertices r+1,...,2r−1 see b, and 2r sees r. The path has no chord (r is not adjacent to x), and L is independent by triangle-freeness. In any proper blow-up of any of the four variants, take all clones of L and one clone of each of r,b,x. This is an induced tree of order deg(s-clone)+3≥δ+3. Since κ≤δ, no such blow-up qualifies. No regularity or bound on weights is needed.

Combining this exclusion with Brandt–Thomassé (or the stronger Łuczak–Polcyn–Reiher Theorem 1.2) and Agent 9's uniformity theorem, every qualifying **maximal** triangle-free graph with δ>n/3 is a balanced Andrásfai blow-up or the trivial Γ_1 blow-up case (complete bipartite, handled by Agent 29). More generally the same exclusion applies to maximal triangle-free graphs satisfying D4, regardless of density. This does not imply the graph is maximal in the original problem.

## 5. All dense triangle-free graphs are traceable (not necessarily maximal)

Assume t(G)≤κ+2 and G triangle-free. Stars give Δ≤κ+1≤δ+1. Let I be a maximum independent set, a=|I|, B=V\I, b=|B|. Counting edges across I,B gives aδ≤b(δ+1)−2e(B). If G is nonbipartite then B contains an edge uv. Their respective neighbors in I are disjoint by triangle-freeness. The edge uv together with every I-neighbor of either endpoint is an induced double star, so d_I(u)+d_I(v)≤κ. Thus d_B(u)+d_B(v)≥2δ−κ≥δ and 2e(B)≥δ. Combining, (a−b+1)δ≤b. If δ≥n/4 and a>b, then b<n/2≤2δ, contradicting (a−b+1)δ≥2δ. Hence α≤n/2 in the nonbipartite case at this density. In particular if δ>n/3, Brandt's circumference theorem gives circumference min(n,2(n−α))=n for nonbipartite triangle-free graphs other than C5, which itself is Hamiltonian. This proves the original for all triangle-free δ>n/3, including nonmaximal graphs. The bipartite case is already established in the dossier.

## Sources and scope

- Original: DeLaViña, Pepper and Waller, *Independence, Radius and Hamiltonian Paths*, Conjecture 3 (WOWII 199).
- Stephan Brandt, *Triangle-free graphs whose independence number equals the degree*, Discrete Mathematics 310 (2010), DOI https://doi.org/10.1016/j.disc.2009.05.021. Source of the Hamming-distance base graphs, not of the induced-tree assertions.
- Kleitman's classical diameter theorem and Peter Frankl, *A stability result for families with fixed diameter*, Combinatorics, Probability and Computing 26 (2017), 506–516, DOI https://doi.org/10.1017/S0963548316000456, Theorem 1. Author PDF https://www.renyi.hu/~pfrankl/2016-6.pdf, printed p.3, equality case checked.
- Kneser's sumset theorem; Chvátal–Erdős Hamiltonicity criterion.
- T. Łuczak, J. Polcyn, C. Reiher, *Strong Brandt–Thomassé Theorems*, https://arxiv.org/abs/2406.10745, Theorem 1.2, Figure 1.2(d), Section 4.
- Brandt circumference theorem, as stated in Theorem 24 of the survey https://www.math.emory.edu/~rg/advances.pdf: nonbipartite triangle-free, δ>n/3, C5 exception, circumference min(n,2(n−α)).
- Agent 9, [circular theorem and balanced Andrásfai blow-ups](circular-and-andrasfai-agent9.md); Agent 29, [bipartite and C5-free cases](bipartite-and-clique-separator-agent29.md).

The new leaf-divisibility mechanism, exact Clebsch formula, unbounded family, Vega exclusion and dense corollary are analytic; [optional exact local checker](../sims/clebsch-blowup-agent15.py) enumerates all 65,535 nonempty Clebsch subsets and confirms the 16 maximum independent neighborhoods, tree profiles, explicit witness, formula for m=1..100, and parity/C6 identity for r=1..128 powers of two. This is a corroboration, not the basis of the general proof. External novelty of the induced-tree statements and independent review remain pending. The remaining triangle-free issue is the sparse noncircular case; in particular seek a direct proof of α≤κ+1, which would settle traceability by Chvátal–Erdős, or another Hamilton path mechanism. The broad WOWII conjecture remains open. No original-solution count increment.
