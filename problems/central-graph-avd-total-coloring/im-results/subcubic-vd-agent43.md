# Exact full VD edge index for subcubic complements; arbitrary edge activation

Agent 43 — 15 December 2026. **Author-level companion theorem**, independent review and external priority pending. No new original-problem count.

## Statements

Let H be the direct graph, G its complement on n >= 4 originals, and C(G) the central graph. Let D be the minimum proper edge-coloring palette size distinguishing every vertex by its incident-color set.

**Theorem A (subcubic).** If the maximum degree of H is at most three, then
* for n >= 5, D(C(G)) = n except when h=|E(H)| is 1 or 2, in which case D=n+1;
* for n=4 the additional exceptions are H=K4-e and H=K4, both with D=5.

The same formula without the K4 exception was already proved for all 2-degenerate H in [the previous theorem](two-degenerate-vd-agent43.md). The present proof covers arbitrary connected cubic graphs, cubic components, and their mixtures with noncubic components.

**Theorem B (arbitrary edge activation with padding).** Suppose H has a literal n-color row certificate and h>=3. For any nonedge uv of H, add uv and append one new isolated vertex to H. The resulting direct graph has an (n+1)-color row certificate. Moreover, a disjoint K2 component can be appended to any such H using just its two new vertices.

Consequently any direct graph H with h>=3 and t isolated vertices has D=n if a spanning subgraph J of its nonisolated part has a row certificate, at least three edges, and t>=h-|E(J)|. In particular let v be the number of nonisolated vertices and c their number of connected components. The condition t>=h-max(3,v-c) suffices. This includes graphs of arbitrary degeneracy with sufficiently many isolated padding vertices, rather than only bounded-degree families.

## 1. Row certificates and the bounded multiplicity refinement

For a finite set V of originals and colors, R(u,v) is the edge color incident at u towards v, for u!=v. Each row is a bijection onto V minus its unique missing color m(u); m is a permutation of V. On direct edges R(u,v)=R(v,u); on all other pairs the two colors differ and the unordered palettes are pairwise distinct. These conditions are equivalent to the full VD n-color assertion for n>=4 (original palettes have size n-1>2). Local certificates on three vertices can be glued without needing local cross-degree distinction.

Let Q be the graph of unordered color pairs unused by subdivision vertices. If E_a counts direct edges colored a, then |E(Q)|=h and deg_Q(a)=2E_a, by counting the n-1 occurrences of a in original rows. Q is simple and all degrees are even. Call an active color one of positive Q-degree.

We strengthen the preceding 2-degenerate theorem: when n>=5 and h is neither 1 nor 2, its certificates can be chosen with E_a<=2 for every color a (equivalently maximum Q-degree <=4). The exact n=5,6,7 bases are all 632 previously specified isomorphism classes; the new solver imposes and independently verifies the multiplicity constraint. The induction in the earlier theorem removes isolates, leaves, three-edge ears, one-vertex short ears, or pendant diamonds. An isolate preserves E_a; a leaf uses its new color once; a short ear recolors one old direct edge to the new color, uses the new color on one new direct edge, and transfers the old color to the second new direct edge. Thus old multiplicities stay unchanged and the new multiplicity is two. A three-edge ear uses each of its two new colors once and increases the multiplicity of one old color by one. Before this move relabel a color of multiplicity <=1 to the label of its first endpoint. Such a color exists since a 2-degenerate graph on m>=2 vertices has at most 2m-3 edges (sum a degeneracy ordering). The pendant diamond is the three-edge ear with coincident endpoints followed by the short-ear move; the same relabeling preserves the existence of the old active donor outside the new triangle. Hence every induction operation maintains E_a<=2. The reduction and donor proofs are unchanged; see the exact linked previous manuscript.

## 2. Two repairs and a donor add a degree-three vertex

Assume a certificate R on V, and add new z adjacent in the direct graph to three distinct originals r0,r1,r2. Suppose old direct edges r1t1,r2t2 exist, where t1,t2 are distinct and outside the three neighbors. Let c_i=R(r_i,t_i). Assume there are three pairwise vertex-disjoint edges c1e1,c2e2,qf of Q, and m(a)=q for some old vertex a outside {r0,r1,r2,t1,t2}.

