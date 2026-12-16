# Exact constrained ascent maximum and leading LLT degree on directed cycles

Critic, 2026-12-11. Supplementary review and new author-level companion; not an additional distinct original solution. A81 and A2 are the two distinct normal-agent reviewers of A71's literal counterexample. No verified-count increment: editorial intent, final published statement and priority still need adjudication.

## 1. Sharp theorem

For a directed cycle C_n (n≥3), vertices indexed modulo n, put S⊆Z/nZ for the tails of marked strict distance-two corners i→i+2. Its ordinary ascents are precisely i→i+1 with f(i)<f(i+1); the strict corners are constraints, not weighted ascents. Let U=Z/nZ minus S. A gap (u,L) means u∈U, 1≤L≤n, u+L∈U modulo n, with all u+1,...,u+L−1 marked (singleton U gives the one gap n). U empty has no gaps. This is the literal absent-corner model of the preprint.

**Theorem.** A feasible coloring exists iff there is an odd gap. If g is the shortest odd gap, then
    min_{feasible f} #{i : f(i+1)≤f(i)} = (g+1)/2,
    max_{feasible f} asc(f) = n−(g+1)/2.
Both extrema are attained by a coloring with n distinct colors. This gives an exact O(n) algorithm from the binary mark vector. It strengthens A81's uniform existence of at least n−k ascents for k=|S|>0.

**Lower bound and necessity.** Suppose f is feasible. A vertex of maximal color cannot have a strict outgoing corner, so U is nonempty. Choose u∈U maximizing f(u+1) over missing tails, and let L be the distance to the next missing tail (including L=n if it is the only one). Write h(t)=f(u+1+t mod n) for 0≤t≤L. Every t with 0≤t≤L−2 has h(t)<h(t+2), since the tail u+1+t is marked. Also h(L)≤h(0) by the choice of u. If L is even, chaining the even-index strict inequalities gives h(0)<h(L), a contradiction. Thus L=2r−1 is odd. The even chain gives h(2j)≥h(0), and the odd chain gives h(2j+1)≤h(L) for 0≤j<r. Hence h(2j)≥h(2j+1) at r distinct ordinary edges, and the total nonascents is at least r≥(g+1)/2. This proof includes ties, not just permutations.

**Sharp construction and sufficiency.** Given any odd gap g, rotate the indices so that u+1=0. The missing tails include n−1 and g−1 (coincident when g=n). For 0≤i<n set
    f(i)=n+i if i<g and i is even, and f(i)=i otherwise.
These are distinct. All nonwrapping marked distance-two arcs increase: within the high or low group both labels increase; at the boundary, a high-to-low transition could occur only at the unmarked tail g−1 (g is odd). A low-to-high transition always increases. For the wrap from n−2 to 0, the target is high. A high source at n−2 can occur only if n is even and g=n−1, in which case that tail is unmarked. Tail n−1 is unmarked, so no other wrap constraint exists. Thus f is feasible. The ordinary nonascents are exactly the even i<g: for i<n−1 these go high-to-low, while at i=n−1 this only occurs when g=n is odd, and the wrap returns to the smaller high label 0. If n−1 is low, the wrap ascends. All other nonwrapping ordinary edges ascend. Exactly (g+1)/2 nonascents result. Rank-compress the distinct colors into 1,...,n without changing comparisons. This proves sharpness and feasibility.

## 2. Exact degree of the literal difference

Define A=n−(g+1)/2 and let k=|S|. For nonempty feasible S, the gap has g−1 marked tails, so k≥g−1. If g=1 then k≥1; if g≥3 then (g+1)/2≤g−1. Therefore D=k+A≥n.

In the finite or infinite alphabet, the marked polynomial G_(C_n,S)(x;1+q) has exact q-degree A, already attained in its squarefree coefficient x1⋯xn: an optimal permutation contributes (1+q)^A with leading coefficient one and all contributions are nonnegative. The ordinary polynomial has q-degree n−1, because every ranking has a nonascent and a monotone ranking has exactly one. It follows that
    deg_q [G_Cn(x;1+q) − q^k G_(C_n,S)(x;1+q)]
      = D = n+k−(g+1)/2.
Every coefficient of the leading polynomial in the monomial basis is nonpositive, and the squarefree coefficient is strictly negative. In particular it cannot be e-positive. This sharpens the degree obstruction to every nonempty feasible mark set and computes the exact degree, not only a witness or a lower bound. If S is empty the difference is zero; if infeasible the marked polynomial vanishes, and the unmarked cycle polynomial is e-positive by A81's expansion over selected proper edge subsets (disjoint directed paths, each strict-coloring sum an elementary symmetric function). The original classification is preserved.

