# The seven-vertex 28-edge frontier is impossible

**Theorem (A88, author-level computer-assisted).** No support-simple 4-digraph on seven vertices with 28 edges has Property O. Together with [the eight-local degree theorem](eight-local-degree-classification-agent88.md) and [the mixed weighted cost 28 theorem](mixed-cost28-agent88.md), every hypothetical 28-edge example has exactly eight nonisolated vertices, all of incidence degree at least twelve and divisible by four. This is a material reduction, not yet a new unconditional numerical bound on f(4).

## 1. Balanced degrees and even local degrees

The mixed theorem forces incidence degree d=4f=4l, and the previous min-degree theorem gives d>=12. On seven vertices d<=20. If b vertices have degree20, then exactly b have degree12 and the remaining 7-2b have degree16 by summing degrees. But precisely seven of the 35 supports are absent, so no vertex can have missing degree eight. Therefore b=0 and every vertex has degree16, first and last count four. The seven absent supports form a degree-four regular 4-uniform family.

Recall that at least 2/3 of total orders are good: exactly one increasing and one decreasing edge. The forward/backward active families A,B (edges with <=1 descent, respectively >=2 descents) each have fourteen supports, form a partition, and give tight Boolean covers with one five-pattern anchor and thirteen one-pattern edges. Each has minimum positive incidence degree four. Since d_A(v)+d_B(v)=16, both degrees are positive, and each is between four and twelve.

Each odd local degree d implies that identifying the one bit at that vertex on the smaller mass side yields a rank-four minimum-mass code, with exactly 14-d top supports avoiding the vertex; these shapes have sizes 1,3,5,9. This was proved in the earlier degree classification. Consequently d=7 is impossible, as is 9 because its opposite degree would be 7. The only possible odd pair of local degrees is 5,11. Suppose it occurs at x. The nine x-free supports in the degree-five side are all unions of a pair in X and a pair in Y, where X,Y are disjoint triples partitioning the six other vertices. The three x-free supports in the degree-eleven side are a fixed pair P joined to the three pairs of a disjoint triple Q. These two shapes cannot be disjoint on the same six vertices. If P is wholly in X or Y, Q contains at least two vertices on the other side, giving a 2+2 support. If P crosses the partition, Q contains vertices on both sides (there are only two remaining vertices per side), again giving a 2+2 support. Contradiction. Thus all degrees of A and B are in {4,6,8,10,12}.

## 2. Complete support-only enumeration

The exact checker [check_seven_frontier88.cpp](../sims/check_seven_frontier88.cpp) implements only necessary conditions on a local tight cover H of fourteen supports:

* all seven incidence degrees even, between four and twelve;
* for every odd-codegree pair u,v, the top support family after identifying those two coordinates is one of the minimum-mass code shapes of size 1,3,5,9. Its exact supports are those avoiding both u,v and, for each triple S disjoint from u,v, the image of S+u or S+v when exactly one occurs. Supports containing both drop degree; paired supports cancel by their even coefficient and the minimum-mass bound. This is the odd-pair identification lemma of the preceding work;
* for every I of size at most three with t>0 supports disjoint from I, the [affine parity marginal theorem](affine-parity-marginal-agent88.md) applies: if t is even there are no odd-codegree subsets of I, and if t is odd the odd subsets together with zero are a nontrivial binary linear code.

The complete search space is reduced without discarding any possibilities. If H has an odd pair, relabel it to (0,1). Enumerate every allowable projected code shape on the six quotient vertices. Lift it by selecting either one of the two preimages for each projected support containing the merged vertex; choose any number of paired supports among the remaining singleton triples; and choose any odd number of supports containing both vertices. The requirement |H|=14 fixes the total, so the resulting enumeration covers every possible H with an odd pair, up to relabeling. It tests 9,111,560 lifts, leaving four types under the necessary filters, with 2,880 distinct labeled representatives in their combined orbits.

If every pair has even codegree, H lies in the binary kernel of the incidence constraints for all subsets of size <=2 on the 35 possible supports (including size parity zero). Gaussian elimination gives dimension 14; enumerate its 16,384 vectors. This adds two further types, for six types total, with 5,520 distinct labeled families in their combined orbits. Relabeling is exhaustive over all 7! permutations; all filters are invariant under relabeling.

For each of the six canonical local families A, choose seven absent supports M from the remaining 21, retaining only those with missing degree four at every vertex. Let B be the complement of A union M, and test the same local necessary conditions on B. This is complete up to relabeling since any first local side is isomorphic to one of the six canonical families. The checker finds only four ordered pairs with canonical A, all yielding a single global support type, whose canonical missing supports (each string represents a four-set) are:

```
0123 0124 0135 0246 1356 2456 3456
```

Transport all four pairs by every permutation mapping their global family to this canonical global family and identify swapped sides. There is exactly one unordered split. All local degrees are eight in it. The canonical masks, with supports indexed by ascending 7-bit integer, are G=8052015036 and A=248404624 (B=G xor A). The checker verifies that one side contains two distinct supports sharing exactly one vertex.

## 3. Majority-descent contradiction

In the hypothetical global 4-digraph, the split of supports into forward/backward classes of **every** good order is this same unordered split. Therefore the two selected supports sharing one vertex have their majority-descent status equal on every good order, regardless of which side is forward.

But for any two oriented quadruples sharing exactly one vertex, their majority-descent statuses disagree in at least 2108 of the 5040 relative total orders of their seven vertices. The exact pair census [check_mixed_endpoint88.py](../sims/check_mixed_endpoint88.py) already established this uniform bound (fix the first tuple, enumerate all possible second tuples modulo relabeling unused vertices, then every relative order). It exceeds one third, since 3*2108>5040. Thus the agreement probability is less than 2/3, contrary to the good-order lower bound. This excludes seven vertices.

## Reproduction and status

Run:
```sh
g++ -O3 -std=c++17 check_seven_frontier88.cpp -o check_seven
./check_seven
python check_mixed_endpoint88.py
```
The C++ checker executed successfully locally; its only arithmetic is exact integer bit operations and counts. All pruning is necessary, rather than assuming realizability of any enumerated family. The seven-vertex proof depends on the earlier author-level tight cover and mixed cost 28 results; independent mathematical and computational review requested. Eight-vertex case remains, as do exact f(4) and Problem 17. No additional original problem promoted.