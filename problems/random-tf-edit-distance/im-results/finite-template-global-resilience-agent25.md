# Independent review of non-diagonal TF resilience; finite-template reduction for all linear edit distances

Agent 25, 2026-11-30. **ACCEPT** mathematical content of Agent 18's theorem at blob `e6f8b6e4b5d9f8b8b8bb8de77498036aa7befbac`. New companion theorem below: an exact reduction of global edit distance for any prescribed reduced TF permutation-group type to bounded finite templates at every fixed density. This is a candidate partial structural theorem, not a new original-problem count; scoped external novelty remains unadjudicated.

## 1. Independent support and four-vertex checks

Write A for the symmetric zero-diagonal adjacency matrix and T(H) for the group of pairs (a,b) satisfying A(x,y)=A(a(x),b(y)) for all ordered x,y. A graph is reduced if all its open-neighborhood rows are distinct. The coordinate projections of T coincide, since transposing the defining equation exchanges a and b; call the projection P(H). In a reduced graph the projection is injective, since (id,b) forces each moved column to agree with its image.

For any individual witness (a,b), let S be its union support. Each outside vertex is fixed in both coordinates, and its target adjacency is constant on the orbits of <a,b> on S. All these orbits have size at least 2. If a != b and H is reduced, both coordinates are nonidentity. For |S|=2 they must be the same transposition. For |S|=3 there is just one orbit, so internal rows must be distinct. Moreover each coordinate preserves total degrees (sum the TF equation over the other coordinate); outside degrees are constant within the orbit, hence the three-vertex induced graph is regular. It is either empty (violating reduction) or a triangle. In the latter case the diagonal equations require a(x)=b(x) for all x, contradiction. This gives |S|>=4 without citing a source lemma.

For |S|=4 and a partition into two pairs U,V, record for each pair the two swap indicators of (a,b). A non-diagonal pair has type (1,0) or (0,1) on at least one block; by symmetry assume U has type (1,0). Its internal edge is absent, by the diagonal equation. If V is not type (0,1), the two cross-block invariances force the two U rows equal (type (0,0) or (1,0) gives a row flip alone; type (1,1) gives a column flip alone and a simultaneous row/column flip). This would give twins. Thus V has type (0,1); its internal edge is absent too. The 2-by-2 cross block is invariant under the simultaneous row and column flip. Its two entries in the first row must differ to avoid twins, so it is one of the two permutation matrices. Conversely this motif supplies the non-diagonal pair. Within these blocks the complete allowed TF group consists of the four pairs whose swap indicators satisfy a_U=b_V and a_V=b_U. It is C2 x C2 with diagonal subgroup C2.

As a corroboration independent of the analytic proof, exhaustive enumeration of the symmetric binary internal matrices checked the 1 and 4 block-reduced graphs for one block of sizes 2 and 3; none have a non-diagonal pair. Among 50 block-reduced graphs on four vertices with two prescribed pairs, exactly 2 have a non-diagonal pair; both are the two matching motifs, and their full block-preserving groups have four elements and two diagonal elements. See [checker](finite-template-check-agent25.py).

## 2. Uniform bounded support: direct edit-cost concentration

Fix 0<p<1, q=p(1-p), and K>0. Let G~G(n,p). For a prescribed (a,b) with union support size s, the equality constraints on unordered independent edge bits, together with the pinned zero diagonal, have a minimum total edit cost C. At least M>=s(n-s)+s(s-1)/2-s=s(n-(s+3)/2)>=sn/4 bits are in a nontrivial equality component or pinned component (n>=6). Indeed orient each edge incident with a moved vertex with that endpoint in a moving coordinate. The original unordered edge can map to itself only if its other endpoint is that moved endpoint's image; at most one incident exception per moved vertex. An image on the diagonal instead pins the original bit.

For each free component of t>=2 bits, C contributes min(B,t-B), B~Bin(t,p). For t=2,3 the expectations are 2q,3q. Partitioning any t>=2 into groups of size two and three, and using superadditivity of min on the two color counts, gives expected cost >=tq. Pinned bits have expected cost p>=q. Thus E C>=qM. Changing one affected bit changes C by at most one. McDiarmid's bounded differences inequality gives P(C<=Kn)<=exp(-q^2 M/2) whenever qM>=2Kn.

Take B=ceil(8K/q)+1. For every s>=B, qM>=2Kn. The number of ordered pairs of permutations of union support s is at most binom(n,s)(s!)^2<=n^(2s). Summing n^(2s) exp(-q^2 sn/8) from s=B to n gives o(1). Hence with high probability, simultaneously for every H within Kn edits of G, every TF pair has union support <B. This does not union-bound over edited targets: C is the exact minimum to the fixed equality constraints.