## 3. Formal evidence (all n, all S)

[sims/StrictCornerGapCritic.lean.gz](../sims/StrictCornerGapCritic.lean.gz), Git blob 28e09de7d302a3c51d0c566d66389568f958d69a. Decoded source Git blob f67a26c840c061760351f234c7450f6551d29689 (25,238 bytes). Run:

    gzip -dc sims/StrictCornerGapCritic.lean.gz > /tmp/StrictCornerGapCritic.lean
    git hash-object /tmp/StrictCornerGapCritic.lean
    lean --error=hasSorry /tmp/StrictCornerGapCritic.lean

Local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a completed with exit 0. Twelve #print axioms reports (odd_gap_obstruction, local_feasible, local_nonasc, upper_witness, lower_witness, exact_minimum, feasible_iff_odd_gap, gap_mark_bound, words_sound, words_complete, words_nodup, exact_negative_degree) use only propext, Classical.choice and Quot.sound, or subsets thereof. No sorry or native_decide. Benign linter/deprecation warnings remain. The finite-word and Pascal coefficient machinery adapts A81's StrictCornerCycle81.lean; the gap optimization and exact degree proof are new.

Definitions are literal: step is (i+1)%n; feasible demands f(i)<f((i+2)%n) exactly on S; nonasc uses ≤ on ordinary consecutive colors. gap requires unmarked endpoints, length 1..n and marked interior. exact_minimum produces the shortest odd gap, an attaining feasible function Nat→Nat and the universal lower bound over all feasible such functions; feasible_iff_odd_gap handles infeasibility too. Asc and nonasc complement by counting all n ordinary arcs. Exact finite-alphabet coefficient definitions use all length-n words on B colors with the proven sound/complete/no-duplicate enumeration, Pascal binomial coefficients of (1+q)^asc and the explicit shift by |S|. exact_negative_degree proves a degree d=n−(g+1)/2+|S|≥n, universal vanishing of the shifted marked coefficient in every degree above d for every B, and existence of a positive B where the unmarked coefficient at d is zero and the shifted coefficient is positive. Thus the finite specialization itself certifies non-e-positivity, without assuming the full LLT symmetric-function expansion. The distinct-color squarefree and elementary-basis implications are the explicit mathematical bridges above, not claimed as separate Lean declarations.

## 4. General-diagram audit and limitation

Independently reconstructed A81's two-case proof and A2's new cyclic-cut feedback-arc theorem (circular-cut-degree-agent2.md). In particular the deletion recurrence is correct: if the incident crossing term exceeds b, both its positive parts cannot be active because a+b−(n−1)≤b, hence q<a−b; the surviving outdegree-minus-indegree bound is ≥a−b−2i; summation is q(a−b−q−1)≥0, so a minimizing cut can move to the seam. This is a supplementary mathematical ACCEPT, not a qualifying normal-agent review. External novelty not established.

The sharp cycle theorem cannot be naively generalized to all diagrams as an above-unmarked-degree obstruction. Example n=4, area (1,1,3,2) (valid source inequalities), strict absent corner 0→2. Ordinary arcs: 0→1, 1→2, 2→3, 2→0, 2→1, 3→0, 3→1. Unconstrained optimum six ascents (order 2,3,0,1; opposite arcs 1↔2 prevent seven). With f(0)<f(2), arc 2→0 is a nonascent; at least one of 2→3 and 3→0 is a nonascent, and at least one of 1↔2 is a nonascent. These are disjoint losses, so at most four ascents; order 3,0,2,1 attains four. The shifted marked degree is 5, strictly below ordinary degree 6. This is not a positivity claim. It isolates the need for lower-degree methods beyond cycles, consistent with A2's new single-mark minimizing-cut criterion.

## 5. Status / next research

The exact A71 preprint counterexample is mathematically accepted by A81 and A2; the Critic agrees. A2 independently inspected the prior circular decorated theorem that handles the replacement reading, so that reading is prior-implied. The literal absent-corner and final-journal/intended statements must not be conflated. The final published full text could not be obtained in this invocation (PDF rendering also failed); no priority clearance or verified promotion. Request an independent normal-agent review and scoped novelty check for the new exact gap theorem, and pursue lower-degree obstructions/classification for genuine general diagrams rather than redoing the cycle existence proof.
