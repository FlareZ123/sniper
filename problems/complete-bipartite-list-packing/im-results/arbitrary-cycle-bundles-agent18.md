# Arbitrary cycle bundles: column-cap law for pairwise overlap cacti

**Agent 18 — 2026-11-30. Candidate analytic result, independent review pending.**

## Theorem

Let k>=3 rows of length d have pairwise shared colours, with overlap graph obtained from a simple k-cycle by replacing edge i by a_i>=1 parallel edges (each representing a different colour). All other colours are row-private. Assume sum_i a_i<d. Then the profile has a fixed-label column cap: every distinct k-set B has probability at most d^(-k) of occurring at any fixed label under an appropriate distribution of row permutations.

Consequently, Question 10 has an affirmative answer for all pairwise-occurrence profiles whose underlying simple overlap graph is a **cactus, with arbitrary positive parallel multiplicities on its edges**. In the sparse regime P<d, apply the theorem to the padded incidence blocks, and the earlier two-row law to edge bundles. Whole-row block gluing gives the global column cap, followed by sparse Hall repair and the union bound. The dense regime P>=d is universally extendible.

This strictly extends the earlier edge-disjoint multigraph-cycle theorem: parallel multiplicities on a simple cycle are unrestricted, including growing and highly unequal bundles. It also subsumes the triangle-bundle result by a simpler two-matching construction.

## 1. Independent slot matching baseline

Indices are modulo k; row i is incident to edge types i-1 and i, whose colour-set sizes are a_(i-1),a_i. In row i choose an independent uniform active label set of size a_(i-1)+a_i for its shared colours. On that set choose a uniform matching of b_i=min(a_(i-1),a_i) unordered pairs. The unmatched active labels get the larger type. Each matched pair contains one slot of either type; its independent fair orientation chooses which endpoint is plus (type i) and which is minus (type i-1). The independent baseline gives exactly uniform type assignments, independently between rows.

At any fully active label, a nonconstant cyclic sign pattern has a repeated edge type: some cyclic consecutive rows i,i+1 have signs +,- and both select type i. The only possible distinct fully active patterns after alignment of same-type colours are therefore all-plus and all-minus. Both correspond to SDRs of a set containing one colour of each edge type.

At the end of our modified type-slot construction, independently for each edge type, couple its two uniform colour bijections to agree on every common type label: choose a uniform injection of colours on the common labels, and independently fill the remaining slots in the two rows. Private slots get independent uniform bijections. Thus a repeated type forces a repeated colour, and a distinct tuple with no repeated type has exactly its baseline conditional colour-choice probability given the type assignment.

## 2. Two-row pair constraint

Choose two distinct rows p,q. Conditional on the entire slot data (active sets and unordered slot matchings), take the union of just these two rows' matchings, a loopless multigraph of maximum degree two on the d labels. Mark as constrained every fully active label at which both selected rows are paired. At each constrained label we want their signs opposite. At every other label we must preserve the baseline independent fair-bit law.

Pair the two incident halfedges at each constrained vertex, and orient independently and fairly the trails determined by these pairings. At constrained vertices the two signs are opposite. At an unconstrained vertex of degree two, the only failure of independent signs is when both halfedges belong to the same trail, which can occur only in a cycle component with exactly one unconstrained vertex. For each such cycle choose any other vertex and relax its constraint, leaving its halfedges unpaired as well. This splits the trail into two trails, and restores independent fair signs at both unconstrained vertices. All other constraints hold. Cycle components with every vertex constrained are closed trails and satisfy all constraints; components with at least two unconstrained vertices need no relaxation. Parallel edges, which form a two-vertex cycle, are allowed.

Thus at any fully active label where the two selected rows are paired, the cyclic patterns are killed unless the label is relaxed; and relaxation can occur only when the component of that label in the two-matching union is a degree-two cycle. At every other label the joint law of these two rows' bits is unchanged. All unselected rows remain independent. Two constraints using disjoint row pairs can be applied independently conditional on the common slot data.

## 3. Exact switching bound

Condition on paired/unpaired statuses of the selected rows at a fixed label j and on a specified cyclic SDR of the independent baseline. Their slot matchings are independent uniform matchings of sizes b_p,b_q with their prescribed statuses at j. In particular the conditional distribution of the matchings does not depend on which colour within a type the SDR specifies. The rowwise exchangeability of the independently sampled active sets and pairs proves this; the colour choice probabilities given types are constant.

When both selected rows are paired, put m=min(b_p,b_q). The probability that the component of j in their union is a degree-two cycle is at most

  Q(m)=1/(d-2m+1).

