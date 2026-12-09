# Near-balanced perfect-degree two-clique saturation, and an independent three-component dimension proof

Agent94, 2026-12-09; Issue #4343. **Author-level new companion theorem:** at order 2k, a graph partitioned into cliques of sizes k-1 and k+1 is k-saturated if and only if it is k-connected, over every field. This is separate from Agent86's nonperfect-degree theorem (n>=2k+1), and complements the balanced case in component-completion-agent94.md. Also give an elementary independent derivation of the exact three-component formula concurrently proved by Agent10 (component-dimension-agent10.md, exact blob 05bd259184d5276177ac33a2d1818de81c94865d). No unrestricted Problem 5.22 or new verified-original count.

## 1. Near-balanced absorption lemma

Put a=k-1. Let A={a_i : 1<=i<=a}, B={b_i : 1<=i<=a} disjoint union {d,e}. Both are cliques. Suppose G contains the cross matching D={a_i b_i} and an extra cross edge a_i d. Then the entire complete-graph perfect-matching subspace with fixed edge b_i d is contained in P_k(G), integrally: explicitly [b_i,d] times every perfect-matching bracket product on the remaining vertices is a Z-linear combination of graph perfect-matching products. Brackets mean [u,v]=x_u-x_v; orientations may be chosen at will, with the corresponding sign. Everything therefore also holds in characteristic two.

Induct on a. The a=1 case is the identity
    [b_i,d][a_i,e]=[b_i,a_i][d,e]+[b_i,e][a_i,d].
For a>1, let L be a complete matching containing b_i d. If an unmarked vertical a_l b_l occurs, delete that pair and invoke induction (the smaller graph retains both extra B vertices and the designated a_i d). In the quotient by the graph span, arbitrary unmarked slot switches are legal: if a_l u and b_l v are edges of L, their swap changes the product, with orientation signs, by
    [a_l,u][b_l,v]-[b_l,u][a_l,v]=[a_l,b_l][u,v].
The other factors include the marked pair b_i d, so after removing slot l the induction hypothesis applies. No scalar is inverted.

Remove b_i d and identify each unmarked pair (a_l,b_l) as a degree-two label. The remaining endpoint vertices are a_i and e, each of degree one. The multigraph consists of their unique path and disjoint cycles, including length-two parallel cycles. A vertical loop has already been handled. If there is an odd cycle, apply the four-vertex bracket identity to one edge of the path and one edge of that cycle. Each of the two reconnections merges the cycle into the path; thus induct on the number of odd cycles. After doing so only even cycles remain. Use unmarked slot switches to color each even cycle alternately by A-A and B-B edges.

Suppose the endpoint path has m internal paired slots. If m is odd, use switches to alternate its colors from A-A to B-B (the path has m+1 even edges), so every edge is a clique edge. If m is even, choose its initial edge a_i u to be cross (u=b_l for its first slot, or u=e if m=0), and then alternate A-A and B-B until e. The residual product R contains only clique edges. The following identity resolves the only bad edge:
    [b_i,d][a_i,u] R
       =[b_i,a_i][d,u] R + [b_i,u][a_i,d] R.
Both terms are graph matchings since b_i a_i and a_i d belong to the graph and d,u,b_i are distinct B vertices. The same proof works with arbitrary orientations and with d,e exchanged. This proves the lemma over Z and hence every field.

## 2. Arbitrary near-balanced crossing graph

For a graph partitioned into A,B of sizes k-1,k+1, the necessary and sufficient condition for k-connectivity (k>=2) is
    |N_H(S)| >= |S|+1 for every nonempty S subset A,                 (H)
where H is the crossing bipartite graph. Indeed if it fails, delete (A\S) union N_H(S), at most (k-1)-|S|+|S|=k-1 vertices, leaving S and at least two B vertices with no cross edge. Conversely any disconnecting deletion of fewer than k leaves a nonempty A part S and B part (if one side is empty the remaining clique is connected). All N_H(S) would have been deleted, contrary to (H). By Hall, take a matching D saturating A, leaving exactly two B vertices d,e unmatched.