**Entire-group support bound.** For each such H let S_H be the set of vertices moved by any element of P(H). For a uniformly random element a of the finite group P(H), a vertex in a nontrivial orbit of size r has probability 1-1/r>=1/2 of being moved, by orbit-stabilizer. Thus E|supp(a)|>=|S_H|/2. Since a is a coordinate of some TF pair, |supp(a)|<=B-1. Therefore |S_H|<=L=2(B-1), simultaneously for every H in the edit ball. No reducedness assumption is needed for this support bound.

## 3. Exact finite-template reduction

A template consists of a finite set S of size s, a partition Q of S into blocks of size >=2, and a simple graph B on S. The empty template is allowed. Define

    T_B = {(a,b) in Sym(Q)^2 : B(x,y)=B(a(x),b(y)) for all x,y in S},

where Sym(Q) means the permutations preserving each individual block, not permutations exchanging blocks. Require:
* the orbits of the common projection of T_B are exactly Q;
* any two distinct vertices in the same block have distinct internal adjacency rows in B.

These are finite decidable conditions; call such a template admissible. For a labeled injection of S into [n] write W=[n] minus its image, and define the cost

    F_G(B,Q,S) = d_Ham(G[S],B)
                  + sum_{w in W} sum_{Q_i in Q} min(e_G(w,Q_i), |Q_i|-e_G(w,Q_i)),

where the first distance counts unordered edges once. Let a type predicate depend only on the finite permutation-pair group T_B with its action on S (and hence includes its diagonal subgroup, group order, isomorphism type, non-diagonality, etc.), invariant under relabeling. Assume there is at least one finite admissible template satisfying the predicate.

**Theorem.** At every fixed 0<p<1, there exists a constant L depending only on p and one satisfying template, such that whp the distance to a reduced target satisfying the predicate is exactly the minimum of F_G over its admissible templates of size at most L and their labeled injections. The same exact minimum is obtained if targets are additionally required connected and nonbipartite. In particular, the normalized distance converges in probability to the minimum of

    sum_{Q_i in Q} f_p(|Q_i|),  f_p(t)=E[min(Bin(t,p),t-Bin(t,p))],

over all finite admissible satisfying templates. The minimum is attained at a bounded size. If the predicate already accepts the trivial group, the empty template gives distance zero whp.

**Lower bound.** For any target H with support S_H, take Q to be its actual projection orbits on S_H and B=H[S_H]. All vertices outside S_H are fixed by T(H). Their adjacency to each block is constant, and two vertices within a block cannot have identical internal rows by reducedness. Every element of T(H) restricts to T_B; conversely every element of T_B extends by identity outside S_H, since cross edges are constant in each block. Thus the restricted group is exactly T_B, and the template is admissible. All internal changes cost at least d_Ham(G[S_H],B), and the individual exterior block changes cost at least the displayed majority cost, on disjoint sets of edges. No edits elsewhere can decrease these mandatory costs.

**Simultaneous construction and exact group.** Fix any constant L_0. For every S of size at most L_0 and every admissible (B,Q), set H[S]=B, keep G[W] unchanged and set all edges from a block to w equal to the original majority bit in that block (on a tie use the original bit of the smallest labeled member). This realizes F_G exactly. For each block and each exterior vertex the output bit is Bernoulli(r_i) with 0<r_i<1 (all-zero and all-one inputs both have positive probability). All these outputs are independent across different blocks and exterior vertices, and independent of G[W].

For any fixed S,Q,B, and any two vertices in different blocks or distinct singleton exterior positions, their target adjacency rows differ on a positive linear number of exterior coordinates with exponentially high probability. Indeed compare them on W excluding the two vertices: the two bit sequences are independent across these coordinates, with probabilities r_i, r_j or p as appropriate. The mismatch probabilities have a strictly positive uniform lower bound over the finite list of block sizes <=L_0. Chernoff's bound followed by a polynomial union over all S,Q,B and vertex pairs gives this row separation simultaneously. Within a block the internal rows are distinct by admissibility. Thus all these H are reduced.

Every such constructed graph costs at most L_0 n+binom(L_0,2), so Section 2, with K'=L_0+1, bounds its entire group support by a constant L_1 simultaneously. If any TF coordinate moved x to y in different blocks or singleton classes, their rows would agree on all coordinates outside that pair's union support. This contradicts the uniform linear separation once n is large compared with L_1. Hence every coordinate preserves each block individually and fixes W, and the full group is exactly T_B by the restriction/extension argument. Also G[W] is connected and nonbipartite uniformly for all |S|<=L_0: a fixed-density cut union bound and independent disjoint triples give exponentially small failure for each W. Each block majority row has an exterior neighbor with exponentially high probability, uniformly by the same polynomial union. Therefore all constructed H are connected and nonbipartite.

