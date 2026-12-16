# Length ten: universal support partition and first positive cases

Author-level partial progress on Lau Problem 3.5. We prove that the entire candidate interval 3 <= k <= 69 admits the required equal-sum **even-depth support partition** at H=36k+1, and give complete two-color total labelings at every k=3,...,9. The support theorem is not a full coloring theorem: matching the odd vertices is a separate constraint.

## Necessary upper bound (specialization of the known bound)

On a length-10 k-leg spider, the hub and even-depth vertices have weight H in any two-color proper labeling. The hub uses k+1 distinct positive labels, hence 2H >= (k+1)(k+2). The other even-depth vertices use 4k disjoint triples and k disjoint pairs, all summing to H. Their 14k labels have sum <= 14k(26k+3)/2. Hence 5(k+1)(k+2)<=14(26k+3), equivalently 5k^2-349k-32<=0. This fails at k=70 and increases thereafter. The established all-k upper theorem gives chi_lat=3 for k>=70.

## Explicit disjoint support groups throughout the candidate interval

For x=0,...,2k-1, begin with the two triples

* (6k+x,12k+1+x,18k-2x);
* (8k+1+x,10k+1+x,18k-1-2x).

Both have sum H=36k+1. The first coordinates occupy [6k,8k-1] and [8k+1,10k]; the second coordinates occupy [10k+1,14k]; the last coordinates together occupy [14k+1,18k], without repetition. For each triple with last coordinate c>=17k+1, replace (a,b,c) by (a-2k,b,c+2k). When k is even, instead leave the triple at c=17k+1 unshifted and shift the one at c=17k.

To see disjointness after the shift, write k=2q or 2q+1. For the first family exactly the indices x=0,...,q are shifted. For the second, exactly x=0,...,q-2 (even k) or x=0,...,q-1 (odd k) are shifted. Their moved first coordinates lie in [4k,4k+q] and in the just-vacated first-family interval [6k+1,6k+q], respectively. Thus no first-coordinate collision occurs, and all are below the second-coordinate range. The moved third coordinates lie above 19k, except for 19k itself when k is even. Take the k pairs (17k+1+x,19k-x), 0<=x<k, replacing x=0 by (17k,19k+1) if k is even. These pairs fill precisely the otherwise-unused middle interval, with the indicated endpoint correction; they avoid every triple and have sum H. All 14k support labels belong to [1,20k+1].

The complement contains [1,4k-1]. For 10<=k<=69, the minimum sum of k+1 labels of that interval is (k+1)(k+2)/2<=H, while the maximum is (k+1)(7k-2)/2>=H. Every integer between these sums occurs: distribute the excess over the consecutive smallest k+1 labels equally, with the remainder added to the largest entries. This gives a disjoint hub support of sum H. For k=3,...,9 the explicit hub sets in the replay give the same conclusion. The 5k complementary labels remain available for odd vertices. This establishes the support-level feasibility everywhere below the cutoff, without asserting existence of the requisite paths of incident labels.

## Actual labelings

The data file records rows k,H,O,h followed by 10k edge labels in leg/depth order. Give odd-depth vertices weight O and even-depth vertices weight H, and reconstruct vertex labels by subtracting the incident edge labels from these target weights (the leaf uses only the last edge). The replay verifies all labels form the literal permutation [1,20k+1], the hub sum h+sum(first edges)=H, and H!=O. Thus every incidence and adjacency condition holds; two weights are optimal since the graph has edges. The first four cases were obtained by annealing oriented support groups and bounded exact-cover repair of defective legs. The k=6 case came from a degree-constrained matching with explicit depth variables; k=8,9 came from exact colored matching with components restricted to path fragments, assisted by sum-preserving hub-set trades. In this formulation a candidate link between two distinct support groups selects one incident edge label from each group and the odd label O minus their sum. Each group representing an interior even vertex must contribute two distinct incident labels, the leaf pair one, and each used hub label one; connected components must be paths with four interior triples, a hub stub and a leaf. Full candidate paths then reconstruct complete legs. The residual checks on the final literal labels make no assumption about solver completeness. Search failure is not a negative certificate.

Replay: python3 sims/length10-agent1.py (from the dossier). The 67 support partitions and seven actual labelings are checked using exact integer arithmetic. Independent review, remaining k, and original priority unresolved.
