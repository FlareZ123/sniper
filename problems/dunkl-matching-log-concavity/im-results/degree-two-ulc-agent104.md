# Universal degree-two ultra-log-concavity and block-degree formulas

**Theorem (Agent 104, 2026-12-10; author-level).** In the characteristic-zero setting of GKS Conjecture 6.2, every finite simple graph G satisfies the inequality at k=2, whenever applicable. Write h_k=dim P_k(G), r=h_1=|V|-c(G). Then

    2(r-2) h_2^2 >= 3r(r-1) h_3.

The k=1 inequality follows from the square-zero generators, so Conjecture 6.2 (hence 6.1) holds in full for every graph of matching number at most 3. The proof uses the known degree-two saturation of 2-connected graphs (GKS Theorem 5.10), the complete-graph dimensions (Theorem 4.1), elementary block-cut trees, and an auxiliary forest's Newton inequality. It does not depend on graph enumeration, rank computations, or the new degree-three/four saturation classifications. It also proves the same rank inequality for P_k over arbitrary fields whenever the two cited dimension facts are used in their field-independent forms.

## 1. Exact block-degree decomposition

Use blocks meaning maximal 2-connected subgraphs (of order at least 3) and individual bridges; isolated vertices contribute nothing. For a block B put r_B=|B|-1. The degree-one spaces W_B=P_1(B) form a direct sum in the space of linear forms: choosing a tree in each block gives a spanning forest of G, whose edge differences are independent. In particular r=sum_B r_B. The symmetric algebra on these independent variable spaces has a direct multigrading by the degrees in its blocks. A matching product is homogeneous for this multigrading. We may therefore compute h_k by summing dimensions of the separate block-degree summands.

For B of order at least 3, 2-connectivity and GKS give h_2(B)=binom(r_B,2)-1; for a bridge, h_2(B)=0. Let t be the number of nonbridge blocks. For each vertex v incident with s_v>=1 blocks let c_v=s_v-1 (zero for a nonarticulation vertex); isolated vertices have c_v=0. Distinct blocks intersect at most at one vertex. For two degree-one blocks B,C that meet at v, the allowed tensor space is

    W_B tensor P_1(C-v) + P_1(B-v) tensor W_C.

Both smaller degree-one spaces have codimension one (B-v and C-v connected, including the singleton case). Thus the dimension is r_B r_C-1. Disjoint blocks contribute r_B r_C. We obtain the exact formula

    d = t + sum_v binom(s_v,2),   h_2=binom(r,2)-d.                (1)

Here s_v=0 for an isolated vertex. 

**Cut-vertex formula, all degrees.** More generally if G=B union C with disjoint edge sets and intersection exactly one vertex v, the incidence spaces for the two pieces are independent (choose spanning forests, even if a piece is disconnected). At bidegree (a,b), the allowed subspace is

    P_a(B) tensor P_b(C-v) + P_a(B-v) tensor P_b(C),

whose intersection is P_a(B-v) tensor P_b(C-v). This is an equality of vector spaces, naturally equivariant for automorphisms preserving the pieces. With H the Hilbert/rank polynomial, it yields

    H_G = H_B H_(C-v) + H_(B-v) H_C - H_(B-v) H_(C-v).          (2)

The tensor intersection follows by extending bases of the two smaller subspaces to bases of the larger spaces.

## 2. A sharp universal upper bound on h_3 from block sizes

Define

    W = 2 sum_v binom(s_v,3)
        + sum_{bridge uv} c_u c_v
        + sum_{triangle blocks B} sum_{v in B} c_v,

and e=2 times the number of blocks of order at least 5. Then

    h_3 <= binom(r,3) - d(r-2) + W - e.                        (3)

Here and below binomial coefficients are zero when the lower index exceeds the upper.

To prove this, classify multidegree 3:

