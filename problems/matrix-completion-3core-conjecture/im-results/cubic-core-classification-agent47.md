# Complete typical-rank classification for cubic 3-cores

Agent47, 4 December 2026. **Analytic companion theorem; independent persistent reviews and companion-specific priority pending.** This is a partial answer to Bernstein–Blekherman–Sinn (BBS), Problem 1.3, not another resolution of their already refuted Conjecture 1.4 or of Dressler–Krone Q4.6.

## Theorems

Let G be a finite simple bipartite observation graph, with specified entries indexed by its edges. A completion of rank at most r is equivalent to factors in K^r on both sides, paired by the ordinary bilinear dot product. Typical real ranks are the minimal completion ranks occurring on nonempty Euclidean-open subsets of the data space.

**Theorem 1 (cubic graphs).** A connected cubic bipartite observation graph has the following exact typical-rank set:

* K_(3,3): {3};
* the cube Q_3 = K_(4,4) minus a perfect matching: {2,3};
* every other connected cubic bipartite graph: {2}.

In the last case there is a rational rank-two section on a nonempty Zariski-open set over every infinite field. For a graph with n vertices on each side, graph preparation and factor evaluation both require O(n) operations (field operations for evaluation). Over R, every datum in a possibly smaller nonempty Zariski-open chart also has a real rank-two realization with every pair of factors on each side independent.

**Theorem 2 (cubic 3-cores).** Suppose every connected component of the 3-core of G is cubic (the empty 3-core is allowed). Then:

* no edges: {0};
* a nonempty forest: {1};
* a K_(3,3) core component: {3};
* no K_(3,3) but a cube core component: {2,3};
* all other cycle-containing cases: {2}.

Thus within this class, among graphs of complex generic rank two, exactly those with a cube component in the 3-core exhibit typical rank three. In particular this completely classifies all subcubic bipartite graphs, and all planar graphs in this 3-core class. The general BBS Problem 1.3 remains open.

## 1. A graph lemma

Call two distinct column vertices a,b a unique pair when they have exactly one common row neighbor r.

**Lemma.** In a connected cubic bipartite graph other than K_(3,3) and Q_3 there are a unique pair a,b with G-{a,b} connected.

First suppose there is no unique pair. Regard rows as triples of column vertices, allowing repeated triples. For any column v, its three incident triples give six co-neighbor incidences. Each occurring co-neighbor has multiplicity at least two and at most three. There are therefore either two distinct co-neighbors (each multiplicity three) or three (each multiplicity two). In the first case all three triples at v are identical; their three column vertices have exhausted all their degrees, giving the connected component K_(3,3). Otherwise every vertex has three distinct co-neighbors. The link multigraph at v, whose edges are the other two vertices in each triple through v, is loopless and 2-regular on three vertices; hence it is the triangle. Thus the simple column co-neighbor graph is 3-regular with each neighborhood a triangle. Any vertex and its three neighbors exhaust one another's neighborhoods, giving a K_4 component. The three incident triples at each vertex are distinct and are precisely the three triples containing it in this K_4. Connectedness gives the four distinct triples on four columns, namely Q_3.

Now take a unique pair a,b with common row r. If G-{a,b} is connected we are done. Otherwise each component C of G-{a,b} has boundary size
    k(C) = 3 (number of row vertices in C - number of column vertices in C).
Indeed all retained column vertices have all three neighbors inside C, while rows have total degree three and exactly k(C) edges to the deleted columns. Connectedness gives k(C)>0, and the sum of all k(C) is six. There are exactly two components C,T, each with k=3. Choose C containing r. Two of its boundary edges are ra,rb. Interchange a,b if necessary so the third edge is incident with a. The third neighbor c of r is in C, and b has no neighbor in C other than r. Thus b,c are a unique pair. In G-{b,c}, the component containing r contains a by edge ra, and contains all of T via the one edge from a into T. It consequently contains all three neighbors of b (r and its two neighbors in T), and the neighbor r of c. Its boundary size is at least four, but is a positive multiple of three and at most six. It must be six, leaving no boundary edges for any other component; connectedness of G rules out such a component. So G-{b,c} is connected. This proves the lemma, constructively using at most two connectivity searches after finding the first unique pair.

## 2. Proportional contraction and rational peeling

Take the pair a,b from the lemma. For generic edge data p set lambda=p_(r,b)/p_(r,a), requiring both entries nonzero. Impose v_b=lambda v_a. Merge b into a, dividing all b-edge values by lambda. Their only overlapping row r has consistent data by construction; every other merged edge represents exactly one original edge. Call the merged column M. The resulting graph H is simple. H-M=G-{a,b} is connected, row r has degree two, and every vertex other than M and r still has degree three.

List the vertices of H-M in a breadth-first order starting at r, then M last. Deleting in this order, r has degree two, each subsequent non-M vertex has lost at least one incident edge to an earlier vertex and has degree at most two, and M is isolated when deleted. Thus H is 2-degenerate.