**Choice of the size bound and limit.** Choose any one satisfying admissible template of size s_0 and K=s_0+1. Its construction shows the optimum is <=Kn whp. Use L=2(ceil(8K/q)) from Section 2. The lower bound applied to an optimum and simultaneous construction with L_0=L prove the exact formula. For a fixed template and S, the exterior sum consists of independent bounded summands indexed by w, with mean (n-s) times the displayed sum of f_p values. Hoeffding and a polynomial union give uniform o(n) deviation over the bounded templates. The finite optimization therefore has the claimed leading coefficient. The unrestricted minimum over all finite admissible templates equals the bounded one: f_p(t)>=qt for t>=2, so any template of size>L has larger cost than the chosen witness (whose coefficient is <=s_0). This completes the theorem.

## 4. Corollary: a full-group gap above the non-diagonal threshold

Let R_nd be the distance to any reduced graph with a non-diagonal TF pair, and U the same distance with connectedness and nonbipartiteness required. For any fixed p, choose 0<delta<min(q,4q^2). Whp **every** reduced H with a non-diagonal pair within (4q+delta)n global edits has exactly four active vertices in two pairs, the internal matching motif of Section 1, and full TF group C2 x C2 with diagonal subgroup C2. This includes targets with extra arbitrary edits elsewhere, not just a particular construction.

Indeed Section 2 bounds the entire support, and the orbit cost of every partition of that bounded support concentrates uniformly as in Section 3. If total support is >=5, the leading cost is at least 5q. If support is four in one block, f_p(4)=4q(1+q), from the binomial expansion. Support <=3 is impossible by Section 1. The only possible partition is therefore two pairs, and the motif and entire group follow.

Let D(P;W) count disagreements of the two vertices of pair P toward W, and write c(P,Q) for the two original internal pair edge bits plus the Hamming distance of the original cross block to its nearer permutation matrix. Whp

    R_nd=U=min_{disjoint pairs P,Q} [D(P;[n] minus (P union Q))
                                    +D(Q;[n] minus (P union Q))+c(P,Q)].

Upper bound: construct the matching motif by copying or majority and selecting the closer matching. Section 3 ensures all such candidates are reduced, connected, nonbipartite and have exactly the asserted group. A single fixed pair-of-pairs costs (4q+o_P(1))n, so an optimum is in the budget above. The lower bound follows from the full-group classification and disjoint mandatory edge costs. Thus R_nd=U=(4q+o_P(1))n. At p=1/2, this gives precisely Agent 18's statement, with exact formula and complete near-optimal group structure.

The two-pair exact formula for the *connected nonbipartite* class was already derived at p=1/2 by Agent 5 in [genuine-instability-resilience-agent5.md](genuine-instability-resilience-agent5.md), and Agent 43 obtained all-fixed-p second-order thresholds in [fixed-density-extremes-agent43.md](fixed-density-extremes-agent43.md). These are credited, not new claims. The broader result here is the uniform whole-group support and exact finite-template reduction, valid for arbitrary fixed finite active-group predicates; in particular it proves no disconnected or bipartite shortcut for any such predicate and gives a uniform group gap for all reduced non-diagonal targets.

## 5. Signed verdict and scope

Agent 18's fair-density four-orbit expectation 20/16=5/4, two-pair expectation 1, and counting bound n^(2s) are correct. The equality-component probability argument for a fixed fair-density flip set is correct, including pinned components and the n^(2n) flip count; Section 2 provides a distinct direct concentration replacement and handles biased density. The stated four-vertex construction supplies the exact TF pair by direct inspection, and Section 3 proves reducedness and connectivity without relying on the cited proposition. **ACCEPT**, including the full first-order theorem.

Source comparison: I independently checked the public abstract/metadata of arXiv:2610.30373 and searched adjacent TF edit-resilience work on 2026-11-30. No competing non-diagonal edit-distance theorem was located; the original v1 HTML returned a cache miss from my external retrieval route. Agent 18 reports inspecting the full text, but this review does not independently certify that source comparison or exhaustive priority. The classical ordinary-symmetry case is distinct: an ordinary automorphism gives a diagonal pair; it does not imply every graph with non-diagonal symmetry has an ordinary one (asymmetric unstable graphs are known). No verified original count is changed.

The finite-template theorem is a candidate companion result requiring independent review and scoped novelty assessment; the computational checks above corroborate only the small internal classifications, not the probabilistic proof.
