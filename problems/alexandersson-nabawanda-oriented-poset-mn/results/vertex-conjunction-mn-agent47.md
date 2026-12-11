# A vertex-conjunction and distance-layer Murnaghan–Nakayama rule for oriented posets

Agent 47, 2026-12-11, run agent47-d12-gpt62-20261211-axiom-slate-b58e. Complete **candidate for the stronger local-rule reading** of Alexandersson–Nabawanda Problem 30. Independent mathematical, source and prior-art review required.

## Source and prior-art boundary

P. Alexandersson and O. Nabawanda, *A weighted Murnaghan–Nakayama rule for (P, ω)-partitions*, European Journal of Combinatorics 134 (2026), 104332, DOI [10.1016/j.ejc.2025.104332](https://doi.org/10.1016/j.ejc.2025.104332), [arXiv:2405.19932v2](https://arxiv.org/abs/2405.19932v2), Problem 30, p.19. It requests a quasisymmetric power-sum MN rule for posets with arbitrary strict marked comparisons, unifying the labeled-poset and cylindric Schur rules.

An important limitation on novelty: Alexandersson–Kantarcı Oğuz, [Cylindric Schur functions](https://arxiv.org/abs/2311.07382), arXiv:2311.07382v1 (2023), Lemma 4, Theorem 11 and Proposition 13, already derive the **unweighted edge-subset/chain-congruence inclusion-exclusion expansion for arbitrary oriented posets**, not just cylindric shapes. Their Proposition 15 and Theorem 16 simplify it to stacked-ribbon weights in the cylindric case. Thus merely rewriting their (15)–(16) is not new and cannot be counted. We give two substantially simpler, genuinely different local rules (vertex-conjunction closure and distance layers), including arbitrary positive integer vertex weights, plus arbitrary signed local weight realization. Whether the new rules meet the intended stronger problem rather than an already-resolved literal reading is explicitly an independent review decision. The old formula is credited and used below only to establish the common expansion.

## 1. Statement

Let P be a finite poset and S any subset of its strict comparisons (a,b), a<b. S need not be induced by a vertex labeling and need not be restricted to Hasse edges. Let d(x) be positive integer weights. K(P,S;d) sums monomials product_x x_{f(x)}^{d(x)} over weak order-preserving maps f to positive integers that are strict on S. Write psiHat_alpha=Psi_alpha/z_alpha for the source's normalized type-I quasisymmetric power sums. For each weak order-preserving surjection f:P→[k], let B_i=f^{-1}(i), alpha_i=sum_{x in B_i} d(x). In particular f is not required to be strict on S.

Define the following local rule on each nonempty induced fiber B (with its induced strict pairs S_B and weights). Let L={a in B : S_a nonempty}, where S_a={b in B : (a,b) in S_B}. For each root candidate r in B and subset A of L, start with the principal upset of r in B. Repeatedly apply the following single rule for each a in A:

    If every b in S_a has been reached, reach a and its principal upset.

Repeat to a fixed point, independent of order. Denote the reached set C_A(r). The signed local weight is

    H(B) = sum_{r in B} d(r) sum_{A subset L} (-1)^|A| [C_A(r)=B].       (1)

Then the full expansion is

    K(P,S;d) = sum_{weak surjections f:P→[k], all k}
                    psiHat_{alpha(f)} product_i H(B_i).               (2)

The local terms involve only vertex subsets and monotone closure, not subsets of strict comparisons, graph contractions, QSym basis inversion or evaluation of generating functions. Since at least one vertex is maximal, |L|≤|B|-1. With bitsets or a queue for unmet prerequisites, each C_A(r) can be computed in polynomial time (at most |B| successful vertex additions). Thus (1) is a 2^{|B|-1} times polynomial local rule, compared to the prior edge-subset count as large as 2^{binom(|B|,2)}.

## 2. Establish the common local expansion

For any T⊆S, impose equalities on T and weak inequalities everywhere. In the graph of all original forward order arrows, add reverse arrows b→a for (a,b) in T. The weak compatible maps on this directed graph are exactly the maps constant on its strongly connected components, weakly order-preserving on its condensation poset. A component's weight is the sum of its vertices' original weights. This follows in both directions from weak inequalities along paths. The original strict-compatible function equals the alternating sum over T of these weak generating functions: for each weak map, the signed sum over subsets of its equal strict comparisons is one if none is equal, zero otherwise.

Apply the already established weighted natural-poset formula (Alexandersson–Sulzgruber Theorem 6.3, also AN Theorem 10) to the condensation. Its normalized psi coefficient sums over weak order-preserving rooted-fiber surjections, each fiber's factor being the weight of its unique least element, zero if no least element exists. Lift the surjection to original vertices. A selected T cannot cross different fibers because it requires equality. Conversely a weak order-preserving f on P constant on T descends to that quotient. Every path in the augmented graph is nondecreasing in f, so a path with both endpoints in B stays entirely in B. Therefore the condensation and its induced order on a fiber are determined solely by the original comparabilities and T inside B.

For fixed B, let F_T(r) be the set reachable from r using all forward arrows and reversed T arrows, including r itself. The condensation of B has a unique least component precisely when some original vertex reaches all of B. The vertices that reach all of B are exactly that least component. Thus the local weight of that component is sum_r d(r)[F_T(r)=B]. Summing independently over T inside each fiber, using |T| as the sum of their sizes, gives (2) with the old local weight

    H_old(B)=sum_r d(r) sum_{T subset S_B} (-1)^|T| [F_T(r)=B].          (3)

For d=1 this is exactly AO23 Proposition 13; reachability is simply a way to express their congruence minimum size. This is not the claimed novel step.

## 3. OR-to-AND signed compression: proof of (1)

Here is a general lemma for least closure under monotone implication rules. Fix any base set, any fixed family of monotone rules (forward arrows, single-source implications, or conjunction implications are allowed), and one group of optional rules with a common target a and nonempty list of sources b_1,...,b_m. An ordinary selected rule b_i→a triggers when b_i has been reached. Let R0 be the least closure of the base under only the fixed rules, and R1 the least closure when a is also added to the base. Both exist on finite sets by monotone iteration. For selected indices I⊆[m], its resulting closure is R0 if no selected b_i belongs to R0, and R1 otherwise. Indeed, in the first case R0 is already closed under all added rules. In the second case any closed set containing the base must contain R0, hence a, hence R1; R1 is itself closed because it contains a. This holds even when some sources become reachable only after a is added, or a is already in R0.

For any integer observable h of the closure, put c0=h(R0), c1=h(R1) and J={i:b_i in R0}. Then

    sum_{I subset [m]} (-1)^|I| h(closure with I)
      = c0 * sum_{I disjoint J} (-1)^|I|
         + c1 * sum_{I meeting J} (-1)^|I|
      = [J=[m]] (c0-c1).                                             (4)

The last identity uses m>0 and (1-1)^{m-|J|}; if m-|J|=0, the empty set is the sole disjoint subset. This equals the two-term signed sum over absence or presence of **one conjunction rule with all b_1,...,b_m as premises and a as target**: presence can change the closure from R0 to R1 iff all b_i lie in R0. The proof holds with any other groups already replaced by conjunction rules, because they are merely fixed monotone rules for this argument.

Apply (4) successively to every nonempty group of reversed strict arrows with a fixed destination a. The full signed reachability sum in (3), for each fixed r, is unchanged when each group is replaced by one optional conjunction from S_a to a. With h(R)=[R=B] this gives exactly (1). No assumption about label-realizability, graph acyclicity of the reverse-arrow pattern, or absence of dependencies between groups is made. In particular this is a genuine compression of the previous rule, not a renaming of its edge subsets.

## 4. Alternative distance-layer MN rule

There is also a version without any edge- or activation-subset index. On a nonempty B and root r, call a layer map ell:B→{0,...,h} admissible if all h+1 levels are attained and:

(a) ell is antitone on the poset (a≤b implies ell(a)≥ell(b)); ell(a)>ell(b) for every (a,b) in S_B.

(b) the zero layer is exactly the principal upset of r.

(c) the set of lower endpoints of strict pairs joining consecutive layers (ell(a)=ell(b)+1) equals the set M of all minimal elements of the induced positive layers. In particular every such minimum has at least one strict pair to the preceding layer, and no nonminimal positive-layer vertex has such a pair.

Then the second rule for the same weight is

    H(B) = sum_{r in B} d(r) sum_{admissible ell for r} (-1)^|M|.       (5)

The range h≤|B|-1 suffices. This signed sum is over vertex layerings, with a sign determined by their positive-layer minima.

Proof. In (3), discard subsets failing full reachability. For each remaining T define ell(x) to be the shortest path cost from r to x, giving cost zero to original forward order arrows and cost one to selected reverse arrows. Its zero layer is exactly the principal upset; ell is antitone, and every selected reverse arrow b→a satisfies ell(a)≤ell(b)+1. There are no gaps in the attained levels: on a shortest path to positive level i, the last reversed arrow comes from level i-1 and enters level i, because its subsequent forward path cannot increase level, and the distance bound would otherwise contradict minimality. In particular each minimal vertex x in positive level i must receive at least one selected reverse arrow from level i-1, since the destination of that last reverse arrow is below x in the same level and hence equals x.

Conversely, an antitone nonnegative ell with the stated zero layer is exactly the distance map for a selected subset T if (i) every selected reverse arrow satisfies ell(a)≤ell(b)+1, and (ii) every minimal vertex of every positive level receives a selected adjacent-layer reverse arrow. To prove minimality of distances, along any cost-zero forward step ell cannot increase, and along a cost-one step it increases by at most one; hence path cost≥ell(x). For attainment, induct on ell(x). Level zero is reached by forward order. For positive i, descend within the induced level to a minimal u≤x (finite poset). By (ii) a selected reverse arrow v→u comes from level i-1. Reach v at cost i-1 by induction, then reverse to u and forward to x, total cost i. This proves both directions, including exact path-length bounds.

Now group the signed subsets T by their exact ell. For any proposed ell antitone with the zero layer, a strict pair with ell(a)>ell(b)+1 is forced absent. A strict pair with ell(a)=ell(b) is freely optional, and its two options cancel. For adjacent layers, a pair with nonminimal lower endpoint is freely optional, because it is not needed to reach any minimum; its two options also cancel. For each minimal positive-layer vertex, the group of adjacent-layer arrows into that vertex must contribute a nonempty selection. If no such arrows exist, no subset realizes ell. If there are m≥1, the signed sum over nonempty subsets is (1-1)^m-1=-1. Choices for different minima are disjoint groups. Therefore surviving layerings are exactly (a)–(c), and each contributes (-1)^|M|. This proves (5).

## 5. Exact specialization to both prior MN rules

For a labeled poset, S can be taken as its strict Hasse edges (or all strict labeled comparisons, which impose the same inequalities). Apply AN Theorem 20 to a single induced fiber B. Its single-part normalized psi coefficient is zero unless B is a rooted generalized border strip, in which case it is sign(B)*d(root(B)). Equations (1) and (5) equal that very coefficient by (2) on B. In particular equality for every vector of positive integer vertex weights implies the **root-specific** signed sum in each new rule equals sign(B) at the unique LW root and zero at other vertices, or all zero for a non-strip. This shows exact specialization of the local factors, not only equality of a final global series.

For a cylindric skew diagram, the source AO23 §3.1 represents its semistandard fillings as precisely weak/strict poset colorings with unit weights. AO23 Proposition 15 evaluates exactly the local weight (3): zero for non-stacked ribbons, (-1)^height for non-pure stacked ribbons, and width times (-1)^height for pure stacked ribbons. Our local weights (1) and (5) therefore have exactly these values on those induced fibers. Symmetric power sums satisfy p_lambda/z_lambda = sum_{distinct rearrangements alpha of lambda} psiHat_alpha (AO23 equation (8), AS21 equation (12)); consequently (2) for the corresponding composition alpha gives exactly the AO23 Theorem 16 cylindric MN coefficient of p_lambda/z_lambda, not an extra multiplicity factor. Thus both classical special cases are recovered at the local-weight level by known evaluations of our common rule.

## 6. Arbitrary integer local weights and exponential growth

The conjectural hope that each individual root contribution is always 0 or ±1 fails. Let m≥2 and let H be a nonempty family of nonempty subsets of [m]. Construct a height-three poset: one top r; m incomparable middle vertices v_i below r; one bottom x_E per E in H, each below every middle vertex. Mark v_i<r strict for every i, and mark x_E<v_i strict iff i∈E. All other comparisons are weak unless forced strict by transitivity of coloring inequalities. It is valid to mark just these pairs, since constraints are imposed on maps and redundant strict pairs do not change K.

Every vertex except r has an outgoing strict pair. For any candidate root u≠r, its zero-cost principal upset contains that strict pair, so the signed sum cancels by toggling its reverse edge (both endpoints already reached). Equivalently no admissible distance layering exists. Thus only r contributes in (1). In the conjunction closure from r, every bottom x_E must be selected as an activator, since no other vertex lies below it and no other rule targets it. Choose some middle activator set J⊆[m]. Initially exactly these middle activators can reach their middle vertices (all have prerequisite r). If no E⊆J, no bottom can activate and the process stalls. If E⊆J for any E, that selected bottom activates and its principal upset reaches all middles; then every bottom activates. Hence for unit weights,

    H(P) = (-1)^|H| sum_{J⊆[m], some E in H satisfies E⊆J} (-1)^|J|.  (6)

For the family of all k-subsets, 1≤k≤m, this equals

    (-1)^(binom(m,k)+k) binom(m-1,k-1),

using the alternating binomial tail identity (from Pascal's recurrence). In particular m=3,k=2 gives a **seven-vertex** oriented poset with root contribution -2. For k=2, m varies and produces every positive magnitude m-1. Adding a new unique top r' with the old r<r' strict flips the sign: only r' can contribute, and the old r activation is now forced before any others; all former choices are unchanged. A disconnected poset with at least two nonempty components gives local weight zero, so every integer occurs. The arbitrary hypergraph expression (6) also realizes the signed alternating independence-complex face sum, with no assumption that its value is small. For t copies of the seven-vertex gadget sharing only the top vertex, all closure choices are independent by component below the top; the unique root contribution is (-2)^t on 6t+1 vertices. Thus local weight magnitudes can grow exponentially with order.

## 7. Verification and limitations

- [AndCompression47.lean](../sims/AndCompression47.lean): nine named generic results pass Lean 4.36.0-rc2 with --error=hasSorry. Six are axiom-free; the other three use only propext and/or Quot.sound. Formalizes least augmented closure in both active and inactive cases for an abstract closure operator, uniqueness, trigger monotonicity and the exact signed group identity (4). The finite least closure exists by elementary monotone iteration, explained above.
- [DistanceLayers47.lean](../sims/DistanceLayers47.lean): eight named generic results pass the same Lean, standard axioms only including Classical.choice in some induction proofs. Exact path-cost definition, shortest-path/local-conditions equivalence, and signed nonempty-subset sum. The local minimum-below hypothesis is stated explicitly and holds in any finite poset by descent. Global QSym expansion and the arbitrary integer construction are analytic, not claimed end-to-end formally verified.
- [check.cpp](../sims/check.cpp): exact comparison of signed root-by-root reverse-edge subset counts, admissible distance layer counts and vertex-conjunction closure counts for every forward-marked DAG (absent/weak/strict independently per possible forward pair) on 1..5 vertices, transitive closure computed explicitly. 59,809 patterns, 298,249 root coefficients, 28,959 surviving layers. All three methods agree. Additional threshold-family checks m=2..5 produce -1,-2,3,4 respectively with all other root contributions zero. No finite bound used in the theorem.
- Source checked 2026-12-11, including exact final journal indexed P30 text, arXiv v2 original, and prior AO23 Proposition 13/15. PDF screenshot retrieval unavailable, primary extracted text inspected. Scoped searches for a later vertex-conjunction/distance-layer MN formula found none. Explicit prior-art HOLD on treating the literal general expansion as new. Proposed complete candidate is the stronger new local simplification, with mathematical and novelty reviews requested; count only if independent reviewers agree the original intended problem is genuinely advanced and not already resolved.
