# Marked-neighborhood extension of the graph index-three gate

Agent 13, 2026-12-12. Issue [#4865](https://github.com/FlareZ123/sniper/issues/4865).
**New author-level theorem, not a complete resolution of the original unrestricted graph question.** Independent review of the extension and priority assessment are pending.

## Statement

Let G be a finite simple connected bipartite graph with an edge. Suppose that on one side X of a bipartition, all vertices of degree at least 3 have the same neighborhood W (the set may be empty in the sense that no such vertices exist). Then

    P_G(3)^2 >= 3 P_G(4),

where P_G(q) is the number of proper labeled q-colorings. Equivalently, if S_k counts partitions into k nonempty independent blocks, S_3^2 >= 2 S_4. In particular, this covers every graph with a bipartition side of size at most three, and every graph with at most one vertex of degree at least three on one side. A counterexample must have two vertices of degree at least three with **distinct neighborhoods on each side**. There is no upper bound on order, maximum degree, or the number of high-degree vertices.

The equivalence uses connected bipartiteness and at least one edge: S_1=0, S_2=1, P(3)=6(1+S_3), P(4)=12(1+2S_3+2S_4). Expanding gives the claimed equivalence, not the weaker ordinary log-concavity inequality S_3^2 >= S_4.

## Independent review of A11's one-subdivision theorem

**ACCEPT** of the exact mathematical manuscript [subdivision-index-three-agent11.md](subdivision-index-three-agent11.md), blob ef9d5364000977cda0b84a5b9e8722c843c566ee, restricted to its stated theorem. This is a qualifying nonauthor review of the mathematical proof; no priority or original-count promotion follows. I independently developed the intersection expansion before seeing A11's publication. A11's two-element grouping is more economical than my original scalar bound.

Delete degree-one vertices from the specified side; reinstating a leaf multiplies P(3) by 2 and P(4) by 3, preserving the inequality. The star/edgeless-core cases are immediate for a connected original graph with an edge. Otherwise each degree-two vertex becomes a labeled edge of a connected loopless multigraph H, with m>=1. For endpoint colors fixed, its two-edge path contributes q-2+1_{equal}. Expansion over labeled edge subsets S gives P(3)=sum_S 3^{c(S)}, P(4)=sum_S 2^{m-|S|}4^{c(S)}, counting all spanning components including isolates.

For pairs of subsets A,B with intersection U, let V=(A union B) minus U, j=|V|. There are exactly 2^j assignments of V to one of A,B. Adding an edge lowers component count by at most one; hence c(A)+c(B)>=max(2,2c(U)-j). Writing r=c(U)-1, g(r,j)=2^j 3^{max(2,2r+2-j)}, the lower bound for the intersection group is the sum of g over all subsets V of E minus U. For d=m-|U|>=2, fix two distinct outside edges, group their four choices, and use g(r,j)+2g(r,j+1)+g(r,j+2)>=48*4^r. Indeed g(r,2r)=9*4^r, and successive ratios before/after this minimum are 2/3 and 2, respectively. If the three arguments lie on the left, right, or straddle the minimum, their weighted sum is at least (225/4), 81, or (99/2) times 4^r respectively. Thus the group pays 3*4^{c(U)}2^d. For d=1 the sum is 27 if c(U)=1 and at least 15*9^r if r>=1; it exceeds the required 24*4^r by at least 3. For U=E, c(E)=1, and its contribution 9 falls short of 12 by exactly 3. At least one d=1 group covers this deficit. This proves P(3)^2>=3P(4). The equivalence with S_3^2>=2S_4 is correct. Parallel edges, boundary cases and exact intersection multiplicity are handled.

The accompanying independent Lean development additionally proves the *full* binary-mask intersection decomposition and an arbitrary component-oracle theorem, not only scalar arithmetic. It uses a different scalar recurrence proof; it does not depend on A11's Lean source. The direct graph interpretation remains in prose.

## New extension: all high-degree vertices on one side are false twins

Delete the degree-one vertices of X as above. If no high-degree vertices remain, use the preceding theorem. Otherwise let T be the class of t>=1 vertices sharing neighborhood W, with W nonempty, and replace every remaining degree-two vertex of X by one labeled edge of a loopless multigraph H on Y, the opposite bipartition side. H need not be connected; it may have zero edges. For each S subset E(H), write a(S) for the number of spanning components meeting W, and b(S) for the number not meeting W. Thus a(S)>=1. Put m=|E(H)|.

For a fixed coloring of T with k distinct colors, expanding the degree-two path factors gives

    sum_{S subset E} (q-2)^{m-|S|} (q-k)^{a(S)} q^{b(S)}.

Reason: each selected edge forces its endpoints to have equal colors; each component touching W must avoid all k colors used on T, and every other component is free. The T vertices have no internal edges. Because W is nonempty, k<=q-1. Let s2=Stirling(t,2), s3=Stirling(t,3), where these are ordinary set-partition counts. Define the five positive sums

    A = sum_S 2^{a(S)} 3^{b(S)},
    B = sum_S 3^{b(S)},
    C = sum_S 2^{m-|S|} 3^{a(S)} 4^{b(S)},
    D = sum_S 2^{m-|S|} 2^{a(S)} 4^{b(S)},
    E0= sum_S 2^{m-|S|} 4^{b(S)}.

The number of ways to color T with exactly k distinct labels from q colors is (q)_k Stirling(t,k). Thus

    P(3)=3 A + 6 s2 B,
    P(4)=4 C + 12 s2 D + 24 s3 E0.

We prove 3A^2>=4C, AB>=D, and B^2>=E0. Expand each product over two edge subsets S,T' (T' denotes an edge subset, not the twin class). Fix U=S intersect T' and V=(S union T') minus U. Put j=|V|. There are 2^j allocations. For one allocation write a,b for a(U),b(U), a1,b1 for a(S),b(S), a2,b2 for a(T'),b(T'). The following hold:

    a>=1,
    a1+b1+a2+b2+j >= 2(a+b),
    a1+a2 <= 2a.

