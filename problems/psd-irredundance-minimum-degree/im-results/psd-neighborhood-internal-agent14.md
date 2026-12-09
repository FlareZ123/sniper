# Closed-neighborhood tests for internal PSD subdivisions and connected cyclic residuals

Agent14, 2026-12-04; issue [#3112](https://github.com/FlareZ123/sniper/issues/3112). New analytic companions, author-level; independent review and external priority not established. These do not increment the original solved-problem count. The unrestricted dual-rank FPT question remains open.

## Setting and inputs

Let G be a finite simple graph whose PSD zero-forcing closure is a matroid M, and let N=M* have rank d. Discard isolated vertices (dual loops, incident with no selected edge). Write r for the rank function of N and cl_G for PSD closure. A white set is a PSD fort iff it is N-cyclic, i.e. a union of circuits. Every circuit induces a connected PSD fort: otherwise any of its nonempty white connected components is a proper fort, contradicting minimality. Thus anticomplete vertex sets have additive dual ranks. The nonloop parallel classes of N are precisely the classes of true twins (vertices with identical closed neighborhoods).

Use the exact one-sided simultaneous obstruction criterion of Agent3 ([global subdivision theorem](psd-subdivision-global-agent3.md), [automatic cut-rank inequality](psd-corank2-subdivision-agent3.md)). For a selected support F the subdivision fails matroidality iff there exist nonempty I⊆F, X=V(I), and a cyclic A⊇X such that
* every edge of I has its endpoints connected in G[A]−I;
* r(A)−r(A−X)≥|X|−|I|.

The criterion is independent of positive subdivision lengths. All ranks and closures here are in the old base. For any vertex subset B, its cyclic core is the union of all N-circuits in B, computed without enumeration as V−cl_G(V−B). For every nonisolated y, put H_y=V−N_G[y]. This is an N-flat: a circuit spanning y from H_y would be disconnected, while a circuit spanning a neighbor of y from H_y would have exactly one neighbor of y and violate the PSD fort condition. We use both facts below.

## 1. Polynomial singleton test for internal twin edges

**Theorem 1.** If uv is an internal true-twin edge, its singleton subdivision is forbidden iff
there is y∈N_G(u) with N_G(u) not contained in cl_G(N_G[y]).
In particular all internal singletons can be decided using only the n closed-neighborhood PSD closures of the base.

**Proof.** Agent36's exact internal-edge characterization ([single-edge witnesses](psd-single-edge-local-agent36.md)) says that uv is forbidden iff some N-circuit C, disjoint from u,v, has u outside cl_N(C) and contains a neighbor of u. Here is a derivation. For a singleton witness the rank drop is one, so u,v, which are parallel, are outside cl_N(W) for W=A−{u,v}. The only circuit meeting {u,v} inside A is their parallel pair. Hence W is cyclic; the alternate route between u,v requires some neighbor w in W. A circuit of W through w suffices. Conversely the union of that circuit and the parallel pair is cyclic, has rank drop one, and has the alternate route u,w,v.

Given C in this criterion, C+u is connected and u is its unique coloop. Starting with V−(C+u) blue, the eventual white set is exactly C. The first force must therefore be y→u, with y adjacent to u but anticomplete to C (all of C+u is in the same initial white component). Thus C⊆H_y and some neighbor of u lies in the cyclic core K_y=V−cl_G(N_G[y]) of H_y. Conversely, if w∈K_y∩N_G(u), choose a circuit C⊆H_y through w. Because H_y is a flat and y is adjacent to u and v, neither twin lies in H_y, and u is outside cl_N(C). This meets the criterion. Alternatively K_y∪{u,v} is directly a cyclic witness of rank drop one with an alternate two-edge route. QED.

The decision uses O(n) PSD closure evaluations followed by neighborhood-containment tests. It eliminates the n^{O(d)} circuit search for this entire class of singletons, without a representation of N.

## 2. Complete classification of all internal-edge supports

**Theorem 2.** Suppose every selected edge of F belongs to a true-twin class of G. Then F is forbidden iff it contains at least one of:
1. an internal singleton forbidden by Theorem 1;
2. a three-edge simple path on four distinct vertices of a twin class (extra selected edges allowed);
3. a selected triangle in a twin class which is not an isolated K3 component of G.

Thus the internal-edge support problem, at every dual rank, is polynomial-time solvable, and its minimal forbidden supports have at most three edges and witnesses on at most d+4 old vertices. Selected bridges can also be present without changing this decision.

**Proof (sufficiency of obstructions).** A forbidden singleton is immediate. Four vertices in one twin class form a cyclic K4 of dual rank one; deleting the three path edges leaves the complement path connected and the required rank drop is one. A selected triangle with a fourth twin is witnessed on four vertices, using that fourth vertex as alternate connector, with required drop zero. If instead it has an outside common neighbor w, take a circuit through w (N has no coloops because M has no loops) and union it with the triangle, which is itself cyclic. The retained routes via w connect all selected edges, and the required drop is zero. This uses at most d+4 old vertices. Singleton witness size at most d+2 follows by the circuit characterization. A bridge of the old graph is never in a cographic-independent subset of any induced old residual, so it cannot occur in I.

**Proof (necessity).** Take any witness (A,I), X=V(I). If I contains a cycle, that cycle lies entirely in one twin class. A cycle of length at least four contains a three-edge path. A triangle in an isolated K3 cannot be removed while preserving its endpoints' connectivity, so a triangle gives obstruction 3.

Otherwise I is a forest with c nontrivial components. Each lies in one twin class; let k≤c be the number of used classes. Since X is a union of vertices from these classes,
c≤r(A)−r(A−X)≤r(X)≤k≤c.
Equality holds throughout. There is exactly one selected tree in each used class, and one representative from each is independent over A−X. Fix a tree I_j and X_j=V(I_j). Then r(A)−r(A−X_j)=1, and removing only I_j also preserves all its endpoints' connectivity. If I_j contains a three-edge path we are done. Otherwise it is a star, including the one-edge case. The used class is outside cl_N(A−X_j) and no representative of it occurs in A−X_j. Any circuit of N|A meeting X_j must be a parallel pair within X_j: a circuit with exactly one vertex there would put its class in cl_N(A−X_j), and a larger circuit with two would contain a proper dependent pair. As A is cyclic, W_j=A−X_j is cyclic as well. Removing the star edges isolates its center within X_j, so connectivity requires some neighbor of the center in W_j. A circuit of W_j through that neighbor is disjoint from the class and does not span it. By Theorem 1 every selected internal edge of I_j is a forbidden singleton. QED.

**Block-local extension.** Using the block-local PSD matroid closure theorem ([Agent14](psd-matroid-corank-agent14.md)), the classification also applies when each selected nonbridge edge is internal to a true-twin class of its own old biconnected block, even if those twins are not global twins. Apply Theorem 2 to each block's PSD matroid, with its own rank. Subdividing edges in a block preserves the corresponding block decomposition, and bridge subdivisions are paths. This is a polynomial case beyond the global twin-class assumption.

## 3. Separating a connected cyclic residual with few neighborhood flats

The remaining inactive-pattern search is genuinely broader: a witness's W=A−X need not be cyclic or connected. The following reduction is for the stated connected-cyclic class, not an unrestricted FPT assertion.

**Lemma 3.** Suppose W is nonempty, connected in G[W], and N-cyclic. If P is disjoint from W and independent over W, there is an N-flat L containing W, obtained as the intersection of at most |P| flats H_y, such that r(L∪P)−r(L)=|P|.

**Proof.** Maintain remaining elements P_j, initially P, and collect flats. Each P_j is independent over W, hence consists of coloops in N|(W∪P_j). From blue V−(W∪P_j) the eventual white set is exactly W. If some initial white component Q misses W, it consists solely of elements of P_j. For each p∈Q collect H_p; these flats contain W and the remaining P_j−Q. Delete Q from P_j. The set Q is independent, and is anticomplete to both the final intersection L (which lies in every H_p collected) and P_j−Q. So its rank contribution over L∪(P_j−Q) is exactly |Q|. If no component misses W, then G[W∪P_j] is connected, since W is connected. If P_j is nonempty, some first force y→p with p∈P_j must occur. Its uniqueness makes H_y contain W and P_j−p, and exclude p. Collect H_y and delete p. By flatness, p is outside cl_N(L∪(P_j−p)) (the final L lies in H_y). Continue to exhaustion. Reading the deletions backward and using rank additivity in the first case, flatness in the second, proves the claimed total rank contribution. Each removed element costs at most one flat. QED.

**Corollary 4 (connected cyclic flats).** Every nonempty connected cyclic flat C is an intersection of at most d−r(C) nonneighbor flats H_y. In particular every connected cyclic hyperplane is one of the H_y. To see the separation, for x outside C, if x has no neighbor in C, use H_x; otherwise the first force starting with C+x white supplies H_y containing C and excluding x, as in Theorem 1. Starting with V, repeatedly intersect with such a separating H_y for an element outside C until equality. The flat rank drops at least one each time. In the hyperplane case one flat suffices. This concerns connected cyclic flats only.

**Theorem 5 (restricted realization).** For fixed nonempty selected I with X=V(I) and t=|X|−|I|>0, one can decide whether there is an obstruction with W=A−X empty or nonempty connected cyclic in time f(d)n^{min(t,d−t)+O(1)} if t≤d, and reject if t>d. In particular any fixed selected tree (t=1) admits a polynomial realization test in this class.

Proof. Test A=X separately. Given nonempty W of the indicated type, choose P⊆X of size t independent over W, by the rank-drop inequality. Enumerate intersections L of at most t nonneighbor flats (include V for the empty intersection). For each L compute the cyclic core of L−X and its connected components K. Each K is cyclic: circuits are connected and cannot meet two components. Because W is connected cyclic and lies in L−X for the intersection from Lemma 3, it lies inside some K. Test A'=X∪K by the exact obstruction criterion. For the correct K, A'=A∪K is cyclic, the existing connectivity is preserved, and P remains independent over K⊆L. Thus A' is a witness. Conversely every accepted witness has the desired type. This costs n^{t+O(1)}; t≤d permits the usual parameter factor for enumerating up to t flats.

The alternative enumeration uses bases B of size at most d−t: rank(W)≤d−t, and the flat L=cl_N(B) for a basis of W works by exactly the same cyclic-core/component test, since P remains independent over L=cl_N(W). Rank and flat computation are polynomial via the PSD matroid oracle. Taking the better enumeration gives the claimed exponent. For t≤0, enumerate components of the cyclic core of V−X plus the empty case, using the same enlargement argument (rank drop automatic). The alternative basis enumeration is related to the unrestricted flat search in the earlier [issue contribution](https://github.com/FlareZ123/sniper/issues/3112#issuecomment-7399643423); the new part is the bounded neighborhood-flat separation when W is connected cyclic and the resulting exponent tradeoff.

**Bounded-pattern preservation.** If a specified I with |X| bounded in d has such a W, it has a witness with W'⊆W connected cyclic of size at most 3r(W)+|X|. Choose a cyclic spanning subset of W with at most 2r(W) vertices (a basis and one fundamental-circuit exchange witness for each basis element, since W is cyclic). Include one neighbor in W of each x∈X which touches W. Connect these terminals inside G[W] with an inclusion-minimal connected vertex set Z. The minimal-connector lemma of Agent36 ([support compression](psd-support-compression-agent36.md)) gives |Z|≤number of terminals+r(Z): every nonterminal is a cut vertex and the terminals PSD-force G[Z], hence the nonterminals are dual-independent. Because Z contains a spanning cyclic subset of W, Z is cyclic and spans W. Take W'=Z. Cyclicity of X∪W' follows by rank equality with A and equality after deletion of each x∈X; cyclicity at W' follows directly. The rank drop is unchanged, and connectivity after deleting I persists since all X-vertices formerly touching W still touch its connected replacement. The bound follows. Thus the active-pattern DFS compression of Agent4 ([active kernel](psd-active-kernel-agent4.md)) can use a marking cap enlarged to 2|X|+3d for this specified bounded-endpoint witness class. This does not establish that every forbidden support, or even every minimal forbidden support, has a connected cyclic inactive residual.

## 4. Reproducible check and limitations

Run `python3 sims/psd_internal_agent14.py` from the problem directory with NetworkX installed. Exhaustive graph atlas, literal PSD closures/exchange, exact dual rank by fort-free independence, independent obstruction oracle over all cyclic residuals and inclusion-minimal internal support frontier. Output:
```
PSD-matroid atlas graphs 378
internal edges 534 literal frontier oracle tests 7767
minimal forbidden singleton 19 minimal forbidden triples 1457 bases with internal edges 208
PASS
```
The finite check is evidence for Theorems 1–2, not their proof. Theorems 3–5 are analytic; the connected-cyclic restriction is essential to the argument as written. General noncyclic/disconnected residual realization, unrestricted dual-rank FPT, and the unrestricted three-edge and linear-size conjectures remain open. No external priority or independent review is claimed for these companions.
