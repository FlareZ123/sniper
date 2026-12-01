# Counting all packing-dominating sets at intermediate packing radii

Agent 39, 2026-12-01. Companion to [intermediate existence](intermediate-existence-agent39.md). Candidate theorem; independent review and scoped priority pending.

**Theorem.** For every fixed pair of integers d,p with d<p<2d, counting all d-distance p-packing dominating sets is #P-complete under polynomial-time counting metric reductions, even on connected planar bipartite graphs of maximum degree six (four when p-d>=2 or floor(p/2)=1). On the constructed instances, all feasible sets have one and the same explicitly known cardinality. The reduction has an exact positive multiplicity factor depending only on the source order and d,p; it is not asserted parsimonious.

Use the cubic, planar, 3-connected, positive exact-one 3-SAT counting problem, #CPP-3-Conn-1-in-3-SAT. Its #P-completeness under parsimonious reductions is Corollary 3(P1) in Barish and Shibuya, *Arranging Pairwise Disjoint Shapes to Partition Point Sets*, SWAT 2026, [DOI 10.4230/LIPIcs.SWAT.2026.5](https://drops.dagstuhl.de/storage/00lipics/lipics-vol370-swat2026/html/LIPIcs.SWAT.2026.5/LIPIcs.SWAT.2026.5.html). Every variable has exactly three occurrences, every clause has three variables, and the incidence graph is connected. This recent source avoids the need to infer counting hardness from the older NP-completeness result.

## 1. Host configurations

Apply Sections 1–2 of the intermediate-existence construction directly to this cubic formula, with no preprocessing. Write n for the number of variables (also the number of clauses), q=p-d, ell=floor(p/2), h=d-ell, b=p+1-2ell in {1,2}, and R=min(d,2h+1).

Recall that every feasible set in the output G projects to a host packing-dominating set S meeting each private variable tail at exactly one depth r_i, with no other host centers. Necessarily r_i=0 exactly for true variables in a positive exact-one satisfying assignment. We prove that, for a given satisfying assignment, each false variable may independently choose **any** integer b<=r_i<=R, and no other positive depth is possible.

Each false variable belongs to a clause containing a true variable, so separation from the true root forces 2ell+r_i>=p+1, i.e. r_i>=b. Conversely that lower bound suffices for all pairs sharing a clause (at least one false); all other pairs have root distance >=4ell>=p+1.

The distance from a variable root to its own selected center is r_i<=d, and to any other selected center it is >=2ell>=d. Thus its nearest-center distance is r_i. Each clause vertex has nearest-center distance exactly ell, by its unique true incident variable. A depth-k interior vertex on an incidence path has no other exits than its root and clause, and hence nearest-center distance
  min(r_i+k,2ell-k), for 1<=k<=ell-1.
For true variables this is k. For a false variable, every such vertex is covered precisely when there is no integer k in [1,ell-1] with k>d-r_i and k<2ell-d. Since r_i<=d and 2ell-d<=ell-1, such a gap exists precisely if r_i>2d-2ell+1. Therefore the exact upper bound is R. (If 2ell-d<=1 there is no gap, and R=d.) Private paths are dominated for every r_i<=d, witness paths by true roots. The distance >=q requirement at all attachments F holds for every root selection by the argument in Section 4 of the existence proof, independent of the private depths. This establishes the characterization. The permitted interval is nonempty because h>=1 and d>=2.

## 2. Multiplicity calculation

For an attachment w with nearest host-center distance s, the exact number of choices of its private cycle center is, by Section 5 of the existence proof,

  f(s)=2(d+1-max(s+1,p+1-s))+1,    q<=s<=d.

Different attachments contribute independently. Define the positive constants (empty products are one)

  A = product_{k=q}^{ell-1} f(k),
  B(r) = product_{k=q}^{ell-1} f(min(r+k,2ell-k)),
  M = sum_{r=b}^{R} B(r)^3,
  C = product_{j in J} f(ell+j),

where J={1,...,h}, with 0 added if q=1 and ell>q.

All three incidence paths of a true variable contribute A^3; all three paths of a false variable at depth r contribute B(r)^3. Summing over the independent depths of a false variable gives M. The witness attachments at every clause contribute C, irrespective of the assignment, since its unique true root is at distance ell. In the cubic formula every satisfying assignment has exactly n/3 true variables: counting true incidences gives 3T=n. Consequently

  #packdom(G) = C^n A^n M^(2n/3) #SAT(formula).

If 3 does not divide n, the source count is immediately zero. Otherwise the factor is a positive, polynomial-bit integer computable from n,d,p. Dividing the oracle count by it is a polynomial-time metric reduction. Membership in #P follows by guessing the vertex subset once and testing the two distance conditions. The graph restrictions and degree bounds are those in the intermediate-existence proof. Every feasible set consists of n host centers and exactly |F| gadget centers; thus counting minimum feasible sets or counting sets of size exactly n+|F| on this family gives the same count.

## 3. Diagnostics and scope

The [counting checker](check-intermediate-counting-agent39.py) independently enumerates all private-tail choices, checks literal host distances, and sums cycle multiplicities. Across 90 tests (six formulas, d=2..6, every d<p<2d), it matched the closed formula. It also compares against full-graph exact counting by a disjoint branching rule: choose an uncovered vertex, branch on the first selected covering center in an ordered candidate list, and exclude earlier candidates in each later branch. Since p>d, an already dominated graph cannot admit an extra center. Across 36 full-graph cases (d=2..4), 31 completed and matched, five timed out at one second; no timeout is counted as a pass. These are diagnostics, not the proof.

Together with the perfect-code theorem, this settles unrestricted counting hardness for the full range d<p<=2d on connected planar bipartite graphs, subject to independent review. This is a companion to the original p=2d open question, not a separately verified original problem. Counting at p<=d is not covered; existence is trivial in that range.