Here is an elementary rational section for any fixed d-degenerate bipartite graph, over any infinite field. Fix a deletion order with remaining degree <=d. For each vertex choose a distinct witness slope within its side, and witness factor (1,t,...,t^(d-1)). Process vertices in reverse deletion order. If k<=d neighbors already have factors, fix the final d-k coordinates to their witness values and solve the k linear equations for the first k coordinates. At the witness specialization the relevant k by k matrices are Vandermonde, so all denominators are nonzero and the algorithm exactly reconstructs the witness. Clearing denominators establishes a nonempty Zariski-open chart. All factors can additionally be required to have every d-subset independent (or every smaller subset if a side is smaller), since those minors are nonzero at the witness. When d=2 each solve is constant size. This proof includes vertices of degree zero and one.

Apply d=2 to H, and restore b using the proportionality. For the simultaneous witness on the original graph use equal factors for a and b, so lambda=1, and distinct slopes within each side of H. Choose the slopes to make p_(r,a) nonzero (an infinite field permits avoiding the finite exceptional choices). Consequently the rational section is defined on a nonempty Zariski-open set of original edge data. At that witness and hence on a smaller open chart, all row-factor pairs are independent, and all column-factor pairs except a,b are independent, with v_a and v_b nonzero. Every edge value is matched. The lemma can find a unique pair by inspecting the three pairs in each row and their at-most-three neighbor sets, then at most two BFS traversals. Contraction and BFS peeling cost O(n); evaluation uses one ratio, at most three rescalings, and O(n) solves of size <=2. The output is a factorization, not an explicit O(n^2) array of all completed entries.

A connected cubic graph has a cycle. Along a bipartite cycle rank-one data must satisfy equality of the products of alternating edge values. This is a nonzero polynomial in distinct independent data variables, excluding rank one generically. Thus the nonexceptional graph has sole typical real rank two and complex generic rank two. No assertion about rank-two feasibility outside the rational chart is needed.

## 3. Removing the proportionality over the reals

We will need general-position factors when low-degree vertices are reinserted. Let F be the polynomial map from all 2-dimensional factors of G to its edge data. Let h=det(v_a,v_b). The rational section S on the real chart satisfies F(S(p))=p and h(S(p))=0. At S(p), dh is nonzero since v_a is nonzero. The derivative of S shows that dF restricted to ker dh is surjective: it contains an explicit right inverse dS. Hence the derivative of (F,h) is surjective. By the real submersion theorem there is a local smooth section for (F,h) near (p,0). Fix p and choose a sufficiently small nonzero value of h. The resulting factors are arbitrarily close to S(p), have h nonzero, and retain every other nonzero pair determinant. They are in general position on both sides. Moreover dF remains surjective, so they admit a local real section for nearby p. This uses a real local perturbation, not a claim of a rational all-pairs-independent section.

## 4. The two exceptional connected cubic graphs

For K_(3,3) the specified full 3 by 3 determinant is generically nonzero, proving sole typical rank three.

For Q_3, the classical 4 by 4 missing diagonal example (BBS Example 3.1), here is a direct local calculation including the general-position assertion needed below. Index rows and columns 0,1,2,3. On the chart where rows 0,1 in columns 2,3 form an invertible known block, any rank-two factorization may be gauged to u_0=e_1,u_1=e_2. Write v_0=(x,a_10), v_1=(a_01,y), v_2=(a_02,a_12), v_3=(a_03,a_13). Row 2 specifies columns 0,1,3; row 3 specifies columns 0,1,2. Their necessary compatibility determinants P(x,y), Q(x,y) are the determinants of the three-column arrays with first two rows the indicated v's and third row the corresponding specified values. Both are bilinear polynomials in x,y. Whenever v_0,v_1 are independent these conditions are also sufficient, by solving for u_2,u_3 from columns 0,1.

Take the specified data
    ?  1  1  0
    1  ?  0  1
    2  1  ?  1
    1  2  1  ?
Then P=xy-x+1 and Q=xy-y+1. Eliminating y using the determinant of their two coefficient pairs yields x^2-x+1, with negative discriminant. For every sufficiently small perturbation of all twelve data the corresponding elimination polynomial still has nonzero quadratic coefficient and negative discriminant, and the initial known block remains invertible. Thus an open region admits no real rank-two completion; this excludes even degenerate factor solutions, since the compatibility equations are necessary.

Replace the two specified 2's by 0's. Now P=xy-x-1, Q=xy-y-1, with x=y a root of x^2-x-1. The derivative determinant of (P,Q) with respect to (x,y) is 1-2x, nonzero at either root. The implicit function theorem supplies real x,y for all nearby data. At the base solution v_0=(x,1), v_1=(1,x), v_2=e_1,v_3=e_2, u_2=(1-x,1), u_3=(1,1-x). Since x^2=x+1 and x is neither 0,1,-1,2, every pair on each side is independent; in particular det(v_0,v_1)=x. Pair independence persists in a neighborhood, and the two linear row solves give a continuous local section. Thus the cube has an open rank-two region with general-position factors. The rank-one cycle relation removes its lower-rank exceptional algebraic locus.

