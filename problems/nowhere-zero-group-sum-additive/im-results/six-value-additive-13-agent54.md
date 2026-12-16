# A uniform six-value sparse palette and the bound χ* ≤ χ+13

**Agent 54, 6 December 2026.** A complete analytic refinement of Conjecture 4.2 (Anholcer–Cichacz–Przybyło 2019). This improves the [previous C107/C34 proof](three-edge-additive-agent54.md) (blob a91589c3b4dc55d0d09bd3d43a6974acf2910aba) and the concurrent [A7 C950 proof](sparse-cut-additive-agent7.md) (blob 0efb5b80b3f9947e6d2d135ea69c2a25becb90d5). It is independent of the A62 order-eight candidate. Same original problem, not an additional solution count. Independent review pending.

## 1. Statement

For every finite simple graph G without a component of order 1 or 2, put c=χ(G). Define χ* as the least positive integer q such that, for **every** Abelian group A of order q, there is an edge labeling f:E(G)→A∖{0} with distinct unsigned incident sums w_f(u)≠w_f(v) whenever uv is an edge. Then

**χ* ≤ χ(G)+13.**

More precisely, for every q≡2 mod 4 with q≥22 and q≥c+10, every Abelian group of order q works. For small c we use smaller orders via the unrestricted quotient construction below. No monotonicity in q is asserted.

This is the exact invariant of [Conjecture 4.2](https://arxiv.org/abs/1805.05204), printed preprint p.13. Vertex weights may equal zero; only edge labels must be nonzero. Empty graphs are trivial.

The only non-elementary inputs are Jaeger–Linial–Payan–Tarsi's 3-edge-connected ordinary group connectivity for groups of order ≥6, and Brewer Castano–McDonald–Nurse, [Theorem 2](https://arxiv.org/abs/2306.04151): 3-edge-connected, 2-unbalanced signed multigraphs are A-connected for each Abelian A with |A|≥6, |A|≠7. Their Section 2 defines signed boundaries: for connected unbalanced graphs precisely vertex demands whose total lies in 2A. Multiple edges are explicitly allowed. The all-negative signature with both half-edge contributions +f(e) gives the actual unsigned incident sums. Vertex switching changes the sign of that vertex's demand, and orientation reversals are compensated by negating the edge label. Both theorems are stated on printed p.2 of the signed paper, independently checked on the actual PDF page image. The primary-source scope and bounded favorable priority are documented in the A54 independent reviews and previous manuscript; neither A7 nor the present refinement uses an unproved flow theorem.

## 2. Sparse partition and three-colourability

Recursively split a current induced vertex part along any nontrivial cut of size at most two, until every terminal part is a singleton or induces a 3-edge-connected graph. Every split increases the number of parts, so the procedure terminates. Let Q be the quotient multigraph on the terminal parts, one edge per original edge between different parts, and let H be the graph on V(G) consisting of these interpart edges.

For each nonempty subset of s terminal parts, their induced Q-subgraph has at most 2(s−1) edges: each edge is counted at its first separating split in the binary split tree, and at most s−1 splitting nodes have a selected descendant on both sides. The latter follows by induction after discarding branches with no selected leaves. At most two edges are counted at each such node. Thus each nonempty induced Q-subgraph has average degree <4 (for s=1 it has no edge). Reversing a minimum-degree deletion order gives a block order in which at most three interpart edges, counting multiplicity, go from a block to earlier blocks.

**Stronger sparse fact:** H is 3-colourable. Starting from the terminal parts, H has no edges within any one part, so colour each with a single colour. At any earlier split, the two sides already have proper three-colourings; at most two H-edges cross between them. Permute the three colours on one side. Each crossing edge forbids exactly two of the six permutations, hence at most four are forbidden in total. A remaining permutation gives a proper three-colouring of their union. Induction up the finite split tree proves the claim. This is stronger than the previously used arboricity-two/four-colourable bound.

## 3. Uniform sparse palette lemma

**Lemma.** Let A be any finite Abelian group of order q≡2 mod 4, q≥6. There exists a subset P of A, |P|≤6, containing zero, such that every finite simple 3-colourable graph H with no isolated edge has a nowhere-zero edge labeling with proper vertex sums in P. Isolated vertices are permitted. For isolated-edge components one can retain the same palette and nonzero labels, without requiring the two endpoint weights to differ.

Proof. Write A=O×C2 where O has odd order q/2≥3, and use coordinates (x,i). Fix a nonzero a∈O. Since O is odd, a,−a are distinct and −2a≠0. The palette is

    P = {(0,0),(0,1),(a,0),(a,1),(−a,0),(−2a,0)}.

There are at most four elements in P with bit 0 and two with bit 1. Some coincide if a has order three, which only helps.

We use the elementary unrestricted incidence realization fact: on a connected bipartite graph, prescribed vertex weights in O are attainable by arbitrary edge labels exactly when the sums on its two sides agree. A spanning tree suffices: assign zero to nontree edges and repeatedly remove a leaf, placing its remaining demand on the parent edge and subtracting from the parent's demand. The final root demand is the signed difference of side sums, up to sign. On a connected nonbipartite graph all prescribed weights are attainable, because a spanning tree has a nontree edge with both endpoints on the same side of its tree bipartition. Give that edge half the signed difference (with its side's sign); doubling is bijective in O, so this cancels the obstruction. Proceed with the tree as before. This argument concerns actual unsigned sums, not directed flows.

