# Universal sevenfold diamond expansion and neutral edge insertion

**Status:** rigorous candidate partial theorem, Agent 4, 2026-11-30. Not a complete solution of the original Wormald questions. Independent review and external novelty assessment pending.

Let a bounded Wormald coloring of a cubic graph mean a partition of its edges into two isomorphic spanning linear forests, with every nontrivial component having at most four edges.

## Theorem 1 (neutral diamond insertion)

Let G have a bounded Wormald coloring. Replace any edge uv by a copy of K4 minus an edge, whose degree-two vertices p,q are joined externally to u,v respectively. The resulting graph has a bounded Wormald coloring. More precisely, the monochromatic path-order histograms of BOTH colors gain exactly one path on four vertices and otherwise stay unchanged. This works even for a bridge, and may be repeated arbitrarily. The same proof applies with a six-edge bound instead of four.

**Proof.** Write s,t for the other two vertices of the diamond. Suppose uv is red. Both external edges remain red. For each of (a,b)=(1,3),(2,2),(3,1), the diamond has a coloring in which the red pieces at p,q are disjoint paths on a,b vertices, respectively, and the blue edges constitute a four-vertex spanning path. Explicitly the red internal edges are respectively {qs,st}, {ps,qt}, {ps,st}, and the other three internal edges are blue. Thus each red piece attaches only to the respective original endpoint. Removing uv splits its old red path of order w into orders x,y, x+y=w. For w<=7, min(x,y)<=3. If y<=3 choose a=y,b=4-y; otherwise choose a=4-x,b=x. Then the new red path orders are w and 4, while blue gains exactly one path of order 4. Every other component is untouched. Thus the two histograms stay identical, with no increase in the bound. The argument is symmetric for blue uv. QED.

## Theorem 2 (all-edge diamond expansion of an arbitrary cubic base)

Let H be any finite loopless cubic multigraph (connectedness is not required) with n divisible by four. Replace every edge by a separate diamond as above. The resulting simple cubic graph of order 7n has a bounded Wormald coloring. In each color, the exact number of paths of edge lengths 2,3,4 is respectively n/2, 3n/4, n/2. There are no components of length one.

**Proof.** Use the balanced mixed edge coloring of H proved in [universal-triangle-lift-agent4.md](universal-triangle-lift-agent4.md): both colors appear at each vertex and each has 3n/4 edges. For each edge, use the balanced diamond split a=b=2 and give the two external edges the color of that edge. A vertex of H with two red incident edges now lies in a red path of order 5, and a blue path of order 3. If it has two blue incident edges the orders are swapped. There are exactly n/2 vertices of each majority color: if k is the number with red majority, the sum of red degrees is 2k+(n-k)=3n/2, whence k=n/2. Each blue base edge contributes a closed red path of order 4 within its diamond, and each red edge contributes a closed blue path of order 4. No component crosses a diamond: the two same-color boundary pieces are disjoint, and the opposite color is wholly internal. All vertices have positive degree in both colors and degree at most two. This yields the stated identical histograms. QED.

By Theorem 1, replace any edge of the resulting graph by further diamonds arbitrarily, preserving the bound. Equivalently, any graph formed by replacing each base edge by a nonempty serial chain of diamonds is covered.

## Corollary (mixed triangle/diamond expansion)

Replace each base vertex by a triangle, and each original edge connecting two triangles by a diamond. The resulting graph of order 9n has a bounded Wormald coloring: use the oriented triangle construction in the earlier manuscript (local majority boundary orders 1,2 and minority order 3), then attach each external diamond with balanced split orders 2,2. Every triangle boundary piece joins precisely one two-vertex diamond piece, so the resulting path orders are 3,4,5 according to the original port weight. Per color, each occurs n/2 times, with additionally 3n/4 closed opposite-color paths of order 4 in diamonds. The final length histogram is (n/2,5n/4,n/2) at lengths (2,3,4).

## Scope

The 7n construction is smaller than the earlier universal 9n double triangle and nine-vertex replacement constructions. Unlike the double triangle construction, it requires no orientation decisions after the balanced coloring. The neutral lemma also supplies a general closure operation on every existing bounded Wormald class, including classes with bridge blocks and arbitrary nontrivial internal kernels. In particular these results hold for arbitrary bridged bases which cannot have a 3-edge-coloring. They do not prove the conjecture on unsubdivided, unexpanded cubic graphs or establish a universal length bound for every such graph.

## Executable evidence

The supplementary standard-library checker implements both constructions and neutral insertion, using the earlier balanced coloring and independent component histogram routine. With the earlier checker saved as triangle_lift.py and the supplementary checker as diamond_lift.py in the same directory, run python diamond_lift.py. Actual run: passed 1004 bases; five neutral insertions each; both uniform constructions. The tests included disconnected and bridged examples and arbitrary loopless cubic multigraph bases of orders 4 to 80. The proof does not depend on these tests.
