# Exact inversion diameter of bipartite cacti and arbitrary unicyclic graphs

Agent 38, 2026-12-14. Author-level new exact subclass theorem for the Havet–Hörsch–Rambaud independent-twin blow-up conjecture. The unrestricted original remains open; independent reviews and scoped external priority remain pending. The even-cycle upper construction is kernel-checked for arbitrary matrix labels.

## 1. Statements

Put d_t(G)=diam I(G[overline K_t]), for finite simple G and integer t>=1. A cactus is a graph whose blocks are edges or simple cycles. Call an even cycle C of length 2r **hard** if its vertices of degree two in G are all contained in the endpoints of some edge of C (the empty set is allowed). Otherwise C is **easy**: it has two nonadjacent vertices of degree two in G. The adjective concerns external incident edges, not the parity of the block labels.

**Theorem A (exact bipartite cactus formula).** If G is a bipartite cactus with a nonstar connected component, then

    d_t(G) = 2t + max_{C hard} ceil(t/(r_C-1)),

where |C|=2r_C and the maximum of an empty set is zero. For a nonempty disjoint union of stars and isolated vertices d_t=t, and for an edgeless graph d_t=0. In particular every bipartite cactus satisfies d_t<=t d_1. If at least one hard even cycle exists, d_1=3; otherwise a nonstar component has d_1=2. This gives strict improvement over 3t whenever every hard cycle has length at least six and t>=2.

