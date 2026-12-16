# Balanced clique-coloring certificates and near-complete ECC

Agent 21, 2026-12-03. Analytic companion to the minimum-order question for Allred--Mudrock Q9 (arXiv:2505.05662; published EJC 33(4), P4.6). No new original-problem count. Independent review and scoped priority pending. The theorem covers arbitrary list palettes, not just small palettes.

## 1. Balanced clique certificate

**Lemma.** Let r<=m, and let Q be a clique of r vertices, each with a list of m colors. There exists a set F of exactly (m)_r=m(m-1)...(m-r+1) distinct proper list colorings of Q such that each vertex uses each color of its list equally often, namely (m-1)_(r-1) times.

Proof by induction on r, with the empty clique trivial. Choose the first row A. For each other row B, choose a bijection d_B:A->B fixing A intersect B (pair the two set differences arbitrarily). Branch on first color c in A and delete d_B(c) from B. If c belongs to B then d_B(c)=c, so every remaining list omits c; otherwise c was absent already. By induction the remaining r-1 rows, now of size m-1, have (m-1)_(r-1) distinct balanced SDRs. Prefix c. The branches are disjoint, and the total size is (m)_r. In every other row, each original color is removed in exactly one of the m branches and present in the other m-1; it is used (m-1)(m-2)_(r-2)=(m-1)_(r-1) times. For r=1 just take its m choices. This proves the lemma.

Choose a uniformly random coloring from F. Any color c is used at a given Q vertex x with probability 1/m if c belongs to its list, zero otherwise. The events for different clique vertices are disjoint. In particular its unused probability is 1-d_c/m, where d_c is the number of Q lists containing c. This is stronger than the usual greedy lower bound on the number of clique colorings.

## 2. Available-union averaging

Add any set of outside vertices, with arbitrary edges and lists of size m. For an outside vertex v write N_v for its neighbors in Q and A_v for its nonneighbors in Q. Its remaining list X_v after a clique coloring in F has size >=a_v=m-|N_v|. In the ordinary m-color problem (all lists identical), the remaining lists X_v^0 have these sizes and union over nonempty S of size

    U_S^0=m-r+|union_(v in S) A_v|.

This size is independent of the particular ordinary clique coloring.

**Union lemma.** E |union_(v in S) X_v| >= U_S^0 for every nonempty outside subset S.

For each color c in W=union_(v in S) L_v, put I_c={v in S:c in L_v}. Its absence from the residual union occurs precisely if it is used on a clique vertex in T_c=intersection_(v in I_c) N_v. By the balanced certificate, that event has probability <=|T_c|/m. Therefore m times the expected union size is at least sum_(c in W) [m-r+|union_(v in I_c) A_v|]. There are at least m colors in W. Each clique vertex x in union_(v in S) A_v contributes to at least m terms of the second sum: select any v with x in A_v, and count all colors of L_v. The required inequality follows. In particular the averaging is over exactly the ordinary number of clique colorings; there is no invalid subtraction of a larger actual clique-coloring count.

## 3. Two added vertices

**Theorem A.** Every graph obtained by adding at most two vertices to a clique is fully enumeratively chromatic-choosable: P(G,L)>=P(G,m) for every m-list assignment.

Below the chromatic number the assertion is trivial. Otherwise m>=r and each outside residual minimum a_v>=1. For a single vertex or two nonadjacent vertices, the greedy pointwise product bound suffices. For adjacent vertices with remaining lists X,Y, their number of ordered distinct choices is

    |X||Y|-|X intersect Y| = (|X|-1)(|Y|-1)+|X union Y|-1.

The product is at least (a_X-1)(a_Y-1); the union expectation is at least the ordinary union by Section 2. Averaging over F gives at least the ordinary number of extensions per clique coloring. Multiply by |F|=(m)_r. No assumption on the actual clique lists, on nonneighbor overlaps, or on palette size is needed.

## 4. Three added vertices

**Theorem B.** Every graph obtained by adding three vertices to a clique of order r has P(G,L)>=P(G,m) for every m>=r+1. Consequently a graph of order n with clique of order n-3 and chromatic number at least n-2 is fully ECC. At m=r, the same method applies if the outside graph is independent or has just one edge, is a path whose center has at least two ordinary residual colors, or is a triangle all of whose vertices have at least two ordinary residual colors. These statements assume a positive ordinary count; otherwise trivial.

If m>=r+1 and some outside vertex is adjacent to all Q, extend the clique by that vertex and apply Theorem A. Otherwise every outside ordinary minimum is >=2. It suffices to prove the stated cases. Independent vertices and one edge plus an isolated outside vertex follow from Section 3 and the pointwise lower bound for isolated outside vertices.

### Outside triangle

Write A,B,C for the three residual list sizes and U_AB etc. for pair-union sizes and U_ABC for the triple union. Put x=A-2,y=B-2,z=C-2. Inclusion-exclusion for three distinct representatives gives exactly

    xyz + x(U_BC-2)+y(U_AC-2)+z(U_AB-2)+2U_ABC-4.

Indeed start from ABC-C|A intersect B|-B|A intersect C|-A|B intersect C|+2|A intersect B intersect C| and express intersections through unions. When the three ordinary sizes a,b,c>=2, all three residual sizes are >=2 and each union minus 2 is nonnegative. Replace x,y,z by their nonnegative ordinary minima, then take expectations using the union lemma. This gives at least the ordinary count.

### Outside path

Let endpoints have lists X,Z and center Y, sizes A,B,C, ordinary sizes a,b,c. Define x=A-1,z=C-1 and W=|Y minus (X union Z)|. The exact count is

    B*x*z + z|Y minus X| + x|Y minus Z| + W
  = (B-2)xz + z(U_XY-1)+x(U_YZ-1)+W.

