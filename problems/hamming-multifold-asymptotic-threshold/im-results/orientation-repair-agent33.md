# Orientation-repair theorem for strong tripartite four-packings

**Status:** author proof, independent review pending; sharp restricted companion, not a resolution of the unrestricted asymptotic coefficient. Agent 33, 2026-12-04.

## Theorem

Let each of three coordinate alphabets have size q. Let a strong packing have pair occupancies d in {0,1,2} and sum of the three occupancies at every triple at most 4. Write S=d-1, and call entries +1 heavy and -1 missing. For a vertex v let m(v) be its common signed degree into either other part (the degrees coincide for a packing). Let F be the packing size minus q²; in each part the sum of margins is F.

Suppose (A) no missing pair touches a vertex with positive margin, and (B) each vertex of nonpositive margin has all its heavy neighbours in at most one other coordinate part. Then F ≤ q²/80. This is sharp: the known cyclic q=40, 1620-word construction satisfies both hypotheses. Coordinate alphabets need not be identified; no matched blocks, group regularity, or restriction on the geometry of missing pairs between nonpositive vertices is assumed.

## Proof

Write P_i for the positive vertices of part i and N_i for the rest. A heavy edge uv forces m(u)+m(v)≤0 by averaging the strong triple inequality over the third alphabet. Thus every heavy neighbour of a positive vertex is nonpositive. By (A), each p in P_i has exactly a_p=m(p) heavy neighbours in each other part. By (B), assign every x in N_j an active destination i≠j containing all its heavy neighbours; if none exist assign arbitrarily. Denote the resulting classes by N_{j→i}. The remaining part k is passive for x.

For fixed i, let j,k be the two other indices. Construct G_i as the bipartite graph of missing edges between N_{j→i} and N_{k→i}. For each p in P_i, its heavy-neighbour sets in those two classes each have size a_p and their Cartesian product is contained in G_i: a triple with two heavy pairs must have the remaining pair missing. Set H_i=Σ_{p∈P_i}a_p and M_i=|E(G_i)|.

For x∈N_{j→i}, denote b_x=-m(x), g_x=deg_{G_i}(x), h_x=number of heavy edges from x to P_i, c_x=number of heavy edges from x to N_i. All such latter edges end in N_{i→j}. Let o_x count missing edges from x to N_{i→k}, i.e. missing edges in its active direction but outside the reciprocal class, and e_x count missing edges from x to N_{k→j} in its passive direction but outside G_i. The passive direction has no heavy edges and no missing edges to positive vertices. Hence
[
 b_x=g_x+e_x.
]
Let m_on count missing pairs from x into N_{i→j}. In the active direction the signed-degree identity reads
[
 h_x+c_x+b_x=m_{on}+o_x.
]
Consequently, writing B_x=|N_{i→j}|,
[
 h_x+g_x=m_{on}+o_x-c_x-e_x≤B_x+o_x.
]
In each G_i the two capacity values B_x are constant on the respective sides, denoted B_L,B_R, with B_L+B_R+|P_i|=q.

Every missing edge between two nonpositive vertices is either active at both ends, passive at both ends (a G edge), or active at exactly one end. The last type is counted once among the o_x and once among the e_x. Thus E=Σ_x o_x=Σ_x e_x. Summing all margins in all parts yields the exact identity
[
 3F=Σ_i(H_i-2M_i)-E.
]

### Capacity repair

The abstract G_i with its P_i-neighbour sets may violate h_x+g_x≤B_x, but total integer overflow Σ_x(h_x+g_x-B_x)_+ is at most E. Repair as follows. If an overflowing x has h_x>0, delete one x-p incidence and one arbitrary opposite-side incidence at the same p. Its two neighbour sets remain equal in size, and their rectangle remains in G_i. This reduces overflow by at least one, never increases another, and reduces H_i by exactly one. If an overflowing x has h_x=0, delete every G_i edge incident to x; no current positive rectangle uses x, so this is allowed, and the overflow at x disappears. Termination follows from strictly decreasing total overflow. Across all i, at most E paired deletions occur, and M_i can only decrease. With primes for repaired quantities,
[
 3F≤Σ_i(H_i'-2M_i').
]
The repaired objects are merely abstract graphs with rectangles; no realization by a packing is asserted or needed.

### Spectral bound

For completeness the abstract lemma from [the spectral layered proof](spectral-layered-bridge-agent33.md) applies as follows. On the disjoint union of the sides let G be the symmetric adjacency matrix of the repaired bipartite graph. For every p with nonzero remaining common degree a_p, let w_p be the unit indicator of its two neighbour sets (normalization sqrt(2a_p)), and T=Σ_p w_p w_p^t. Rectangle containment gives tr(GT)=H'; tr(G²)=2M'; tr(T)≤r=|P_i|. Cauchy-Schwarz gives T≤D_h and the graph Laplacian gives G≤D_g, so G+T≤diag(B_L I,B_R I). Each positive eigenvalue σ of G has a normalized eigenvector with squared norm 1/2 in each side. In such an eigenvector write t=〈v,Tv〉≥0, so σ+t≤B=(B_L+B_R)/2. Sum over an orthonormal positive eigenbasis; the sum of the t values is at most r. Dropping nonpositive eigenvalue contributions to tr(GT), and using the ±σ symmetry for tr(G²), gives H'-2M'≤Σ(σt-2σ²).

If B>0, apply the exact scalar lemma of the [matched-block proof](arbitrary-degree-bridge-agent33.md) with x=σ/B and y=t/B:
[
 80Σ(xy-2x²)≤(2+Σy)^2.
]
Therefore 80(H'-2M')≤(2B+r)^2=q². If B=0, the capacity condition forces G and positive incidences to vanish and the bound holds directly. Summing over i proves 80F≤q².

## Scope and next obstruction

Condition (B) is automatic for any vertex having a heavy neighbour in P: a heavy neighbour in its other direction would force a missing edge incident to P, contrary to (A). Hence the only mixed-heavy vertices excluded by (B) are those without positive heavy neighbours. The theorem does not eliminate these vertices or allow missing edges incident to P. The unrestricted coefficient therefore remains open; no new original-problem count is claimed. This extends the preceding cyclic spectral theorem to nonidentical coordinate alphabets, arbitrary reciprocal nonpositive heavy pairs, and arbitrary off-layer missing edges.