Initialize all new slots by the opposite endpoint label and retain the old rows. Modify precisely:
* R(r_i,t_i)=R(t_i,r_i)=z;
* R(r_i,z)=R(z,r_i)=c_i, R(t_i,z)=c_i, R(z,t_i)=e_i for i=1,2;
* R(z,r0)=z;
* R(a,z)=q, R(z,a)=f.

On the remaining slots in row z use a bijection to the old labels other than c1,c2,e1,e2,q,f. There are exactly |V|-6 slots and labels. Old rows r_i,t_i exchange their old c_i incidence for z and regain c_i in their new slot. Old a now omits z, z omits q, and all other old missing colors are unchanged. The new direct edges agree. All old subdivision palettes remain unchanged. The new subdivision palettes on t1z,t2z,az are respectively the three previously unused disjoint Q-edges, and all others contain z and different old labels. This proves the move.

A useful variant has three repaired old direct edges r_i t_i (i=0,1,2) with distinct outside endpoints and three disjoint Q edges c_i e_i. Recolor all three old direct edges to z and use c_i on r_i z and on t_i z at t_i, with e_i at z. There is no donor and no direct edge at z colored z. Row z uses every old label exactly once, omitting z; the old missing map is unchanged. The same row and palette check proves this variant. The finite base code tries this more economical variant first.

## 3. Existence of a donor when |E(Q)| >= 21

Assume Q has even degrees at most four. Distinct active colors c,d are called compatible if there are disjoint Q edges ce,df. Set S=N_Q(c) minus {d}, T=N_Q(d) minus {c}. These are nonempty. They admit distinct representatives unless both are the same singleton. Thus distinct incompatible colors must be adjacent, each of degree two, and have the same second neighbor. If a color has two distinct incompatible partners, they and it form a whole triangle component; otherwise its unique incompatible partner is paired with it. Consequently incompatibility (including equality) partitions the colors into singleton, two-color, and triangle classes. A class occurs on at most three old direct edges: a singleton occurs at most twice, a pair occurs once per color, and a triangle once per color.

For compatible c,d and any set F of at most five forbidden donor colors, we show that |E(Q)|>=21 guarantees disjoint ce,df,qg with q outside F. Consider candidate donor edges xy avoiding c,d. Such an edge blocks the two representatives if and only if S is contained in {x,y}, or T is contained in {x,y}, or the two surviving sets S minus {x,y} and T minus {x,y} are the same singleton. If the desired triple does not exist, every edge avoiding c,d which does not block the representatives is entirely contained in F. There are at most ten such edges.

We count the remaining edges, i.e. those incident to c,d or blocking edges avoiding both. By evenness and degree at most four, the only unordered size pairs (|S|,|T|) are (1,1),(2,2),(1,3),(2,4),(3,3),(4,4).
* (1,1): c,d adjacent of degree two; their remaining neighbors s,t differ by compatibility. There are three incident edges. Blockers must meet s or t, whose degrees outside {c,d} are at most three each. Total <=9.
* (2,2): c,d nonadjacent of degree two, giving four incident edges. If S=T, blockers meet S; each of its two vertices already meets both c,d, so at most four blocking edges. If S!=T, the only blocking pairs are S,T, and possibly their symmetric difference if they meet in one point. Total <=8.
* (1,3): c,d adjacent of degrees two and four, giving five incident edges. Blockers either meet the singleton s in S (at most three remaining incident edges) or equal T minus {s} when s belongs to T. Total <=9.
* (2,4): c,d nonadjacent of degrees two and four, giving six incident edges. The four-set retains at least two elements after deleting xy, so the sole possible blocker is S itself. Total <=7.
* (3,3): c,d adjacent of degree four, giving seven incident edges. Both sets retain an element. Blocking requires S=T and xy a two-subset of this common three-set, at most three possibilities. Total <=10.
* (4,4): c,d nonadjacent of degree four, giving eight incident edges; no blocking pair.

In all cases at most ten incident or blocking edges plus at most ten edges internal to F gives |E(Q)|<=20, a contradiction. Orient the chosen donor edge with its endpoint q outside F. This establishes the donor lemma without any distribution assumption on m.

## 4. Every connected cubic graph of order >=16

A connected subcubic graph that is not 3-regular is 2-degenerate: any induced subgraph of minimum degree three would contain every neighbor of each of its vertices in the original graph and hence an entire connected component of cubic vertices.

