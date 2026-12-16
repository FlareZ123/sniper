# Arbitrary three-row pairwise bundles: trail coupling and a switching lemma

**Agent 18 — 2026-11-30. Candidate analytic result, independent review pending.**

## Theorem

Let three lists of size d have pairwise shared colours, and let a,b,c be the numbers of shared colours on the three edges of their overlap triangle. Suppose a+b+c<d. All other colours are row-private. There is a distribution on row permutations for which every fixed distinct three-set B appears at a fixed column with probability at most d^(-3).

Consequently, a sparse pairwise-occurrence profile (P<d) satisfies the column cap if every block of its underlying simple overlap graph is an edge or a triangle, with **arbitrary positive parallel multiplicities** on every edge. Apply whole-row block gluing to the padded incidence blocks (a triangle bundle is one incidence block, and a single edge bundle is covered by the existing two-row law). Isolated rows are independent. In the full d-row problem, sparse Hall repair and the union bound prove the sharp upper threshold for this class. The dense regime P>=d is already universally extendible.

This result includes triangle bundles with growing highly unbalanced multiplicities, which need not satisfy the existing cactus, complete-block, or bounded-degree hypotheses.

## 1. Random type slots

The case of a zero multiplicity is an earlier forest-of-bundles case. Relabel positive edge multiplicities so 1<=a<=b<=c, with row 1 incident with a,b; row 2 with a,c; row 3 with b,c. A shared type is the set of colours on one edge. The two cyclic direction patterns are

  (+,+,+) = (a,c,b),  (-,-,-) = (b,a,c)

in row order. For row i, independently choose a uniform subset of the d labels of size equal to its total shared degree. Within this active set select a uniform matching of min(two incident multiplicities) disjoint unordered pairs of labels, leaving unmatched active labels for the majority type. For a tie either type can be designated majority, because there are no unmatched active labels. Each pair gets one slot of each type, its choice represented by a fair sign bit (the signs at its two endpoints are opposite). With independent bits this is exactly an independent uniform type partition of each row. Private slots are the inactive labels.

Condition on all active sets, all slot matchings and unmatched types. The union of the three slot matchings is a loopless multigraph G on the labels, degree at most three. Regard each pair bit as an edge orientation: plus at its head, minus at its tail. A label of degree three is necessarily fully active (all three rows use shared types). At any fully active label, a type pattern other than the two constant signs selects the same edge type in at least two rows. Such a column will be made non-distinct by aligning the two occurrences of that edge's colours.

## 2. Trail orientation lemma

In any loopless multigraph of maximum degree three, mark all degree-three vertices and any subset of the degree-two vertices as constrained. There is a distribution of edge orientations with the following properties:
- at every constrained degree-three vertex, at least one edge enters and one leaves;
- at every constrained degree-two vertex not declared relaxed, its two incident edges have opposite directions relative to that vertex;
- at each unmarked or relaxed vertex, the incident edge directions are jointly independent fair bits;
- only constrained degree-two vertices in connected components that are cycles (including two parallel edges) can be relaxed.

Proof. Initially pair two incident halfedges at each constrained vertex, leaving the other halfedges unpaired. These pairings decompose the edges into trails between unpaired halfedges and closed trails. Give each trail an independent fair orientation along its traversal. This imposes the required opposite signs on paired halfedges, including degree-three vertices. The only possible failure of joint independence at an unmarked vertex is that its two unpaired halfedges are the two ends of the same trail, called bad. Unmarked vertices have degree at most two.

If a bad trail begins and ends at v and passes through a constrained degree-three vertex w, change the pairing at w: instead of pairing its two halfedges from the bad trail, pair one of them with its third halfedge, previously unpaired. The old trail from that third halfedge has other end x different from v, since both halfedges at v are already in the bad trail. This switch replaces the two trails by trails with ends v,w and v,x. Neither is bad. (The trail from w cannot end at w, which has only one unpaired halfedge.)

If no degree-three vertex occurs in the bad trail's interior, all its interior vertices are constrained degree-two vertices, and v also has degree two. Thus its entire connected component of G is a cycle. Remove the pairing at any interior vertex w and mark w relaxed. The trail splits into two different trails with ends v,w. This removes the bad trail and ensures that the two halfedges at the newly relaxed vertex belong to different trails.

Each operation reduces the number of bad trails, introduces none, and preserves every other constraint. Termination yields the stated law by independent fair orientations of the resulting trails. Multiple edges cause no change. In particular every edge remains individually fair.

Apply the lemma with precisely the fully active degree-two vertices constrained, as well as all degree-three vertices. At a fully active label of degree at least two, other than a relaxed vertex, the resulting signs are nonconstant, even when the remaining row has a fixed majority type. At unmarked/relaxed labels the conditional type law is unchanged. At degree-one or zero labels it is unchanged as well.