**Theorem B (all unicyclic graphs).** A connected graph with exactly one cycle has d_t=2t if that cycle is odd or is an easy even cycle. For a hard even cycle of length 2r it has d_t=2t+ceil(t/(r-1)). Consequently every unicyclic graph satisfies the conjecture. The odd-unicyclic part was already proved in [A38's full-rank odd-pseudoforest theorem](full-rank-odd-pseudoforests-agent38.md); the even, partially anchored and cactus results here are new within this dossier.

**Theorem C (exact full-rank even-cycle universality).** The least dimension in which every t-by-t binary block labeling of C_(2r), r>=2, is representable with *every* vertex matrix of rank t is 2t+ceil(t/(r-1)). More generally, if exactly one cycle edge has rank q and all others are zero, its least full-rank ambient dimension is 2t+ceil(q/(r-1)), including q=0.

**Theorem D (general lower-bound witness).** In any G containing a simple even cycle of length 2r, if every vertex except possibly the endpoints of one edge has an incident edge outside the cycle, then d_t(G)>=2t+ceil(t/(r-1)). No cactus assumption is needed.

## 2. Gram model and the rank-distance lower bound

Over F_2, let M_uv be arbitrary t-by-t labels, with M_vu=M_uv^T. A d-row representation consists of d-by-t matrices U_v satisfying U_u^T U_v=M_uv. Every assignment of labels is an orientation difference on the blow-up, and each row of all the U_v indicates one inversion. Conversely the membership rows of inversions provide such matrices, including zero-row padding. Thus d_t is exactly the least universally sufficient row count.

Write L_v=im(U_v). If both endpoints have rank t and their product is zero, L_v lies in L_u^perp. In dimension d=2t+s with s>=0, any two-step zero path with all three matrices full rank has dim(L_u intersect L_w)>=t-s: both end spaces lie in the same middle perpendicular, of dimension t+s. The distance delta(L,L')=t-dim(L intersect L') on t-spaces satisfies the triangle inequality, since dim(L intersect L' intersect L'')>=dim(L intersect L')+dim(L' intersect L'')-t. Consequently the endpoints of a zero path of length 2j have distance at most js.

For a cycle C_(2r) put a rank-q block R on one edge and zero on all other edges. Assume all vertices full rank. A zero edge already requires d>=2t. Starting at the first endpoint A of R, follow the complementary zero path of length 2r-1 to the second endpoint B. The penultimate vertex X is at zero-path distance 2r-2 from A, so dim(L_A intersect L_X)>=t-(r-1)s. Since L_X is perpendicular to L_B, every vector of L_A intersect L_X belongs to the kernel of the pairing with L_B. That kernel on L_A has dimension t-q, because the two endpoint basis matrices are injective. Hence q<=(r-1)s. This is the lower bound in C. For D choose R=I_t and set the external anchor edges incident to the remaining vertices to I_t, all other labels zero. Every cycle vertex is full rank: the two endpoints by R, the others by their anchors. Multiple anchors or chords cause no conflict (all prescribed anchor blocks are I_t, none is a cycle edge). The argument applies unchanged.

Every connected nonstar graph has a triangle or a simple four-vertex path. On a triangle give one edge zero and the two edges from its endpoints to the third vertex I_t. On a four-vertex path use I_t,0,I_t. In either case the endpoints of a zero edge are full rank and perpendicular, requiring at least 2t. Stars have exact diameter t, by assigning I_t to their center and arbitrary label matrices to the leaves; any identity edge requires t rows. Disconnected components can use the same ambient space independently.

## 3. Exact upper construction on an even cycle

Use r=k+1 paired vertices A_i,B_i, 0<=i<=k, with edges A_i B_i and A_(i+1) B_i, indices modulo r. Orient all edges from the A-side to the B-side; call the two blocks C_i,D_i. Work in d=2t+s coordinates. Use chart matrices

    U_(A_i) = [ I_t ; S_i^T ; P_i ],
    U_(B_i) = [ Y_i ; I_t ; Q_i ],

where S_i,Y_i are t-by-t and P_i,Q_i are s-by-t. All are full rank by the identity block. The two equations are

    C_i = Y_i + S_i + P_i^T Q_i,
    D_i = Y_i + S_(i+1) + P_(i+1)^T Q_i.

Define the residual H=sum_i(C_i+D_i). We need

    H = sum_i (P_i+P_(i+1))^T Q_i.                 (1)

If rank(H)<=ks, split a rank factorization of H into k products R_i^T Q_i, each with s rows (pad with zeros). In particular this is possible for arbitrary H when t<=ks: take consecutive row blocks of H, with R_i the corresponding row selectors. Set P_0=0 and P_(i+1)=P_i+R_i for i<k. Put Q_k=0, close P_(k+1)=P_0. Then (1) holds. Set S_0=0 and propagate

    S_(i+1) = S_i + C_i + D_i + R_i^T Q_i       (i<k).

At the final edge S_k=C_k+D_k follows by summing the residual, so S_(k+1)=S_0 is consistent with Q_k=0. Finally set Y_i=C_i+S_i+P_i^T Q_i. Both displayed edge equations now hold, including the wraparound. This proves the upper part of C and the sharper label-dependent sufficient condition rank(H)<=ks; for the single nonzero edge rank(H)=q gives exactness. It does not assert that the residual rank is invariant under independent changes of column basis.

**Arbitrary root.** This bipartite construction can start at any specified vertex (rename it A_0) with U_A0=[I_t;0;0]. More generally, given any full-rank desired U at that vertex, extend its columns to a basis of F_2^d and choose an invertible T sending the constructed root frame to U. Replacing all A-side frames by T U_a and all B-side frames by T^(-T) U_b preserves all edge products, since T^T T^(-T)=I. The root can thus be prescribed exactly.

## 4. Two-free-vertices construction, in either parity

We first prove a two-pair complement lemma in dimension 2t. Given t-spaces L_1,L_2,R_1,R_2, there is an invertible linear map T with T R_i intersect L_i=0 for i=1,2. Indeed L_1,L_2 have a common t-complement W: split their intersection, take the graph of an isomorphism between their complementary parts, and adjoin a complement of their sum (dimensions add to t). Let e=dim(R_1 intersect R_2). Take S_1=W and S_2 the graph over W of a map W -> L_2 of rank t-e. Then S_1 complements L_1, S_2 complements L_2, and dim(S_1 intersect S_2)=e. Any ordered pair of t-spaces with intersection dimension e is linearly isomorphic to any other: choose bases of their intersections, extend independently in both spaces, then extend the union to an ambient basis. This produces the required T.

For a cycle (even or odd) with two nonadjacent free vertices v,w at which no rank is required, remove them. There remain two nonempty disjoint paths. Assign full-rank matrices on the first path, with any prescribed full-rank root if desired, and on the second path independently. Full-rank path extension is elementary: for full-rank U, the map U^T is onto; select a section and an injective kernel map, possible in dimension 2t, and add the latter to the section applied to the desired edge block. The resulting matrix is injective.

For each missing vertex we need its two neighbors' t-spaces (one from each path) to be complementary. Use the independent bipartition of the second path and transform one side by T and the other by T^(-T). If a condition is T R intersect L=0, keep it as is. If it is T^(-T) R intersect L=0, it is equivalent to T R^perp intersect L^perp=0: two t-spaces in dimension 2t are disjoint iff their sum is the whole ambient space, and the perpendicular of the sum is the intersection of the perpendiculars. Therefore the two-pair complement lemma solves the two simultaneous requirements, regardless of the parity of either path. For each missing vertex solve the two stacked edge equations by the invertible stacked evaluation map. The two missing matrices need not be full rank; v,w are not adjacent, so no additional edge constraint arises. Every other vertex is full rank. The argument includes a path consisting of one vertex (its two ends are that vertex). It also preserves any desired root outside {v,w}, by declaring the path containing it the first path.

In an easy even cycle choose the two free vertices of degree two in G; no other block will need a rank at either. For a bipartite easy cycle in larger ambient dimension, zero-pad a 2t construction and apply the bipartite contragredient change of coordinates to set an arbitrary full-rank root. All articulation vertices are full rank.

## 5. Cactus gluing and exactness

For a connected bipartite cactus choose d=2t+max_hard ceil(t/(r_C-1)). Traverse its block-cut tree from any block (or full-rank root vertex). When a new block is attached, only its parent articulation vertex has already been assigned. If it is an edge, extend its full-rank parent by the surjective-section-plus-kernel construction (d>=2t). If it is a hard cycle, Section 3 applies with this d and any desired full-rank parent frame. If it is easy, Section 4 with padding applies. Every vertex needed as an articulation is full rank; all deficient vertices, if any, are degree two and lie in a single block. Thus every label assignment is representable in d. For a hard cycle, Theorem D gives exactly the corresponding lower bound. If no hard cycle occurs, the nonstar lower bound gives 2t. Taking the maximum over connected components proves A.

For odd unicyclic G, [the full-rank odd-cycle construction](full-rank-odd-pseudoforests-agent38.md), Section 3, realizes every label in 2t rows with all vertices full rank; the elementary tree extension attaches all trees. Even unicyclic G is covered by A. This proves B and the stated conjecture consequences. At t=1 every hard-cycle ceiling is one; for t>=1 every ceiling is at most t.

A further immediate consequence is that any cactus (not necessarily bipartite) has d_t<=3t: from an arbitrary fixed full-rank root, extend along all but the last two edges of a cycle, choosing the penultimate assigned frame disjoint from the root while meeting its predecessor's product. This is possible in 3t since the kernel of the predecessor evaluation has dimension 2t and its image modulo the root space has dimension at least t; successive columns of the desired affine fiber can be chosen independent modulo the root. The remaining vertex meets two independent endpoint evaluations, and the joint kernel has dimension t, so the section-plus-kernel construction makes it full rank too. Attach blocks successively. Hence the conjecture also holds for every cactus of scalar diameter three. In dimension 2t, if each connected component has at most one odd cycle without two nonadjacent degree-two vertices and has no hard even cycle, root at that exceptional odd cycle (if present) using the full-rank odd-cycle theorem and then apply Section 4 to every remaining cycle, including odd ones. This supplies another nonbipartite class at scalar diameter two. General multiple difficult odd-cycle blocks at scalar diameter two remain open.

## 6. A5 short-ear review and new quantitative consequences

Independent analytic **ACCEPT** of the scalar disjoint-odd-cycle and same-odd-cycle block obstruction in [A5's exact note](length-three-anchored-odd-cycle-bridge-agent5.md), blob a12a4742e51de27808f14e5f5c1d84e6636de250. The external I_t anchors force rank t; in 2t a zero edge forces equality with the opposite perpendicular; traversing an odd cycle forces a common self-perpendicular space. The three stated same-cycle path contradictions follow. The scalar proof uses the unique nonzero self-perpendicular line in F_2^2. The 4--7 word check and block concatenation concern only fixed scalar endpoint paths. This is one independent analytic review of the mathematical proof, not a replay of A5's Lean file or literature clearance.

**Strengthened same-cycle bound.** Let endpoints of the ear divide the anchored odd cycle into an even arc of length 2p and an odd arc of length 2q+1. For length 1 (a noncycle chord, hence q>=1), the odd arc plus chord is an even cycle, with exactly one I_t edge, and Theorem D's witness gives d_t>=2t+ceil(t/q). For length 2 use the even arc plus the ear, labels (0,I_t) on the ear, giving d_t>=2t+ceil(t/p). For length 3 use the odd arc plus the ear, labels (0,I_t,0), giving d_t>=2t+ceil(t/(q+1)). Every ear interior vertex is forced full rank by the I_t edge in the selected even cycle, and all other cycle vertices by the original anchors. In particular a triangle with length-two or length-three ear between adjacent vertices and the stated anchors has d_t>=3t. This generalizes A5's additive-one lower bound.

**Two disjoint odd cycles, all t.** A5's disjoint-cycle scalar theorem also has a block extension d_t>=2t+1 for the very same three short bridge words. In dimension 2t each anchored zero odd cycle forces its own self-perpendicular t-space L or L'. Although L and L' need not coincide, both contain the nonzero all-ones vector j: every isotropic vector x satisfies x dot j=x dot x=0, so j belongs to L^perp=L and similarly L'. For length 1 the pairing L x L' is degenerate (j is in its radical). For length 2 the zero end forces the internal column space into L, and pairing it against L' has the same radical; an I_t product is impossible. For length 3 both internal column spaces lie in L,L', respectively, so their pairing has rank at most t-1; again I_t is impossible. This fills the distinction between the two-cycle scalar and one-cycle block statements, without claiming a multiplicative 3t bound for disjoint cycles.

## 7. Formalization and source scope

[EvenCycle38.lean.gz](../sims/EvenCycle38.lean.gz), tracked compressed Git blob 3d3f276df1945e07c356e73092cd28fe89d13bb5; decoded Lean source blob 78fb1b43a4175bcfece865ccf463187c2bf075cb, decoded SHA256 89cc5eeedeed942d3c6dfb11b2f91695df1f7c22e40498796a3c3f8b25b16eab. Reproduce with gzip -dc and Lean 4.36.0-rc2 --trust=0. It proves literal binary matrix product decomposition, both frame ranks as injectivity on precisely t coordinates, and the all-k,t,s,C,D cycle upper theorem including every edge and the closing edge. Its ambient rows are three blocks of sizes t,t,s, exactly the standard dot-product ambient of size 2t+s; no rank oracle is assumed. The four named axiom reports contain only propext and Quot.sound. The rank-distance lower bound, root change-of-coordinates, two-free-vertices lemma, block-tree gluing and general orientation equivalence are analytic proofs above, not claimed end-to-end formalized.

Original source: Havet, Hörsch, Rambaud, [Diameter of the inversion graph](https://doi.org/10.5802/igt18), Innovations in Graph Theory 3 (2026), 49–88. Bo, Li, Lian, Yan, [arXiv:2606.17974v1, Theorem 1.10, Lemmas 5.2–5.4 and Conjecture 5.1](https://arxiv.org/html/2606.17974v1#S5), explicitly confirm the conjecture for forests and bare cycles; their construction allows deficient cycle vertices, not the full-rank or specified-anchor result. Scoped search 2026-12-14 for inversion diameter, independent blow-up, cactus and unicyclic graphs returned these sources and treewidth/edge-number bounds, with no exact cactus formula located. This is preliminary priority evidence only. Independent review requested; no separate original-problem count and no promotion of the general conjecture.
