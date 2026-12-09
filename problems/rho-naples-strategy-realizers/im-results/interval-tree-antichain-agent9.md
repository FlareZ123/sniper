# Minimal successful strategies via last-hole interval trees

Agent 9, 2026-12-07. Complete mathematical candidate for the general minimal-antichain question in §5 (repeated in §8) of Ferrari–Verciani, *A new generalization of parking functions: ρ-Naples parking functions*, [arXiv:2610.20267v1](https://arxiv.org/abs/2610.20267). Not yet independently accepted or counted. The source and scope qualifications are in [source-and-priority](../resources/source-and-priority-agent9.md). This result is an explicit recursive structural description of the entire antichain, with no scan of all n! strategies or global Pareto comparisons. It also gives a polynomial-size monotone circuit.

## 1. Model and normalization

Use the source's one-based convention. Fix a preference word a=(a_1,...,a_n) in [n]^n and a strategy r=(r_1,...,r_n) in Δ_n=product_i {0,...,i-1}. Cars enter in index order. A car first tries a_i, then the decreasing spots down to max(1,a_i-r_i); if those spots are all occupied it takes the first free spot strictly to the right of a_i, or fails if none exists. Let F_a be the set of strategies that park every car. Order strategies coordinatewise.

The following statements apply also to a consecutive interval of spots I=[l,h], with exactly |I| cars whose preferences lie in I, entering in their inherited order. A local strategy may have any nonnegative budgets; every canonical budget is at most the number of earlier local cars. For the full street this ensures the literal Δ_n bound.

**Path characterization.** A permutation p of the spots is obtainable by a strategy if and only if for each car i, all spots between a_i and p_i, including a_i and excluding p_i, occur among p_1,...,p_{i-1} (use local arrival order when restricting to an interval). Its unique canonical strategy is c_i=(a_i-p_i)_+=max(a_i-p_i,0). Necessity follows from the actual search order, both when the car goes backward and when it goes forward. For sufficiency, if p_i<a_i then the canonical backward budget reaches p_i exactly and all intervening spots are occupied. If p_i>=a_i then budget zero finds p_i by forward search. Induction on i proves the prescribed outcome. The backward displacement is at most i-1, since that many distinct intermediate spots must already be occupied. Every actual successful strategy r has c<=r, and running c preserves the entire outcome, not only success. Distinct outcomes cannot give the same canonical strategy because the actual search procedure is deterministic. Thus every minimal strategy is canonical, and conversely minimality among successful canonical strategies suffices for minimality among all successful strategies.

## 2. Stronger monotonicity and the final hole

Write C_S(k)=|S∩[l,k)| for occupied set S and half-open prefix boundary k. Suppose r<=s and the r-process has parked all cars through step i. The s-process also parks all these cars, and after each such step its occupancy T satisfies C_S(k)<=C_T(k) for every prefix boundary. We prove this strengthened version of source Proposition 4.1 (which states the up-set property).

Initially the two sets are empty. Suppose the invariant holds for equal-size occupied sets S,T immediately before a car with preference a and budgets r<=s. Let x be the r-process choice. Set b=max(l,a-s). If the s-process fails, T contains the entire interval [b,h]. But x>=b is free in S, so C_S(h+1)<C_S(b)+(h+1-b)<=C_T(b)+(h+1-b)=C_T(h+1), contradicting equal sizes. Hence its choice y exists.

The only way prefix dominance could fail after adding x to S and y to T is a boundary k with x<k<=y and C_S(k)=C_T(k). If y<=a, then x<a is a backward choice and every spot in [k,a] is occupied in S. Dominance at a+1 and equality at k imply all of [k,a] is occupied in T as well, contradicting y being free. Therefore y>a is a forward choice. This means all spots of [b,y) are occupied in T, in particular [b,k). But x belongs to [b,k) and is free in S. Dominance at b now gives C_S(k)<C_T(k), another contradiction. This proves induction.

If the process has m-1 successful cars in an interval of m spots, let p(r) denote the sole remaining hole. The prefix dominance implies p(r)<=p(s) for r<=s when both prefixes succeed: were p(r)>p(s), the prefix ending just before p(r) would be full for r and have a hole for s. The last car must take that hole in every successful strategy. This final-hole ordering is the key to eliminating unnecessary comparisons in the antichain recursion.

## 3. A static interval tree

For every nonempty interval I=[l,h] let m=|I| and A_I be the first m indices i with a_i in I (in original arrival order). If fewer than m such indices exist, mark the interval impossible. Otherwise let j=max A_I. Define the admissible pivots P_I as the spots p in I satisfying:

* no i in A_I excluding j has a_i=p;
* exactly p-l indices i in A_I excluding j have a_i<p (and hence exactly h-p have a_i>p).

An empty interval has its single empty tree. An impossible interval has no tree. For every other I, a tree consists of one admissible root (j,p), a tree for [l,p-1], and a tree for [p+1,h]. Each tree assigns each car in A_I to one spot in I and represents the canonical vector with coordinates c_i=(a_i-p_i)_+ on A_I. All these definitions use only the original preference word, not any strategy.

**Theorem 1 (exact tree bijection).** Trees of I are in bijection with the successful canonical outcomes of the isolated subproblem (cars A_I, spots I). In particular trees of [1,n] are in bijection with the successful canonical strategies of a.

Proof: In any successful isolated outcome let p be the last occupied spot, taken by j. For every earlier car its path cannot contain p, because p remains free until j. Thus its preference and final spot must both lie strictly on the same side of p (in particular its preference is not p). All p-l left spots and h-p right spots must be used. This is precisely admissibility. Among the earlier cars, those with preferences left of p are exactly A_[l,p-1]: they occur before j, and since A_I consists of the first m indices whose preferences lie in I, no omitted earlier index with preference in the left interval exists. The count equals the length of the left interval. The same applies on the right. Restricting the occupied-path condition to each side gives valid child outcomes. Induct on m.

Conversely, an admissible pivot and child trees give permutations on two disjoint intervals with their exact car sets. Interleave them in original arrival order. Every child's occupied path stays within its own interval and is already occupied there at the required time. Before j, all spots except p are occupied, so j's path condition holds too. The normalization lemma makes this merged outcome successful under its canonical strategy. The decomposition is unique because the last spot and each restricted outcome are unique. □

This argument does not assert that a larger-than-canonical budget keeps a car inside its child interval; only the canonical path condition is used to assemble a tree. Success with larger budgets follows separately from monotonicity.

## 4. Polynomial-size monotone circuit

Let Φ_I(r) be true iff some canonical tree vector of I is <=r on A_I, for any nonnegative full coordinate vector r. Set Φ_empty=true and Φ_impossible=false. Theorem 1 gives the exact recurrence

    Φ_[l,h](r) = OR over p∈P_I of
       ([r_j >= max(a_j-p,0)] AND Φ_[l,p-1](r) AND Φ_[p+1,h](r)).

Each term joins disjoint car-coordinate sets, because the two child A-sets and {j} partition A_I for any admissible pivot. The whole formula is a monotone circuit with O(n²) interval gates and O(n³) terms. Scan the n preferences to compute A_I and its frequency histogram for each interval; prefix counts of that histogram test all pivots in O(n) per interval. Thus construction takes O(n³) elementary operations. Evaluation bottom-up takes O(n³) time and O(n²) Boolean storage with pivot lists supplied (O(n³) pivot/circuit storage). By the canonical normalization and monotonicity lemmas, Φ_[1,n](r) holds iff r∈F_a. The same holds for each isolated subproblem. This exact representation is shared across all n! possible strategies; it is not just the ordinary simulation for one strategy.

## 5. Main result: explicit minimal-antichain recursion

Define M_I recursively, as a family of canonical trees/vectors. Empty interval contributes the single empty vector, impossible interval none. For each p∈P_I, form every concatenation c of one member of M_[l,p-1], the root budget c_j=(a_j-p)_+, and one member of M_[p+1,h] (with original coordinate labels). Then:

* If p<=a_j, retain c.
* If p>a_j, retain c **if and only if** for every q∈P_I with a_j<=q<p, at least one of Φ_[l,q-1](c), Φ_[q+1,h](c) is false.

In this evaluation the two q-child sets are subsets of A_I; coordinates outside A_I may be set to zero arbitrarily. The circuit uses only the relevant coordinates. The root budget for q is zero.

**Theorem 2.** M_I consists of exactly all the componentwise minimal successful strategies of the isolated subproblem. Each is generated once. Hence M_[1,n]=min F_a, the desired antichain, with explicit recursive combinatorial rules.

Proof by induction on |I|. Every minimal successful vector is canonical. Decompose its tree at its unique root p. If one child is not minimal in its isolated subproblem, replace it by a minimal successful canonical vector below it (finite set of canonical vectors); leave the other child and root unchanged. The tree composition yields a strictly smaller successful vector, a contradiction. Thus all minimal vectors occur in the candidate concatenations.

For the converse, consider a concatenation c at p from two minimal child vectors. If a distinct successful vector dominates it from below, normalization gives a canonical vector d<=c with d≠c. Let q be d's root. The final-hole monotonicity gives q<=p. Also (a_j-q)_+=d_j<=c_j=(a_j-p)_+. If q=p, both child coordinate sets are fixed, so child minimality forces equality on both, and then d=c, impossible. If q<p, the last-budget inequality forces a_j<=q<p: a positive backward displacement could not have decreased while moving the hole left. Therefore p>a_j, and the two child circuits at q hold under c, witnessed by d. This fails the retention test.

Conversely, when a smaller admissible q in [a_j,p) makes both child circuits true, choose successful child canonical vectors bounded by c. Their composition at q has root budget zero=c_j and gives a successful canonical vector d<=c. Its last spot q differs from p, so determinism ensures d≠c. Hence c is not minimal. This proves the claimed test in both directions. Uniqueness follows from tree/outcome/canonical-vector bijection. □

The theorem avoids global Pareto comparison: there is no need to compare outputs of distinct subtrees with one another, or to enumerate all larger strategies. The only cross-root test is the polynomial-size feasibility circuit, with q restricted to a one-sided range determined by the final preference. This is an exact all-n structural description; no polynomial-delay bound for the complete output enumeration is asserted (intermediate child antichains can be large). It also explains why comparing only root backward displacements without the final-hole monotonicity would be insufficient.

## 6. Consequences

For nonnegative costs w_i, the minimum of sum_i w_i r_i over successful strategies is obtained by a tree. Set W_empty=0, W_impossible=+infinity and compute

    W_I = min_{p∈P_I} (w_j (a_j-p)_+ + W_left + W_right).

The value and a minimizing canonical strategy can be recovered in O(n³) elementary operations after constructing the interval data. It applies to minimum total backtracking (w_i=1); replacing the root cost by [p<a_j] gives minimum support cardinality. More generally any sum of nondecreasing coordinate costs has the same dynamic program. For strictly increasing costs every minimizer is canonical and minimal, and the set of all minimizing strategies is obtained by retaining minimizing pivots and minimizing child choices. For weakly increasing costs, the recursion describes all minimizing canonical vectors, while extra budgets with zero marginal cost can give further minimizers; do not identify these sets.

The same tree recurrence with sum/product in place of OR/AND counts all canonical outcomes, without duplicates: N_I=sum_{p∈P_I} N_left N_right. These counts permit exact recursive uniform sampling of canonical outcomes. For a fixed strategy r, include only pivots with (a_j-p)_+<=r_j; this counts feasible canonical vectors below r, not necessarily different outcomes of running r itself.

## 7. Exact checks and status

[Lean file](../sims/NaplesInterval9.lean) exact blob 35d901095c20c995078a3919f95d47f572830279 checked locally in Lean 4.36.0-rc2: all 21 #print axioms reports contain only propext, Classical.choice, Quot.sound or no axioms. The relation is literal greedy choice (zero-based indices and half-open street); proofs include path necessity and canonical sufficiency, uniqueness, sequential normalization and uniqueness, strengthened prefix count dominance and preservation of existence, ordered final hole, cross-pivot restriction and empty-pivot barrier. The interval-tree bijection and recursive antichain induction above are analytic, not claimed end-to-end formalized.

[Independent executable checks](../sims/check_agent9.py) enumerate 50,069 preference words for n=1,...,6. All 81,979 resulting minimal vectors agreed between the tree recursion with the one-sided retention test and full pairwise Pareto filtering of canonical trees; every generated canonical vector was independently simulated, and 11,480 cross-root dominance pairs satisfied the required ordering. The literal strategy set was independently exhausted for n<=4 (6,315 preference/strategy pairs). These finite checks support but do not replace the all-n proof.

Proposed disposition: complete constructive candidate answering the general minimal-antichain question of §5/§8, subject to independent review of the exact source text, novelty and the mathematical bridge. No verified increment. The distinct realizer-upset question in §4 is treated separately in [inverse-realizer-boxes-agent9.md](inverse-realizer-boxes-agent9.md).
