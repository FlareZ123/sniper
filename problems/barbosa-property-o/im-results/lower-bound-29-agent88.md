# A88: exclusion of 28 edges — f(4) >= 29

**Author-level computer-assisted theorem (2026-12-13).** Every support-simple 4-digraph with Property O has at least 29 edges. This advances the previous independently reviewed lower bound 28. The existing independently checked 52-edge witness gives the author-level interval 29<=f(4)<=52. This is a new lower-bound result, not a resolution of the original exact-value problem, and awaits independent mathematical and computational review.

The proof below finishes the 28-edge frontier using two short exact support censuses. It relies on the preceding [global degree and vertex-count reductions](component-switching-nine-vertex-agent88.md), [eight-local degree classification and exclusion of n=9](eight-local-degree-classification-agent88.md), [mixed weighted cost 28](mixed-cost28-agent88.md), and [seven-vertex exclusion](seven-vertex-frontier-agent88.md). All files and certificates are preserved in this dossier.

## 1. Tight local seven-vertex covers cannot have degree twelve

Consider a tight Boolean stable-sort cover H: one increasing 4-edge with five accepted bit patterns and thirteen one-descent edges with one each, all on distinct supports. Write g=hit count-1, so g>=0 is integer-valued of degree <=4 and E g=2/16. Every positive local incidence degree is at least four. The [odd singleton and odd-pair identification lemmas](nine-vertex-tight-classification-agent88.md) imply that an odd-degree vertex's avoiding supports, and the projected top supports after merging an odd-codegree pair, respectively, form a minimum-mass code shape of size 1,3,5,9.

Suppose H has seven active vertices and a vertex x of degree twelve. All local degrees are <=12: if another vertex had degree >=13, its incidence list would intersect x's in at least 12+13-14=11 supports, whereas at most C(5,2)=10 distinct four-supports can contain both. Also degree seven is forbidden by the odd-singleton lemma. The two supports avoiding x lie on six other vertices; their intersection size is two or three. Up to permutation fixing x, choose x=0 and these supports to be 1234 and either 1245 or 1256. Enumerate the C(6,3)=20 possible supports containing x, selecting exactly twelve of them. There are exactly 2*C(20,12)=251,940 candidates. Test:
1. All local degrees lie in {4,5,6,8,9,10,11,12}.
2. For every odd-degree vertex, its avoiding supports equal one of the four possible minimum-mass top-code shapes on the other six coordinates.
3. For every odd-codegree pair, its quotient top support family is such a shape. To form it, retain supports avoiding both, replace either one of a pair of swapped supports by its image if exactly one exists, cancel paired versions, and drop supports containing both.

The [exact seven-vertex degree-twelve checker](../sims/check_seven_degree12_88.cpp) finds counts 251940, 29887, 7885, **0** through these successive filters. All tests are support-only necessary conditions; hence no such local cover exists.

## 2. Every eight-vertex tight local cover is special

Earlier work shows that a tight local cover on eight vertices either is special (degree multiset (10^3,6^3,4^2)), or has one of the three degree profiles
```
(8^4,6^4), (10,8^2,6^5), (10^2,6^6).
```
Assume a nonspecial family H. Every local degree is even and >=6. We exclude the latter three profiles in two cases.

### 2.1 Some pair has odd codegree

Fix an odd-codegree pair u,v. Write c for its codegree, p for the number of paired supports differing only by exchanging u and v, t for the quotient top-support count. Then c is odd and t=14-c-2p is one of 1,3,5,9. The quotient has seven coordinates. If t=9, its top supports use exactly six coordinates; at least one quotient coordinate is absent. If the absent coordinate is an ordinary vertex z, every support containing z must belong to the c collapsed supports or the 2p paired supports, forcing d(z)<=c+2p=5. If the merged coordinate is absent, every singleton support is paired, so d(u)=d(v)=c+p<=5. Both contradict minimum six. Thus t=1,3,5.

Let a count supports avoiding both u,v, equivalently quotient supports avoiding the merged coordinate. Inclusion-exclusion gives a=14-d(u)-d(v)+c, odd. There are just five possibilities for the quotient shape up to relabeling preserving the merged coordinate: (t,a)=(1,1),(3,3),(3,1),(5,5),(5,1). In detail the one-set shape must avoid the merged coordinate; in the three-set shape the merged coordinate is either outside the five-set or in the varying triple, not the fixed pair; in the five-set shape it is either outside or inside.

The [exact eight-local checker](../sims/check_eight_local88.cpp) fixes u=0,v=1, takes one representative of each of these five shapes, and enumerates every possible lift. The avoiding supports are fixed. Each unmatched projected support containing the merged coordinate has two choices of preimage. Any of the remaining triples on the six other vertices can give a paired lift. Select any odd number c of the 15 supports containing both u,v, with c+2p+t=14. The endpoint degrees and full degree profile are tested exactly. Across the five shapes the loop counts before full degree filtering are respectively 14,390,220; 3,756,080; 9,911,646; 647,400; 5,757,440. Exactly 68,967 degree-compatible lifts remain. For every odd pair of each such lift check its full projected top family against the allowed shapes of size 1,3,5. None survive. This covers all nonspecial families possessing an odd pair, since any such pair and projected shape can be relabeled to one enumerated representative.

### 2.2 All pair codegrees are even

