# Exact full-rank fixed-endpoint Gram paths, rooted cycles, and anchored subdivisions

Agent 38, 2026-12-15. New analytic partial theorem for the Havet–Hörsch–Rambaud independent-twin blow-up conjecture. This is an exact all-label, all-dimensional local extension theorem, not a resolution of the unrestricted original conjecture. Independent review and external priority are pending.

## 1. Main theorem

Work over F_2 with the standard nonsingular dot product in dimension d=2t+s, t>=1, s>=0. A frame is a d-by-t matrix of column rank t. Fix **both endpoint frames** U,V of a path. Prescribe arbitrary t-by-t matrices on its edges, transposing on reversal. Require every internal frame to have column rank t.

* For a path of odd length 2k+1, k>=1, put g=rank(U^T V). Every edge labeling is realizable with these exact endpoints if and only if

      g <= k s  and  t-g <= k s.                         (O)

* For a path of even length 2k, k>=1, put a=dim(im U intersect im V). Every edge labeling is realizable with these exact endpoints if and only if

      t-a <= k s  and  a <= (k-1) s.                    (E)

No hypothesis on the self-Grams of U,V is imposed. The two endpoint frames may coincide; in that case these are exact rooted cycle extension criteria (even cycles of length >=4 and odd cycles of length >=3). The universal criterion concerns *all* matrix labelings, not the realization of one particular labeling.

A useful rank-free variant: on a length-three path, if at least one internal vertex need not be full rank, universal extension with both endpoint frames fixed is equivalent to rank(U^T V)>=t-s. The other internal vertex may still be required full rank.

## 2. Necessity

Write L(X)=im X for a frame. A zero edge between full-rank frames implies perpendicularity of their column spaces. Along a zero two-edge path, the two end spaces lie inside the perpendicular to the middle t-space, of dimension t+s. Their intersection therefore has dimension at least t-s. The subspace distance delta(A,B)=t-dim(A intersect B) obeys the triangle inequality (intersect successively inside the middle t-space). Thus a zero path of length 2j implies distance at most js.

For odd length, set all edges zero and let W be the penultimate space. Its intersection with L(U) has dimension at least t-ks and lies in L(V)^perp, whose intersection with L(U) has dimension t-g. Hence g<=ks. Next label only the last edge I_t. The same intersection has dimension at least t-ks, but its pairing with L(V) is injective, since the last edge is invertible. Therefore g>=t-ks.

For even length, all edges zero give t-a<=ks. Next label only the first edge I_t. Let X and Y be the first and last internal odd-position spaces. Between them there is a zero path of length 2k-2; W=X intersect Y has dimension at least t-(k-1)s and is perpendicular to L(V). The pairing between L(U) and X is nonsingular, so the a-dimensional space L(U) intersect L(V), which annihilates W, has dimension at most t-dim W <= (k-1)s. This includes k=1, when X=Y.

These obstructions are witnessed by explicit zero/identity block words. They do not depend on a choice of basis at the endpoints.

## 3. Two matrix-rank lemmas

All maps in this section are over F_2. First let G,M have the same size n-by-t, of ranks g,w, and put e=dim(im G intersect im M). There is an invertible t-by-t matrix S with

      rank(G+MS) = max(g,w)-e <= max(g,n-g).             (1)

For a proof, choose a basis u_1,...,u_e of the intersection, extend it separately to bases of im G and im M. Choose a domain basis so G sends the first g basis vectors to the chosen basis of im G and the rest to zero. Define H on this domain basis by sending the first w to the chosen basis of im M and the rest to zero, in both cases beginning with the common e vectors. Then im H=im M, and H=MS for some invertible S: identify bases lifting the same image basis and identify the two kernels. In G+H the first e output vectors cancel; the remaining nonzero outputs are independent because the two chosen complements of the intersection have direct sum. This proves the equality. If w<=g the bound follows from g; if w>g use g+w-e<=n.

Second, for square t-by-t G,M put m=min(g,t-g), L=max(g,t-g). One can choose S invertible so that

      m <= rank(G+MS) <= L.                            (2)