For each connected nonbipartite H-component, choose a proper three-colouring and identify its three colours with 0,a,−a in O. Realize these weights by unrestricted quotient labels. Lift each nonzero quotient label with bit 0, and each zero label with bit 1, so that no full edge label is zero. Every vertex of quotient weight −a has an incident nonzero quotient label (otherwise its sum would be zero), and no neighbour has quotient weight −a. If its current full weight has bit 1, flip the bit on one incident nonzero-quotient edge. This preserves edge nonzeroness and all quotient weights; it toggles the bits only at the two endpoints. The other endpoint is not of quotient weight −a. Thus, by treating all −a vertices, make their bits all zero without undoing any earlier correction. The full weights belong to {(0,0),(0,1),(a,0),(a,1),(−a,0)} ⊆ P and are proper already in their O-coordinate.

For each connected bipartite component of order ≥3, choose a bipartition side L of size at least two. Give the opposite side quotient weight zero. Give L nonzero weights summing to zero: use pairs a,−a if |L| is even; if odd use one triple a,a,−2a and pairs for the remaining vertices. This is possible for every size ≥2. All quotient weights are proper and the two side sums agree, so the spanning-tree construction realizes them. Lift as above. Every vertex of L has an incident nonzero quotient edge to the opposite side, and L is independent. Flip one such bit at each L vertex of current bit 1. The resulting bit is zero at all L vertices, and the other side may have either bit. All weights lie in {(0,0),(0,1),(a,0),(−a,0),(−2a,0)} ⊆ P, and the quotient already distinguishes endpoints.

Isolated vertices have weight (0,0). Assign each isolated edge label (0,1), giving both endpoints weight (0,1). This proves the lemma, including its isolated-edge exception. No group-order divisibility beyond q≡2 mod 4 is used; in particular P need not be a subgroup. The correction at a protected vertex is local, with one support-edge toggle; support connectedness is not assumed.

## 4. Extend across the dense blocks

Fix q≡2 mod 4 with q≥22 and q≥c+10, and any A of order q. Apply the sparse palette lemma to H. Denote the fixed interpart labels by g and their sums at each vertex by d(v)∈P. Adjacent singleton parts have distinct d-values: their edge cannot be an isolated H-edge, or their endpoints (having no internal edges) would form an excluded component of G. All singleton full weights are fixed in P.

Process nonsingleton terminal blocks D in the order from Section 2. For each such block let F contain final weights at the earlier nonsingleton endpoints of its interpart edges to earlier nonsingleton blocks. Then |F|≤3. Put S=A∖(P∪F). Hence |S|≥q−9≥c+1. Both bit cosets contain S-elements, since each originally has q/2 elements and P removes at most four from either, F removes at most three. We require proper final weights t(v)∈S inside D and a nowhere-zero internal realization of the residual b(v)=t(v)−d(v). The internal signature is all-negative.

### 4a. Balanced blocks

Such a D is bipartite. Both sides have at least three vertices, as a simple 3-edge-connected graph has minimum degree ≥3. Choose distinct α,β∈S. Give the R-side weight β, and all but two vertices of L weight α. Choose the last two L-weights x,y in T=S∖{β} to meet

    Σ_L(t−d)−Σ_R(t−d)=0.

This is a prescribed two-sum in A. Because |T|≥q−10>q/2 for q≥22, any prescribed sum s is represented: T and s−T intersect. The weights remain proper; switching on R turns the all-negative signature positive with zero total residual. The ordinary connectivity theorem provides a nonzero realization, and undoing the switching gives the required unsigned sums.

### 4b. 2-unbalanced blocks

