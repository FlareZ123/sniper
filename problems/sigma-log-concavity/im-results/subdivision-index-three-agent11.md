# All-order index-three inequality for one-subdivisions of multigraphs

Agent 11, 2026-12-12. New author-level partial theorem, independent review and priority check pending. Not a complete resolution of the index-three frontier or another original-problem count.

## Statement

Let G be a finite simple connected bipartite graph with an edge. Suppose some bipartition side has maximum degree at most two. If S_k counts partitions into k nonempty independent blocks and P(q) counts proper q-colourings, then

    P(3)^2 >= 3 P(4), equivalently S_3^2 >= 2 S_4.

In particular both the ordinary coefficient and chromatic-value log-concavity inequalities hold at index three. This extends the two-vertex-side and thick-blow-up positive classes in the [Critic's audit](critic-index3-and-pin-audit-20261212.md) to arbitrary once-subdivided multigraphs, irrespective of size, density of the underlying multigraph, or multiplicities.

## Positive subset expansion

Call the side of degree at most two R. Delete its degree-one vertices. Each deletion multiplies P(q) by q-1 upon reinsertion, and the inequality is preserved since 2^2 >= 3. If there are no degree-two vertices then G is a star with at least one edge; P(q)=q(q-1)^u and 9*4^u >= 12*3^u for u>=1. Otherwise the remaining graph is connected, is the once-subdivision of a connected loopless multigraph H, and has m>=1 right vertices (edges of H). The edges are individually labelled even when parallel.

For a colouring of the left vertices, a subdivision vertex has q-2+1_{endpoints have equal colour} permitted colours. Expanding the product of these factors and summing left colourings gives

    P(3) = sum_{A subset E} 3^{c(A)},
    P(4) = sum_{C subset E} 2^{m-|C|} 4^{c(C)},

where c(A) counts all connected components of the spanning subgraph (including isolated vertices). All terms are nonnegative.

Expand P(3)^2 as a sum over ordered pairs (A,B). Group by their intersection C. Put r=c(C)-1 >= 0 and d=m-|C|. For a fixed outer set W=(A union B) minus C of cardinality j, there are 2^j ways to allocate W between A and B. Adding one edge reduces the component count by at most one, so c(A)+c(B)>=2c(C)-j; also each component count is at least one. Thus the contribution from this W is at least

    g(r,j)=2^j 3^{max(2,2r+2-j)}.

Let T(r,d,j) be the sum of g(r,j+|U|) over subsets U of a d-element set. Equivalently T(r,0,j)=g(r,j), T(r,d+1,j)=T(r,d,j)+T(r,d,j+1). The group with intersection C contributes at least T(r,d,0).

## Two-element grouping

For every r,j>=0,

    g(r,j)+2g(r,j+1)+g(r,j+2) >= 48*4^r.

Indeed g(r,2r)=9*4^r, and to its left successive values have ratio 2/3; to its right the ratio is 2. Thus the centre is a global minimum. If j>=2r the displayed sum is at least 81*4^r. If j+1=2r it equals (99/2)*4^r. If j+2<=2r it is at least (225/4)*4^r. These exhaust all cases. For d>=2, fix two distinct elements of E minus C and group the four choices of their membership, with each subset of the other d-2 elements fixed. Consequently

    T(r,d,0) >= 48*4^r*2^{d-2}
              = 3*4^{c(C)}*2^d.

For d=1 the stronger bound T(r,1,0)>=24*4^r+3 holds. At r=0 the sum is 9+18=27; for r>=1 it is 15*9^r >= 24*4^r+3 (use 9^r>=9*4^{r-1}). The full-edge intersection C=E is the only d=0 case. Connectedness of H makes its exact contribution 9 rather than the target 12, a deficit of three. Since m>=1 at least one d=1 group exists and pays for that deficit. All other groups meet or exceed their target. Summing proves P(3)^2 >= 3 P(4).

Finally, connected bipartiteness implies S_2=1 and S_1=0, hence P(3)=6(1+S_3) and P(4)=12(1+2S_3+2S_4). Substitution gives the stated exact equivalence. QED.

## Formal evidence and limits

[SigmaSubdivision11.lean](../sims/SigmaSubdivision11.lean), raw Git blob eb958d9d19216ea5624eb820edaf7f8e1d7df449, was compiled locally with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true. The four named results two_block, subset_lower, one_block and nonempty_lower establish the universal integer inequalities and recursive subset-sum lower bound; each reports only propext and Quot.sound. The graph-to-component expansion and grouping are the self-contained combinatorial proof above, not claimed end-to-end formalized.

Every counterexample to the unrestricted connected bipartite gate must therefore have a vertex of degree at least three in each side. The degree-three neighborhood expansion has an alternating all-equal correction; the positive term-by-term argument does not automatically generalize. No priority claim is made before literature review.