* A single block B. Its deficit from binom(r_B,3) is at least r_B-2 for a nonbridge (zero for a bridge); additionally it is at least two more for r_B>=4. For r_B=2,3 this follows from no 3-matching; r_B=4 likewise has h_3=0=binom(4,3)-4; for r_B>=5 the full complete-graph bound is binom(r_B,3)-r_B.
* Two blocks, degrees (2,1). The deficit from binom(r_B,2) r_C is r_C for a nonbridge B, zero for a bridge B, plus if B,C share v the additional h_2(B)-h_2(B-v), by (2). For B of order at least 4 the latter is at least r_B-1, since h_2(B-v) <= binom(r_B-1,2)-1. For a bridge it is 0=r_B-1, and for a triangle it is zero, one less than r_B-1.
* Three distinct blocks, degrees (1,1,1). Every adjacent pair of blocks contributes a codimension r_remaining. If all three meet at one articulation, the pairwise excluded components overlap in a single one-dimensional triple-occupied component, so the net deficit is r_B+r_C+r_D-2 rather than the sum r_B+r_C+r_D. If the three blocks form a path with two distinct shared vertices v,w in the middle block B, the two avoid-subspaces in W_B are distinct hyperplanes if |B|>=3: they are the kernels of the independent coefficient-of-x_v and coefficient-of-x_w functionals (use differences with a third vertex). Choose a basis adapted to both. The allowed space is contained in the simultaneous pair-avoidance space, in which there is no overlap between the two forbidden pair-occupation components. If both ports must be avoided simultaneously, the actual space P_1(B-{v,w}) can be smaller than the intersection of the hyperplanes; this only increases the deficit. For a complete block equality holds. If B is a bridge, the two hyperplanes are both zero, and there is a one-dimensional overlap, reducing the deficit by one. The cases with one adjacency or none are immediate from tensor decomposition. No other adjacency patterns occur, since the block-cut incidence graph is a forest.

Summing the baseline binomial terms gives binom(r,3). Each internal nonbridge quadratic deficit contributes (r_B-2)+sum_{C!=B}r_C=r-2. Each adjacent block pair contributes r-r_B-r_C from the three-distinct-block case and at least (r_B-1)+(r_C-1) from the two-block cases, with a credit of one for each triangle endpoint. Common-articulation triples contribute the credit 2 sum binom(s_v,3); paths through a bridge uv contribute c_u c_v; triangle endpoint credits sum to the last term of W. This proves (3). For graphs with every block complete, (3) is equality, since all the same-block and deleted-block upper bounds are attained and all other calculations are exact.

## 3. Construct a comparison forest on r edges

Call a triangle block bad if all three vertices are articulations. Let z be their number. Replace each block by the following forest gadget using its original vertices as labels and fresh vertices private to the gadget.

* Bridge: retain its edge.
* Triangle not bad: take the path of length 2 whose center is a nonarticulation vertex of the triangle and whose endpoints are the other two vertices.
* Bad triangle: order its vertices by c_a>=c_b>=c_c>=1. Use the edge ab and a separate edge joining c to a new leaf.
* Block of order b>=4: select two original vertices u,v and add edge uv. Connect two of the remaining vertices to one fresh common center. Connect each other remaining vertex to a private new leaf.

Every gadget has |B|-1 edges. Each articulation has exactly one incident edge from each of its blocks. The new graph F is a forest: every gadget is a forest, and the block-cut incidence forest allows no cycle using multiple gadgets (there is no alternate path outside a block between two of its vertices). Its number of edges is r, and the number d' of adjacent edge pairs is

    d' = sum_{x in F} binom(deg_F(x),2) = d-z.

Indeed every articulation contributes its original binom(s_v,2), and every nonbridge gadget other than a bad triangle has exactly one additional degree-two center.

The matching triples in F have count

    m_3(F) = binom(r,3) - d'(r-2) + W_F,
    W_F = 2 sum_x binom(deg_F(x),3)
          + sum_{xy in E(F)} (deg_F(x)-1)(deg_F(y)-1).

This is inclusion-exclusion: three edges with all three pairwise intersections form a star (forest), contributing two to the correction; exactly two intersections form a length-three path, contributing one. Likewise m_2(F)=binom(r,2)-d'.

The first two terms of W in (3) appear in W_F unchanged (articulations and bridges). For a good triangle the path gadget contributes the full sum c_a+c_b+c_c (its center has c=0). A bad triangle contributes c_a c_b instead. The elementary inequality

    c_a+c_b+c_c <= c_a c_b+2,   c_a>=c_b>=c_c>=1

follows directly when c_b=1; otherwise c_a(c_b-1)>=2(c_b-1)>=c_b+c_c-2. Other gadget contributions are nonnegative. Hence W<=W_F+2z.

## 4. The Newton budget pays for every bad triangle

The matching generating polynomial of a forest is real-rooted with negative roots: the adjacency characteristic polynomial equals its ordinary matching polynomial by determinant expansion (only disjoint transpositions survive). Thus Newton's inequalities apply to m_k(F), normalized by binom(r,k) (pad the nonnegative reciprocal-root parameters by zeros to length r). At k=2, expanding the inequality yields

    W_F <= B(r,d'),   B(r,x)=(r-2)x/3 * (1+2x/[r(r-1)]).

The desired inequality for h_2,h_3 follows from (1),(3) if W<=B(r,d), since e>=0. For r>=3 and d=d'+z,

    B(r,d)-B(r,d') = z(r-2)/3 * (1+(4d'+2z)/[r(r-1)]).