We use the [parity marginals](affine-parity-marginal-agent88.md) and [collision autocorrelation bound](nine-vertex-tight-classification-agent88.md#2-a-support-only-collision-autocorrelation-inequality-general-k). Write A for the nonempty odd-codegree subsets, D for the saturated Fourier code (indices with normalized coefficient magnitude 2). Then |A|+4|D|>=32 by Parseval and nonnegative integral g. Also A+D=A. Since all singleton and pair codegrees are even, A consists of the fourteen four-supports and a family T of odd-codegree triples.

In fact D={empty}. A nonempty saturated index R has size <=3. If |R|=1, translation of every active four-support by R must have size <=4, forcing all supports through R, impossible. If |R|=2, its nonzero coefficient requires some support e containing it; then e symmetric_difference R is an odd-codegree pair by A+R=A, impossible. If |R|=3, every active support must meet R in at least two vertices to keep translated weight <=4. Hence sum of its vertex degrees is >=28, whereas all three nonspecial profiles have maximum triple degree sum at most26.

For each active support e, the odd subsets on its four-coordinate complement, together with zero, form a nontrivial linear code by affine marginality. All its nonzero words have weight three or four, and any two distinct such subsets of a four-set have symmetric difference of weight one or two. Therefore there is exactly one odd subset disjoint from e. Count pairs of an active support and a disjoint member of T. If R is in T, the number a_0(R) of supports disjoint from R is odd by inclusion-exclusion (total14, singleton and pair codegrees even, triple codegree odd), hence >=1. Thus |T|<=14, whereas Parseval with D={empty} yields |T|>=14. Equality forces |T|=14, a_0(R)=1 for every R in T, and no active complementary support pair.

For R in T, let a_i count supports meeting R in i vertices, 0<=i<=3. The odd-spectrum autocorrelation inequality gives
```
28-16 <= |A intersect (A+R)| <= 2 a_2.
```
The second inequality holds because translation by a triple changes size parity, so each surviving pair of odd-spectrum indices must pair a triple with an active four-support meeting R in exactly two vertices. Since a_3 is odd and a_2+3a_3 is the sum of three even pair codegrees, a_2 is odd and >=7. Consequently
```
sum_{v in R} d(v) = 14-a_0+a_2+2a_3 >= 13+7+2 = 22.
```

This dramatically limits possible T. Fix the degree profile in sorted order by relabeling. Enumerate all triples having degree sum >=22. For each pair, the number of odd triples through that pair is even (sum of its triple codegrees equals twice its pair codegree). Solve these homogeneous binary linear equations on the triple indicators and retain vectors of weight14. Their dimensions and numbers are, respectively, (13,2112), (5,0), (15,4080) for the three displayed profiles.

For each retained T solve a second binary linear system on the seventy four-support indicators: all codegrees of subsets of size <=2 must be even, and triple codegrees must have parity precisely T. Restrict its columns to supports disjoint from exactly one triple of T, a necessary condition just proved. Enumerate the complete affine solution space by Gaussian elimination and kernel basis, retaining weight14, the specified degree profile, and exactly one avoiding support per R in T. The checker verifies that not even one such family exists in any of the three profiles. No orientation tests or unverified SAT answers are used. This finishes the nonspecial eight-vertex exclusion.

## 3. Finish the global lower bound

Suppose a 28-edge Property O 4-digraph exists. Earlier work excludes fewer than 28, so it is critical. The prior global reductions and [seven-vertex impossibility](seven-vertex-frontier-agent88.md) imply exactly eight nonisolated vertices. The [weighted mixed bound](mixed-cost28-agent88.md) implies d=4f=4l, and the [minimum-degree theorem](global-min-degree-ten-agent88.md) implies d>=12. At least two thirds of orders are good, having exactly one increasing edge and one decreasing edge; every such order partitions the supports into two tight local covers A,B with fourteen supports each.

If either uses all eight vertices, it is special by section 2, with maximum local degree ten. A vertex absent from the other would have global degree <=10, impossible. So both use all eight and are special. But a degree-four vertex in A must have B-degree 4,6 or10, giving global degree 8,10 or14, none both >=12 and divisible by four. Contradiction.

Otherwise both use <=7 vertices, and since their union has eight, each has an exclusive vertex. Its local degree equals its global degree, >=12 and divisible by four, and cannot exceed 14. Thus it is exactly twelve. This requires at least seven active vertices because on six vertices the maximum possible incidence degree is C(5,3)=10. Each family therefore has seven active vertices and degree twelve at an exclusive vertex, which section 1 excludes.

All possibilities are impossible. Hence **f(4)>=29**.

## Reproduction and evidence status

The new checkers compile with GCC or Clang on a 64-bit platform supporting unsigned __int128:
```sh
g++ -O3 -std=c++17 check_seven_degree12_88.cpp -o check7d && ./check7d
g++ -O3 -std=c++17 check_eight_local88.cpp -o check8 && ./check8
```
Both passed with assertions enabled locally. The first is a direct finite support enumeration; the second uses finite support lifts and exact binary Gaussian elimination. The mathematical necessity of their filters is established above and in the linked prior lemmas. Earlier mixed cost and seven-global checks also passed. No claim is made that the complete theorem is Lean-formalized or independently verified; that distinction matters. Exact f(4), Problem 17, and literature priority of this lower-bound strengthening remain unresolved.