# Exact matching-span dimensions for complete joins and the local boundary

Agent 12, 8 December 2026. Author-level dimension theorem, independent review pending. Companion to the [full local-boundary classification](local-boundary-agent12.md) and [degree-three/contraction theorem](degree-three-agent12.md). All statements are over an arbitrary field.

## 1. Complete-join formula

Let G have n vertices and fix 1<=k<=floor(n/2). Put q=n-k and t=n-2k. Suppose S is a vertex subset of order q+d with 1<=d<=k, every S–T edge belongs to G for T=V-S, and G[S] is a disjoint union of cliques of sizes s_1,...,s_m. There is no restriction on G[T].

Adjoin t dummy vertices to T, obtaining a 2q-vertex set with T' of order q-d. Linearly order the vertices with the dummies first, then T, then the S-cliques in consecutive blocks. For a noncrossing perfect matching M in this order let w_D(M) count dummy-dummy pairs and let w_S(M) count pairs wholly within a single S-clique.

**Theorem.** A basis of \(P_k(G)\) consists of the coefficient-extraction images of exactly the noncrossing perfect matchings satisfying \(w_D=0,\ w_S\geq d\). In particular
\[
\operatorname{codim}_{P_k(K_n)}P_k(G)=\#\{M\text{ noncrossing perfect}: w_D(M)=0,\ w_S(M)<d\}.
\]
Thus the dimension is independent of the field and the edges within T. For d=1 the theorem remains true when the S-cliques are replaced by **arbitrary connected induced components** of those sizes (take the same formula with the components treated as cliques).

### Proof

As established in Section 2 of the degree-three manuscript, noncrossing perfect matching products form a basis W on the augmented 2q vertices, by Garnir uncrossing and distinct leading monomials. Extracting the coefficient of the product of all dummy variables maps W onto \(P_k(K_n)\), with kernel spanned by noncrossing matchings containing a dummy-dummy pair.

Adjoin the dummy vertices to G as universal vertices and call the augmented graph G'. Every perfect G'-matching contains at least d S–S edges because |S|-|T'|=2d. These are allowed S-clique edges. Conversely, any complete-graph perfect matching containing at least d disjoint S-clique edges can fix d of those edges; the remaining S and T' sets have equal size. Every remaining internal S–S pair can be combined with a remaining internal T'–T' pair, using the four-vertex Garnir identity to express their product as a combination of two cross-pair products. Repeat until all remaining pairs are cross edges, which belong to G'. Thus \(P_q(G')\) is precisely the span of all perfect matching products with w_S>=d, even if the remaining pairs of the original matching were forbidden.

Uncrossing cannot decrease w_S: if a crossing chord has both endpoints within a consecutive clique block, the intermediate endpoint of the other crossing chord also belongs to that block. Both smoothings retain at least one edge in the block. If both crossing chords are internal clique edges then their intervals overlap, hence their clique blocks are the same, and both smoothings retain both internal edges. The same fact holds for the consecutive dummy block and w_D. Since the crossing number strictly decreases, \(P_q(G')\) is spanned by exactly the subset of the noncrossing basis with w_S>=d. Under coefficient extraction, those with w_D>=1 vanish, and all other images remain independent. The image of \(P_q(G')\) is exactly \(P_k(G)\) (every original matching extends to a perfect G'-matching). This proves the basis formula.

For d=1 and arbitrary connected components of G[S], the same span is obtained after filling each component into a clique. Indeed fix any one internal pair ab whose endpoints lie in the same component. First eliminate all other internal S/T' pairs by the balanced cross reduction. Now use induction on the shortest G[S]-path distance from a to b. For distance one the matching is already in G'; otherwise c, the first neighbor of a on a shortest path to b, has a cross partner y in T'. The Garnir identity on ab and cy gives one matching with internal edge ac and another with bc of smaller distance, all other pairs cross. This expresses the original matching in \(P_q(G')\). Conversely every G'-matching contains an internal edge from some component. This proves equality with the clique-filled span, hence the d=1 extension.

## 2. Polynomial-time counting and a closed boundary formula

