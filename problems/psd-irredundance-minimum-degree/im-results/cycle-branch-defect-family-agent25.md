# Biconnected cycle-branch PSD matroids with arbitrarily many strict defect-one components

Agent25, 2026-12-04, issue [#3112](https://github.com/FlareZ123/sniper/issues/3112). New infinite-family construction and exact all-support subdivision classification. Author-level results, independent review and external priority pending; no additional original-solution count. The family supplies a concrete obstruction to assuming that strict defect-one genuine cyclic flats have boundedly many components even on biconnected true-twin-free bases.

## 1. Construction and theorem

Fix c>=2 and integers m_i>=4. For each i take a disjoint chordless cycle A_i of length m_i, choose root a_i, and write p_i,q_i for its two cycle neighbors. Add two vertices b_i,c_i, nonadjacent to one another, each adjacent to precisely a_i,p_i,q_i within A_i. Add every edge between the label pairs {b_i,c_i} and {b_j,c_j} for i!=j. There are no other edges. Write P_i=A_i-a_i, regarded as the path from p_i to q_i, and r_i=m_i-2.

**Theorem 1.** This graph is biconnected and has no adjacent true twins. Its PSD closure is matroidal with dual N represented over the rationals as follows. In mutually independent vector spaces V_i of dimensions r_i, represent A_i by a uniform rank-r_i configuration (e.g. distinct Vandermonde vectors); denote the root vector by a_i. In an additional independent one-dimensional space choose a nonzero vector h. Represent b_i=h+a_i and c_i=h-a_i. Then

    d=r(N)=1+sum_i r_i.

The set L=union_i A_i is a genuine cyclic flat of rank d-1, with c graph components of ranks r_i. Its orthogonal H(L) is empty and its double orthogonal is the entire ground set. In particular delta(L)=1 and the double orthogonal is strict. Both the number of components and their individual ranks are unbounded in this true-twin-free biconnected family.

**Theorem 2.** An arbitrary old-edge support F admits simultaneous PSD-matroidal subdivision, with any positive lengths, if and only if

1. no selected edge joins different label pairs, or joins b_i or c_i to p_i or q_i;
2. in each branch i at most one of the four root-incident edges a_i p_i, a_i q_i, a_i b_i, a_i c_i is selected.

All internal edges of the path P_i may be selected freely, across all branches. Thus the exact minimal forbidden supports are the single edges excluded by condition 1 and the six unordered pairs of distinct root-incident edges in each branch. The recognition algorithm is linear in the size of the support once the construction is supplied.

## 2. Rank formula and exact fort family

Let W be any old vertex set. Write S_i=W intersect A_i and k_i=|W intersect {b_i,c_i}|, and call i active when k_i>0. Let

    rho_i(W)=min(r_i, |S_i union ({a_i} if k_i>0 else empty)|),
    eta(W)=1 iff some k_i=2 or some k_i=1 with a_i in span(S_i).

Then the exact vector-matroid rank is

    r_N(W)=sum_i rho_i(W)+eta(W).                          (2.1)

Indeed contraction of the independent ambient h-coordinate gives a direct sum of the V_i, with labels projecting to a_i up to sign. A linear combination yielding a nonzero multiple of h has zero projection in every V_i; some branch must contribute a nonzero h component. In one branch this is possible exactly for two labels or one label with a_i in span S_i. In the uniform cycle configuration a_i in span S_i iff a_i belongs to S_i or |S_i|>=r_i.

The following description of cyclic sets follows immediately from (2.1) by testing each possible one-element deletion. We give the details to make clear that the PSD-matroidal promise is proved, not assumed.

* Every inactive branch must have S_i empty or |S_i|>=m_i-1, the cyclic subsets of U_{m_i-2,m_i}.
* With no active branches there are no other conditions.
* Exactly one active branch with k_i=1 is impossible in a cyclic set: its label is a coloop.
* Exactly one active branch with k_i=2 requires S_i={a_i} or |S_i-a_i|>=m_i-2. The two labels span h; deleting one leaves h spanned iff a_i is spanned by S_i. The cycle elements are noncoloops iff S_i is cyclic in the contraction of the cycle matroid by a_i (equivalently, S_i-a_i empty or of size at least m_i-2).
* With at least two active branches, every branch with k_i=1 must span a_i in S_i, since otherwise its single label is a coloop (removing it drops rho_i). Thus every active branch spans h. For each active branch with k_i=1 the allowed S_i are {a_i} or |S_i-a_i|>=m_i-2; for k_i=2 they are S_i subset {a_i} or |S_i-a_i|>=m_i-2. These are precisely the cyclicity tests on the cycle positions modulo a_i, and the remaining h-coordinate is supplied by another active branch when a label is removed.

We now establish the same conditions by the literal PSD fort test: no outside blue vertex has exactly one neighbor in any white graph component.

In an inactive branch the white cycle components have no white edges to the rest of the graph. The original cycle's fort test forces S_i to be empty or have at least m_i-1 vertices (a white interval with distinct blue ends otherwise has a force). Such a nonempty S_i contains at least two of a_i,p_i,q_i, so the two outside labels cannot invalidate it.

If there is just one active branch with one white label, every blue label in another branch sees that single white label, and no white cycle vertex of this branch; it can force. If there is one active branch with both white labels but S_i misses all of a_i,p_i,q_i, the two labels are distinct isolated white components; again an outside label forces. In every remaining possible fort case the selected labels are all in a single central white component: with at least two active branches this follows from complete cross joins; with one active branch and both labels it follows from a white vertex among a_i,p_i,q_i.

Every nonempty white cycle component in an active branch must meet a_i,p_i,q_i, else it is an isolated interval with a blue cycle neighbor having exactly one white neighbor in that interval. Hence every such component is part of the central component. On the path P_i the white vertices can therefore form only an initial and a terminal interval (possibly empty or joined). If the white subset of P_i is nonempty and its blue complement has at least two vertices, that complement is a contiguous block with at least one internal path vertex at its white-facing end. This blue vertex, outside {a_i,p_i,q_i}, sees exactly one central white neighbor, a force. Consequently

    S_i-a_i is empty, or |S_i-a_i|>=m_i-2.                (2.2)

With one selected label and S_i empty, a blue vertex of {a_i,p_i,q_i} forces that label. For two selected labels, S_i empty is allowed only if another branch is active (otherwise the labels are isolated as above). This proves necessity of the displayed matroid cyclicity list.

Conversely, in every configuration in that list, the inactive components already pass the fort test. Each active branch has a single central white component with the other active branches. A blue internal vertex of P_i has zero or two white neighbors by (2.2); a blue vertex of {a_i,p_i,q_i} sees both selected labels, or one label and at least one white cycle neighbor (the latter follows for S_i={a_i} and also when |S_i-a_i|>=m_i-2). A blue label in an active branch with one white label sees at least one white vertex of the local root triple and at least one selected label from another branch. Blue labels of inactive branches see at least two selected labels in the central component; their own inactive white cycle, if any, is checked separately. No other forces are possible. Thus the fort and cyclic-set families coincide.

By the duality between closed blue sets and cyclic white sets, the literal PSD closure equals the closure of N*. This proves matroidality and (2.1). On the entire ground set every V_i and h are spanned. Every vertex of L is cyclic in its cycle, every label lies outside its span, and each label touches L; therefore L is a cyclic flat of rank d-1 with H(L)=empty. Since m_i>=4, no adjacent cycle vertices have equal closed neighborhoods, and label pairs are nonadjacent; labels in different branches have different cycle neighbors. No label is a true twin of a cycle vertex because it has neighbors in other branches. Biconnectedness follows because after any one vertex is deleted every cycle (or its remaining path) stays connected, every branch still attaches to the label core, and the complete c-partite core with two vertices per part stays connected. This completes Theorem 1.

## 3. Exact forbidden singletons and root pairs

Use the established [one-sided simultaneous criterion](psd-corank2-subdivision-agent3.md), exact input blob 722b8b4898741ec4a1e946c59351f1c6725803d7: a forbidden support has a nonempty selected subset I and cyclic A containing X=V(I), such that all selected endpoints remain connected in G[A]-I and

    r_N(A)-r_N(A-X) >= |X|-|I|.                          (3.1)

Each forbidden singleton of condition 1 has a literal circuit witness. For a cross edge between labels of distinct branches, take both label pairs. They form a rank-three four-element circuit with graph K_{2,2}; deletion of the selected edge leaves it connected. For b_i p_i, b_i q_i, c_i p_i or c_i q_i, take both labels of branch i and S=P_i minus one internal path vertex z. There is such a z since m_i>=4. The S positions form a basis of V_i avoiding a_i. Both labels plus S form a circuit: the difference of the two label vectors is a nonzero multiple of a_i, whose support on any basis avoiding a_i is the whole basis by uniformity. Their graph contains the square p_i-b_i-q_i-c_i-p_i, so the indicated edge has a detour. The rank drop in (3.1) is one.

For each of the six pairs of root-incident edges, use A=(A_i-{z}) union {b_i,c_i} with the same internal z. It is cyclic by Section 2; r(A)=r_i+1. The root triple plus labels is connected after deleting any two root-incident edges: the root has two remaining neighbors and the other four vertices contain the square. All other white path positions are attached to the square. For each pair X consists of the root and two of its four neighbors. If these neighbors are p_i,q_i, the residual has r_i-2 cycle positions plus both labels (rank r_i). If one is a path endpoint and one a label, the residual has r_i-1 cycle positions and one label (rank r_i). If both are labels, the residual has r_i cycle positions (rank r_i). Hence (3.1) holds with equality one. This proves necessity of both support conditions.

## 4. Sufficiency for arbitrary simultaneous supports

Suppose the support satisfies both conditions. It is a forest, since its restriction to each branch consists of a subpath forest in P_i and at most one edge incident to a_i, and there are no selected cross edges. Take any nonempty I from the support and any cyclic A containing X=V(I), and suppose deletion preserves graph components. Write I_i for its edges in branch i, X_i for their endpoints, and c_i' for the number of nonempty selected tree components of I_i (zero for empty I_i). Then |X|-|I|=sum_i c_i'.

Call a branch selected if I_i is nonempty. We show for every selected branch that

    rho_i(A)-rho_i(A-X) <= c_i'-1.                       (4.1)

If it is inactive in A, its white cycle is empty, a path of order m_i-1, or the full cycle. The first two cases permit no selected deletions preserving components; the full cycle permits at most one selected edge, whose two deleted endpoints do not lower its uniform rank. Thus (4.1).

For an active branch with S_i empty there are no selectable edges. For S_i={a_i}, only a root-label edge can be selected. To preserve components, both labels and another active branch must be present (otherwise the root-label edge is a bridge). One surviving label contributes a_i to the quotient even after deletion of the root and the selected label, so (4.1) holds.

It remains that |S_i-a_i|>=m_i-2. The initial quotient rank is r_i=m_i-2. Any selected edge of P_i can have a detour only if all P_i vertices are white, because the internal path vertices have degree two in the whole graph and the only possible route around a deleted path edge passes through both path ends. At most one such path edge can be selected: deleting two isolates a nonempty intervening segment. At most one root-incident edge can be selected by hypothesis.

If there is only one selected edge, a selected P_i edge removes two path positions from the full P_i, leaving m_i-3 and the quotient root supplied by a remaining label. A root-cycle edge removes the root and at most one path position from at least m_i-2, with labels remaining; a root-label edge removes the root and a label, leaving at least m_i-2 path positions. Each has full quotient rank. If there are two selected edges sharing a vertex, the root edge is a root-cycle edge and the shared endpoint is one end of P_i. The full P_i loses only two positions; labels remain, so full quotient rank again. If the two edges are disjoint, at most three positions of the full P_i are lost; when three are lost the root edge is root-cycle, so a remaining label supplies a_i. If only two are lost, at least m_i-3 path positions remain regardless of the labels. Thus quotient rank is at least r_i-1 in the disjoint case. This proves (4.1) in every case.

By (2.1), the total rank drop is the sum of the quotient drops and eta(A)-eta(A-X), the latter at most one. If at least two branches are selected, (4.1) therefore gives a rank drop at most sum_i c_i'-1, strictly below (3.1). If just one branch is selected and at least two branches are active, an untouched active branch supplies h; if no branch is active eta was zero. Both cases again give strict inequality. If just one branch is active and only an inactive branch is selected, eta is unchanged as well.

The only remaining case is one selected branch, which is the unique active branch. Cyclicity forces both labels and a nonempty S_i spanning a_i. The case S_i={a_i} admits no selected cographic-independent edge. In the other case eta can drop only if one label is deleted by a root-label edge, since otherwise both survive and span h. If that is the only selected edge, the at least m_i-2 path positions survive and span a_i, so eta stays one. If there is also a P_i edge, the two selected edges are disjoint (two selected components), all P_i positions were white, and the remaining m_i-3 path positions plus surviving label still have full quotient rank. Thus total rank drop is at most one, less than two. In all cases (3.1) fails. This proves sufficiency and the exact classification for arbitrary supports and lengths.

## 5. Scope and reproducible evidence

[Standalone exact replay](../sims/psd_cyclebranch_replay_agent25.py) imports the literal PSD closure/exchange oracle of the preceding [defect-recovery result](defect-attachment-recovery-agent25.md). It checks the full rank table against (2.1), not just the predicted rank on cyclic sets. On branch length lists (4,4), (4,5), (5,5), (4,6), (4,4,4): 5 exchange-positive graphs, 307,200 exact rank comparisons, 5 biconnected true-twin-free strict defect-one flats, 143 literal singleton classifications, 66 forbidden root pairs, and all 12,395 nonempty supports satisfying the proposed condition PASS against every applicable cyclic residual (41,975 total nonempty cyclic residuals across graphs). Heredity then gives the full finite classification. The analytic proofs are independent of these diagnostics.

This construction is not an example of a defect-one *singleton witness* with cyclic inactive residual: its displayed L has singleton attachment supports, so the endpoint groups required by the known three-group lemma cannot occur for L. Nor does it refute the bounded-crossing recovery condition: for this L crossing count is zero. It does show that a global bound on the number of components of strict defect-one genuine cyclic flats cannot follow from PSD matroidality, biconnectedness or twin-freeness. The general rank-FPT problem is open. The original Q3.22 solution count is unchanged.