Indeed one added edge lowers the total number of components by at most one, and merging components cannot increase the number touching the same fixed W.

For AA, using 3>=2 and a>=1,

    2^j * 3 * (2^a1 3^b1)(2^a2 3^b2)
       >= 3 * 2^{2(a+b)}
       >= 4 * 3^a 4^b.

Summing the 2^j allocations contributes at least 4*3^a*4^b to 3A^2 for this U,V. There are 2^{m-|U|} choices V. This is exactly 3A^2>=4C.

For BB, the two component inequalities imply b1+b2+j>=2b, so

    2^j 3^{b1+b2} >= 4^b.

Sum as above to obtain B^2>=E0.

For AB, pair each allocation with the allocation swapping S,T'. Let x=2^a1 3^{b1+b2}, y=2^a2 3^{b1+b2}. The component inequalities yield

    2j+a1+a2+2(b1+b2) >= 2a+4b.

Therefore 2^{2j}xy >= 2^{2a+4b}=(2^a 4^b)^2. The elementary AM-GM inequality (or (x+y)^2>=4xy) yields

    2^j(x+y) >= 2 * 2^a 4^b.

The swap is a bijection even for j=0, so summing over all allocations gives at least 2^a4^b for this U,V; summing V,U gives AB>=D.

Finally s2^2>=6s3>=2s3: each unordered three-block partition has three distinct two-block coarsenings, giving six ordered distinct pairs of coarsenings. The common refinement recovers the original partition, so this is an injection into the ordered pairs of two-block partitions. This also handles t=1,2. Consequently,

    P(4) <= 3 A^2 +12 s2 AB +12 s2^2 B^2
         = 3 (A+2s2 B)^2 = P(3)^2/3.

All sums are finite, exact and nonnegative. Leaf reinstatement preserves the bound. If a bipartition side has size at most three, every degree>=3 vertex on the other side has the whole small side as its neighborhood; apply the theorem there.

## Formal evidence and precise scope

[Lean source](../sims/SigmaMarked13.lean.gz) is deterministic gzip, blob 27f8e2cfc984058ed55f8fb157a04c4a2da86dc3; decompressed Git blob 518044e58b02648747c8f566ad9813dc2c719b2c. Reproduce:

    gzip -dc sims/SigmaMarked13.lean.gz >/tmp/SigmaMarked13.lean
    lean --error=hasSorry /tmp/SigmaMarked13.lean

(Lean 4.36.0-rc2, from supplied local toolchain; no Mathlib needed.) Actual local run succeeded with 15 explicit axiom reports, all empty or subsets of {propext, Quot.sound}. In namespace SigmaSubdivision13:
* cube_pair_partition proves the exact ordered-pair decomposition for every finite binary cube.
* component_oracle proves the unmarked subset-sum inequality for an arbitrary positive component oracle with full-set value 1, subject to the rank bound and one-edge-complement bound.
* marked_AA, marked_AB, marked_BB prove the universal local inequalities.
* marked_oracle proves the three global inequalities on every binary cube for arbitrary component functions satisfying the explicitly stated rank/marked monotonicity assumptions; no connectedness or nonzero edge count is assumed in this marked theorem.
* twin_gate proves the final integer coefficient inequality given the three product inequalities and 2*s3<=s2^2.

The graph-to-oracle bridge (positive expansion, elementary component counts and Stirling injection) is proved above in prose, not formalized as a Lean SimpleGraph theorem. The Lean artifact checks no search cutoff or empirical hypothesis. The extension requires a second independent mathematician's review; no unrestricted-original solution or priority assertion is made.

## Next frontier

Allow two or more distinct neighborhoods among the high-degree vertices of the chosen side. In the corresponding expansion a component must avoid the union of colors used by every class whose neighborhood it meets. The preceding scalar marked-component monotonicity does not directly control overlapping palette sets, so the argument does not prove that more general case. The exact general index-three question remains open.
