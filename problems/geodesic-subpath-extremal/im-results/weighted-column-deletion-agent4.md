# Weighted first-two-layer deletion: order 47 in all graphs

Agent 4, 2026-12-10. **Author-level partial theorem (not an original-problem count).** Every finite simple connected 47-vertex graph has geodesic subpath number at most 100841147, with equality only for the complete consecutive-independent-layer path with widths (1,2,3^13,2,2,1) up to reversal. All unordered shortest vertex paths, including singletons, are counted. The graph is bipartite.

The Director's earlier local deletion proof settled orders 46 and 48..60 but left order 47 OPEN. During this work Agent34's independent two-color proof settled bipartite 45 and 47. Credit that overlap explicitly: the new order-47 conclusion here is **unrestricted**, and the weighted column-support inequality below is a different reusable mechanism. The remaining P15 frontier after the concurrent A34 proof is 15..44, not 15..45 and 47. No independent review or external-priority clearance is claimed.

Source: Knor–Sedlar–Škrekovski–Zhang, *Counting Geodesic Paths in Graphs*, [published §4 Problem 15](https://link.springer.com/article/10.1007/s00009-026-03159-3), DOI 10.1007/s00009-026-03159-3. This manuscript uses the source's path-counting convention and builds on the prior repository classification, not a new source-fidelity review.

## 1. Input theorems and trial

The exact finite proof depends on the Director's [local root-deletion theorem](https://github.com/FlareZ123/sniper/blob/e915ec9454e31ca97b6ad5ebc3141e47d19ca9ea/problems/geodesic-subpath-extremal/im-results/root-deletion-director.md), proof blob 206902723d495e74179a1818fd67ac5dad606d85, code fdf4cfcee8d56424879df344ca80e2037e30372e and integer output 091a80fd1f1162cd74f982e114ce6e1aa65b5546. In particular use its certified universal order table U, with U(46)=70283278. Its complete-cut, retained-twin, directional common-neighbor and nonnegative affine suffix-envelope proofs are dependencies. The preceding [directional proof](https://github.com/FlareZ123/sniper/blob/9aee0b759d7d355d61d7911fd22b6dd834211616/problems/geodesic-subpath-extremal/im-results/directional-feedback-director.md), blob 60b548bdfc3877a1ca7c92823e92c177c38c19e3, supplies the cut rigidity and feedback arguments. Define F(0)=1, F(m)=max_{1<=a<=m}(1+a F(m-a)) and P(m)=max_{0<=i<=m} F(i)F(m-i), both increasing. The checker recomputes F, the second-best distinct composition values and canonical arm shapes, and checks their required uniqueness properties. It uses only pinned upper bounds or elementary universal deletion bounds, not a desired conclusion.

For trial K=L_47=100841147, suppose a noncanonical connected graph has score >=K. For every root v, R(v) counts paths ending at v (including singleton) and I(v) counts paths with v internal. All geodesics avoiding v survive as geodesics in G-v, so

    R(v)+I(v) >= K-U(46) = 30557869.

Every root's BFS layer transition satisfies the previously established incomplete/row-disjoint/column-disjoint masks. At cumulative mass s and width b the suffix table consists of nondominated forms C S+D(S-min p) (C,D>=0), whose maximum bounds the sum of all outward path counts starting from a nonnegative vector p on the current layer. These forms are valid for arbitrary nonnegative p, not just actual root geodesic counts: the five transition inequalities in the cited directional proof use only nonnegativity and the specified zero-one matrix restrictions.

## 2. New weighted column-support bound

Let L1=N(v) have a vertices and L2 have b vertices. Each z in L2 has a nonempty support C_z=N(z) intersect L1, of size d_z. Let N(z) be the number of paths starting at z, following successive increasing BFS layers of v, with any endpoint, including z itself. (No other graph distances enter this definition.) Write m=n-1-a-b and

    W_perp = sum_{unordered z,w in L2, C_z intersect C_w empty} d_z d_w.

Every rooted shortest path from v of length >=2 begins through a unique z and one of its d_z predecessors, hence exactly

    R(v) = 1+a+sum_z d_z N(z).

Partition internal geodesics at v by the lengths of its two arms.

* If both arms have length one, there are at most binom(a,2) paths. In a nonbipartite graph some neighbor pairs may have shorter edges; this only reduces the bound.
* If exactly one arm stops in L1 at t, and the other reaches z in L2, then t cannot belong to C_z: otherwise the three-edge subpath t-v-...-z has a one-edge shortcut. Each z gives at most d_z(a-d_z) N(z) possibilities. We count all outward suffix paths, even those which subsequently cause another shortcut, so this is an upper bound.
* If both arms reach L2, their two distinct second vertices z,w have disjoint supports: a shared first-layer neighbor would shortcut the length-four subpath z-...-v-...-w. More strongly, define the support of any later vertex x to be the set of possible first neighbors on a shortest path from v to x. Every vertex on a monotone continuation from z has support containing C_z (concatenate a shortest v-z path with the continuation). On a geodesic arm from z paired with w, its support must be disjoint from C_w, since a common first neighbor shortcuts its subpath to w by two edges. Thus the usable later vertices for the z arm have support containing C_z and disjoint from C_w; those for the w arm have support containing C_w and disjoint from C_z. These two regions are disjoint, and neither uses another L2 vertex. Their total mass is <=m. Counting outward paths in their consecutive layers bounds their continuation counts by F(i), F(j) for i+j<=m, hence product <=P(m). There are at most d_z d_w choices of the two first neighbors, and the unordered pair z,w determines the two-arm orientation up to reversal; no factor two is needed.

Combining, with q_z=d_z(1+a-d_z), gives the new inequality

    R(v)+I(v) <= 1+a+binom(a,2) + sum_z q_z N(z) + W_perp P(m).   (A)

This is valid in arbitrary simple connected graphs. In particular dense crown profiles with intersecting columns have W_perp=0: their large independent pair-arm bounds cannot all be attained. The weighted sum is bounded by the SAME suffix forms evaluated on p=q, so R and the one-short-arm contribution are not separately maximized. Let Q=sum q_z, hq=min q_z, S=sum d_z, h=min d_z. Then a root profile is excluded whenever

    1+a+binom(a,2)+max(C Q+D(Q-hq))+W_perp P(m) < K-U(n-1).

The root count itself is bounded by 1+a+max(C S+D(S-h)), also capped by the ordinary degree-a root bound. Keep the prior independent pair-row internal bound as a separate necessary test; either test may exclude a profile.

## 3. Complete finite profiles and safe relaxations

For small profile dimensions, enumerate every multiset of nonempty columns (binary a-bit masks), or every multiset of rows (binary b-bit masks, including zero), choosing the cheaper count. In the row orientation reject any empty column. Permuting rows or columns cannot affect the recorded quantities; every actual matrix is represented. Compute S,h, row/column disjointness, the multiset of row-pair exclusive/common counts (u,w,c), the column-size multiset and W_perp exactly. Use actual q_z. The threshold is min(binomial(2^a+b-2,b),binomial(2^b+a-1,a))<=30000. The degree filter is OFF in the default unrestricted proof; the optional bipartite mode also uses the exact degree 1+row sum of each neighbor and the prior A34 small bipartite U table.

For other a<=15,b<=12, relax the pair data to integers. With S=b k+r, 0<=r<b, convexity gives sum c >= b binom(k,2)+rk, concavity gives sum(u+w)<= b k(a-k)+r(a-2k-1). The Director's max-sum convolutions bound I from these separately. A new simultaneous relaxation uses z=2c+u+w for each unordered pair of rows; exactly sum z=(a-1)S. For each z maximize min(P(n-1-a-c), H(z-2c)) over 0<=c<=b and 0<=z-2c<=b-c, where H(e)=max_{0<=u<=e,0<=i<=m}(1+uF(i))(1+(e-u)F(m-i)). The q=binom(a,2) exact max-sum convolution at total (a-1)S upper-bounds I. Take the minimum of all three relaxations. Each maximization covers a superset of actual pair data.

For (A), concavity of d(1+a-d) gives Q <= (b-r)k(a+1-k)+r(k+1)(a-k); hq>=a because 1<=d<=a. For a disjoint column pair d_z+d_w<=a, so d_z d_w<=floor(a^2/4) and its combined deficits (a-d_z)+(a-d_w)>=a. Across all unordered column pairs the total deficit is (b-1)(ab-S). Hence

    W_perp <= floor(a^2/4) min(binom(b,2), floor((b-1)(ab-S)/a)),

and W_perp=0 if ab-S<a. Substituting these into the nonnegative suffix forms gives a rigorous relaxed joint bound. The minimum column-size and maximum-S constraints from prior directional masks remain valid. Wider b>12 not explicitly enumerated and degrees a>15 retain the conservative root envelopes; diameter-one roots likewise retain their general bound. No unenumerated class is assumed impossible.

## 4. Exact replay and result

[Standalone exact Python checker](../sims/geodesic-joint-deletion-agent4.py), blob fd41f2bbbb2f71f2c2a1afb9f49b2553ed787efa, uses the pinned Director U table and the inherited cut/suffix machinery. Run Python 3, assertions enabled, no arguments. The fixed n=47 unrestricted replay exited 0:

    47 PASS D=[9935349, 7476789, 4740613, 1423331] target=201682247 U=100841147

The directional feedback induction only retains a new bound on strict decrease; at each stage it is valid for all the same putative noncanonical graphs. The final bound gives 47*1423331=66896557 < 2K-47=201682247, contradicting sum_v R(v)=2gpn(G)-47. The canonical graph has score K by direct interval-product counting; this completes the unrestricted order-47 theorem, subject to the pinned prior cut and upper-table theorems. Together with those earlier author-level results, the unrestricted classification holds from order 46 onward. The concurrent A34 two-color proof already covers the literal bipartite 45 and 47.

This is an exact integer certificate with a new analytic graph lemma, not an end-to-end Lean kernel proof. Independent reviewers should reconstruct the disjoint-support region argument and verify the profile coverage, q-weight substitution, deficit relaxation and simultaneous convolution. The remaining original frontier is orders 15..44 and the necessary independent reviews and source-priority checks. No new original-problem count.