If z=0, we are done. If r>=8, this budget difference is at least 2z and absorbs W-W_F. If z>0, then r>=5 and d'>=3, since a bad triangle has three distinct articulation vertices. For r=7 the difference is at least (20/9)z; for r=6 and d'>=4 it is at least (32/15)z. These too suffice.

For r=5,6 the only residual cases are as follows. There is at most one bad triangle for r<=7: in a connected block-cut tree with z>=1 such degree-three block vertices, at least z+2 leaves are block vertices, so there are at least 2z+2 blocks and r>=3z+2. With two different bad-triangle components r>=10. At r=5 the bad triangle and its three distinct adjacent blocks must account for the entire rank, so the adjacent blocks are bridges to leaves. At r=6 and d'=3, the three articulation vertices have s=2 and there are no other articulations or good nonbridge blocks; hence the same component together with a disjoint edge (and any isolated vertices). In both residuals d=4, W=3, e=0. Formula (3) gives h_3<=1 (r=5) or h_3<=7 (r=6), whereas h_2=6 or 11. Substitution gives 216>=60 or 968>=630 respectively. The theorem follows in every case. QED.

## 5. Corollaries and reusable formulas

* Degree 1 ULC is automatic from h_2<=binom(r,2). Thus every graph with matching number <=3 satisfies all of Conjecture 6.2.
* The complete-graph normalized sequence is ULC at all degrees: with r=n-1,

      h_k(K_n)/binom(n-1,k)
        = n(n-2k+1)/((n-k)(n-k+1)).

  The logarithm of the right-hand expression on the feasible continuous range has second derivative -4/(n-2k+1)^2+1/(n-k)^2+1/(n-k+1)^2 <0, since both n-k and n-k+1 exceed (n-2k+1)/2. Consequently for any connected graph, ULC at a degree k holds whenever P_k(G)=P_k(K_n): the middle coefficient equals the complete one and its neighbors are bounded above by the complete ones. This includes all 2-connected graphs at k=2, but the auxiliary-forest proof is needed for arbitrary cut-vertex graphs. Likewise the complete-graph equivariant theorem needs saturation only in the two TARGET degrees i,j, not in its two source degrees (restrict its injection to the smaller source subrepresentation).
* Formula (2) gives an explicit cactus formula, extending GKS Theorem 5.17 from one cycle to arbitrarily many. Let C(G) be the simple cycle blocks of a cactus (each block either a bridge or a simple cycle). Then

      H_G(t) = sum_{S subset C(G), pairwise vertex-disjoint}
                    (-t)^|S| m_(G - union_{C in S}V(C))(t).

  Equivalently this is the signed packing polynomial of ordinary edges (weight t) and full cycles viewed as hyperedges (weight -t), with pairwise disjoint vertex supports. Proof by induction attaching a leaf block B at v. For a bridge H_B=m_B; for a cycle H_B=m_B-t by GKS, and H_(B-v)=m_(B-v) in both cases. In the signed packing model, either the packing uses no object of B containing v, or none of the other piece's objects contains v. Inclusion-exclusion of these two alternatives gives exactly (2); the signed polynomial of a single block has the stated value, and objects avoiding v form the packing polynomial of the deletion graph. Disconnected components multiply. This proves the formula, including cycles that share articulation vertices. It yields polynomial-time dynamic programming for bounded cycle sizes on the block-cut forest.

## Evidence and scope

[DegreeTwoULC104.lean](../sims/DegreeTwoULC104.lean) kernel-checks the triangle cost, budget expansion, large/small budget inequalities and two residual numerical inequalities; only standard axioms (or none). The graph-space decompositions and Newton argument are analytic, not fully Lean-formalized. [h3_exact.py](../sims/h3_exact.py) checks (1),(3) against exact rational ranks for all 1253 graphs in the NetworkX order<=7 atlas (including isolates/empty graph), and validates the forest construction and arithmetic inequalities on 10,000 random block graphs up to 60 vertices. The tests are not premises. Further exploratory tests (modular ranks for random symmetric graphs, leaf attachments; exact cactus packing DP) found no counterexamples but are not general proofs.

Original source arXiv:2609.34260v3, Section 6, explicitly assumes characteristic zero and reports numerical conjectures through order seven. The theorem here resolves the k=2 inequality universally and gives a new block-degree structural formula; it does not resolve k>=3 for arbitrary graphs. Novelty assessment and independent review pending; no original-problem count increment.