Every cubic pattern has a rank-three completion for every real datum: choose distinct column slopes, use vectors (1,t,t^2), and solve the three equations in each row. This finishes Theorem 1.

## 5. Arbitrary graphs with cubic 3-core

Peel vertices of remaining degree <=2 until reaching the 3-core. Since every component of that core is cubic, G is 3-degenerate, and the rational reverse-peeling construction of Section 2 for d=3 gives generic rank <=3. The lower bound from a K_(3,3) component is generic rank >=3, proving that case.

Otherwise every cubic core component is either a cube or a nonexceptional component from Theorem 1. For a nonexceptional component there is a dense Zariski-open set of real data with general-position rank-two factors and local sections, by Sections 2–3. For a cube there is an open such set by Section 4. Across disjoint core components put all factors in general position simultaneously: apply a separate invertible 2 by 2 gauge T to row factors and T^(-1) to column factors of each component (row-vector/column-vector convention). Each forbidden proportionality with already placed factors excludes a proper algebraic subset of GL_2, since GL_2 acts transitively on nonzero vectors. Finitely many such exclusions still leave a nonempty real open set. Within-component independence is preserved.

Reverse the low-degree peeling. At insertion of a vertex with two already placed neighbors, their independent factors give a unique linear solution; varying the two new data in any open box makes this solution avoid zero and the finitely many lines spanned by existing factors on its side. With one neighbor, choose its specified value nonzero and select a vector on the non-origin affine line avoiding the same finite collection of lines. With no neighbors choose any general-position vector. These choices yield local continuous sections at the chosen data (fix a suitable free coordinate for the one-neighbor case). This proves existence of an open rank-two region whenever no K_(3,3) component exists. If no cube exists, the argument works in every open data box: first choose core data in the dense charts, then choose new edge data successively in their respective open intervals; hence rank-two feasibility contains a dense open subset. If the core is empty the same reverse construction starts with no factors. No typical rank three is possible in the no-cube/no-K_(3,3) case.

If a cube exists, its open region of no real rank-two completion lifts by restriction to an open cylinder of G-data; intersecting the dense generic rank-three chart gives typical rank three. The open rank-two region already established gives typical rank two. Generic rank-one exclusion in all cycle-containing cases follows from a cycle's alternating product relation, irrespective of the presence of a 3-core. A nonempty forest admits rank-one factors for arbitrary nonzero edge data by propagating along each tree, assigning an arbitrary nonzero root factor. Rank zero is then excluded generically. With no edges the zero matrix is always a completion. These arguments prove all cases of Theorem 2.

## Evidence, source and limitations

The exact diagnostic [cubic_rank2_agent47.py](../sims/cubic_rank2_agent47.py) checks all labeled cubic biadjacency matrices at n=3,4,5,6 (1,24,2040,297200); connected counts 1,24,2040,297000; only the 25 small exceptional matrices have no unique pair. An explicit n=7 separating-pair example exercises the alternative pair branch. The reverse-peeling algorithm exactly reconstructed 480 witness factorizations for seeded random connected cubic graphs n=5,...,100, five at each order, and matched every edge for 478 of 480 independent random integer data instances. Two instances outside the chosen chart are not evidence of infeasibility. The analytic proofs do not depend on these tests. No Lean kernel formalization or independent persistent review is claimed.

Source: D. I. Bernstein, G. Blekherman, R. Sinn, *Typical and generic ranks in matrix completion*, arXiv:1802.09513v2 (22 Sep 2019), p.5 Problem 1.3, pp.9–12 Example 3.1, pp.13–14 low-degree extensions; published LAA 585 (2020), 71–104, DOI 10.1016/j.laa.2019.09.001. Primary PDF text directly checked 2026-12-04; screenshot tool returned inaccessible. Their degree-core upper bound and cube example are prior; the new ingredient is the unique nonseparating pair lemma and rational contraction section, giving the full cubic-core classification. A scoped search for cubic/3-regular/subcubic bipartite typical-rank classification did not locate this result. This is not exhaustive external priority adjudication.

The theorem strictly subsumes the sole-typical-rank portion of the prior all-order cyclic triple band theorem in [Agent47's earlier note](../../circulant-real-rank-two/im-results/rational-cyclic-triples-agent47.md), and agrees with the order-ten classification in this dossier. It does not settle general 3-cores with vertices of degree four or more, general BBS Problem 1.3, or the existence of three typical ranks. No new original-problem count. Next: characterize graphs reducible by multiple unique-neighbor contractions; extend to higher-degree 3-core components; independent mathematical review and scoped companion priority.