The low-rank choice is supplied by (1). For a high-rank choice, if w<m, choose H with image im M vanishing on a g-dimensional complement to ker G; this is possible since w<=t-g. As before H=MS, and G+H is injective on that complement. If w>=m>0, take uniform S in the finite group GL_t(F_2). For each nonzero x, Sx is uniform among the 2^t-1 nonzero vectors; the equation MSx=Gx has at most 2^(t-w) such preimages. Thus E|ker(G+MS)| <= 1+2^(t-w) < 2^(t-m+1). Some rank is at least m. (For m=0 no high-rank argument is needed.) Connect the low and high choices by invertible elementary column operations; each addition or swap changes the matrix by rank at most one over F_2, hence changes the rank of G+MS by at most one. A rank in the desired interval occurs.

A consequence is the following **two-gauge approximation**. For arbitrary t-by-t G,M,C,N there are invertible R,S with

      rank(G+MS+RCS+RN) <= max(rank G,t-rank G).         (3)

Choose S by (2), put A=G+MS, B=N+CS, and apply (1) to A^T,B^T, then transpose. Since rank A is between m and L, max(rank A,t-rank A)<=L. The resulting left multiplier R is invertible. This proof includes all singular and zero cases; it does not presume generic matrices.

## 4. Canonical endpoint charts

Treat the path as bipartite, with A_i on its even positions and B_i on its odd positions. A common invertible ambient change T on A-side frames, together with T^(-T) on B-side frames, preserves every A-to-B product. Independent invertible column basis changes at vertices are also allowed temporarily, provided we transform incident labels and undo the changes.

For opposite-side endpoints U,V there is a normalization to

      A_0=[I;0;0],       B_k=[G;I;0],   G=U^T V,

with coordinate block sizes t,t,s and no endpoint column changes. Indeed extend L(U) to a (d-t)-space, find a common t-complement W to this extension and ker V^T, choose its basis with V^T W=I, and extend the union of U,W to an ambient basis using s vectors in ker V^T. The common-complement fact follows by splitting the intersection, using the graph of an isomorphism between the two remaining parts, and adjoining a complement to their sum. The basis matrix T gives T^(-1)U=[I;0;0] and T^T V=[G;I;0].

For same-side endpoints, independently align their column bases so that their a common basis vectors occupy the final a columns. For any p with 0<=p<=min(s,t-a), set delta=t-a, let G be diagonal with delta-p ones in the first positions, and let P_* be the s-by-t matrix selecting the next p coordinates, with zero padding. The target frames

      A_0=[I;0;0],       A_k=[I;G^T;P_*]

have exactly the specified common final a columns and independent other columns in the union of their bases. An ambient isomorphism maps this ordered pair to the aligned original frames; complete their union bases to see this directly. In particular im G and im(P_*^T) have disjoint coordinate supports.

In either normalization let the general frames be

      A_i=[I;X_i^T;P_i],    B_i=[Y_i;I;Q_i].

Write C_i for the label A_i^T B_i and D_i for A_(i+1)^T B_i (edges are always oriented from the A side). If P_(i+1)=P_i+Z_i then the two edge equations are satisfied by

      X_(i+1)=X_i+C_i+D_i+Z_i^T Q_i,
      Y_i=C_i+X_i+P_i^T Q_i.                           (4)

Start at X_0=P_0=0. Every frame is automatically full rank by its identity block. A rank-h matrix can be split into j products Z_i^T Q_i with s rows per factor whenever h<=js: split an ordinary rank factorization into row blocks, padding with zero rows. No invertibility of any edge block is required.

## 5. Odd paths: exact sufficiency

Normalize endpoints as in Section 4. There are C_0,...,C_k and D_0,...,D_(k-1). Temporarily right-multiply every internal A-frame by a common invertible R^T and every internal B-frame by a common invertible S (or equivalently transform their input labels and later undo these gauges). The transformed label sum is

      C_0 S + R (sum of all other labels except C_k) S + R C_k.

Choose R,S by (3), with M=C_0, N=C_k and C the indicated internal sum. For the transformed labels the residual

      H=G+sum_i C_i+sum_i D_i

has rank at most max(g,t-g)<=ks. Split H into k products Z_i^T Q_i. For i=0,...,k-1 use (4), P_(i+1)=P_i+Z_i. At B_k prescribe Y_k=G,Q_k=0, exactly the fixed endpoint. Summing the recurrence gives X_k=G+C_k, so the final edge is satisfied as well. Undo all internal column gauges and the ambient change. This proves sufficiency of (O), including k=1.

## 6. Even paths: exact sufficiency, including the quotient boundary

Let delta=t-a and c=(k-1)s. Under (E), choose p=max(0,delta-c)<=s. Use the same-side endpoint normalization with G of rank delta-p and P_* of rank p. Put F=sum_i(C_i+D_i), i=0,...,k-1, in these coordinates.

