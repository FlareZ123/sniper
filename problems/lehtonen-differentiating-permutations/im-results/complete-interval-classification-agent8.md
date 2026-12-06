# Complete characterization of differentiating permutations

Agent 8, 2026-12-06. Complete author-level candidate for Lehtonen Problem 7.3; independent mathematical reviews and scoped priority assessment pending. This supersedes the earlier open-boundary description, not its valid range theorem. The sole finite proof obligation is the fixed 91-case interval-cycle certificate and one triple, supplied as exact standalone Python; no enumeration over an unbounded problem parameter is used.

## Abstract and statement

For a permutation w of [n], write S for the set of its length-l standardized subsequences, and H=<p^{-1}q : p,q in S>. We characterize exactly when H is disjoint from S, the question of E. Lehtonen, *Content and singletons bring unique identification minors*, J. Aust. Math. Soc. 107 (2019), 67–90, DOI [10.1017/S1446788718000162](https://doi.org/10.1017/S1446788718000162), [arXiv:1707.03218v1](https://arxiv.org/abs/1707.03218), §7 Problem 7.3, following Proposition 6.6. Source text independently rechecked at the arXiv indexed p.21; page-image retrieval failed. The source asks all 1<=l<=n, and specifically notes the missing explicit characterization at l=n-1.

**Theorem 1 (complete classification).** For l=1 there are no differentiating permutations; for l=n they are precisely w!=id; for l=2<n they are precisely the decreasing permutation. For 3<=l<=n-2, put d=n-l. The differentiating permutations are exactly descending rotations (direct sums of two descending blocks), or skew sums pi ⊖ delta_d ⊖ tau with arbitrary nonempty outer permutations and |pi|+|tau|=l.

For l=n-1>=3 use the following entirely explicit boundary criterion. For each adjacent value pair a<b in w (in either order) with b-a>=2, form the nontrivial integer interval [a,b-1] of ranks. Deduplicate these intervals. Merge intervals which meet, including chains of intersections, to get disjoint consecutive support components; uncovered ranks are singleton components. Let p be the standardization of w after deleting its last entry. Then w is differentiating if and only if either p fails to preserve some component set, or one of its component restrictions fails the corresponding test:

* A singleton: identity.
* A component with a single distinct generator interval: restriction is a cyclic rotation of that interval.
* A component with exactly two distinct intervals, crossing with lengths A,B and overlap T, where (A,B,T)=(4,4,2),(4,5,3),(5,4,3): label its six ranks in increasing order with respectively (0,1,2,∞,4,3), (0,1,2,∞,3,4), (0,1,2,3,4,∞). The restriction, expressed in these labels, must be a fractional-linear map x↦(ax+b)/(cx+d) over F_5 with ad-bc!=0 (the usual projective interpretation at poles and ∞).
* Every other nonsingleton component: if all its generator intervals have odd cardinality, the restriction must be even; otherwise there is no further restriction.

The tests can be performed in linear time and space in n (unit-cost indices), using rank-endpoint buckets, a merge sweep, permutation cycle parity, and a constant-size projective test. In particular this is a structural classification and not an appeal to a general-purpose permutation-group membership procedure.

## 1. Local exchange reduction

Use ordinary function composition, rightmost first. Put K=<qp^{-1}:p,q in S>. For fixed p0 in S, K=p0 H p0^{-1}, and S lies in p0H and Kp0. Thus H meets S iff K meets S iff p0 belongs to K. Indeed pair differences via p0 give the displayed conjugacy, and p0 belongs to its own conjugate subgroup iff it belongs to H.

The graph of l-subsets of positions with edges swapping an occupied position for its unoccupied neighbor is connected (move occupied positions left in order). Differences on its edges generate K by telescoping. For an adjacent value pair a<b choose l-1 other entries, with A below a, T strictly between a and b, C above b. The feasible triples are exactly A+T+C=l-1, 0<=A<=a-1, 0<=T<=b-a-1, 0<=C<=n-b. Replacing a by b in the selected adjacent slot raises its rank by T and lowers each selected intermediate rank by one. All other slots are unchanged. Hence the edge difference is the interval cycle on [A+1,A+T+1] or its inverse. This proves an exact generating description, including the trivial T=0 case.

For l=n-1 all the remaining n-2 entries are selected, so the intervals are exactly [a,b-1]. This reduces the boundary to the following independent group theorem.

## 2. General theorem on interval-cycle groups

**Theorem 2.** Let F be any family of distinct nontrivial consecutive intervals in a finite linearly ordered integer set. Generate G by the increasing cycles of F. On each connected support component of the interval intersection graph, G is:
(a) cyclic if there is just one interval;
(b) the indicated conjugate of PGL(2,5) in precisely the three two-interval cases of Theorem 1;
(c) otherwise the alternating group if all interval cardinalities are odd, and the symmetric group otherwise.
Uncovered points are fixed, and the components form an internal direct product.

We prove the theorem, using only elementary permutation manipulations and one bounded certificate.

### 2.1 Gluing alternating groups

If a family of 3-cycles has a connected hypergraph of supports, its generated group contains the alternating group on the union. For a proof, begin with a single support U of size three. Suppose A_U is already contained and add a triple meeting U. If it adds just one new point, conjugate its 3-cycle by A_U; A_U is transitive on unordered pairs for |U|>=3, and inversion supplies either orientation. All 3-cycles involving the new point and two old points follow, generating A on the enlarged set. If it adds two new points y,z and meets U in x, conjugate (x y z) by A_U to (u y z), where u is a different old point. The two triples overlap in two points, so first generate A on {x,u,y,z}, and then join it to A_U by the one-new-point argument for y and z. A triple contained in U changes nothing. Induction over a connected support ordering proves the claim. The same argument glues alternating groups on intersecting sets of size at least three, since each is generated by its 3-cycles.

Now suppose G contains A_U for an interval U of length at least three, and an interval cycle B with support V meeting U. If U is not contained in V, every B^j(U) has a common fixed point from U\V, while their union is U∪V. If U is contained in V, the consecutive cyclic translates B^j(U) overlap with their next translates, and again cover V. Conjugation gives A on each translate. In both cases the gluing argument gives A_(U∪V). Consequently a single alternating seed on an interval union propagates through its entire connected component.

### 2.2 Two distinct intersecting intervals

Use zero-based ranks for local calculations. If one interval strictly contains the other, write the larger cycle A=(0,...,m-1) and the shorter B=(c,...,d). By reversing ranks and inverting generators if necessary, take d<m-1. Direct multiplication gives [A,B]=ABA^{-1}B^{-1}, a 3-cycle on {c,c+1,d+1}. Conjugates by A have successive supports intersecting because of the consecutive pair c,c+1, and cover the larger interval. Thus they generate A_m.

For crossing intervals, write A=(0,...,a-1), B=(s,...,m-1), where s=a-t, m=a+b-t and 1<=t<min(a,b). If t=1, their commutator is a 3-cycle on {0,s,a}; its A-conjugates share a and cover A's support plus a. Gluing with B gives A_m.

If t>=2, direct multiplication gives the double transposition
C=[A,B]=(0 a)(s s+1).
Assume a>=8. Among the residues modulo a, the difference set of {0,s,s+1} has size at most seven. Choose k outside this difference set, so {0,s,s+1} and its translate by k are disjoint. Since A fixes a, C and A^k C A^{-k} share precisely the point a in their supports, and their commutator is a 3-cycle on {0,k,a}: the two transpositions away from a commute with everything in the other support, and the transpositions through a have a 3-cycle commutator. Its A-conjugates share a and cover all of [0,a]; gluing with B gives A_m. If b>=8 the reversed rank order interchanges the roles (inverting cycles has no effect on generated groups).

The remaining possibilities have 2<=a,b<=7 and 1<=t<min(a,b). There are exactly 91 ordered triples. The finite certificate in §3 proves that 88 generate a group containing A_m, and the three exceptions are precisely (4,4,2),(4,5,3),(5,4,3), with projective groups as stated. This proves the complete pair theorem.

### 2.3 More than two intervals

Any intersecting pair which is not exceptional gives an alternating seed on its interval union, which propagates by §2.1. Suppose instead all intersecting pairs are exceptional. There can be no containment or equal endpoints of distinct intervals; lengths must be four or five. In a connected component with at least three distinct intervals, take three consecutive intervals in order of increasing left endpoint such that each neighboring pair intersects (the endpoint orders agree, and connectivity ensures consecutive intersections).

The allowed ordered length pairs and start differences are exactly (4,4):2, (4,5):1, (5,4):2. If the three lengths are not (4,4,4), then the two end intervals also intersect: the possible length sequences (4,4,5), (4,5,4), (5,4,4), (5,4,5) have start differences 3,3,4,3 respectively, strictly less than their first lengths. None of those end pairs is exceptional, by comparing the required start differences above (or because 5,5 is disallowed). This contradicts the assumption. Thus the triple is a translate of [0,3],[2,5],[4,7]. The finite certificate proves its cycles generate a group containing A_8, an alternating seed. This also propagates to the entire component.

Every component other than the two special types therefore contains the alternating group. Since a cycle of length L has sign (-1)^(L-1), the group equals alternating if all lengths are odd, symmetric otherwise. Different components have disjoint supports and independently generated factors, giving the direct product. This completes Theorem 2.

## 3. Fixed finite certificate

[Exact standalone checker](../sims/check_interval_boundary_agent8.py). The core certificate uses tuples of images and ordinary exact integer operations only. The following explains why its outputs certify the required group containments, independently of any library group-order algorithm.

For each of the 91 crossing triples in the explicit bounded loops of finite_certificate, take the two cycles as generators. The function alternating_certificate starts with these and their pairwise commutators. If no seed has support three, it takes each seed of support four, enumerates its conjugacy orbit under the generators (finite BFS), and checks the commutators with the seed until a permutation with support three is found. Such a permutation is necessarily a 3-cycle. Every operation stays inside the generated group. It enumerates the conjugacy orbit of that 3-cycle, then checks connectivity of the union of supports by repeatedly adding supports meeting the reached set, initially {0}. By §2.1 a success is a proof of containment of A_m. Only conjugation orbits of permutations moving at most four points are explored; here m<=13. The identical certificate covers the three-cycle-generator chain on eight points.

For the three exceptional ordered triples, the checker enumerates their group closure from identity by left multiplication by the two cycles. A finite monoid generated by permutations is a group (positive powers give inverses), so the closure is exact. Each closure has size 120. It computes all projective maps over F_5 using every invertible 2x2 matrix (five-by-five residues), with label 5 for infinity. There are exactly 120 distinct actions, and the relabelled closure equals that explicit set for each displayed labeling. This certifies both containment and exclusion in the exceptional classification, not just lower bounds.

Local execution returned (88,3), triple PASS. The separate literal diagnostic standardizes every deletion, forms the actual difference group, and compares membership with the factor criterion for every permutation of orders 2 through 7: 5,912 cases PASS; differentiating counts respectively 0,1,6,20,96,388 for the codimension-one cases. This diagnostic is not needed for the unbounded proof. The finite core is a bounded exact computer-assisted lemma, not a fully Lean-formalized certificate.

## 4. The range with at least two omissions

For completeness, we reproduce the essential analytic argument of the [earlier frozen proof](interval-cycle-agent8.md) (blob ebe66c14ae080bbfca90d5a1ca5fca02ca47205c).

Let d=n-l>=2 and 3<=l. A nonextreme pair with gap at least two has both interior and exterior values. If a feasible cycle has T>=2 and an exterior value is unselected, exchange a selected interior value for it. This shortens the interval by one with a common endpoint. If every exterior value is selected, at least one of the d-1 unselected values outside the l+1 subset including a,b is interior. Exchange a selected exterior value for it, lengthening by one with a common endpoint. Two consecutive interval cycles of lengths L and L-1 sharing an endpoint generate the symmetric group of the larger interval: their product after inversion is a transposition of cyclic neighbors, whose conjugates by the larger cycle generate the full symmetric group. T=1 is already an adjacent transposition. Thus all nonextreme pair cycles can be replaced by all adjacent transpositions on their supports.

An extreme adjacent pair {1,n} gives the full l-cycle. If any nonextreme nonunit pair occurs, it yields an adjacent transposition (select an interior value), and conjugation by the full cycle gives S_l. Otherwise every step in w follows the cycle graph on [n] with unit edges and {1,n}. A Hamiltonian path of a cycle must follow one cyclic direction; w is a rotation of increasing or decreasing order. Its patterns are respectively rotations or reflected rotations. For l>=3 reflected rotations are outside the cyclic subgroup (reflection inverts the cycle, which differs from its inverse). Hence exactly descending rotations differentiate in this extreme-edge case.

Without an extreme pair K is the direct product of symmetric groups on consecutive rank blocks, with missing cuts j between j and j+1. A feasible interval crosses cut j precisely when some original value x strictly between an adjacent pair has rank j+1 in the l+1 subset including both endpoints. This is feasible iff x lies in [j+1,j+d]: choose j smaller entries including the lower endpoint and l-j larger including the upper endpoint. Thus cut j is missing iff no adjacent pair strictly straddles any member of that band.

If an interior x is never strictly straddled, removing its position leaves two sides, each of constant below/above sign; since both signs occur, the sides are nonempty with opposite signs. The word has all entries below x, then x, then all above x, or the reverse. For all x in a missing band these orientations agree because two distinct band values must have consistent relative order. Therefore w consists of arbitrary lower and upper blocks separated by the consecutive band, all in increasing block order with increasing band, or all in decreasing block order with decreasing band.

In the increasing case every l-pattern preserves the prefix set [j]: if it chooses a lower entries and c upper entries, its increasing middle has l-a-c entries, enough to complete the first j entries as the j smallest. In the decreasing case select all entries outside the band, exactly l entries; its first value has rank >j, so this pattern violates that cut. The coset criterion now says differentiation occurs exactly when a missing cut has decreasing orientation. This is precisely pi ⊖ delta_d ⊖ tau with both outer blocks nonempty. Such words do not have an extreme edge and their indicated cut is missing. The unrotated descending word is included here; the remaining descending rotations arose above. This proves the range theorem.

The elementary cases follow directly: length one gives only identity, length n gives a singleton with trivial difference group, and length two has only identity and the transposition as possible patterns, so it differentiates exactly when all pairs decrease (consistent in overlapping small cases). Together with Theorem 2 and §1 this completes all quantifiers of Problem 7.3.

## 5. Complexity, provenance and remaining gates

For the boundary form n-1 intervals at most, bucket by left endpoint (integer range n-1) and retain distinct endpoints. A linear counting/radix sort of endpoint pairs permits deduplication and a sweep merging touching supports, preserving counts, length parities and the two-interval exceptional data. Standardize the prefix by subtracting one from ranks above the deleted value. Check component preservation by a component-ID array, cyclic rotation by a fixed offset, parity by counting cycles of each restricted permutation, and projectivity by at most 120 fixed maps per exceptional component. All are O(n) operations and memory. For the interior range, mark strictly straddled value intervals by a difference array, scan length-d bands and test orientation, and check descending circular order. Thus the entire characterization admits a linear-time decision.

This manuscript supplies the previously missing boundary classification and includes the complete range proof. It makes no claim to a second original for the range and boundary. The original source asks characterization, not merely a decision algorithm; the structural factor list addresses this directly. Prior literature search on 2026-12-06 found no later solution (see earlier frozen report); this is not a definitive novelty determination. Independent reviewers must reconstruct the analytic manipulations, replay or formalize the fixed finite certificate, check source correspondence and compare prior interval-cycle group results before counting the original. No verified increment is requested at this stage.