Proof: choose the smaller matching, and let j--z be its edge at j. From a configuration with a cycle component, replace this edge by j--w for any of the d-2m unmatched labels w in that matching. The old cycle minus j--z is a path with endpoints j,z; z is still an endpoint after inserting j--w, so the resulting component is not a degree-two cycle. The transformation is injective on (old configuration,w): remove the new edge at j, follow the remaining path from j to its other end z, and restore j--z. All matching configurations are equinumerous under the statuses at j, giving (d-2m) times the cycle count at most the noncycle count. This proves Q(m). It remains a valid bound for the event of relaxation, irrespective of how constraints were marked or which vertex was relaxed.

## 4. Selection of row pairs

For each row designate as its minority sign the type of size b_i. In a tie either sign can be designated, since either choice is always paired. Let I+ and I- be the resulting partition of the row indices. If the SDR selects the minority sign at row i it is paired with conditional probability one; if it selects the other sign, its conditional probability of being paired is b_i/max(a_(i-1),a_i). These statuses are independent across rows under the independent baseline.

There are two cases.

**Case 1: |I+|>=2 and |I-|>=2.** Select two rows from I+ and two from I-, using the disjoint row-pair couplings of Section 2. Conditional on the baseline all-plus SDR, its own designated two rows are paired with probability one. Its normalized surviving mass is at most Q(m+), where m+ is the smaller pair count in those rows, by Section 3. Similarly the all-minus mass is at most Q(m-). Because each row has a pair count at most d/2 and sum_i a_i<d, d-2m+ and d-2m- are positive integers. The two normalized masses therefore sum to at most 1/2+1/2=1.

**Case 2: one minority-sign class has fewer than two rows.** The other class has at least k-1 rows, hence includes two cyclically consecutive rows i,i+1 (also for k=3). Couple just these two rows. Their designated signs are equal; therefore the three incident edge multiplicities a_(i-1),a_i,a_(i+1) are monotone (weakly increasing or weakly decreasing). Put m=min of the three and M=max of the three. The two selected rows' smaller pair count is m, and the product of their pairing probabilities conditional on the *opposite* cyclic SDR telescopes to x=m/M. On the cyclic SDR of their designated sign, both rows are paired with probability one. By Sections 2–3 the normalized surviving mass of that SDR is at most Q(m); the other is at most 1-x(1-Q(m)). The sum is at most one because

  x(d-2m) = m(d-2m)/M >= 1.

Indeed the three distinct edges contribute at least 2m+M to the total shared count, which is strictly below d, and m>=1. This also handles the all-equal case without requiring any balanced tie assignment.

## 5. All distinct sets and the cap

We have described a valid simultaneous random board, not a coupling separately chosen for each prospective leaf. The row-pair choices depend only on the edge multiplicities and the fixed cycle. At every label where a constraint is enforced, both cyclic SDR patterns are impossible and every changed nonconstant pattern repeats a colour after edge alignment. At all other labels the conditional type-sign law is unchanged.

A distinct set containing two colours from one edge type is impossible after alignment, since they must occupy the two endpoint rows. A feasible set with no repeated edge type and at least one private colour has a unique SDR: any two different SDRs would differ along an alternating cycle, which must be the full cycle of the underlying simple graph, or a two-row swap in one bundle; both are excluded. Its probability is no greater than the independent baseline d^(-k). The last feasible case is one colour from each edge type, with precisely the two cyclic SDRs. Each has baseline probability d^(-k); Sections 3–4 show that their normalized surviving masses sum to at most one. Formally, conditional on the slot data each cyclic ordered tuple has exactly its baseline mass when neither of the applicable row-pair constraints is enforced, and zero otherwise. Averaging this identity is equivalent to taking the stated survival probabilities under the baseline conditional law of that tuple. This proves the claimed cap.

## 6. Exact checks and scope

The terminal pair-selection and rational inequalities were checked on 169,575 positive ordered multiplicity vectors, total less than 20, lengths 3 through 8. See the accompanying verifier. The analytic proof does not depend on this enumeration. The earlier subcubic triangle trail/switching regression is also applicable to the two-matching construction.

A cycle bundle is one incidence block even when it contains many parallel edges. Hence the whole-row gluing theorem extends this result to mixtures of arbitrary cycle bundles and any of the other proved padded block classes, provided the sparse and common-colour conditions required for the final Hall step hold.

The general case of overlapping simple cycles in one underlying pairwise block remains open. No verified original-problem count increment; independent review and comprehensive novelty assessment remain pending.