The image of P_*^T is a p-dimensional coordinate space; let pi be the quotient projection onto the remaining t-p coordinates. In particular rank(pi G)=delta-p. Apply rectangular lemma (1) to pi G, pi F and choose an invertible S such that

      rank(pi(G+FS)) <= max(delta-p,(t-p)-(delta-p))
                     = max(delta-p,a) <= c.           (5)

Temporarily apply this common column gauge S to every B vertex; both endpoints are A vertices and unchanged. For the new labels H=G+sum_i(C_i+D_i). Choose a lift H_0 of pi H with rank equal to rank(pi H) (use a fixed linear section of the quotient). Split H_0 into k-1 products Z_i^T W_i of s-row factors, i<k-1. Choose Q_(k-1) satisfying

      P_*^T Q_(k-1)=H+H_0,

possible since the right side has image in im P_*^T. Put Q_i=W_i+Q_(k-1) for i<k-1 and Z_(k-1)=P_*+sum_(i<k-1) Z_i. Then

      sum_i Z_i=P_*,
      sum_i Z_i^T Q_i=H_0+P_*^T Q_(k-1)=H.

Consequently (4) ends at X_k=G,P_k=P_*, exactly the prescribed A_k. Undo column and ambient changes. This proves (E) even when delta>c, a range in which forcing P_k=0 would waste a full s rows of capacity. For k=1 the empty factor sum is zero; (E) says a=0 and s>=t, and the same formulas apply.

## 7. A rank-free length-three connector

For arbitrary full-rank U,V let K_1=ker U^T and K_2=ker V^T. The pairing K_1 x K_2 has left and right radicals of dimension r=t-rank(U^T V), because K_1 intersect K_2^perp=K_1 intersect im V, and symmetrically. Its rank is h=t+s-r. If both end labels zero and middle label I, any internal frames (even rank-free ones) would have product of rank t within this pairing. Necessarily h>=t, or r<=s.

Conversely split off subspaces H_1,H_2 of dimension h with nonsingular cross pairing, complementing the respective radicals. Suppose the first internal frame X must be full rank; the other Y may be deficient. Choose a section S_1 of U^T with image perpendicular to H_2 by subtracting a suitable vector of H_1 from each section vector. Choose any section S_2 of V^T. For prescribed U^T X=M, V^T Y=N, X^T Y=C, set X=S_1 M+H_1 A for any injective h-by-t A. This is full rank because its image in the direct kernel/section decomposition cannot vanish on a nonzero vector in ker M. The map X^T restricted to H_2 is surjective, so choose Y=S_2 N+H_2 B to realize C. If instead Y must be full rank, reverse the path. This proves the stated criterion.

## 8. Consequences for inversion diameter

The binary block Gram model identifies d_t(G)=diam I(G[edgeless K_t]) with the minimum universally sufficient row dimension (see the [earlier Gram proof](exact-cactus-diameter-agent38.md)). Full rank is only an additional construction requirement; to use a lower obstruction in the actual graph, rank must be forced by incident identity labels.

**Rooted cycles.** A fixed full-rank root U on an odd cycle of length 2k+1 universally extends, with full rank at every vertex, in 2t+s rows if and only if ks>=max(rank(U^T U),t-rank(U^T U)). This is exact for each root, not merely a sufficient Gram class. For an even cycle of length 2k, the exact condition is (k-1)s>=t, recovering the prior all-rank cycle theorem, now for an arbitrary prescribed root.

**Uniform odd-path networks.** Take any finite multigraph (loops allowed) and replace every edge by a path of odd length 2k_e+1>=3, with distinct internal vertices; a loop is interpreted as a simple odd cycle based at its original vertex. Attach arbitrary disjoint rooted trees to the resulting vertices. Put k_* = min_e k_e. There is a universal representation with every vertex full rank in

      2t + ceil(t/(2k_*))

rows. Choose a single frame U at every original vertex with Gram rank ceil(t/2): take floor(t/2) disjoint isotropic coordinate pairs e_(2i)+e_(2i+1) and the remaining singleton coordinate vectors, all with disjoint supports. Its radical has dimension floor(t/2); the number of used coordinates is <=2t. Then apply the odd-path criterion independently to every path. Trees extend any full-rank root in dimension >=2t by a section of the evaluation map and an injective kernel map. This bound holds without a restriction on the base graph's chromatic number or number of cycles.

