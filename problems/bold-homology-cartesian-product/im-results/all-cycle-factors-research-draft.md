# Bold homology is monotone under Cartesian products with every cycle

4 December 2026. **Author-level proof of an infinite-family partial answer to Question 5.9; independent review and priority assessment pending.** This draft was prepared outside an acquired persistent identity and is on an isolated branch, not the canonical research index. It does not claim an unrestricted answer or increment the verified solution count.

## Statement

Let G be any nonempty finite connected simple graph, let P_j and C_j denote paths and cycles on j vertices, and work over F_2. Write B(G) for the total dimension of bold homology. Then

\[
 B(G\square C_m)\ge B(G) \qquad(m\ge3).
\]

In fact B(G square P_j) >= B(G square K_2)-1 for every j>=3, and for m>=5, putting k=(m+1)/2 for odd m and k=m/2 for even m gives

\[
 B(G\square C_m)\ge B(G\square P_k)+1.
\]

Thus arbitrarily many cycle factors may be adjoined to G without decreasing B. The argument works for asymmetric G, including graphs with zero bold Euler characteristic but nonzero bold homology. The crucial novelty relative to the existing [connected-orbit quotient theorem](../README.md) is the treatment of disconnected reflection orbits. This is a partial answer to [Caputi–Celoria–Collari, arXiv:2201.00721, Question 5.9](https://arxiv.org/abs/2201.00721), not a full resolution of it.

## 1. Models and involutions

A CDS is a nonempty connected dominating vertex set. Let L(X) be the simplicial complex of non-CDSs of a connected graph X, with empty face included. CDSs are upward closed. The connected-dominating cochain model in the source gives one basis element per CDS S in degree |S|, differential adding vertices. It is the augmented relative cochain complex of (Delta(V(X)),L(X)), shifted by one. Hence B(X)=b(L(X)), where b is the sum of all augmented reduced Betti numbers over F_2, including degree -1. In particular b({empty face})=1 and b(Delta(U))=0 for nonempty U.

For an involution tau of a simplicial complex L, let F be the complex on the vertex orbits whose faces correspond to invariant faces of L. The nonempty face poset of F is precisely the fixed subcomplex of the barycentric subdivision of L. Consequently

\[
 b(L)\ge b(F).
\]

For completeness, on augmented chains of the subdivision let A be the subcomplex spanned by fixed simplices and D=im(1+tau). Every simplex not fixed belongs to a two-element orbit, so ker(1+tau)=A direct sum D. All these are chain complexes, and the short exact sequence 0 -> A direct sum D -> C -> D -> 0 gives b(A)+b(D)<=b(C)+b(D) by the long exact sequence. Thus b(A)<=b(C), including the empty geometric realization case.

For an involution on a graph H, let Q be its simple orbit quotient. On G square H, a full invariant subset projects to a subset S of G square Q. Domination is equivalent upstairs and downstairs: every vertex of an orbit has a neighbor in each adjacent orbit by transitivity, and Cartesian edges in the G direction lift at every orbit vertex. Connectivity upstairs implies connectivity downstairs. Conversely, if S is connected and contains at least one selected fiber that is connected upstairs, every vertex in every other selected fiber can follow a quotient path to that connected fiber. Thus the full inverse image of S is connected. This last assertion needs just one connected fiber, rather than all fibers connected.

## 2. Rooted acyclicity (existing lemma, proof included)

For a connected graph X and a nonempty proper connected subset T of V(X), let E_T(X) be the cochain complex spanned by CDSs containing T, differential adding vertices. It is acyclic.

Indeed the full Boolean cochain complex C_T on all supersets of T is acyclic, by toggling any fixed vertex outside T. In C_T/E_T, filter by the size of the connected component R of the selected set containing T. Adding a vertex cannot shrink R. Write A_R=V(X) minus N_X[R], the set of vertices neither in nor adjacent to R. A selected set with root component R is R union U, U subset A_R. It is a non-CDS exactly when A_R is nonempty: if U is nonempty it is disconnected, and if U is empty it is nondominating. For a fixed R with A_R nonempty, its associated graded summand is the full Boolean cochain complex on A_R (with degree shift |R|), which is acyclic. Equal-size different root components do not interact under the differential. The finite filtration gives acyclicity of the quotient, hence of E_T. This is the rooted lemma from the existing problem dossier.

## 3. Two-boundary-layer recurrence

Let n=|V(G)|>=1, X_l=G square P_l, and let T_l be the union of its first and last G-layers (just one layer if l=1). Let E_l=E_{T_l}(X_l), now allowing disconnected T_l. Then

\[
 \dim H^*(E_l)=1\quad(l\ge1).
\]

More precisely its unique nonzero degree d_l satisfies d_1=n, d_2=2n, and d_l=d_{l-2}+n+1 for l>=3.

Proof. The cases l=1,2 have exactly one generator, the full vertex set. For l>=3 let A,B be the first and last layers, respectively. The full Boolean complex C_{T_l} is acyclic because at least one interior vertex is free. Let N=C_{T_l}/E_l, the quotient on non-CDSs. Filter N by the size of the component R containing A. The first layer is connected, so this component exists uniquely. The last layer B is connected and fully selected, hence either wholly belongs to R or is disjoint from R.

If B is contained in R, the graded summand for fixed R consists of R union U for U subset A_R, where A_R is the set anticomplete to R as above. Non-CDSs occur precisely when A_R is nonempty, in which case the graded Boolean summand is acyclic.

If R is disjoint from B, then B is contained in A_R and all selected sets R union B union U with U subset A_R minus B are disconnected. The corresponding graded Boolean complex is acyclic unless A_R=B, when there is precisely one generator, R union B.

Let N_good be the span of precisely the latter generators. This is an actual subcomplex, not merely a collection of surviving graded classes. For a good R every vertex outside R union B is adjacent to R. Adding such a vertex v adjacent to B joins the two selected components and dominates the entire graph, so the resulting CDS is zero in N. If v is not adjacent to B, the new root component R union {v} still has A_{R union {v}}=B, so the term is good.

The quotient N/N_good has acyclic associated graded summands by the preceding analysis. Thus inclusion N_good -> N induces an isomorphism in cohomology. (Use the finite descending filtration by root size; each differential that changes root increases size.)

A good R has no vertex in the penultimate layer, since each such vertex is adjacent to B. It lies in the prefix on the first l-2 layers, and contains its full last layer: each penultimate-layer vertex must be adjacent to R, and its sole possible neighbor in R is its matching vertex in layer l-2. In addition R contains the full first layer, is connected, and dominates the prefix. Conversely every CDS of the prefix containing both boundary layers is a good R, since it dominates the prefix and every penultimate-layer vertex, and has no edge to B. Under R -> R union B, the differential is precisely that of E_{l-2}, with degrees increased by n: additions in the prefix are the ordinary CDS additions, and additions in the penultimate layer vanish in N. Thus N_good is E_{l-2} shifted by n degrees.

The exact sequence 0 -> E_l -> C_{T_l} -> N -> 0 with acyclic middle term gives H^j(E_l)=H^{j-1}(N). Combining these statements proves the recurrence and the asserted dimension. QED.

## 4. A chain contraction for the extra interior simplex

Let X=G square P_k, k>=3, with layers numbered 0,...,k-1. Let I be the union of layers 1,...,k-2, and L_I=L(X) restricted to I. A set contained in I is a CDS of X exactly when it is a CDS of G square P_{k-2} and includes the full first and last layers of I: domination of the two outer layers requires their matched vertices, and these suffice for domination of both outer layers. Therefore the relative augmented cochains of (Delta(I),L_I), shifted by one, are E_{k-2}. By Section 3 and the augmented long exact sequence, b(L_I)=1.

We prove the stronger structural claim that the inclusion L_I -> L(X) induces zero on all reduced homology. It suffices by naturality of the long exact sequences of the two simplex pairs to prove that the inclusion

\[
 C_*(\Delta(I),L_I)\longrightarrow C_*(\Delta(V(X)),L(X))
\]

is chain-nullhomotopic. Work with augmented chains throughout, over F_2. Denote the full first interior layer by A, and the outer layer immediately before it by A'. Each a in A has a matching vertex a' in A'. For disjoint vertex sets write * for augmented simplicial chain join (union on basis faces); the empty face is the unit, and d(x*y)=dx*y+x*dy in characteristic two.

Define the chain Q as the join, over all a in A, of the zero-cycles [a]+[a']. It has dimension n-1 and dQ=0. Choose one apex v in A' and cone Q to get K: on a simplex not containing v, add v, and on one containing v, send it to zero. The augmented cone identity gives dK=Q; all terms of K are supported on A union A'.

Every basis simplex of the relative source is a CDS S in I, and contains A. Write S=A union R, R disjoint from A union A'. Define h(S) to be K*[R] in the relative target. Its dimension is one greater than that of S.

There are two observations.

(i) Q*[R] is equal to [S] in the relative target. Every other term replaces a nonempty subset of A with its matched vertices in A'. These selected outer vertices have no selected matching neighbor in A; they have no edges to R, which is on later layers. Therefore if any vertex outside A' is selected, the set is disconnected. If all selected vertices lie in A', the set cannot dominate the layer at distance two, which exists because k>=3. In either case it is a non-CDS and vanishes.

(ii) If a vertex r in R has S minus {r} a non-CDS, then adding all of A' does not turn it into a CDS. Indeed S minus {r} already contains the connected full layer A. If it is disconnected, adding A' can only meet the component containing A, so other components stay disconnected. If it is nondominating, an undominated vertex lies outside A' because A dominates A', and it also lies outside A. All neighbors of A' are in A union A', so this undominated vertex remains undominated. By upward closure of CDSs, every subset of (S minus {r}) union A' is also a non-CDS. In particular K*[R minus {r}] vanishes in the relative target.

In the relative source, deleting any vertex of A is zero because its matched vertex in A' then lacks a neighbor in the selected set. Thus the relative boundary of S consists exactly of deletions r in R for which S minus {r} stays a CDS. The join boundary identity and (i),(ii) now give

\[
 d h(S)+h d(S)=[S].
\]

This proves the asserted nullhomotopy, including R empty and n=1 by the augmented conventions.

Apply reduced Mayer–Vietoris to L(X) union Delta(I). The intersection is L_I and Delta(I) is acyclic, and the inclusion from the intersection to L(X) is zero on homology. Consequently in each degree there is a short exact sequence

\[
0\longrightarrow\widetilde H_j(L(X))
 \longrightarrow\widetilde H_j(L(X)\cup\Delta(I))
 \longrightarrow\widetilde H_{j-1}(L_I)\longrightarrow0.
\]

Summing dimensions yields the key identity

\[
 b(L(X)\cup\Delta(I))=B(X)+1.
\]

## 5. Path reflections: at most one unit of loss

Let j>=3 and reflect P_j by reversing the path. Its quotient is P_k with k=ceil(j/2). The central orbit is a singleton or an adjacent pair; all other orbits are nonadjacent pairs. The subgraph induced by the noncentral orbits consists of the two disjoint reflected path halves, with no cross edges. This remains true after taking the Cartesian product with G.

For an invariant vertex selection, domination is equivalent in the quotient. If the selected quotient set is connected and meets the central layer, the lift is connected by Section 1. If a nonempty selection avoids the central layer, its full lift is disconnected because it selects both halves and no bridge. Therefore the fixed-face complex is exactly

\[
 F=L(G\square P_k)\ \cup\ \Delta(J),
\]

where J is the union of all quotient layers except the central endpoint layer.

When k=2, the restricted complex L(G square P_2)|J is the boundary of the simplex on J, since only the full outer layer can dominate the opposite layer. Attaching its full simplex changes the total reduced Betti number by at most one, by Mayer–Vietoris (the intersection has total Betti number one). Hence b(F)>=B(G square P_2)-1.

When k>=3, a CDS of G square P_k contained in J is exactly a CDS of the prefix G square P_{k-1} containing the full layer adjacent to the omitted endpoint. This layer is nonempty, connected, and proper in the prefix. By Section 2 the corresponding relative cochain complex is acyclic; hence the intersection L(G square P_k)|J has zero total reduced Betti number. Mayer–Vietoris gives b(F)=B(G square P_k).

Smith's inequality now yields B(G square P_j)>=B(G square P_k) for k>=3, and B(G square P_j)>=B(G square P_2)-1 for k=2. Induction on j proves the uniform path lower bound. Finally the flip of K_2 has a connected transitive orbit, so its fixed non-CDS complex is exactly L(G); thus B(G square K_2)>=B(G).

## 6. Cycle reflections: at least one unit of gain

For odd m=2r+1>=5 reflect C_m across a vertex and its opposite edge. Its quotient is P_{r+1}; both endpoint orbits are connected (one singleton and one adjacent pair). For even m=2r>=6 reflect across two opposite edges. Its quotient is P_r; both endpoint orbits are connected adjacent pairs. In either case the interior orbits are nonadjacent pairs. Their induced subgraph consists of two disjoint paths, exchanged by reflection; taking a Cartesian product with G introduces no edges between these two copies.

Let k be the quotient path order (k>=3), and let I be its interior layers. As before, domination of invariant sets is equivalent downstairs and upstairs. If a quotient CDS meets either endpoint layer, its lift is connected by Section 1. If a nonempty quotient selection is entirely in I, its lift is disconnected. The fixed-face complex is therefore exactly L(G square P_k) union Delta(I). Section 4 gives its total Betti number B(G square P_k)+1. Smith and Section 5 prove

\[
 B(G\square C_m)\ge B(G\square P_k)+1
 \ge B(G\square K_2)\ge B(G).
\]

For m=3, C_3=K_3, and swapping two adjacent true twins gives connected orbits with quotient K_2; Smith then reduces K_2 to K_1 as above. For m=4, C_4=K_2 square K_2, so the prism inequality applies twice. This completes the proof for all m>=3. QED.

## 7. Scope and review obligations

The exact proof uses only the connected-dominating model, augmented homology, elementary involution Smith inequality, two finite Boolean filtrations, and a chain-level nullhomotopy. No numerical experiment or unverified solver result is needed. The original paper's Question 5.9 explicitly asks whether Cartesian products of graphs with nontrivial bold homology have nontrivial bold homology; its Table 1 also records cycle examples. The related later paper [From the Mayer–Vietoris spectral sequence to überhomology](https://doi.org/10.1017/prm.2023.104) discusses bold homology and path products, including vanishing of P_3 square P_2 (consistent with the path bound here). A bounded public search on 4 December 2026 using bold homology, Cartesian products, cycles and Smith theory located these papers but no all-cycle monotonicity theorem; this is not a comprehensive novelty review. The later paper's full text was not accessible in this invocation.

The unrestricted product question still includes factors without suitable reflection or connected orbit reductions. The two-boundary recurrence and explicit outer-layer chain contraction may be reusable for quotient trees or branched factors. Independent reviewers should reconstruct the good-root subcomplex and verify the relative chain homotopy, then assess original scope and priority. The result is not yet independently reviewed, Lean-formalized, or incorporated into the canonical synthesis.