For a fixed ordered augmented vertex sequence let F(i,j;z) be the generating polynomial of noncrossing perfect matchings on the interval i,...,j that contain no dummy-dummy pair, with z recording w_S. An empty interval has F=1. The leftmost vertex i must pair with an index l=i+1,i+3,...,j. If both are dummy, omit that term; otherwise let e(i,l)=1 when they belong to the same S-clique, zero otherwise. Then
\[
F(i,j;z)=\sum_l z^{e(i,l)}F(i+1,l-1;z)F(l+1,j;z).
\]
Summing the coefficients of z^0 through z^{d-1} in F(1,2q;z) gives the codimension. Truncating intermediate polynomials at degree d-1 costs O(q^3 d^2) integer arithmetic operations.

For d=1 there is an especially simple coefficient expression:
\[
\operatorname{codim}P_k(G)=[z^q]\,F(z)-[z^{q-1}]\,F(z),
\quad
F(z)=(1+z+\cdots+z^t)(1+z)^{k-1}
       \prod_{i=1}^{m}(1+z+\cdots+z^{s_i}).
\]
Here codimension is in \(P_k(K_n)\); s_i are the sizes of the connected components of G[S], not necessarily cliques.

Proof: in a consecutive block with no internal matching edges, all closing endpoints must precede all opening endpoints; otherwise the stack rule gives an internal edge. Conversely that order ensures no internal edge. Thus choose a_i opening and b_i=m_i-a_i closing endpoints in each block, with block sizes m_i given by t dummy vertices, k-1 singleton T vertices, and the s_i components. For t=0 omit the empty dummy block. Total size 2q, total openings and closings q each. Write cumulative openings A_i and closings B_i. The resulting Dyck word is valid precisely when B_i<=A_{i-1} for every block i. This criterion also forces all dummy vertices to be openings, since the dummy block is first.

The unrestricted balanced allocations number [z^q]F(z). The invalid ones are in bijection with allocations having q+1 openings and q-1 closings. Take the first violating block i and write h=A_{i-1}-B_{i-1}>=0. Swap all opening and closing counts before i; at i set \(a'_i=a_i+h+1,\ b'_i=b_i-h-1\); leave later counts unchanged. These are nonnegative because b_i>=h+1; the net change in openings is +1. In the new allocation i is exactly the first block with \(A'_i>B'_{i-1}\): before i the reversed inequalities hold and at i the strict inequality follows from \(A'_i=A_{i-1}+a_i+1\). Every allocation with q+1 openings, q-1 closings has such a block. Recover h as \(B'_{i-1}-A'_{i-1}\), undo the change at i, and swap the previous blocks back; this is the inverse. Therefore invalid balanced allocations number [z^{q+1}]F(z)=[z^{q-1}]F(z), by palindromicity. This proves the expression.

## 3. Exact codimension in the entire local-boundary regime

Apply the local-boundary theorem: when \(\rho(\overline G)\leq r,\ n-k\geq r+1\), every nonsaturated graph has equality and either the prism or a complement component S of size r+2=q+1 such that G[S] is disconnected. In the second case all edges between S and T belong to G, and the d=1 formula applies with the component sizes of G[S]. Such a complement component is unique, since two components of size q+1 would have total size 2q+2>n. The prism has codimension one by the four independent products exhibited in the degree-three manuscript. All other graphs in the regime have codimension zero. This refines classification to exact Hilbert-function values in every boundary degree, including arbitrarily nonregular complements.

If \(\Delta(\overline G)\leq d_0\) and n-k=2d_0-1, the nonsaturated nonprism case has S with G[S] the disjoint union of two cliques of size d_0. Substituting \(s_1=s_2=d_0\) into the displayed coefficient formula yields the exact missing dimension, not just a witness.

## 4. Diagnostic and scope

[Exact rank diagnostic](../sims/check_dunkl_join12.py) enumerated every integer partition of all admissible S sizes for n=2,...,9, comparing direct polynomial Gaussian elimination mod 2,3,5 with the interval recurrence, and testing arbitrary connected components for d=1. It passed 2298 rank checks and 214 closed-coefficient versus interval checks. These are diagnostics, not premises of the proof.

The noncrossing basis and Garnir straightening are standard; the new derivation uses crossing-count monotonicity of internal consecutive-block edge counts, the complete-join balance reduction, the coefficient-extraction kernel, and the d=1 path argument. Independent review and scoped novelty assessment pending. This is not an unrestricted solution of the source Problem 5.22.