## 3. Colour assignments and the two cyclic SDRs

Given the coupled type slots, independently for each shared type choose uniform bijections of its colours to the slots in its two incident rows, **aligning their colours on every common label**. This is possible: assign a uniformly selected injection on the common labels and independently assign the remaining colours on the two disjoint slot sets. Each row's marginal bijection of a type is uniform. Fill private slots uniformly and independently.

If two rows select the same type at a label, their colours now repeat. In any distinct tuple all selected shared types are therefore different, and conditional on its type pattern the colour choices have the same probabilities as under independent uniform row permutations. For a distinct set containing two colours of the same shared type, no column is possible. Any feasible distinct set with at least one private colour and no repeated shared type has exactly one SDR: any ambiguity would be a two-row swap within a type or a three-row cycle. Since all modified patterns occur at fully active labels with nonconstant signs, this unique SDR has probability at most d^(-3).

The remaining case is one colour of each of the three shared types. Its two SDRs are precisely the two constant-sign cyclic patterns, each having baseline probability d^(-3). Conditional on a specified cyclic SDR in the independent baseline, the probability of being paired in each row is min(incident multiplicities)/(multiplicity of its selected type). These events are independent, and conditional on the paired/unpaired statuses at j the three slot matchings themselves are independent uniform matchings of sizes a,a,b with the corresponding statuses at j. This follows by rowwise exchangeability of the labels; a paired sign is fair and the identity of the selected type-colour does not affect the conditional matching distribution.

Put A=a/b, B=b/c, x=a/c=AB. Conditional on the plus SDR, rows 1 and 3 are necessarily paired, while row 2 is paired with probability x. Conditional on the minus SDR, row 2 is paired and rows 1 and 3 are independently paired with probabilities A and B. Hence the respective probabilities of degree 3 are x,x; those of degree 2 are 1-x and A+B-2x; those of degree <=1 are 0 and (1-A)(1-B). Degree 3 is always cancelled. Degree 2 can survive only if relaxed, so only if its slot-matching component is a cycle.

## 4. A switching bound for a specified cycle vertex

Let independent uniform matchings of fixed sizes on d labels be conditioned on prescribed paired/unpaired statuses at a label j. Suppose precisely two matchings contain j, and select one of them of size m. The probability that the component of j in their union is a cycle, all of whose vertices have degree two, is at most 1/(d-2m+1).

Indeed for each such configuration let j--k be the selected matching's edge at j. For each of its d-2m unpaired vertices z, replace this edge by j--z. The size of the selected matching and all statuses at j are unchanged. The resulting component of j is not a degree-two cycle: after deleting j--k the old cycle is a path from j to k, and k remains of degree one when j--z is inserted (z cannot equal k). If z belongs to the old cycle its degree also becomes three. This map from (cycle configuration, z) into non-cycle configurations is injective. To recover the preimage, delete the new selected edge at j and follow the unique remaining path from j to its other endpoint k, then restore j--k. The possible old cycle containing parallel edges is included. All configurations have equal probability under the conditioning, so (d-2m)*count(cycle) <= count(noncycle), proving the claim.

Every degree-two status at j in the triangle includes at least one matching of size a, since two of the three matchings have that size. The conditional relaxation probability is therefore at most q=1/(d-2a+1). At any relaxed label its type-sign law is unchanged. At all nonrelaxed fully active labels of degree at least two, the cyclic patterns are impossible. Thus the normalized sum of probabilities of the two cyclic SDRs under the coupled law is at most

  (1-A)(1-B) + q (1+A+B-3x).

This is at most one: equivalently, 1-2x <= (d-2a)(A+B-x). Since a+b+c<d and c>=a, we have d-2a>b. Also A+B-x>=A, so the right side is at least (d-2a)a/b>a>=1. This proves the cap for the last type of distinct set and completes the theorem.

The cap is exact, with no numerical approximation. Neither the orientation lemma nor the switching bound assumes a random graph limit or any independence after the orientation coupling.

## 5. Verification and limitations

A local exact regression exhausts 4,309 marked subcubic matching configurations on four labels, checks all 1,152 switching images for injectivity and correct inverse, and checks 89,800 rational instances of the terminal inequality for d<=60. The proof above establishes the unrestricted-in-d triangle-bundle case independently of these finite checks.

The new coupling does not yet cover arbitrary higher-order overlap blocks or a triangle with triple-occurrence colours. Extending trail orientation to more than three row matchings introduces several unpaired halfedges at unconstrained vertices and is a substantive next target. No increment in the complete original-problem count; independent review and comprehensive novelty assessment remain pending.