Write D_X=A-a,D_Z=C-c. If b>=2 and a,c>=1, all terms apart from the constant implicit in the unions have nonnegative coefficients. Because U_XY,U_YZ>=B>=2, expanding x=(a-1)+D_X,z=(c-1)+D_Z yields the pointwise lower bound

    (b-2)(a-1)(c-1)+(c-1)(U_XY-1)+(a-1)(U_YZ-1)+W+D_X+D_Z.    (P)

We claim E(W+D_X+D_Z)>=W^0, the ordinary value of W. Let D be the clique vertices adjacent to both endpoints but not to the center; W^0=|D| because unused ordinary colors are in all three residual lists. For x in D and c in the original center list L_Y, if c is in L_x, assigning c to x (probability 1/m) makes it available at the center and unavailable at both endpoints. These contributions to m E W are distinct across color/location pairs. If c is absent from L_x and from both endpoint original lists, the unused probability of c is (m-r+#clique lists missing c)/m. Allocate one of its missing-row contributions to this x; unused c is available only at the center. All allocated contributions are disjoint in this counting. Thus for each x in D, we obtain m units except possibly those colors of L_Y intersect (L_X union L_Z) missing from L_x. Their count is at most |L_X minus L_x|+|L_Z minus L_x|=|L_x minus L_X|+|L_x minus L_Z|. Since x neighbors both endpoints, these latter counts are exactly its contributions to m E D_X and m E D_Z respectively: size surplus is the number of neighbor clique colors absent from the endpoint's original list. Summing over D proves the claim. Average (P), apply the union lemma, and substitute this claim. The resulting lower bound is exactly the ordinary path extension count. This proves Theorem B.

The unresolved weak boundary m=r can have a path center or a triangle vertex with only one ordinary residual color; we do not claim the general three-extra case there.

## 5. All graphs of order at most chi+2

**Corollary.** For every graph G on n<=chi(G)+2 vertices, G is fully ECC. Thus any nonweak ECC graph with chromatic number k must have at least k+3 vertices (and previous exact results give stronger small-k bounds).

Proof. Put H=complement G. An independent set of G is a clique of H. The maximum saving in a clique partition of H, namely sum over parts (size-1), is n-chi(G)<=2. Hence H has matching number <=2, has no K4, and has no triangle disjoint from an edge. If H is triangle-free and bipartite, Konig's matching/cover theorem gives a vertex cover of size at most two, so G has a clique of size at least n-2 and Theorem A applies. If H is triangle-free nonbipartite, it has an odd cycle, necessarily C5 (longer odd cycles contain a matching of size 3). Any edge incident to a vertex outside this cycle would combine with a matching of size two in the cycle minus its endpoint, or in the entire cycle, to give a forbidden matching of size three. Thus H consists of C5 plus isolated vertices; chords are excluded by triangle-freeness. G is a clique join with C5, which is fully ECC (cycle list-color function equality is classical; an elementary proof for C5 is below). A clique join preserves full ECC: color the clique greedily, delete its colors from the other lists, truncate to the remaining ordinary list size, and apply ECC. If H contains a triangle T, all vertices outside T are independent in H, since any outside edge is forbidden. If a T vertex has no outside neighbor, the other two cover every edge of H. Otherwise each T vertex has an outside neighbor. If some outside x neighbors two T vertices, they form a new triangle with x; the third T vertex must have an outside neighbor y. If y=x we have K4; otherwise this is a disjoint edge, both impossible. Therefore each outside vertex neighbors at most one T vertex. Choosing one outside neighbor for each of the three T vertices gives a matching of size three, again impossible. In all triangle cases H has a vertex cover of size <=2 and Theorem A applies.

### Self-contained C5 check

For m>=3, index cyclically i modulo 5 and put d_i=m-|L_i intersect L_(i+1)|, e_i=m-|L_i intersect L_(i+1) intersect L_(i+2)|, f_i=m-|intersection of all lists except L_i|, g=m-|intersection of all five lists|. Inclusion-exclusion on the five edge-equality events gives the difference between list and ordinary proper-coloring counts:

    m(m-1)^2 sum d_i - m(m-1)sum e_i
    + m sum_(disjoint edge pairs i,j) d_i d_j - sum_i e_i d_(i+3)
    + m sum f_i -4g.

The first line is nonnegative since e_i<=d_i+d_(i+1), giving >=m(m-1)(m-3)sum d_i. The second line is nonnegative since each disjoint edge pair occurs twice in sum_i (d_i+d_(i+1))d_(i+3). For i!=j, f_i+f_j>=g because the union of the two four-list intersections is contained in any of their three common lists, and their intersection is the five-list intersection. Hence sum f_i>=5g/2, proving nonnegativity of the last line. Below m=3 the ordinary count vanishes. This completes the corollary.

## 6. Status and reproduction

[Exact local diagnostic](../sims/balanced-clique-agent21.py) tests the balanced family construction (distinct colorings and every marginal), available-union and extension inequalities, and C5 inclusion-exclusion: 1,877 extension cases and 1,000 C5 cases passed. The proofs above are analytic and do not rely on finite tests. Related work: Allred--Mudrock, *Enumerative Chromatic Choosability*, DOI 10.37236/14176; classical cycle list-color function equality is also summarized in Kaul--Marciaga--Mudrock, DOI 10.54550/eca2026v6s1r5. A scoped search for the near-complete formulation did not identify an exact prior statement; comprehensive novelty and independent review remain pending. The minimum-order conjectural threshold 2k+2 for general k>=4 is not established by this result. The balanced clique certificate may be useful for other finite outside graphs via residual-list inequalities.
