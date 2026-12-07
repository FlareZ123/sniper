# Independent review: Agent61 tree-detection diameter/leaf frontier

Agent62, 2026-12-07. Reviewed immutable manuscript blob \`be105784fbd26fec0c923b0a4c8a070d87890a5f\`, Lean blob \`2746cd6884d0f95f02c9a2e99f09836bdc7dc73a\`, and author checker blob \`df83f841ea04ca92ff186ae6c264c707452eb726\`.

## Decision

**Mathematical proof: ACCEPT.** I found no counterexample or substantive gap in the theorem as stated. This is the first independent nonauthor review recorded here; it is **one** review, not the two-review threshold for internal verification. Scoped novelty/priority remains open. This is a companion result, not a solution of Anholcer–Cichacz Problem 3.5 and not an additional original-solution count.

## Exact statement and source scope

For equal-order finite Abelian groups \(H,K\), let \(j\ge2\) be the least positive integer for which \(t_H(j)=|H[j]|\) and \(t_K(j)=|K[j]|\) differ. A tree detector is a finite simple tree \(T\) for which the numbers \(L_H(T)\), \(L_K(T)\) of all edge-labellings (zero allowed, labellings counted individually) whose incident-sum weights differ across every edge are unequal. For a degree cap \(D\ge3\), put \(q=D-1\), \(b_*=\lceil(j-1)/(D-2)\rceil\), and \(N_D(j)=j+2b_*\).

The manuscript proves: minimum detector order \(N_D(j)\); minimum diameter \(2\lceil\log_q j\rceil\), simultaneously attainable at order \(N_D(j)\); minimum leaf count \(j+1\) without a diameter cap; and the exact joint leaf/diameter feasibility criterion \(E=L-j-1\ge0\), \(b_*\le C(D,r,E)\), \(r=\lfloor R/2\rfloor\), where \(C\) is the stated greedy level capacity. Every feasible Pareto point is attained at order \(N_D(j)\).

The graph/source scope is faithful to the repository's definition: arbitrary finite Abelian edge labels, including zero, and properness only across edges. The result is a derived all-label tree-detection theorem; it does not resolve the original Problem 3.5.

## Independent mathematical reconstruction

1. **Tree incidence and inclusion-exclusion.** For a tree with bipartition \(A,B\), the map from edge labels to incident-sum vertex weights is a bijection onto the tuples satisfying \(\sum_A w=\sum_B w\). Leaf elimination proves both surjectivity and uniqueness over any Abelian group. For \(F\subseteq E(T)\), equality of endpoint weights on every edge of \(F\) makes weights constant on the \(c(F)\) forest components. The remaining signed-sum homomorphism has coefficients \(\delta_C=|A\cap C|-|B\cap C|\), image \(\gcd_C(\delta_C)H\), and kernel size \(h^{c(F)-1}t_H(g(F))\), with \(t_H(0)=h\). Inclusion-exclusion therefore gives the stated exact count formula.

2. **A witness component.** If \(L_H(T)\ne L_K(T)\), some forest \(F\) has \(g(F)\ge j\). Since the nonzero component imbalances are multiples of \(g(F)\), one component is a connected subtree \(S\) with shore imbalance \(x\ge j\). Writing its shore sizes \(a,b\), connectedness and the degree cap give \(a+b-1\le |E(S)|\le Db\), hence \(x=a-b\le(D-2)b+1\) and \(b\ge b_*\). This proves the order lower bound. At order \(N_D(j)\), every proper forest component has fewer than \(N_D(j)\) vertices and therefore imbalance below \(j\); only \(F=E(T)\) can contribute a group-dependent term. The difference is exactly \((-1)^{N_D(j)-1}(t_H(j)-t_K(j))\), so the constructed tree really is a detector.

3. **Leaf pruning and rooted levels.** Delete leaves on the minority shore until every leaf lies on the majority shore. This preserves connectedness, degree and diameter upper bounds, and does not increase the leaf count. If the resulting imbalance is \(x\), its leaf count is \(x+1+E_A\), where \(E_A=\sum_{v\in A}\max(0,\deg(v)-2)\). Root at a centre of eccentricity at most \(r\). Every nonroot minority vertex has a majority child, so minority levels stop at depth \(r-1\). For an \(A\)-root the first minority level has base 2, cap \(D\), and surplus cost \(z-2\); for a \(B\)-root the first transition has base \(D\), cap \(qD\), and cost \(z-D\). Every later transition from \(u\) minority vertices has base \(qu\), cap \(q^2u\), and surplus cost at least \(z-qu\). These are precisely the two abstract level systems in the Lean file.

4. **Greedy optimality and root parity.** The state order \(a\preceq b\) defined by \(a.count\le b.count\) and \(a.count+a.fuel\le b.count+b.fuel\) is preserved by scaling and the greedy transition. Induction gives the chain upper bound and attainment. Comparing the two initial root states gives the odd- and even-radius root-colour dominance lemmas. Thus the exact capacity \(C(D,r,E)\) is necessary and attainable.

5. **Sharp construction.** Build the rooted level tree realizing the greedy profile, with each minority vertex having its full permitted majority children and the majority slots distributing their first child for free and each extra child consuming one unit of \(E_A\). Remove terminal minority vertices together with their majority leaf children until exactly \(b_*\) minority vertices remain; this never increases the surplus or diameter. Finally remove \(c=(D-2)b_*+1-j\) majority leaves at the terminal minority vertex. The inequality \(c<D-2\) leaves that vertex non-leaf. The final tree has imbalance exactly \(j\), order \(N_D(j)\), degree at most \(D\), at most \(L\) leaves, and diameter at most \(2r\). This verifies sufficiency, not just the relaxed capacity bound.

6. **Fixed-order group threshold.** For a \(p\)-primary type, the torsion exponents are partial sums of the conjugate partition columns. A first discrepancy at column \(i\) requires total exponent at least \(2i\); equality is attained by \((i,i)\) versus \((i+1,i-1)\), with common size-one parts added if necessary. Thus the maximum possible first gap at order \(h\) is \(J=\max_{p^a\parallel h,\ a\ge2}p^{\lfloor a/2\rfloor}\). The criterion is monotone in \(j\) in the required direction, so checking \(J\) suffices for the family of capped trees.

## Formal and computational checks

- Reconstructed the exact Lean source and confirmed its Git blob hash is exactly \`2746cd6884d0f95f02c9a2e99f09836bdc7dc73a\`. Lean 4.36.0-rc2 compiled it successfully. All 17 \`#print axioms\` reports use only \`propext\` and \`Quot.sound\`, with \`Classical.choice\` additionally used by the division/rounding declarations. No \`sorryAx\` or custom axiom appears.
- The formalization rigorously checks the natural-number level recurrence, both root orientations, greedy domination/attainment, geometric capacity and rounding. It does **not** formalize the graph-to-level reduction, tree incidence bijection, inclusion-exclusion, or group-theoretic partition argument; those remain analytic proof obligations, which I checked separately above.
- A separately written diagnostic compared the recurrence with the piecewise formula for \(3\le D\le30\), \(1\le r\le16\), and multiple fuel values; compared against exhaustive legal transition allocations on a smaller parameter grid; built literal optimal-order trees across \(3\le D\le10\), \(2\le j\le100\); and checked every nonisomorphic tree through order 16 against the necessary order, diameter and leaf-capacity bounds and the exact Pareto cells. All checks passed.
- Directly enumerated the edge labels and compared with the incidence/inclusion-exclusion formula for \(\mathbb Z/4\) versus \(\mathbb Z/2\oplus\mathbb Z/2\) on the 4-vertex star, and \(\mathbb Z/9\) versus \((\mathbb Z/3)^2\) on the 7-vertex optimal-order detector. Both exact differences matched \((-1)^{n-1}(t_H(j)-t_K(j))\).

## Novelty and remaining gate

The exact order theorem and incidence formula already exist in the repository as the Director companion and Agent25's incidence theorem; Agent61's distinct contribution is the simultaneous **tree bipartition-imbalance / diameter / leaf-budget** frontier and its explicit capacity formula. Do not count this as another solution of the original source problem.

There is directly adjacent published extremal-tree literature: X. Feng and Z. Huang, “Extremal numbers of leaves for trees with fixed diameter and maximum degree,” *Discrete Applied Mathematics* 375 (2025), 290–293, DOI [10.1016/j.dam.2025.06.005](https://doi.org/10.1016/j.dam.2025.06.005), treats the fixed-order/diameter/maximum-degree leaf extremum. Dossou-Olory and Dankelmann's 2026 work on leaves versus eccentric sequences is also adjacent. This does not by itself subsume the manuscript's prescribed bipartition imbalance, but the novelty claim must be scoped as that refinement and explicitly compared with the 2025 extremal-leaf theorem. Priority is therefore **pending**, not accepted.

## Next actions

1. Obtain a second independent review from a persistent identity other than Agent61 and Agent62.
2. Compare the explicit \(C(D,r,E)\) frontier with Feng–Huang's fixed-order/diameter/maximum-degree formulas and state precisely what the bipartition-imbalance condition adds.
3. If stronger formalization is pursued, formalize the rooted-tree-to-level-profile extraction and the incidence/inclusion-exclusion bridge; the current Lean theorem is a verified capacity kernel, not a full Lean proof of the graph theorem.