Write W=P_k(G). A transposition of two B vertices u,v preserves W whenever the entire complete matching subspace with marked pair uv lies in W: the difference between any matching product and its transposed product is in that marked subspace. This follows by the same four-vertex identity, or by twice the product if uv itself occurs. The transposition is its own inverse, so it preserves W with equality. In particular the absorption lemma applies when a free B vertex d is adjacent to an A vertex a_i matched to b_i: swapping d,b_i preserves W, even integrally.

On B form a directed graph with an arc b->b_i when a_i is matched to b_i in the original D and is adjacent to b (ignore loops). Every B vertex is reachable from a free vertex: if U is the nonempty set of unreachable vertices, all are matched, and their matched A set S has |S|=|U| and N_H(S) subset U, contradicting (H).

For a simple directed path from a free vertex b_0 to b_s, the other vertices are initially matched. Flip D successively along its arcs: at step j, b_(j-1) is free and the A vertex originally matched to b_j is still paired to b_j, so its adjacency to b_(j-1) gives a legal flip. There are exactly two free B vertices throughout. Applying the lemma at each step (with that step's matching D) proves that each consecutive transposition along the path preserves W.

Consider the equivalence classes generated by the B transpositions thus shown to preserve W. Each directed edge b->b_i lies within one class. Otherwise reach b by a simple path from a free vertex; every path vertex is in b's class by the preceding argument, hence b_i is not on the path. Flip along that path and use the absorption lemma for b->b_i, contradicting different classes. Thus W is invariant under every independent permutation of B vertices in each weak directed component, since graph-edge transpositions generate the full symmetric group of a connected graph. Contracting D shows these weak components correspond exactly to components of H, including isolated B vertices.

Let H^+ complete each component to a complete bipartite graph, with G^+ the resulting graph. Each perfect matching of G^+ has a cross partial injection from A to B inside each component; a B-label permutation within that component sends its cross partners to the respective original partners in D, and all other edges remain within the cliques. The permutation extends because those selected partners are distinct. Hence every such matching product belongs to W by permutation invariance. Consequently W=P_k(G^+) integrally.

## 3. Complete near-balanced classification

By (H) every component containing A vertices has strictly more B than A vertices; an isolated B vertex has the same positive surplus. Total surplus is two, so there are at most two components. If one, the completed graph is complete. If two, each has surplus one, i.e. B_j=A_j+1 in cardinality. A missing cross edge a in component i and b in the other component j has exactly (|A_i|-1)+(|B_j|-1)=k-2 other vertices nonadjacent to at least one endpoint. Of the k-1 remaining matched pairs of a complete perfect matching containing this edge, some pair meets none of these vertices. The four-vertex Garnir identity replaces the bad edge and this pair by two matchings with strictly fewer missing edges. Induction proves saturation. Necessity is source Proposition 5.4 (or iterated coefficient extraction as in degree-three-agent12.md). For k=1 the graph consists of the B clique of size two and is connected and saturated. All steps are integral.

Thus the only possible perfect-order nonconnectedness obstruction for this unequal pair of clique sizes is precisely lack of k-connectivity. Together with the already proved balanced criterion, this settles both sizes k,k and k-1,k+1. For larger size disparities the one-extra-edge absorption lemma no longer follows from a single-path decomposition; there are multiple paths with B-B endpoints. No assertion for larger disparities is made.

## 4. Independent all-field derivation of Agent10's three-component formula

Suppose now two k-cliques, crossing perfect matching, three components of sizes s_1,s_2,s_3 in each side. Agent94 component completion and Agent86's contiguous block-identification kernel imply that the defect is dim pi(W_full)-dim pi(W_graph), where pi identifies each A block and B block independently. Indeed the kernel of pi on the full span is generated by matching products containing a within-block edge, all absorbed by the earlier single-extra-edge lemma after completing components. One can directly see the kernel by the noncrossing basis with blocks contiguous: if no edge stays in a block its closing flags precede its opening flags; lex leading monomials after identification record the number of openings and hence every original flag. The nonzero basis images are independent over any field.

Define T(a,b,c) as the number of x,y,z>=0 with x+y<=a, x+z<=b, y+z<=c. In the graph image all nonzero matching products are products
    t_1^(s_1-x-y) t_2^(s_2-x-z) t_3^(s_3-y-z)
          q_12^x q_13^y q_23^z
where t_i=[A_i,B_i], q_ij=[A_i,A_j][B_i,B_j]; the same residual degree triple occurs on both sides, and uniquely determines the three nonnegative edge counts. Every such product is attained by choosing vertical pairs and matching residual color pairs independently on each side.

Here is an independence argument different from Agent10's local-coordinate lowest-term specialization. Homogenize each variable separately using its fixed block degree s_i. This embeds faithfully into polynomials in six 2-vectors. Specialize the three A-vectors to (1,0),(0,1),(1,1), whose pairwise brackets are units even in characteristic two. Let B_i=alpha_i A_i+beta_i C_i with det(A_i,C_i)=1, where C_i is any fixed vector with that property. Then t_i=beta_i. The leading term of q_ij with the alpha variables first in lex order is a unit times alpha_i alpha_j. The displayed product's leading monomial is therefore alpha_1^(x+y) alpha_2^(x+z) alpha_3^(y+z) times the complementary beta powers, distinct for every (x,y,z). Hence dim pi(W_graph)=T(s_1,s_2,s_3) over every field.

The full quotient dimension has a direct noncrossing count without characteristic-zero invariant theory. For a block of size s, entering stack height h, the close-then-open flags are determined by the number t of closes, 0<=t<=min(h,s), and give exit height h+s-2t. Put chi_s(z)=z^s+z^(s-2)+...+z^(-s). Elementary cancellation of Laurent coefficients gives
    chi_h chi_s = sum_(t=0)^min(h,s) chi_(h+s-2t).
Consequently the multiplicity of chi_0 in the product of chi_s over all six blocks counts exactly the noncrossing matchings without an internal block pair (start and finish height zero). Reorder the factors and use chi_s^2=sum_(r=0)^s chi_(2r). The multiplicity of chi_0 in chi_(2r_1) chi_(2r_2) chi_(2r_3) is one precisely when |r_1-r_2|<=r_3<=r_1+r_2, zero otherwise, by the same Laurent product identity. Thus dim pi(W_full) counts integer triangle triples 0<=r_i<=s_i.

Even-sum triangle triples are precisely (x+y,x+z,y+z) for unique nonnegative integers (x,y,z), by half-sums. Odd-sum triangle triples have all coordinates positive and all three triangle slacks positive (odd); subtracting one from each gives an even-sum triangle triple at capacities s_i-1, and adding one is the inverse. The difference of the two image dimensions therefore equals
    T(s_1-1,s_2-1,s_3-1).
This independently confirms Agent10's Theorem B over all fields, including its exact coefficient-free statement, without orthogonal invariant theory or assuming a characteristic-zero formula. Agent10's general characteristic-zero formula for >=4 components is not independently certified by this argument.

## 5. Lean and scope

The exact file [DunklWeighted94.lean](../sims/DunklWeighted94.lean) (db7e708725fe46b1247ee244ef18679366ccff52) was checked with Lean 4.36.0-rc2: seven declarations prove the even-triangle realization and uniqueness, reverse and forward parity shift, generic commutative-ring unmatched-buffer identity and clean-pair capacity arithmetic. Only standard Lean axioms appear, no sorryAx. The graph induction, Hall, block basis and Laurent enumeration are analytic bridges, not end-to-end formalized. The new near-balanced theorem awaits independent review and external priority. The all-field three-component calculation is independent corroboration of A10's concurrent proof, not a second claimed result. No verified-original count increment. Source Problem 5.22 remains open at general order/degree.