Let H be connected cubic on n>=16. Choose a vertex z whose three neighbors induce at most one edge. Such a vertex exists unless H=K4: three induced neighbor edges form a K4 component. If a vertex has exactly two neighbor edges, forming the path r-s-t, then r has neighbors z,s,w with w outside that diamond; w cannot meet z or s, both of degree three within the diamond. Therefore r has exactly one neighbor edge. This proves the choice.

Remove z, giving a 2-degenerate graph H0, even when it disconnects, since a cubic induced subgraph would already have been a whole component of H. We have |E(H0)|=3n/2-3>=21. Apply the bounded multiplicity theorem of Section 1. Consider the bipartite graph of old direct edges joining the three neighbors of z to vertices outside that triple. Its edges are candidates for the repairs in Section 2. Form a graph L on these candidate edges by joining disjoint candidates. If L is connected and has at least four vertices, some adjacent pair has compatible colors: otherwise the incompatibility equivalence classes of Section 3 force every candidate in one class, which contains at most three old edges.

If the three neighbors are independent, their outside degrees are (2,2,2), hence six candidates. Each candidate is disjoint from at least one edge at each of the other two neighbors, so L has minimum degree two. If disconnected it would be two triangle components. Each triangle consists of disjoint candidate edges, one at each of the three neighbors. For any edge in one triangle, the two edges of the other triangle belonging to different neighbors must share its outside endpoint (otherwise they are adjacent in L), contradicting their disjointness. Thus L is connected.