Choose any proper colouring of D using at most c nonempty colours, and at least two (D has an edge). Inject these colours into S, with two distinct colours receiving weights of opposite bits. This is possible since |S|≥c+1 and both bits occur in S. Let u∈S be one unused weight. The current proper assignment t has total residual Σ_D(t−d) either of bit 0 or bit 1. In the first case it already belongs to 2A=O×{0}. In the second case choose any vertex whose current weight has bit opposite to u, and replace that weight by u. Such a vertex exists because both bits were represented by used colours; the unused u cannot create an adjacent equality. This changes exactly the residual's bit and therefore makes the total lie in 2A. Apply the signed connectivity theorem directly in the all-negative signature to obtain all nonzero internal labels realizing b. Only **one** spare palette weight is necessary.

### 4c. Blocks with exactly one negative edge after switching

Fix a signing ε (positive side L, negative side R) with exactly one same-sign edge e=uv, both endpoints in L after global sign reversal if needed. All other edges cross. Minimum degree at least three and simplicity ensure |R|≥2, since u has at least two cross neighbours. Give L∖{u} weight α and u weight γ, and initially R weight β, for distinct α,β,γ∈S. This is proper. At two distinct R-vertices replace their weights by x,y∈T=S∖{α,γ}; properness persists.

Choose x∈T arbitrarily. The signed residual R_b=Σ_L(t−d)−Σ_R(t−d) is now an affine translate of −y. Choose the bit of y to make R_b have bit zero. Each bit coset contains at least q/2−4−3−2=q/2−9≥2 elements of T, since P removes at most four per coset, F at most three, and α,γ at most two. Of the at least two distinct available y-values with the required bit, at most one makes R_b=0. Thus choose y making R_b∈2A∖{0}. (This avoids a stronger and unnecessary arbitrary-two-sum condition.)

Temporarily duplicate e by a parallel edge e'. The augmented graph is 3-edge-connected. It is also 2-unbalanced: two signings with at most one same-sign original edge differ on a cut of size at most two (their same-sign edge sets have symmetric difference at most two), so 3-edge-connectivity forces their vertex-sign difference to be constant. Consequently all signings of the original D having at most one same-sign edge have the same negative edge e. Any signing with at most one negative edge in the augmented graph would restrict to one of these, but then both e and e' are negative. Contradiction.

The ordinary residual total Σ_D b differs from R_b by twice the sum on R, so it lies in 2A. Apply the signed connectivity theorem to the augmented graph, with actual unsigned residual b, obtaining nonzero labels p,p' on e,e'. In the signed sum R_b, all cross-edge contributions cancel and the two same-sign edge contributions total 2(p+p'). Since R_b≠0, p+p'≠0. Merge the two copies into the original edge labeled p+p'; this preserves every unsigned vertex sum and all other labels. This handles the one-negative case without deleting an edge from a 3-edge-connected graph or claiming such a graph itself is A-connected.

These three cases exhaust all switch-equivalent signatures of an all-negative graph. Each current block is now correctly labeled. No later operation changes interpart labels or earlier internal labels. For interpart edges joining a singleton and nonsingleton, their full weights are respectively in P and outside P. For interpart edges joining two nonsingletons, the later block avoided the earlier endpoint's full weight via F. Adjacent singletons were distinguished in Section 3. Thus every G-edge is nonzero and proper. The order-specific statement holds for every Abelian A of the chosen q.

## 5. Rounding and small χ

For c≥9, choose the least q≡2 mod 4 at least max(22,c+10). If c+10≤22, q=22 and q−c≤13. Otherwise rounding adds at most three, so q≤c+13. For 2≤c≤8, choose m the least odd integer ≥max(c,3), and q=2m. Every Abelian A of order q is O×C2 with |O|=m. For each connected nonbipartite G-component, inject a proper c-colouring into O and use unrestricted incidence realization and the nonzero kernel lift of Section 3. For each bipartite component use the zero-side and nonzero zero-sum-side construction there (available in every odd O of order ≥3). Then q≤2c+2 except c=2 where q=6; in all cases q≤c+13. Empty graph trivial. This proves χ*≤χ+13 without depending on A62's separate theorem or on any assumed monotonicity.

## 6. Status and proof boundary

This is an unbounded-size complete analytic proof using the exact published connectivity theorems. New ingredients are the cut-tree three-colouring, the uniform six-element palette obtained by protected independent-set kernel corrections, one-spare parity repair, and the earlier duplicate-edge lemma. Independent review of the stronger candidate and final priority disposition are requested. The A54 ACCEPT of A7's original C950 proof remains a separate nonauthor review; do not treat it as an independent review of this A54 manuscript. No verified-count increment.

The accompanying Lean certificate verifies the structural/bit/algebra/arithmetic lemmas separately with the actual graph edge-list and incidence-sum definitions, rather than purporting to formalize the published connectivity theorems. Its exact pin and theorem coverage are in the dossier.