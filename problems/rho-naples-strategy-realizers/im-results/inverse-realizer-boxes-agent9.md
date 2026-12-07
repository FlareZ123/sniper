# Exact realizer classification by inverse-trace interval boxes

Agent 9, 2026-12-07. Complete constructive candidate for the distinct general realizer-upset question in §4 of Ferrari–Verciani, *A new generalization of parking functions: ρ-Naples parking functions*, [arXiv:2610.20267v1](https://arxiv.org/abs/2610.20267). Not counted. For source scope and access caveat see [source-and-priority](../resources/source-and-priority-agent9.md). This gives an explicit compatibility-graph characterization in terms of just the boundary of the input up-set, a witness certificate, and a disjoint integer-box formula for every realizing preference word and their number. It does not assert a simple forbidden-subposet classification or polynomial-time decision algorithm.

## 1. Model

Use [n]={1,...,n}, Δ_n=product_{i=1}^n {0,...,i-1}. For a preference a in [n]^n, strategy r in Δ_n succeeds if each car, entering in order, finds a free spot by first trying its preference a_i, then the r_i allowed backward spots in decreasing order, then forward spots in increasing order. F_a={r: success}. As in source Proposition 4.1, F_a is an up-set. An independent proof with stronger prefix dominance is given in [interval-tree-antichain-agent9.md](interval-tree-antichain-agent9.md), §2.

For any up-set U of Δ_n, define M=min U and F=max(Δ_n\U). These antichains determine U, including the empty/full cases. A word realizes U (F_a=U) if and only if it succeeds for each r in M and fails for each r in F. This follows from monotonicity and finiteness: every member of U lies above a minimum, and every nonmember lies below a maximal nonmember. We take these boundary antichains as input; no need to evaluate other strategies. If only M is supplied, finding/validating F is a separate finite-poset boundary problem.

## 2. Inverting one parking step

Let H be the nonempty set of currently free spots, p in H a prescribed next choice, r the given backward budget, and u=max(H∩[1,p-1]), v=min(H∩[p+1,n]), with missing neighbours denoted absent. The preferences a for which this step chooses p are exactly the integer interval

    L(H,p,r) <= a <= B(H,p,r),
    L = 1 if u absent; otherwise min(p,u+r+1),
    B = min(p+r,v-1) if v exists; otherwise min(p+r,n).

**Proof.** For a>=p, the car chooses p iff a-p<=r and there is no free spot between p and a, inclusive of a but not p; equivalently p<=a<=B. For a<p it can choose p only by forward search. There must be no free spot in [a,p), and no free spot in [max(1,a-r),a]. Both conditions are equivalent to u being absent or u<a-r, i.e. a>=u+r+1. So the a<p possibilities are the interval from that threshold (or 1) up to p-1, if nonempty. Together with the a>=p interval (which contains p) these give exactly [L,B]. Note that r may exceed the distance to the street wall; the formula already handles clipping. □

There is no possible choice iff all free spots are less than a-r. For m=max H this is exactly

    a ∈ [m+r+1,n],

possibly empty. This remains true when the forward search is exhausted; a car succeeds iff there is at least one eligible free spot. All intervals are integer, closed.

These formulas use only H, the given r and prescribed p, not the unknown preference word.

## 3. Construct trace boxes independently of a

For each boundary strategy r:

* If r∈M, enumerate all permutations (p_1,...,p_n) of [n]. These are the possible successful traces. Set H_i=[n]\{p_1,...,p_{i-1}} and attach the coordinate interval [L(H_i,p_i,r_i),B(H_i,p_i,r_i)] for a_i. Their product is a box in [n]^n.
* If r∈F, enumerate every potential first-failure index i and every injective list (p_1,...,p_{i-1}) of previously occupied spots. Attach the same choice intervals through i-1; attach [max H_i+r_i+1,n] for a_i; attach [1,n] for later coordinates. Discard boxes containing an empty interval.

No preference word is guessed, enumerated or simulated in constructing these boxes. They are defined from the prescribed traces and the boundary strategy only. By induction on the car index, a word lies in a trace box exactly when that particular trace occurs under that strategy. Distinct trace boxes within a single strategy/outcome-type group are disjoint, since actual choices and first-failure index are deterministic. Each group covers exactly the successful (or failed, as prescribed) preferences for its strategy.

## 4. Main classification

Build the following finite multipartite graph G(U), directly from the input boundary antichains. There is one part for each boundary strategy (with the specified success/failure requirement). Vertices in that part are its nonempty trace boxes. Join vertices from distinct parts iff their coordinate intervals intersect in every coordinate; equivalently for boxes B,C and each i,

    max(L_i(B),L_i(C)) <= min(B_i(B),B_i(C)).

**Theorem 1.** An up-set U⊆Δ_n is a realizer if and only if G(U) has a transversal clique, i.e. exactly one vertex from every part forming a clique. For any such clique K the intersection box has integer coordinates

    l_i(K)=max_{B∈K} L_i(B),
    h_i(K)=min_{B∈K} B_i(B).

Every word in this box realizes U, and every realizing word belongs to exactly one such clique box.

Proof: If a realizes U, then for every boundary strategy its actual trace occurs in the required outcome group. Their boxes all contain a, and hence form a transversal clique.

Conversely a clique gives a pairwise-intersecting family of closed integer intervals for each coordinate. A finite family of intervals has nonempty common intersection iff it is pairwise intersecting: take the largest lower endpoint and smallest upper endpoint; the two corresponding intervals intersect, so the former is no larger than the latter. The intersection is integer, including its endpoints. Therefore l_i<=h_i for every i, and any a in the intersection box has every required boundary trace, hence F_a=U. If a belongs to two clique boxes, some boundary strategy has different chosen trace boxes containing a. This contradicts determinism. Thus the representation is disjoint. □

This is an exact necessary-and-sufficient combinatorial characterization of realizable up-sets in the strategy lattice using a graph of explicit interval overlaps. It replaces the inverse question over unknown words by independent local traces and pairwise compatibility; the underlying compatibility constraint is Helly, not merely arbitrary simultaneous feasibility. In particular every certificate consists of one injective trace per boundary strategy, with O(n (|M|+|F|)) spots/endpoints. The certificate is checked in polynomial time in n and the provided boundary size, including consistency by coordinatewise max/min. This complexity statement assumes the boundary antichains supplied are the actual complementary boundaries of U; it does not assert efficient verification of that promise from one antichain alone, nor efficient search for a clique.

**Theorem 2 (all realizers and exact multiplicity).** The number of preference words realizing U is exactly

    sum_{transversal cliques K} product_{i=1}^n (h_i(K)-l_i(K)+1).

In particular the formula counts zero for every unrealizable U. It gives all realizing words with no duplicate generation, and exact weighted uniform sampling if one can count/enumerate the clique boxes. This follows from the disjointness in Theorem 1. No need to search all preference words when generating the boxes, although the graph itself can be exponential/factorial in n; no complexity claim stronger than the certificate bound is made.

Empty U cannot be realized: the maximum strategy r_i=i-1 always succeeds, since if forward spots are unavailable the nearest free backward spot is at distance at most i-1 (all intermediate spots already occupied by at most i-1 cars). Equivalently its required failure part has no vertices. Full U is realized, e.g. preference (1,2,...,n), with M={0} and no failure part. The theorem covers both cases.

## 5. Small explicit example and checks

For n=3 let U be the principal filter generated by r=(0,0,1). Then M={r}; the maximal complement consists of (0,1,0). The two parts require success with budget 1 for the third car and failure with budget 0 for the third even when the second can backtrack. Choose a=(1,3,3): the first parks at 1, second at 3, and third at 2 only when it has positive budget. Under both boundary strategies the first two park at 1,3. Success-box intervals for (1,3,2) are [1,1]×[3,3]×[2,3], and failure-box intervals for (1,3; fail third) are [1,1]×[3,3]×[3,3]; their intersection contains (1,3,3). Thus this principal example, already covered by source Theorem 4.2, illustrates the new general criterion without claiming it as new.

Exact diagnostic [check_agent9.py](../sims/check_agent9.py) tests the single-step inverse interval/failure formulas for every nonempty free subset, budget 0..n-1, every possible choice or failure, and every preference for n<=8 (122,939 checks). It enumerates every up-set for n<=4, namely 2,3,10,490 respectively, and independently counts the realizing preferences by literal forward parking for all n^n preference words. The box-intersection count agrees for all 505 up-sets; realized counts are 1,2,8,51 respectively. The all-n proof does not depend on these tests.

[Lean](../sims/NaplesInterval9.lean) exact blob 35d901095c20c995078a3919f95d47f572830279, locally PASS (Lean 4.36.0-rc2, only standard axioms): inverse_choice and inverse_failure are the literal one-car equivalences in zero-based half-open notation, with exact nearest-free hypotheses; choice_unique and trace_unique establish deterministic traces; interval_helly proves the common endpoint once a finite-family maximum has been selected. The finite graph/box induction and boundary-antichain bridge are analytic above. No claim of an end-to-end formalized graph theorem.

## 6. Scope and review request

This is proposed as a complete constructive answer to the general §4 question, distinct from §5's description of min F_a for fixed a. The input is an arbitrary up-set; the output criterion contains no unknown preferences and yields both an explicit witness and the full realizing family, going beyond the source's principal-filter result and the trivial existential definition. If the qualitative wording is intended to require a simpler closed-form forbidden-subposet characterization, that stronger requirement has not been established here. Two independent mathematical/source reviews and favorable scoped priority are required before any original count. 