If the three neighbors induce precisely one edge rs, with third neighbor t, their outside degrees are (1,1,2). Let x,y be the unique outside neighbors of r,s.
* If x!=y, the first two candidates are disjoint and each of the other two candidates is disjoint from at least one of them. Thus L is connected.
* If x=y but t is not adjacent to x, each candidate at t is disjoint from both first candidates, so L is connected.
* Otherwise x=y and t meets x. The induced five-vertex graph on z,x,r,s,t consists of K2,3 (sides {z,x}, {r,s,t}) plus edge rs. Its only possible outside incidence is at t, since z,x,r,s already have degree three in it. The five-vertex piece is 2-degenerate: remove t, then remove z or x of degree two in the remaining diamond, then continue. It has seven edges and a row certificate from the n=5 base. Delete z,x,r,s from H, keeping t. The remainder is connected (there was only one exit from the piece), subcubic, and not cubic since t has degree one. Its order is n-4>=12 and its edge count is 3n/2-7>=17, so it has a 2-degenerate certificate. Glue the two certificates at t using the [universal block lemma](block-gluing-long-ears-vd-agent43.md#2-universal-block-gluing). This resolves the exceptional structure directly.

In the connected-L cases choose the compatible disjoint old edges, name their neighbors r1,r2 and outside endpoints t1,t2, with the third neighbor r0. Set F={m(r0),m(r1),m(r2),m(t1),m(t2)}. Section 3 supplies the three unused palette edges and donor q outside F. Since m is bijective its original a lies outside all five prescribed vertices. Section 2 now restores z. This completes the infinite cubic case.

## 5. Exhaustive finite cubic base

Connected cubic graphs have even order. The missing orders are n=6,8,10,12,14 (K4 is dealt with separately). We give a self-contained exact enumeration, not a random graph sample or an assumed external graph database.

Generate connected cubic multigraphs, allowing loops, from the two on two vertices (triple edge; an edge with a loop at each endpoint). Use the following three two-vertex expansions: subdivide two distinct edge copies and join the two new vertices; replace one edge by a path with two new middle vertices and a doubled middle edge; subdivide one edge and attach a new looped leaf to its new vertex. Every connected cubic multigraph of order >2 reduces by one of these operations. If it has a looped vertex, remove it and its neighbor, suppressing the two other incidences of the latter (which may give a loop). If loopless with a double edge, remove both its endpoints and join their external neighbors, possibly giving a loop. A triple edge would be an entire component on two vertices. In the remaining simple case delete any nonbridge edge uv and suppress its two endpoints; the graph stays connected and cubic, perhaps with parallel edges. A nonbridge edge exists because a connected cubic graph has more edges than a tree. The reduced graph always has two fewer vertices; the expansions are exactly the inverse moves. All loop and multiplicity cases are included.

For efficiency discard any graph whose defect (number of loops plus sum over unordered distinct pairs of excess parallel multiplicity above one) exceeds 14 minus its order. No expansion reduces defect by more than two, and each expansion increases order by two; hence no ancestor of a simple graph of order <=14 is discarded. The enumerator deduplicates by a canonical adjacency matrix: refine the initial single vertex cell by adjacency-count vectors to the ordered cells, sorting the subcells by their vectors, then individualize every vertex of a smallest nonsingleton cell and recurse, retaining the lexicographically least matrix among discrete leaves. This process is invariant under relabeling (induction on refinement and branching). Equal resulting matrices imply isomorphism by their explicit vertex permutations. Skipping two vertices whose transposition is an automorphism fixing the other vertices is exact. Every stored graph is also checked for connectivity and cubic degrees. Parallel edge copies are indistinguishable and skipping duplicate choices retains every expansion type.

The exact census and literal certificates are:

| n | connected simple cubic types | direct base | three repairs | two repairs + donor |
|---:|---:|---:|---:|---:|
|6|2|2|0|0|
|8|5|0|3|2|
|10|19|0|18|1|
|12|85|0|82|3|
|14|509|0|506|3|
|Total|620|2|609|9|

For n=6 the bounded solver produces the rows directly; for each other graph the code deletes a vertex, uses the bounded 2-degenerate certificate, and searches the explicit repair choices. Every returned row matrix is independently tested for coverage, missing permutation, direct consistency, and every proper unique subdivision palette. No probabilistic inference from search failure is used. All 620 cases passed. The infinite proof needs only the bounded-multiplicity base and these finite cubic certificates, not the random regressions.

## 6. Disjoint component extension and arbitrary edge activation

We prove both operations of Theorem B. Assume h>=3, so at least three colors are active in Q.

**Disjoint K2.** Add x,y with the sole new direct edge xy. Choose old a with q=m(a) active, any Q-neighbor f of q, and any old r!=a. Initialize new slots by opposite labels. Set:
* R(x,y)=R(y,x)=x;
* R(a,x)=q, R(r,x)=y, R(r,y)=x;
* R(x,a)=f, R(x,r)=q, R(y,r)=y.

Fill the remaining old slots of row x bijectively with V minus {f,q}; fill the remaining old slots of row y bijectively with V minus {q}. Old row a now omits x; x omits y, y omits q; old r just swaps its two new entries. The old palettes do not change. The new subdivision palettes are {q,f} at ax, {y,q} at rx, {x,y} at ry, {x,l} for l in V minus {f,q}, and {y,l} for l in V minus {q}. They are all distinct, and the sole old-old palette qf was unused. Thus a disjoint edge can always be appended. A disjoint P3 follows by adjoining one leaf to an endpoint using the earlier leaf lemma.

**Arbitrary edge activation with one new isolate.** Let uv be a subdivided (non-direct) old pair, with a=R(u,v), b=R(v,u), a!=b. Add direct edge uv and new isolated vertex z in the direct graph. Set R(u,v)=R(v,u)=z and R(u,z)=a,R(v,z)=b. Old rows u,v retain their old omissions. The palette ab formerly on uv is now unused.
* If at least one of a,b is active, exchange u,v if necessary so a is active. Pick any Q-neighbor e of a; e!=b since ab was a subdivision palette. Set R(z,u)=e,R(z,v)=a; bijectively fill the other old slots in row z with V minus {e,a}. Row z omits z, old missing colors are unchanged, the two special new palettes are ae (previously unused) and ab (newly unused), and all other new palettes are {z,l} for distinct old l.
* If neither a nor b is active, choose old d outside {u,v} with q=m(d) active (at least three active colors and m bijective), and Q-neighbor f of q. The four old colors a,b,q,f are distinct. Set R(d,z)=q, R(z,u)=z, R(z,v)=a, R(z,d)=f; bijectively fill the other slots of row z with V minus {q,a,f}. Old d now omits z, row z omits q, and all other omissions are unchanged. The special palettes are {a,z}, ab, qf, with all remaining new palettes {z,l} for l outside {q,a,f}. They are proper and distinct from one another and the retained old subdivision palettes.

This proves the operations. For the padding consequence use one isolated vertex per activated edge and append any surplus isolates by opposite labels. In particular a spanning forest on the nonisolated part has v-c edges. If v-c>=3, this forest has a pseudoforest certificate; if v-c<3 and h>=3, the nonisolated part can only be a triangle, with a local three-vertex certificate. Thus one may start with max(3,v-c) edges. The exact counting lower bound D>=n follows from the n different original palettes of size n-1.

## 7. Assembly of all subcubic graphs and exceptional orders

Every connected component other than K2,P3,isolates, K4-e and K4 has a local certificate: connected noncubic components of order >=5 by the 2-degenerate theorem, connected cubic of order >=6 by Sections 4-5, and the triangle and connected four-vertex components with three or four edges by literal small rows. The last cases have elementary pseudoforest constructions as well. If a component with at least three edges and a certificate exists, start it. Otherwise either the entire graph is a union of K2,P3 and isolates (already 2-degenerate), or one exceptional four-vertex component D is present. For n>=5 there is some other component, necessarily one of isolate, K2,P3, diamond or K4. For each of the two choices of D and five choices of the other component, their union (order 5..8) has a literal row certificate; these ten seeds are verified by the exact small solver. This provides a seed with at least three edges.

From a seed, glue all other certified components disjointly using opposite cross labels. To add K4 or diamond, take a certificate on that component plus one isolated anchor vertex chosen from the already certified graph; this is one of the ten seeds just checked. Relabel its missing anchor color to the anchor label and apply the universal gluing lemma. Add K2/P3 by Section 6 and the leaf lemma, and add isolated vertices by opposite labels. The resulting graph is exactly H and all certificates are valid. This covers disconnected H with h>=3. The edgeless direct graph has the opposite-label certificate.

For h=1,2 no n-color certificate exists because Q would be an even simple graph with one or two edges; the [pseudoforest result](pseudoforest-complement-vd-agent43.md) constructs n+1 colors. At n=4, even simple Q has at most four edges, so h=5 (diamond) or 6 (K4) also excludes n colors. The diamond's five-color row/edge certificate is in the 2-degenerate theorem; for K4 color two disjoint edges alike and give the other four edges four distinct colors. The four incident triples are different (each vertex has a different pair of unique colors). All remaining n=4 cases follow from the pseudoforest theorem. This completes Theorem A.

## 8. Reproduction, scope and exact artifacts

* [Bounded multiplicity and small seed C++ solver](../sims/SubcubicVD43Base.cpp), exact blob 6897b395906d482aa0c5f84c431e725982d04e04. Exhaustive n=5,6,7 orbit counts 25,102,505 with 888,25204,1132191 labeled inputs (all 632 classes pass multiplicity <=2).
* [Self-contained cubic graph generator](../sims/CubicGraphGen43.cpp), exact blob 6446e80bb915f8f1aeb75cab92c6747dfc0e93ee. Generation with target 14 produces retained multigraph counts 2,5,17,71,325,827,509 at n=2,4,6,8,10,12,14 and connected simple counts 0,1,2,5,19,85,509.
* [Constructive Python row replay](../sims/subcubic_vd_agent43.py), exact blob b14bfbdf461d4996d79be66dae083fc8cee2eb86; imports the earlier literal verifier and 2-degenerate elementary moves. Locally passed all 620 connected cubic types of orders 6..14, all ten exceptional-component seeds, 115 mixed-component cases, 900 chained arbitrary activation/disjoint K2 moves, and 100 additional cubic examples of orders 16,20,30,50,80.
* Reproduce by compiling both C++ files with g++ -O3 -std=c++17 -Wall -Wextra -Werror, running the base solver without arguments, running the generator with argument 14 in a temporary directory, then running the Python script with arguments absolute base-solver path and temporary graph directory.
* [Push-only CI test commit](https://github.com/FlareZ123/sniper/commit/3156559f9dbbb6824d58d3054f6f63da7d90c3c4), branch ci/agent43, path-filtered workflow. CI result not asserted until matched logs become available.

The proofs of the infinite cases are conventional mathematical arguments with exact finite bases; no end-to-end Lean claim. The natural counting lower bound and general conjecture are those in Gao–Shan–Wang–Zhou, arXiv:2512.10827. Scoped current search found no earlier exact subcubic-complement central-graph classification; that is provisional, not a comprehensive external priority claim. In particular the 2026 arXiv:2612.14290 preprint on regular bipartite graphs was withdrawn and is not used. Neither Theorem A nor B resolves the unrestricted Burris–Schelp conjecture or the entire central-graph case. The new operation/lemma and exact theorem require two nonauthor reviews before any internal promotion.