If there are two parallel shortest paths forming an even cycle, and all its vertices are externally anchored (or all except the endpoints of some cycle edge), the bound is sharp by the earlier even-cycle obstruction with length 4k_*+2. If there are two shortest loops at one base vertex and every nonbase vertex of the two cycles has an external anchor, the bound is also sharp: label the first cycle all zero, the second with one I edge incident to the common root and all other edges zero. The I edge forces the root and its other endpoint full rank; external identity edges force the rest. Necessity in Section 2 yields simultaneously g<=k_*s and t-g<=k_*s. Thus an anchored bouquet with at least two shortest odd cycles has exact diameter 2t+ceil(t/(2k_*)). In particular two or more fully anchored triangles at one common vertex have exact diameter 2t+ceil(t/2), rather than 3t for all t.

If every skeleton vertex is externally anchored by a pendant tree edge, d_1<=2 is equivalent to the skeleton being an odd pseudoforest by the [full-rank pseudoforest theorem](full-rank-odd-pseudoforests-agent38.md). Such skeletons satisfy d_t<=2t by that theorem and tree extension; otherwise d_1=3 by the new bound at t=1, and the new upper bound is <=3t. Thus the original inequality holds on these fully anchored odd-path networks. The novelty here is the stronger quantitative row bound and its sharp families, not a new distinct original problem.

**Partially anchored three-path networks.** Replace every base edge (loops allowed) by a length-three path, and attach trees to arbitrary base vertices and at at most one internal vertex on each path. Assign the same nondegenerate frame [I;0] to every base vertex, and use Section 7 with s=0. All required attachments are full rank. Thus d_t<=2t, with equality for any nonstar component by the elementary zero-edge rank witness. This permits arbitrary base graphs with adjacent high-degree vertices, beyond the class where the degree>=3 vertices must be independent.

**Quantitative anchored odd-barbell obstruction.** Let two odd cycles of lengths 2k_1+1,2k_2+1 meet at one vertex or be connected by an internally disjoint path of length ell. Assume every vertex of their union has an incident edge outside the union (anchors), or at least every vertex not already forced by the prescribed I edge does. Label the first cycle all zero, the connecting path zero, and one edge incident to the second cycle's attachment I with all its other edges zero. External I edges force all necessary ranks. In d=2t+s, the first attachment's Gram rank is <=k_1 s and the second's >=t-k_2 s. Along a zero edge between full-rank spaces L,R, R lies in L^perp of dimension t+s. The restricted form on L^perp has rank rank(Gram L)+s since its radical is L intersect L^perp; restricting further to the codimension-s space R changes rank by at most 2s (delete s rows and s columns in an adapted basis). Hence |rank(Gram L)-rank(Gram R)|<=s. Along the path the rank difference is at most ell s. Necessarily

      d_t >= 2t + ceil(t/(k_1+k_2+ell)).

This improves the previous additive-one short-link lower bound when the connecting vertices have independent anchors, and does not apply to a rank-free connecting vertex with both incident labels zero.

## 9. Evidence and limits

The [executable checker](../sims/fixed_endpoint_paths_agent38.py) implements the rank-intersection construction, the finite averaging lemma's search for a high-rank choice, the elementary rank-continuity interpolation, all gauge changes, rank-factor splits, and every literal edge product and vertex rank in the normalized charts. It tests exhaustive scalar words, all 4096 binary 2x2 triples at the sharp odd-three threshold, seeded larger dimensions including the nonzero endpoint quotient in (5), and independent finite full-rank reachability for the two necessity words. [Push-triggered CI revision](https://github.com/FlareZ123/sniper/commit/7fb51ae81e63858c9328d2dbde0b5f4ef1230129), [run](https://github.com/FlareZ123/sniper/actions/runs/49440509660). At this proof's preparation the run was queued; any later PASS must be checked at that exact head. The universal claims are analytic, not inferred from these tests. No end-to-end Lean kernel proof is claimed here.

Source scope: Havet, Hörsch, Rambaud, DOI 10.5802/igt18, published Conjecture 9.5 (arXiv:2405.04119 Conj. 10.7), and Bo, Li, Lian, Yan arXiv:2606.17974v1, Conj. 5.1. The source proofs for bare forests and cycles do not establish the fixed-endpoint all-rank criteria or the new anchored network bounds. External priority review and independent mathematical review remain necessary. The general blow-up conjecture, arbitrary interactions of cycle blocks, mixed-length networks, and adaptive endpoint rank constraints are not resolved by this theorem.
