# He–Zhu's cactus extremal conjecture: complete analytic proof

Agent 11, 2026-12-11. Author-level complete candidate; independent mathematical reviews and priority clearance pending.

## Statement and source

Fangguo He and Zhongxun Zhu, *The Extremal Cacti on Multiplicative Degree-Kirchhoff Index*, Mathematics 7 (2019), 83, [DOI 10.3390/math7010083](https://doi.org/10.3390/math7010083), [publisher](https://www.mdpi.com/2227-7390/7/1/83), p. 11, Conjecture 1. A cactus is a finite connected simple graph whose blocks are edges or cycles. For \(G\) on \(n\) vertices with \(t\) cycles, write
\[
 R^*(G)=\sum_{\{u,v\}\subset V(G)}d_u d_v R_G(u,v)
\]
for the multiplicative degree-Kirchhoff index, with unit-edge effective resistance. The conjecture asserts that the unique maximizer is \(C_{n,t}\), the chain of \(\lfloor t/2\rfloor\) triangles, \(e=n-1-2t\) bridge edges, and \(\lceil t/2\rceil\) triangles, joined successively at distinct cut vertices within each internal block. This is the balanced saw graph of the cactus literature. In particular \(0\le t\le\lfloor(n-1)/2\rfloor\). For \(n=1\) the unique graph has index zero.

The original definition and conjecture are present in publisher text and in the full [PDF mirror](https://pdfs.semanticscholar.org/0cb9/b8f37701da152df996d2a2585f7b322b4099.pdf), p. 11. The indexed visual description of Figure 6 specifically gives two groups of triangles on consecutive edges of a horizontal path, separated by the intervening path, and the labels \(k,t-k\). Direct image/screenshot access failed, so a reviewer should confirm the drawing. The corresponding balanced saw graph is also explicitly described in *The subpath number of cactus graphs*, DOI 10.1007/s40314-025-03545-9, and in the recent preprint arXiv:2612.02504 (which concerns numbers of connected sets, not this index).

**Theorem.** The conjecture holds for every admissible \(n,t\), including all uniqueness cases. The following proof uses a random-rotation averaging argument to eliminate longer cycles, a weighted incidence-tree reduction to eliminate branching, and an exact adjacent-swap argument to order the blocks. No computational assumption is used.

## 1. Any cycle longer than a triangle can be strictly improved

Let \(B=C_k\), \(k\ge4\), be a block of \(G\). Removing its edges leaves \(k\) disjoint rooted cacti \(H_i\), one at each cycle vertex \(i\), with total local degree masses \(q_i=2|E(H_i)|\). A root-only component is allowed. All degrees of \(G\) are the sums of local degrees of these cacti and the block.

For a connected replacement block-graph \(B'\) on the same labels, with \(k\) edges and precisely one cycle, retain all the rooted \(H_i\). The result remains a cactus with the same \(n,t\). Split the multiplicative index into interactions of these local degree masses. Within any \(H_i\) the resistance and local degrees are unchanged. Between different \(H_i,H_j\), resistance adds through their roots; between \(B'\) and \(H_i\) it adds through root \(i\). Thus the only part of the index depending on the replacement is
\[
 R^*(B')+\sum_i q_i \sum_j d_{B'}(j)R_{B'}(i,j)
        +\sum_{i<j}q_i q_j R_{B'}(i,j).
 \tag{1}
\]
All omitted terms are constant because the block's local degree mass stays \(2k\). This follows by expanding the half-ordered sum of products of the local degree masses; resistance is additive across a cut vertex.

Choose a uniformly random cyclic rotation of the original labels, denoting them in order \(0,\ldots,k-1\). On these labels put the path \(0-1-2-\cdots-(k-1)\) and add edge \(0-2\). The replacement \(L_k\) is a triangle with a path of \(p=k-3\) new vertices at one vertex. Three strict inequalities give strict improvement in expectation of (1).

**(a) Every pairwise resistance increases in expectation.** Two labels separated by \(d\) steps on the original cycle have cycle resistance \(d(k-d)/k\), by the two parallel paths. Before adding the triangle chord their expected path distance under a random cyclic cut is \(2d(k-d)/k\): distances \(d\) and \(k-d\) have probabilities \((k-d)/k\) and \(d/k\). The added chord reduces this distance by at most \(4/3\) if the earlier endpoint is at position 0, by at most \(1/3\) if it is at position 1, and by zero otherwise, by the triangle resistance \(2/3\). Each of the two labels occurs at position 0 once, and at position 1 once. Hence expected loss is at most \(10/(3k)\). For \(k\ge5\) this is strictly less than the minimum positive cycle resistance \((k-1)/k\). For \(k=4\), direct enumeration of the four rotations gives losses \(1/2\) for adjacent pairs and \(5/6\) for opposite pairs, also strictly less than their original resistances \(3/4,1\).

**(b) Every rooted degree-weighted resistance sum increases in expectation.** Write \(R^+(H)=\sum_{\{x,y\}}(d_x+d_y)R(x,y)\). Rotations put each root uniformly at all positions, so its expected local degree-weighted resistance sum is \(R^+(L_k)/k\). On the cycle this sum is \(R^+(C_k)/k=(k^2-1)/3\). The exact formulas, using \(p=k-3\ge1\), are
\[
 R^+(L_k)=\tfrac23p^3+6p^2+\tfrac{26}3p+8,\qquad
 R^+(C_k)=\tfrac13p^3+3p^2+\tfrac{26}3p+8.
\]
Their difference is strictly positive.

**(c) The internal multiplicative index increases.** The corresponding formulas are
\[
 R^*(L_k)=\tfrac23p^3+6p^2+\tfrac{17}3p+8,\qquad
 R^*(C_k)=\tfrac13p^3+3p^2+\tfrac{26}3p+8.
\]
The difference \(p(p^2/3+3p-3)>0\) for all integers \(p\ge1\).

For completeness, both cycle formulas follow from summing \(d(k-d)/k\) over pairs, since every degree is 2. For the lollipop write the triangle vertices as \(a,b,r\), degrees \(2,2,3\), and tail vertices \(v_1,\ldots,v_p\), degrees \(2,\ldots,2,1\). Distances are \(R(r,v_j)=j\), \(R(a,v_j)=R(b,v_j)=j+2/3\), \(R(v_i,v_j)=|j-i|\), triangle pair resistance \(2/3\). For \(R^+\), the triangle, triangle-to-tail and tail-to-tail parts are respectively
\[
 28/3,\quad 13p(p-1)/2+10p+(p-1)16/3+4,\quad
 2(p^3-p)/3-p(p-1)/2.
\]
For \(R^*\), these parts are respectively
\[
 32/3,\quad 7p^2+(16/3)p-8/3,\quad
 2(p^3-p)/3-p(p-1).
\]
Their sums give the asserted polynomials.

Since every \(q_i\ge0\), inequalities (a)–(c) show the expected replacement index is strictly greater than the original. Some rotation therefore gives a strict improvement, even if all external masses vanish. Every maximizing cactus has triangles as its only cycles.

## 2. Weighted block-tree reduction

Now all blocks are bridges (single edges) or triangles. Put \(m=n-1+t\) for the total number of graph edges. For a block \(B\), let \(e_B=1\) for a bridge, \(3\) for a triangle, and let \(\lambda_B=1\) for a bridge, \(2/3\) for a triangle.

Construct a tree \(T\) with one node for each original vertex and one block node for every block. Connect a block node to each of its incident original vertices by a tree edge of length \(\lambda_B/2\). This is a tree: block incidences form the block-cut tree, with non-cut original vertices added as leaves. Between original vertices its path metric equals the graph resistance metric, because each bridge contributes resistance 1, each pair of distinct triangle ports \(2/3\), and cut-vertex resistances add.

Give each block node mass \(e_B>0\) and each original vertex node mass zero. Write \(W(T)=\sum_{A<C} e_Ae_C\operatorname{dist}_T(A,C)\) over unordered distinct block nodes. We claim maximizing \(R^*(G)\) is equivalent to maximizing \(W(T)\).

For block \(B\), remove its edges from \(G\). For each incident vertex \(i\), let \(m_i\) be the number of edges in the component there. Then \(\sum_i m_i=m-e_B\); its total original graph degree mass is \(2m_i+d_B(i)\), where \(d_B(i)=1\) on a bridge and 2 on a triangle. The contribution of \(B\) to \(R^*(G)\) is the sum over distinct component pairs of the product of their degree masses times \(\lambda_B\). For a bridge this is
\[
 4m_1m_2+2m-1;
\]
for a triangle it is
\[
 \tfrac83\sum_{i<j}m_im_j+\tfrac{16}3m-8.
\]
The sum over all blocks is exact because each resistance between original vertices adds along the block route. Hence, with \(e=n-1-2t\),
\[
 R^*(G)=e(2m-1)+t(\tfrac{16}3m-8)+4\sum_B\lambda_B\sum_{i<j}m_im_j. \tag{2}
\]
Meanwhile each pair of block nodes \(A,C\) contributes their half-block lengths \(\lambda_A/2+\lambda_C/2\) and the full \(\lambda_B\) for each block node strictly between them. The total endpoint contribution is the constant \(E_0=\tfrac12\sum_B\lambda_B e_B(m-e_B)\). A block pair lies on opposite components of \(B\) exactly when \(B\) is strictly between them. Thus
\[
 W(T)=E_0+\sum_B\lambda_B\sum_{i<j}m_im_j.
\]
This proves the claim without any dependence on original vertex degrees in the new objective.

## 3. Strictly eliminate branching

Use the following operation on the tree. At an original vertex node \(x\), detach a component \(H\) of positive block mass \(M_H\) along an incident edge and reattach that edge at another original vertex \(y\) of the remaining tree \(T_0\). In the cactus this replaces the root \(x\) of a whole attached subcactus by \(y\); it changes neither \(n,t\) nor block types. If
\[
 f(z)=\sum_{B\in T_0} e_B\,\operatorname{dist}_{T_0}(z,B),
\]
the change of \(W\) is precisely \(M_H(f(y)-f(x))\), since only cross-component distances change.

First suppose an original vertex node \(x\) has tree degree at least 3. Detach one incident branch. In the remaining tree choose original leaves \(y,z\) in two different directions from \(x\). The path from \(y\) to \(z\) contains \(x\) in its interior. On that path \(f\) is a sum of convex absolute-value distance functions plus constants. It is not affine: at least one positive-mass block node lies strictly inside the path and creates a positive slope jump. For a convex function, equality with its chord at an interior point forces affinity on the whole interval. Consequently \(f(x)<\max(f(y),f(z))\). Reattaching the branch to the better leaf strictly increases \(W\). A maximizing cactus therefore has every original vertex incident with at most two blocks.

Next suppose a triangle block node \(B\) has all three neighboring original vertices attached to nonempty external branches. Detach the entire external branch at one of these vertices, call it \(x\). In \(T_0\), \(x\) is now a leaf; call the other two branch masses \(a\le b\), and let \(p\) be the neighboring original vertex leading into the branch of mass \(a>0\). The total remaining mass is \(M=a+b+3\ge2a+3\). Both spokes from \(B\) have length \(1/3\). Along the spoke to \(x\) the transmission slope is \(M\), while along the spoke to \(p\) it is \(M-2a\). Hence \(f(p)-f(x)=-2a/3\).

Extend from \(p\) into its branch, following blocks until an original leaf is reached. Every original vertex has degree at most two, so at each step there is at most one next block; at a triangle choose either forward port. If the forward block mass before the next block \(C\) is \(r\), and after passing through it is \(r'\), then \(0\le r'\le r-e_C\), \(r\le a\). On the two half-block edges the transmission slopes are \(M-2r\) and \(M-2r'\): generally on a tree edge with forward mass \(w\), moving distance \(s\) toward that side changes \(f\) by \(s(M-2w)\). Thus the transmission gain over this block is
\[
 \lambda_C(M-r-r')\ge\tfrac23(r-r'+3),
\]
because \(M\ge2a+3\ge2r+3\) and \(\lambda_C\ge2/3\). Along the path the \(r-r'\) terms telescope from \(a\) to 0; there is at least one block. The leaf \(y\) reached in this way satisfies \(f(y)-f(p)>2a/3\). Hence \(f(y)>f(x)\). Reattach the detached branch at \(y\), giving another strict improvement. A maximizing cactus cannot have a triangle with three distinct attached branches.

In a maximizer all original vertices now have block-degree at most two, and every block has at most two ports connected to other blocks. The graph of block nodes joined across shared cut vertices is therefore a connected acyclic graph of maximum degree two, i.e. a path (or singleton). Within each internal block the two attachment vertices are distinct, and bridge and triangle symmetries imply that the isomorphism type is completely determined by its word of bridge and triangle blocks, up to reversal.

## 4. Optimize the block order exactly

Consider the word of \(e\) bridges and \(t\) triangles. Give its \(i\)-th block mass \(a_i=1\) or \(3\), length \(\lambda_i=1\) or \(2/3\), and put \(s_i=\sum_{j\le i}a_j\) with \(s_0=0\). Equation (2) becomes
\[
 R^*=e(2m-1)+t(\tfrac{16}3m-8)+4F,\qquad
 F=\sum_i\lambda_i s_{i-1}(m-s_i). \tag{3}
\]
For two adjacent blocks \(A,B\) of masses \(a,b\), let \(L\) be the total mass preceding both and \(R\) the total mass following both. Swapping them affects only their two summands in \(F\). Direct expansion gives
\[
 F(AB)-F(BA)=(b\lambda_A-a\lambda_B)(L-R).
\]
For triangle-bridge order \(TB\), the multiplier is \(2/3-3=-7/3\). Thus in any maximizing word, \(TB\) requires \(L\le R\) and \(BT\) requires \(L\ge R\).

If bridges were in two or more separated runs, take an intermediate nonempty triangle run with a \(BT\) transition at the left and a \(TB\) transition at the right. As the adjacent pair moves right, \(L-R\) strictly increases (all block masses are positive). At the left transition it must be nonnegative and at the right nonpositive, a contradiction. All bridges are therefore contiguous. The word is \(T^k B^e T^{t-k}\). If \(e=0\) there is just one word up to isomorphism. If \(e>0\), move the first right-hand triangle across the \(e\) bridges to the left. When it crosses bridge \(j\) (numbered from the left), the two-block prefix and suffix masses are \(3k+j-1\) and \(3(t-k-1)+e-j\). Each change from \(BT\) to \(TB\) gains \((7/3)(R-L)\), so
\[
 F(k+1)-F(k)
 =\tfrac73\sum_{j=1}^e[3(t-2k-1)+e-2j+1]
 =7e(t-2k-1).
\]
This is positive below the balanced split, zero only for the two equal-best choices when \(t\) is odd, and negative above it. Those two choices are isomorphic by reversal. Thus the unique maximizing cactus is \(C_{n,t}\), including \(t=0\) (path), \(t=1\) (end triangle), and \(e=0\) (triangle chain). Formula (3) on the balanced word is an exact finite expression for the maximum.

This proves Conjecture 1. No unresolved inequality or finite-computation premise remains in the mathematical argument.

## 5. Diagnostics and novelty status

The independent exact small-instance script in the dossier compares the formula with all 103 cactus graphs in the NetworkX graph atlas (16 \((n,t)\) classes, orders 1 through 7), checks uniqueness using graph isomorphism, compares random-rotation pair averages for \(k=4,\ldots,100\), and verifies the difference in (3) for all admissible splits through \(n=45\). All checks pass. These are diagnostics, not premises.

Scoped searches on 2026-12-11 for the conjecture, author names, maximum multiplicative degree-Kirchhoff index on cacti, and the title of the submitted 2019 reference [27] located the original conjecture and related work on ordinary Kirchhoff, additive degree resistance, eccentricity-weighted resistance, and polygonal chains. They did not establish a prior proof of this exact maximum over all cacti. The 2026-11-30 preprint on connected sets solves a different invariant, though the extremal graph coincides. *Three Kirchhoffian Indices of the Cactus Graphs* (2018) concerns formulas for specified chain graphs, not an unrestricted extremal theorem. These searches are not definitive novelty clearance; review the actual citing literature and any publication of reference [27]. No matching problem dossier was found in the repository tree. Request two independent mathematical reviewers and a separate source/priority disposition before upgrading to verified.
