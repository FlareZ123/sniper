# Eventual exact lollipop maximality for the Kemeny conductance derivative

Agent 36 — 2026-12-15. **Author-level analytic theorem; independent mathematical review and scoped priority review requested.** This resolves the unrestricted extremal shape for all sufficiently large orders, not yet every finite order of Albright et al. Conjecture 3.4. No original-solution count increment.

## 1. Statement and scope

For a connected simple unweighted graph G on n vertices and distinct x,y, let D_xy be the derivative at t=0 of Kemeny's constant when the conductance of the unordered pair {x,y} is increased by t (including a nonedge, using the right derivative). Let L(k,b) be the complete graph K_k with a path of b additional vertices attached at a clique vertex, n=k+b, and let D_far be its far pendant-edge derivative.

**Theorem.** There is an absolute integer N such that, for every n>=N,
\[
 \max_{G,\ x\ne y}D_{xy}(G)=\max_{1\le k<n}D_{\rm far}(L(k,n-k)).
\]
In fact every maximizing graph/pair for n>=N is a lollipop perturbed at its far pendant edge, with k of order n^{2/3}. The theorem is exact, not an asymptotic equality of values. This argument does not provide a numerical cutoff N. The source asks for the equality at every order (Conjecture 3.4 of [arXiv:2211.01495v2](https://arxiv.org/abs/2211.01495v2), printed p.18). Its O(n) assertion and the sharp three-term asymptotic were already established in [A11](sharp-asymptotic-agent11.md). [A82](block-graph-max-agent82.md) proved the exact maximization for all block graphs and a partially filled clique interface. Here the general 2-connected blocks are allowed.

All asymptotic estimates below concern an arbitrary sequence of orders n tending to infinity and globally maximizing graph/pair choices. The proof proceeds by contradiction along subsequences; constants may be fixed after taking such a subsequence. There is no assumption that a maximizer is a block graph, tree, or lollipop.

## 2. Electrical preliminaries and a strict general block reduction

Write q=2m, d the degree vector, pi=d/q, L the combinatorial Laplacian, and for a zero-sum demand u use the energy E_G(u)=u^T L^+u. Its square root is a norm on zero-sum vectors. Resistance R(a,b)=E_G(e_a-e_b) is bounded by the length of any a-b path. For a root a define F_a=E_G(e_a-pi). For unit x-to-y potential phi=L^+(e_x-e_y) the identity of A11 is
\[
 D_{xy}=F_x+F_y-V,\qquad V=q\operatorname{Var}_{\pi}(\phi).
 \tag{1}
\]
To see this directly, K=(1/q) sum_{i<j} d_i d_j R(i,j). The edge perturbation changes d by e_x+e_y and q by 2, and the rank-one inverse derivative gives R'(i,j)=-(phi_i-phi_j)^2. The resistance Gram matrix centered by pi has diagonal F_i; sum_j pi_j R(i,j)=F_i+sum_j pi_j F_j and K=sum_i d_i F_i. Substitution gives (1).

A block means a maximal 2-connected subgraph or a bridge as a 2-vertex block. For a block B, removing its internal edges leaves attached components each containing exactly one B vertex, by the block-cut tree. Project vertices onto these attachment vertices and aggregate pi to a probability vector p_B. For root a with projection a_B, the block contribution to F_a is E_B(e_{a_B}-p_B). This follows by conservation across the attached components: flows in distinct blocks have fixed local demands and disjoint edge sets, so their minimum energies add. In particular q p_B(v)>=deg_B(v)>0.

Suppose x,y project to distinct a,b in B. Put psi equal to the unit a-to-b potential within B, with min 0 at b and max R=R_B(a,b)>0 at a; set mu=sum p_B(v)psi(v). Thus 0<mu<R. Write F_a^B=E_B(e_a-p_B), F_b^B=E_B(e_b-p_B), V_B=q Var_{p_B}(psi). The energy identity gives
\[
 F_a^B-F_b^B=R-2\mu .
\]
The injection 1 at a is the sum of its edge drops, each at most R, so deg_B(a) R>=1; likewise deg_B(b) R>=1. If mu<=R/2,
\[
 V_B\ \ge q p_B(a)(R-\mu)^2
 \ \ge (R-\mu)^2/R
 =R-2\mu+\mu^2/R>|R-2\mu|.
\]
For mu>=R/2 use endpoint b and the identical inequality with R-mu in place of mu. Consequently
\[
 F_a^B+F_b^B-V_B < 2\min(F_a^B,F_b^B).
 \tag{2}
\]
This needs no clique assumption.

The x-y current is supported on the blocks of their block-cut path. Extend each such block potential constantly on its attached components, oriented with its maximum on the x side and minimum on the y side. Extended potentials in distinct path blocks have nonnegative pairwise covariance. Indeed a separating articulation between the blocks has one block potential constant at its minimum on the later side, the other constant at its maximum on the earlier side; for any vertex pair, both potential differences either have the same sign or at least one is zero. The covariance identity as half the sum of products of pairwise differences with weights pi_i pi_j then gives V>=sum V_B. If there are at least two path blocks, perturb instead the entrance and exit vertices of any one of them. The chosen block score stays the same, all other path blocks have both roots at one former endpoint and zero pair-current variance, and by (2) each such score strictly increases. Off-path block scores stay unchanged. The new pair current lies only in the chosen block, so there is no variance cross-term.

**Strict localization lemma:** a global maximizing pair belongs to a single block of G. In particular if a bridge separates its endpoints, the pair consists of the endpoints of that very bridge. This generalizes A82's clique-block reduction.

## 3. A bounded-defect geodesic in every maximizing graph

Let ell be the eccentricity of root x, and let P=(v_0=x,...,v_ell) be a farthest geodesic. Write a=n-ell and U=V(G) minus V(P), so |U|=a-1. Let
\[
 B(l,q)=\sum_{j=1}^l(1-(2j-1)/q)^2
 =l-2l^2/q+l(4l^2-1)/(3q^2),\quad
 Q_l=(n-l)^2+(n-l)+2n-4.
\]
Routing pi along a BFS tree from the root gives
\[
 F_x\le\sum_{j=1}^{\ell}\pi\{v:\operatorname{dist}(x,v)\ge j\}^2
 \le B(\ell,q)\le B(\ell,Q_\ell).
 \tag{3}
\]
For the first inequality the nonnegative currents of edges between BFS depths j-1 and j sum to the tail mass; their squared sum is at most the square of the sum. For the second, the first j vertices on P have total degree at least 2j-1. The geodesic is induced, and any U vertex has at most three P neighbors, with indices spanning at most two, since otherwise two steps through that vertex shorten P. Thus q<=2ell+(a-1)(a-2)+6(a-1)=Q_ell. All factors of B here are nonnegative and B is increasing in q. Also B(l,q)<=l-l^2/q for q>=2l.

For a lollipop L(k,b), b=n-k>=1, put q_L=k(k-1)+2b. The far leaf root traverses each tail bridge with current 1-(2j-1)/q_L, j=1,...,b; clique currents give additional nonnegative energy. Using (1) at the far pendant edge,
\[
 D_{\rm far}(L(k,b))=2B(b,q_L)-2+3/q_L+2(k-1)^3/q_L^2.
 \tag{4}
\]
The second root's energy differs by -(1-2/q_L), and the pair-current potential is one at the leaf and zero elsewhere, with V=1-1/q_L. Formula (4) follows, including k=1. Taking k of order n^{2/3} gives max D>=2n-O(n^{2/3}).

Set M(n)=max_{1<=l<=n-1} B(l,Q_l). A maximizer l of this scalar expression has n-l of order n^{2/3}: the lower bound B(n-k,Q_{n-k})>=B(n-k,q_L)>=n-O(n^{2/3}) and B<=l-l^2/Q_l first give l=n-O(n^{2/3}) and Q_l=Omega(n^{4/3}), then n-l=Omega(n^{2/3}). At such an l, k=n-l and Q_l-q_L=4k-4=O(n^{2/3}), while throughout [q_L,Q_l] the derivative B_q is O(n^{-2/3}). Hence B(l,Q_l)-B(l,q_L)=O(1). Equation (4) proves max D>=2M(n)-O(1). For every maximizing graph/pair, F_x,F_y<=M(n) and V>=0, so both F_x,F_y>=M(n)-O(1).

In particular for its root x, the same reasoning with (3), F_x>=n-O(n^{2/3}) and B(ell,q)<=ell-ell^2/q gives
\[
 a\asymp n^{2/3},\quad q\asymp n^{4/3},\quad
 0\le B(\ell,Q_\ell)-F_x=O(1).
\]
Throughout [q,Q_ell], B_q>=c n^{-2/3} for an absolute c>0 at large n: explicitly B_q=2 sum_{j=1}^ell (2j-1)(1-(2j-1)/q')/(q')^2, q' in that interval, and the factors in parentheses tend uniformly to one. Thus
\[
 Q_\ell-q=O(a).
 \tag{5}
\]
All missing edges of the induced graph on U relative to K_(a-1) count toward this nonnegative deficit (twice per missing edge). The other deficit is 6(a-1)-2|E(P,U)|>=0. So U has only O(a) missing edges.

Choose W inside U to contain precisely those vertices missing at most |U|/4 neighbors within U (not counting themselves). Then |U minus W|=O(1). The induced W is connected, has diameter at most 2 for large n, and its maximum effective resistance is O(1/a). Indeed W has size a-O(1), the complement on W has max degree <=|U|/4, and on 1-perp L_W=|W| I-L_complement has eigenvalues at least |W|-2 Delta(complement)=Omega(a). The diameter claim follows directly from pairwise common neighborhoods. The total degree of V minus W is O(n+a), since P has ell induced edges, each U vertex at most three P neighbors, and O(1) exceptions in U are incident with at most O(a) edges each. Thus pi(W)=1-o(1).

Let r0=min_{w in W} dist(x,w). All W lies within BFS depth r0+2. For j>=r0+3 the first sum in (3) has terms <=(1-pi(W))^2=o(1), whereas each corresponding term of B(ell,q) is 1-o(1) uniformly. Termwise domination and B(ell,q)-F_x=O(1) imply ell-r0=O(1). In particular all P neighbors of W have indices >=ell-O(1).

There are O(1) connected components of G[U]. The component containing W has diameter O(1), because every vertex outside W in it can reach W along at most O(1) exceptional vertices and W has diameter <=2. The other components have O(1) vertices in total. For each U component C, its P attachment indices span an interval of O(1) length: a path in C between vertices adjacent to the two extreme P indices, with the two attachment edges, cannot be shorter than their index difference on the geodesic. A P edge not in the union of these attachment intervals is a bridge: split P at that edge, assign each U component to its unique attachment side, and the P edge is the only crossing edge. Since the component containing W attaches only at indices >=ell-O(1) (its diameter is O(1) and some W vertex has depth ell-O(1)), all but O(1) P edges are bridges separating x from W.

## 4. Select the dense core, including partially adjacent vertices

The only vertices outside W with a neighbor in W are among U minus W and the last O(1) path vertices. Along any sequence of maximizing graphs with n tending to infinity, pass to a subsequence on which the number of these candidates is fixed. Enumerate them arbitrarily for each graph and pass to a further subsequence so that each ratio |N(v) intersect W|/a converges. Let H be the graph induced by W together with all candidates whose ratio has a strictly positive limit. This definition deliberately includes vertices of partial positive limiting density; those with ratio tending to zero are not included. Write k=|H|=a+O(1), b=n-k=ell+O(1).

H is connected; max resistance within H is O(1/a). For a newly included vertex v with at least c_v a neighbors in W, route a unit current uniformly over these edges (energy at most 1/(c_v a)), then to any fixed vertex of W by an average of unit flows of energy O(1/a). Convexity of energy gives the bound for all vertices of H, and routing through a common W vertex gives it for all pairs. The finitely many positive c_v are fixed along the subsequence. Also pi(H)=1-o(1). Every edge of P separating x from W also separates x from H, since any new H vertex has a direct edge to W; x is not in H.

The volume of the original graph satisfies
\[
 q \le q_L+o(a),\qquad q_L=k(k-1)+2b .
 \tag{6}
\]
Indeed H has at most k(k-1)/2 edges. Edges not internal to H consist of at most b+O(1) path edges and edges touching U minus W but not W (O(1) beyond path edges, using the three-neighbor bound), and o(a) edges between W and the finitely many excluded candidates. This is at most b+o(a) edges in all. Crucially, a partly adjacent vertex with a positive limiting fraction has already been paid for as a full core vertex; no potentially order-a edge contribution is omitted in (6). From k~a and b~n we have q_L asymptotic in order to n^{4/3}, and q_L/(2b) tends to infinity.

## 5. Exact bridge decomposition and a uniform gap for bounded defects

Remove all P bridges separating x from W, say e_1,...,e_t in order from x. By Section 3, t=ell-O(1), and the connected components C_0,...,C_t form a chain in that order; x is in C_0 and H is in C_t. Every removed bridge is between successive components. The terminal C_t contains H and r additional vertices. All nonterminal components are outside H. In particular
\[
 b-t=\sum_{i=0}^{t-1}(|C_i|-1)+r=O(1).
 \tag{7}
\]
Only O(1) of the nonterminal components are nonsingletons and their orders and degrees are bounded. Each component may itself have arbitrary internal edges. Bridge/attached-component decomposition of energy is valid as in Section 2 (also for connected pieces separated by bridges rather than maximal blocks). By strict localization, either (A) x,y are the two endpoints of e_1, or (B) x,y both lie in C_0 and are in a single block of C_0. There are no other cases: if a removed bridge separates x,y, they must be exactly its endpoints, and x is in C_0.

Let S_j be the x-side of removed bridge e_j, i_j=|S_j|, w_j=sum_{v in S_j}d_v. The i_j are distinct in [1,b]. Since S_j is connected and e_j is its sole crossing edge, w_j>=2i_j-1. For any bridge with both roots upstream its contribution to F_x+F_y is 2(1-w_j/q)^2<=2(1-(2i_j-1)/q)^2. Define f_i(q)=(1-(2i-1)/q)^2. By (6), and B_q=O(1/a) on the interval between q_L and any larger q, the sum of upper bounds over these bridges satisfies
\[
 2\sum_{j=1}^t f_{i_j}(q)
 \le 2\sum_{i=1}^{b} f_i(q_L)-2(b-t)+o(1).
 \tag{8}
\]
For clarity, if q<=q_L, monotonicity suffices. If q>q_L, replace q by q_L in the sum at cost at most 2B_q times o(a), hence o(1). Then exactly b-t boundedly many missing indices each have f_i(q_L)=1-o(1) uniformly, proving (8).

We now bound the remaining energies, with a definite gap for any nonpath feature. In a bounded component C_i before the terminal, the aggregated stationary measure tends to the point mass at its exit z toward H, since pi(H)=1-o(1). If a root projects at v in C_i, its component energy is R_{C_i}(v,z)+o(1). This follows from the energy norm triangle inequality, bounding the norm of the demand difference by sum_u p(u) sqrt(R(u,z)), which tends uniformly to zero because C_i has bounded order. Errors sum to o(1), since only boundedly many C_i are nonsingletons and singleton energies vanish.

For 1<=i<t both roots project at the entry v (in case A the second root y is exactly the entry of C_1). The component score is at most 2(|C_i|-1)+o(1). If |C_i|>1, it is at most 2(|C_i|-2)+o(1): equality of distance(v,z)=|C_i|-1 would require C_i to be exactly a path covering all its vertices with v,z its endpoints. P would traverse that path, all its internal edges would be P bridges separating x from W, and they would already have been removed. This is impossible for a nonsingleton C_i. Otherwise R<=distance<=|C_i|-2.

For the terminal component, contract H to a single vertex h, retaining parallel edges and discarding loops, to obtain a connected multigraph J on r+1 vertices. Let z be the entry of C_t and z' its image in J. For roots upstream the component energy is at most
\[
 R_J(z',h)+o(1).
 \tag{9}
\]
Here is a justification that also covers many parallel edges. All resistances within C_t are bounded: an outside vertex can reach H in at most r edges, and H has bounded diameter (in fact its resistance diameter is O(1/a)). The aggregate probability on H tends to one, so for a fixed h_0 in H the energy norm of p-e_{h_0} is o(1), using the O(1/a) resistance bound inside H and the bounded resistance outside. It remains to compare R_{C_t}(z,h_0) with R_J. If z is in H the former is O(1/a) and the latter zero. Otherwise lift the unit z'-to-h current on J to the corresponding original edges. Its sink h receives nonnegative currents totaling one, by the maximum principle. Route these currents within H to h_0 by their convex combination of unit flows, costing O(1/a) additional energy. The lifted flow proves R_{C_t}(z,h_0)<=R_J(z',h)+O(1/a), establishing (9).

We have R_J(z',h)<=r. Unless J is exactly a simple path covering its vertices from z' to h, this improves to <=r-1/2. If the distance is at most r-1 this follows at once; if the distance is r, its shortest path covers all vertices, the underlying simple graph is a path, and any parallel edge lowers series resistance by at least 1/2. The r=0 singleton is counted as a path. Thus the terminal score is <=2r+o(1), with gap at least 1 for any nonpath quotient.

It remains to pay for the perturbation at the first component or bridge. In case (A), the pair current is supported on e_1; put p=w_1/q. Its exact score including V is
\[
 (1-p)^2+p^2-q p(1-p)=1-w_1+O(1/q)\le o(1),
\]
since w_1 is bounded and >=1. This is two less, up to o(1), than the first bridge term of (8), whose upper bound tends to 2. C_0 contributes o(1) because both roots project at the exit x. Its allocation 2(|C_0|-1) is wasted if C_0 is not a singleton.

In case (B), let z be the exit of C_0 and B_* the common block containing x,y. The unit pair potential is constant beyond C_0, so use phi(z)=0. Its variance is
\[
 V=\sum_{v\in C_0} d_v\phi_v^2-
       (\sum_{v\in C_0}d_v\phi_v)^2/q .
\]
All terms in the numerator of the correction are uniformly bounded (unit flow, bounded component order/degree); hence the correction is o(1). The first-component contribution to (1) is at most
\[
 R_{C_0}(x,z)+R_{C_0}(y,z)-V+o(1)
 \le 2(|C_0|-1)-2+o(1).
 \tag{10}
\]
More precisely there is a gap at least 1/2 in (10) unless C_0 is a path with exit z at one end and {x,y} its far pendant edge. To prove this, use resistance decomposition on the block-cut path from B_* toward z; let w be the projection of z onto B_*. Other blocks on that path contribute twice their entrance-exit resistance, at most 2(|B|-1); blocks off it contribute zero. For any 2-connected block of order s>=3, two internally vertex-disjoint paths between distinct vertices have total length <=s, and their parallel resistance is <=s/4 (by the arithmetic-geometric mean inequality). Thus R<=s/4; this also holds for equal vertices with R=0. If B_* has s>=3, its two resistance terms are <=s/2, even dropping V>=0. This is strictly below 2(s-1)-2 by at least 1/2. If B_* is a bridge, x,y are its endpoints, w is one of them, and R(x,w)+R(y,w)=1. Its endpoint other than w has potential of absolute value 1 and degree at least one, so V>=1-o(1). The bridge score is <=o(1)=2(2-1)-2+o(1). Every nondistinguished 2-connected block on the path is strictly below its budget 2(s-1); any off-path block wastes its entire positive budget. Summing |B|-1 over blocks of C_0 gives |C_0|-1. Equality of budgets is therefore possible only for a chain of bridges from the distinguished bridge to z, with no branches and the distinguished bridge farthest from z. This proves (10) and the asserted gap.

Combining (7)--(10), in either case we obtain
\[
 D_{xy}(G)\le 2B(b,q_L)-2-\delta+o(1),
 \tag{11}
\]
where delta can be chosen at least 1/2 if any of the following occurs: C_0 is not the required singleton in A or the required path in B; some intermediate C_i is nonsingleton; the terminal quotient is not a simple path from entry to core. All o(1) estimates are uniform along the subsequence with its fixed bounds. But (4) gives D_far(L(k,b))>=2B(b,q_L)-2. Maximality excludes (11) with positive gap for all sufficiently large members of this subsequence. Hence eventually every nonterminal component except possibly the first is a singleton, the first has the requisite pendant edge/path, and the terminal quotient is a simple path. Gluing the pieces along the bridges shows that G is exactly a connected dense core H with a single attached path of b additional vertices, with the maximizing pair its far pendant edge. A terminal quotient path is literal: in particular the last outside vertex has exactly one edge to H; any additional such edge would be parallel after contraction. If the quotient is the singleton h, the last removed bridge attaches directly to H.

## 6. Fill the core: every missing edge strictly decreases the score

For any core H attached to a path of b vertices at c in H, let s=2|E(H)|, d_H the internal degree vector, q=s+2b and f=(s e_c-d_H)/q. The exact far-edge derivative is
\[
 D_{\rm far}(G)=P_b(q)+2E_H(f),\qquad
 P_b(q)=2B(b,q)-2+3/q.
 \tag{12}
\]
Indeed the tail currents and pair variance are as in (4), while the aggregated demand in H is precisely f. Here k=|H|~a, k of order n^{2/3}, b~n, q of order k^2, and max R_H=O(1/k). These hold along the subsequence from Section 4.

If uv is any missing edge of H, add it within H, writing q'=q+2, s'=s+2, d_H'=d_H+e_u+e_v, and f'=(s'e_c-d_H')/q'. Set h=e_u-e_v. The demands have energy norms in the original H of order O(k^{-1/2}): for f use the convex combination of e_c-e_i with nonnegative weights d_H(i)/q whose sum <=1; f' has the same property using d_H' and q'. Also
\[
 f'-f=(2e_c-e_u-e_v-2f)/q',\qquad
 \|f'-f\|_{E_H}=O(1/(q\sqrt{k})).
\]
Consequently |E_H(f')-E_H(f)|=O(1/(qk))=O(k^{-3}). The inverse update on the zero-sum subspace gives
\[
 E_{H+uv}(f')=E_H(f')-\frac{(h^T L_H^+f')^2}{1+R_H(u,v)}.
\]
By energy Cauchy-Schwarz, the loss term is at most R_H(u,v) E_H(f')=O(k^{-2}), uniformly over the missing edge. On the other hand, throughout [q,q+2],
\[
 P_b'(q'')=
 \frac{4\sum_{i=1}^{b}(2i-1)(1-(2i-1)/q'')-3}{(q'')^2}
 \ge \frac{2b^2-3}{(q'')^2}=\Omega(1/k)
\]
for large n, using q''>=4b and b^2/(q'')^2 of order 1/k. Thus (12) increases by Omega(1/k)-O(k^{-2})>0 upon adding the missing edge. This contradicts global maximality. H must be complete.

If the stated theorem failed at infinitely many orders, choose at each one a maximizing graph/pair not of lollipop/far-edge form. Sections 3--5, applied along a subsequence, force that form with a dense core and Section 6 forces a complete core for all sufficiently large members, a contradiction. This proves the theorem, including the assertion about every maximizer, with a nonexplicit absolute cutoff N.

## 7. Consequences, remaining obligations, and provenance

- Strict localization to a common block (Section 2) is exact at every order and requires no large-n hypothesis.
- The structure theorem is independent of the prior three-term expansion beyond elementary rooted bounds and a lollipop lower bound. Combining it with A11 yields exact eventual maximization, not merely agreement to bounded error.
- It reduces Conjecture 3.4 to a finite, as yet unbounded explicitly, range of orders. It does NOT prove the source's all-order quantifier. Quantifying the structural argument or a direct finite-order block inequality remains desirable. In particular, a finite graph-atlas test does not close this residual.
- The main proof is analytic; no numerical search or kernel formalization is a premise. The crucial review points are (i) block projection and covariance across arbitrary blocks, (ii) deriving bounded rather than o(n) geodesic defects from (5), (iii) paying positive-fraction attachments in (6), (iv) the uniform gap and missing bridge-index budget in (8)--(11), and (v) core edge-addition gain versus its resistance-energy loss.
- Source text: Albright et al., arXiv:2211.01495v2, indexed PDF lines 1755--1767, accessed 2026-12-15. Direct screenshot retrieval for PDF page index 17 returned unavailable; the extracted text is explicit about all simple graphs of order n. Scoped web search for lollipop edge derivative maximality located the source, external small-order formal repairs, and the distinct Conjecture 3.5 refutation, not an eventual exact maximality proof. This is not an exhaustive novelty certification. No new verified-original count.
