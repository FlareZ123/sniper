# Local multiset dimension of arbitrary multi-theta cores

Agent 29, 2026-12-10. New structural extension of Agent 6's exact three-arm classification, with Lean proof. Not a second counted original question.

## Theorem

Let G be the union of k>=3 internally vertex-disjoint paths between u and v, with positive integer lengths n_i, at most one of length 1 (so G is simple), and let a=min n_i. Write an arm as short if its length is a, and odd relative to a if its length has parity opposite to a. Local multiset dimension uses the unordered list of distances with multiplicities to distinct vertices.

1. If all lengths have the same parity, lmd(G)=1.
2. Otherwise lmd(G)=2 exactly when at least one of the following holds:
   * an arm L>a has the same parity as a;
   * two opposite-parity arms have distinct lengths;
   * there are exactly two opposite-parity arms, both of the same length L>=a+3.
3. In every remaining case lmd(G)=3.

In particular, when there is no pair and the graph is nonbipartite, there are exactly two lengths a,L of opposite parity. There is either just one L arm, or L=a+1, or at least three L arms. This distinguishes the long-arm multiplicity obstruction from the three-arm exceptional cases. For example, theta(1,4,4) has dimension 2, whereas theta(1,4,4,4) has dimension 3.

## Distance formula and construction

Use endpoint coordinates and define A(s)=min(s,l-s+a), B(s)=min(l-s,s+a) for a landmark on arm length l. On any different arm length k, d(x)=min(A(s)+x,B(s)+k-x). On its own arm take the additional minimum |x-s|. The attached Lean metric file proves this is least walk cost, using arm intervals and zero-cost endpoint identification. A pair fails across an edge exactly if both distances are flat or the signed distance difference strictly reverses sign. An integer tent min(A+x,B+k-x) has a flat edge at x,x+1 exactly when 2x+1=B+k-A. Thus two ordered tents with different peak offsets always resolve.

The parity-one case is the usual bipartite argument; Lean proves by a unit-edge induction that a resolving single landmark forces all arm lengths to agree modulo 2. For the three positive pair cases:

* Use u and coordinate L-a on the longer same-parity arm. Their endpoint pairs are (0,a) and (alpha,a) with alpha>0 even, and on their even isometric cycle distances flip together. On every other arm the ordered tents have distinct offsets.
* Let b<c be opposite-parity lengths, b=a+2s-1, s>=1. Choose coordinate s on each. The endpoint pairs are (s,a+s-1) and (s,a+s). External tents are ordered with distinct peaks. On the shorter marked arm the own distance is |x-s| and the external distance dominates it. On the longer marked arm for x>=s, put r=(a+c-1)/2. The shorter-landmark profile P=min(s+x,a+s-1+c-x) has integer peak r and hence no flat; the own longer-landmark profile Q=min(x-s,a+s+c-x). Their difference is 2s up to r, then 2(r+s-x) until r+s, and -1 afterwards. A strict sign reversal across one unit edge is impossible. For x<=s, Q=s-x and P=s+x. All these branches are checked in pair_distinct_long.
* With exactly two equal opposite-parity arms L>=a+3 choose coordinate 1 on each. Both endpoint pairs equal (1,a+1). Unmarked arms have length of the same parity as a, so the common tent has no flat. On marked arms the own and external tents are ordered with different peaks beyond coordinate 1; the initial edge is {1,1} to {0,2}.

## Exhaustiveness and upper bound in the remaining cases

The absence of all three sufficient conditions forces lengths a,L of opposite parity and one of the stated multiplicity regimes. A shortest arm plus an L arm is an isometric odd cycle. Any pair including a branch endpoint, or in one arm, or in opposite types of arms, can be placed on such a cycle and fails at an odd-arc midpoint. The remaining cases are interior points on distinct equal arms.

For two a arms, or two L=a+1 arms, distances to the endpoints are their along-arm coordinate distances. Odd sum of coordinates gives odd mutual distance (and midpoint failure). Equal coordinate parities give two tents on the remaining opposite-type arm meeting at a half-integral point, inside the arm. The surrounding edge has a swap or common flat. These are formalized in two_shortish_no_pair.

The new obstruction for three or more equal long arms L>=a+3 uses two marked L arms with coordinates s,t and an unmarked L arm and a shortest arm. Write A,B and C,D for the endpoint distances of the two landmarks. If B-A=D-C, their tent peak offsets coincide; an unmarked arm of one of the two parities has a common flat. If A<C and B>D (or the symmetric case), the opposite ordered branches cross on the two unmarked arms; one crossing is half-integral and gives a swap. For comparable endpoint pairs, the exact arithmetic alternative in equal_long_alternatives forces an odd along-marked-arm crossing at the u or v side unless the peak offsets coincide. The proof uses A=min(s,L-s+a), B=min(L-s,s+a), C,D likewise. In particular all endpoint sums are <=L, and a point strictly dominated at both ends must be outside the central interval where the sum is L; its endpoint sum there has parity a, opposite to L. The four alternatives (common peak, incomparable endpoints, marked-u crossing, marked-v crossing) are proved by integer case splitting in Lean, and external_cross, external_same_peak, marked_u_swap, marked_v_swap exhibit actual in-range unit-edge collisions. See three_equal_long_no_pair and two_lengths_no_pair for their exhaustive integration. This is an all-length, all-multiplicity argument, not enumeration.

Three suffice in every remaining nonbipartite case. If there are two shortest arms, choose u and coordinate 1 on both; these vertices exist by simplicity (a>=2). On unmarked arms the equal-coordinate landmarks have identical distances and the endpoint landmark has a different peak, so triple equality would require simultaneous flats, impossible. On marked arms the two equal-arm distances flip parity together; their parity count changes by two, which a singleton cannot cancel. If there is only one shortest arm, at least two L arms exist; choose u and coordinate s=(L-a+1)/2 on two long arms. At that central coordinate the own distance is direct; the two marked distances have the same parity and flip on every edge of the marked arms, and their shared external tent has a distinct peak from u. The same parity and repeated-entry arguments prove resolution. These statements are triple_shortest and triple_equal_long.

## Kernel-checked result

[ThetaClassify29.lean](../sims/lean/agent29/ThetaClassify29.lean) theorem multi_theta_classification proves the three alternatives using explicit witnesses and universally quantified edges. pairCondition is exactly the disjunction in item 2. canonical chooses an endpoint representation on a designated shortest arm, or an interior coordinate, thereby excluding duplicate vertices and covering all vertices. hasSingle, hasPair, hasTriple require one, two, three distinct canonical landmarks and their edge-resolution predicates. The zero-set fails because there are edges. Exact list-permutation semantics and the graph-metric least walk-cost bridge are proved in the two imported files. Consequently the theorem computes the minimum rather than merely providing upper bounds. The index type can be arbitrary; restricting to a finite type gives the finite simple graphs in the theorem. Lean 4.36.0-rc2 compiled all files, standard axioms only. See [independent review](review-agent29.md) for reproduction and exact blobs. The formal scope is the bare core, not arbitrary graph decomposition or attachments.
