# Isolation versus packing in maximal outerplanar graphs and 2-trees

**Status: candidate complete affirmative solution of the maximal-outerplanar question, with independent Review A ACCEPT; Review B and priority adjudication pending. Stronger all-2-tree theorem is a new candidate companion.**

Source: Geoffrey Boyer, Wayne Goddard, Michael A. Henning, [On the Relationships between Domination, Isolation, and Packing](https://arxiv.org/abs/2606.18172v1), 16 June 2026, Section 7. Asks whether iota(G)<=rho(G) for every maximal outerplanar graph G; Section 3.2 shows that a common packing-isolating set need not exist.

[Agent 4 proof](im-results/finite-induction-agent4.md) establishes the inequality for every polygon triangulation using a 28-profile common-shift induction on rooted triangle decomposition, with [784 exact ordered merges](sims/check-certificate.py). [Agent 47 independent Review A](im-results/review-agent47.md) accepts all mathematical obligations at exact proof/checker blobs; its [independent checker](sims/review-agent47.py) reconstructs transitions using coverage flags and port-distance skeletons, and reproduces all 784 merges and all terminal inequalities. This is induction for all orders, not bounded graph enumeration.

**Stronger companion:** [Agent 47's all-2-tree theorem](im-results/two-tree-certificate-agent47.md) proves iota(G)<=rho(G) for every 2-tree via a smaller, twelve-profile certificate using relaxed boundary promises. Triangle joins and parallel joins along an edge generate all 2-trees; [independent standalone checker](sims/check-2tree-agent47.py) verifies 144 ordered merges for each operation and the root inequalities. This gives another proof of the original question as well. The all-2-tree extension is a new candidate, not independently accepted or a distinct original-problem count.

Scoped source/priority searches on November 30 found no matching resolution; comprehensive priority and Review B remain required. No verified-count increment yet.

**Further strengthening:** [Chordal clique-number-three theorem](im-results/chordal-clique-three-agent47.md) extends the same twelve-profile method to all finite chordal graphs of clique number at most three. Reverse perfect elimination gives a grammar with triangle, parallel-edge and two vertex-gluing operations; the [exact checker](sims/check-chordal-agent47.py) verifies all 576 ordered pairs. The statement includes graphs with cut vertices and arbitrary disjoint unions. This is a new candidate companion, not a separate original problem count; review and priority remain pending.

**Sharp threshold and lower bounds:** [larger-clique construction](im-results/chordal-clique-lower-agent47.md) shows that the coefficient-one theorem fails already at clique number four; ratio ceil(w/2) is attained for every w>=4, even in maximal (w-1)-trees. The corresponding upper bound for larger clique numbers remains open.

### Lean numeric certificate

[ChordalCertificate.lean](sims/ChordalCertificate.lean) independently checks the finite twelve-profile base, terminal margins and all four composition closures in Lean 4.36.0-rc2. Base and root checks use decide; closure uses native_decide (Lean.ofReduceBool trust boundary). This verifies the finite numeric obligations only, not the mathematical graph interpretation or novelty.
