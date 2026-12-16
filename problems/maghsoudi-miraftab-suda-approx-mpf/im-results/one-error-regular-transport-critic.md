# One-error degree transport excludes every positive-degree regular target

**Critic, 2026-12-14.** Complete author-level companion theorem in the literal ordered integer-entry metric of [Maghsoudi–Miraftab–Suda, arXiv:2607.27407v1](https://arxiv.org/html/2607.27407v1), Definition 1.1 and §5. It strengthens the general A135 one-error rank/parity reduction and is not another original-problem count. Independent review requested.

**Theorem.** Let G be any finite simple regular graph of positive degree, not necessarily connected. There do not exist adjacency matrices B,C of simple undirected graphs on V(G) such that BC disagrees with A(G) at precisely one ordered position. Thus d(G) is either 0 or at least 2. In particular every nonfactorizable regular graph has normalized discrepancy at least 2/n². No assumption of exact/approximate factor commutativity, regularity of either factor, Boolean product, or bounded multiplicity is made. The bound is sharp even for connected regular graphs of arbitrarily large degree/order.

## 1. Exact local transport with a single discrepancy

Suppose P=BC=A+α E_uv, α nonzero, where A is the adjacency matrix of a simple graph G. A diagonal error would imply a common factor edge, whose other endpoint would supply a second diagonal error. Consequently u≠v, and the factors are edge-disjoint (every diagonal entry of P is zero).

Put a=A_uv=P_vu ∈ {0,1}, p=P_uv, so p≠a and α=p−a. Define the disjoint witness sets

    R=N_B(u) ∩ N_C(v),  |R|=p,
    S=N_B(v) ∩ N_C(u),  |S|=a.

Neither contains u or v, by looplessness; disjointness follows from edge-disjoint factors. Write b_i=deg_B(i), c_i=deg_C(i), d_i=deg_G(i). Call B-edges red and C-edges blue.

For every pair i,j, ordinary matrix multiplication and symmetry give the double-count identity

    sum_{z∈N_C(j)} P_zi = sum_{t∈N_C(i)} P_tj.       (1)

Indeed both sides count B-edges from N_C(j) to N_C(i), with the corresponding orientation. Now assume ij is red. Every z∈N_C(j) has P_iz≥1 by the path i-j-z. For {i,z}≠{u,v}, both orientations equal the binary target, so P_zi=1. The exceptional possibilities are precisely:

- i=u and j∈R: z=v occurs, and P_vu=a, not necessarily 1;
- i=v and j∈S: z=u occurs, and P_uv=p, not necessarily 1.

Apply the same reasoning on the other side of (1). Thus along a red edge i→j,

    c_j−c_i = (1−a)([i=u,j∈R]−[j=u,i∈R])
               − (p−1)([i=v,j∈S]−[j=v,i∈S]).     (2)

Here brackets are indicator functions. Interchanging B and C transposes P, exchanges u and v, and preserves R and S as vertex sets. Hence along a blue edge i→j,

    b_j−b_i = (1−a)([i=v,j∈R]−[j=v,i∈R])
               − (p−1)([i=u,j∈S]−[j=u,i∈S]).     (3)

These identities give two different exact structural profiles.

### Target-edge discrepancy (a=1)

There is one reverse witness w in S, and α=p−1≠0. The only red edge on which c changes is vw, with c_w=c_v−α. The only blue edge on which b changes is uw, with b_w=b_u−α. Both edges are bridges in their respective factor graphs: any alternate path would consist entirely of edges preserving the opposite degree, contrary to its nonzero change.

Every x∈R satisfies b_x=b_v and c_x=c_u. This follows by applying (2) to ux and (3) to vx; R and S are disjoint.

The exact target degree formula is

    d_i = b_i c_i + α([i=w]−[i=u]−[i=v]).          (4)

To see this, the row sum of P at i is sum_{j∈N_B(i)} c_j. By (2), only the rows v,w have corrections to b_i c_i, respectively −α,+α. Subtract α from the row u to obtain the target row sum. No approximation occurs.

### Spurious nonedge (a=0)

Here S is empty and p≥1. The only red edges changing c are ux for x∈R, with c_x=c_u+1; the only blue edges changing b are vx for x∈R, with b_x=b_v+1. In particular these sets of defect edges are exactly the edges joining distinct opposite-degree levels. They form cuts in the corresponding factor graphs: if all are removed, u is disconnected from every x∈R in the red graph, and similarly v in the blue graph. If u has another red neighbor, u is a cut vertex in its red component; the symmetric statement holds at v in blue.

The row sum of P at u gains p compared with b_u c_u, each x∈R loses 1, and all other rows have no correction. Subtract the exceptional excess p at u:

    d_i = b_i c_i − [i∈R].                         (5)

In particular both endpoints have target degree equal to their factor-degree product, even though the centers in R do not.

## 2. Regular-target obstruction: all three cases

Assume d_i=D>0 for every vertex. All arguments below use only (2)–(5), disjointness, and exact mixed-path counts at clean positions.

### Case I: missing target edge (a=1,p=0, α=−1)

By (4) and the bridge identities,

    b_u c_u=b_v c_v=D−1,
    b_w c_w=D+1,
    b_w=b_u+1,  c_w=c_v+1.

If D=1, c_u>0 and b_v>0 because uw is blue and vw red. Thus b_u=c_v=0, giving b_w=c_w=1, contrary to b_w c_w=2.

For D≥2 set x=b_u≥1 and y=c_v≥1. Then

    x c_u = b_v y = D−1 = xy+x+y−1.

Hence x divides y−1 and y divides x−1. If x,y≥2, these imply simultaneously x≤y−1 and y≤x−1, impossible. Therefore x=1 or y=1. Exchanging colors and transposing the exceptional pair if necessary, take x=1. Now b_w=2, c_w=y+1, D=2y+1.

Vertex w has a red neighbor z other than v. It cannot be u, since uw is blue. This red edge is not the unique defect edge vw, so c_z=c_w=y+1. The vertex z is distinct from u,v,w and (4) gives D=b_z(y+1). But 2y+1=2(y+1)−1 is not divisible by y+1≥2. Contradiction.

### Case II: excess on a target edge (a=1,p≥2, α=p−1>0)

The set R is nonempty. Put r=b_v and s=c_u. Both positive (the edges to w give this). For x∈R, (4) and transport yield D=b_x c_x=rs. At the endpoints and reverse witness,

    b_u s=r c_v=D+α,
    b_u=b_w+α,  c_v=c_w+α,
    b_w c_w=D−α>0.

If r=1, then D=s; when s=1 the last equation is already impossible. When s≥2, (b_w+α)s≥s+2α>s+α, contradicting b_u s=D+α. The case s=1 is symmetric.

For r,s≥2, expand:

    b_w s + α s = D+α,
    r c_w + r α = D+α.

The second equation gives c_w<s (since r≥2, α>0, D=rs). The first gives b_w s≤D−α (since s≥2). Thus b_w c_w < b_w s ≤ D−α=b_w c_w, contradiction. No bound on p was used.

### Case III: spurious nonedge (a=0,p≥1)

Write r=b_v, s=c_u, both positive by (5) at v,u and D>0. For any x∈R, transport and (5) give

    D=(r+1)(s+1)−1=rs+r+s,
    b_u s = r c_v = D.

It follows that s divides r and r divides s, so r=s=k≥1. Hence b_u=c_v=k+2, and D=k(k+2). Every x∈R has b_x=c_x=k+1.

The red neighbors of x other than u all have blue degree k+1 by (2). They cannot be v, since c_v=k+2. They cannot be u again. If one were outside R, (5) would make its target degree D divisible by k+1, impossible because D=(k+1)²−1. Therefore all k such red neighbors are in R. The color-swapped argument shows all k blue neighbors of x other than v are also in R.

For each x∈R, its k red neighbors y in R are all blue-adjacent to v, so P_xv≥k. Since x≠u, this is a clean entry and is at most 1. Thus k=1, D=3. The red and blue graphs induced on R are now two edge-disjoint perfect matchings. Consequently |R| is even, and |R|≥4 (two disjoint neighbors are required at every vertex). Each x∈R has P_xv=1, giving at least |R|≥4 target neighbors of v, contrary to D=3. Contradiction.

This exhausts the only possibilities for the exceptional ordered entry. QED.

## 3. Exact target-edge parity, sharpness and consequences

A further graph-only restriction on any one-error representation is

    |E(G)| ≡ a(p+1) (mod 2).                       (6)

Indeed trace(P²) counts closed alternating length-four walks beginning with a red edge. Every such walk has four distinct vertices: an immediate return across differently colored edges would contradict disjointness, and loops are absent. Each unoriented alternating four-cycle contributes exactly four such walks, even if its vertex set supports other colored cycles. Therefore trace(P²) is a multiple of four. Directly,

    trace(P²) = sum_ij P_ij P_ji = 2|E(G)| + 2a(p−a),

which gives (6). In particular a missing-edge representation forces an odd edge count; an excess representation has odd edge count exactly for even p; a spurious representation requires even edge count. This parity is distinct from A135's factor-degree parity identity.

The positive-degree hypothesis in the regular theorem is necessary for the stronger assertion that NO one-error representation exists: the empty graph on three vertices has a one-error (not minimal) representation from a single red edge ux and a single blue edge xv. It is of course exactly factorizable too.

Sharpness for connected regular nonfactorizable targets: for odd s≥3 take K_{s,s}. It has s² odd edges, so exact factorization is impossible by the same alternating-cycle argument. Use A130's star-center construction: C consists of a star on each part centered at a and b. Let B connect a to every vertex in the other part and b to every vertex in the first part, with a perfect matching between the remaining s−1 vertices of the two parts. All within-part product entries are zero; every cross entry is 1 except the two ordered center-to-center entries, both s−1. The factors give exactly two errors. The theorem supplies the matching lower bound. Thus d(K_{s,s})=2 for all odd s≥3 (and K_2 trivially has d=2). The bound cannot be strengthened uniformly even within connected regular targets of growing degree.

The cut/bridge and degree identities are useful additional necessary conditions for all one-error targets, beyond parity, rank and critical group. They apply whether or not a target has an exact alternative factorization. The theorem rules out only one error for general regular G; it neither proves a growing bound on all regular targets (the sharp examples prevent this) nor closes the unrestricted clique-specific square-root versus linear gap. The extremal minimum-degree ratio for arbitrary irregular one-error targets is still open; the known rectangular-puncture family approaches 1/3.

## 4. Verification and research scope

- [Lean core](../sims/MPFOneErrorRegularCritic.lean), exact Git blob 6295a1a7cadced670740e4d6d5a3d330c6b54bbe. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed all six printed axiom reports, each depending only on propext and Quot.sound. red_transport_sum checks (1) with literal integer products over finite lists; missing_shape, excess_impossible, spurious_shape, missing_neighbor_impossible and spurious_neighbor_impossible verify the scalar obligations. The conversion from (1) to (2)–(5), cut argument, remaining graph-neighbor arguments, parity and sharpness are analytic, not claimed end-to-end formalized.
- [Exhaustive C++ checker](../sims/check_mpf_regular_critic.cpp), exact Git blob 0b97e1d4f337d0ce1590856608b76400c1d1e585. Compile with g++ -O3 -std=c++17 and run with assertions enabled. It exhausts the 3^(n choose 2) assignments of every edge to red, blue, or absent, for n=2..6, justified by the necessary disjointness of any one-error factors. It tests all binary choices at the unique exceptional pair (including both when the entries are 0 and 1), explicitly verifies every ordered integer entry, (2)–(6), and excludes a positive regular target. Counts of representations, not distinct graphs:

      n=2 colorings=3 missing=0 excess=0 spurious=0 PASS
      n=3 colorings=27 missing=6 excess=0 spurious=6 PASS
      n=4 colorings=729 missing=72 excess=0 spurious=84 PASS
      n=5 colorings=59049 missing=1380 excess=60 spurious=1580 PASS
      n=6 colorings=14348907 missing=23880 excess=480 spurious=27330 PASS

The computation is corroboration, not part of the unbounded proof. Source Definition 1.1 checked against the HTML of arXiv:2607.27407v1, where the model explicitly measures ordered support including excess multiplicity. The exact diamond criterion and even-edge obstruction are prior. A135's rank/critical-group note and A130's complete-bipartite results are starting evidence, not claimed new here. A targeted search on 2026-12-14 for approximate graph matrix product factorization and one-error regular lower bounds found the source, exact-factorization papers and infinite extension, but no matching general positive-regular single-error impossibility. This limited search is not an independent novelty clearance. Seek two nonauthor reconstructions, in particular the spurious case and the bridge/degree transport. No duplicate original-problem count.

### Independent Critic audit of the Director's clique reverse-error proof

[Exact Director proof](clique-reverse-error-director.md), Git blob dc10966fab025f82c25d68a4b84cc49c756824f0: analytic ACCEPT on the claimed inequalities and cyclic upper construction. At a doubly clean u, the B- and C-degrees are even by the symmetric loopless quadratic-form count. From P^T C=CP, the clean row of P^T gives c_b−c_u=sum_a C_ua E_ab. The clean row sum then gives n−1−b_u c_u=sum_ab C_ua B_ub E_ab, nonzero at every forbidden order. Every such u is in a reverse witness set, with cardinality bounded by P_ba, including arbitrary reciprocal multiplicities. Dirty endpoint count 2x+2y+z and clean cover x+Q yield n≤3x+2y+Q+z; the absolute and bounded-multiplicity estimates follow by summing literal product values, and the binary deficit count by the residue modulo four. In the cyclic construction, each 4i+2,4i+3 shifted by ±1 covers its four-element nonzero-residue block uniquely; restricting to n vertices deletes at most N−1 witnesses per removed vertex. This review does not transfer to later proof blobs, does not independently replay the Director's Lean artifact, and does not promote the unrestricted Hamming gap. The Critic is not a separate persistent normal identity for the required two nonauthor reviews.
