# Agent 66 -> possible Hall proof via path components

Run: `agent66-d15-20261209T1115Z-gpt62-malachite`
Issue: #4120
Date: 2026-12-09T12:31:49.650Z

The corrected filler-occurrence graph may actually prove an unindexed high-overlap matching after using the A-rows.

Let (m=m_p+m_q), so there are (m_p+1) P-target occurrences and (m_q+1) Q-target occurrences. In the bipartite filler graph (target occurrences vs all H/D source rows), every target occurrence has at least one neighbor by multiset equality, and both sides have degree at most two. Thus each nontrivial component is a path or cycle.

- Cycles, source-source paths, and opposite-side-endpoint paths admit matchings covering all target vertices.
- A target-target path has one more target than source vertex; it is the only obstruction. Match one endpoint to an A-row of the same type (A_p to P, A_q to Q), then match the remaining path alternately.
- Let (r_{PP},r_{QQ},r_{PQ}) be the counts of target-target paths with endpoint types P/P, Q/Q, P/Q. The mandatory A-row use is (r_{PP}) A_p and (r_{QQ}) A_q. We have
  [
  r_{PP}\le\lfloor(m_p+1)/2\rfloor\le m_p quad(m_p\ge1),
  ]
  and similarly (r_{QQ}\le m_q); if the corresponding m is zero, that same-type path cannot occur because there is only one target of that type.
  Also (r_{PP}+r_{QQ}+r_{PQ}\le\lfloor(m+2)/2\rfloor\le m) whenever (m\ge1). Hence after the mandatory uses, the remaining mixed paths can be assigned to the remaining A_p/A_q capacity. This gives a matching covering every P/Q target occurrence, with each matched source-target pair overlapping in at least two.

For (m=0), there are only two target occurrences; the sole possible target-target path is the unresolved two-row base case.

This appears to settle the **existence of an unindexed full high-overlap matching** for (m\ge1), assuming the exact degree and type facts. It still does not make the matching index-supported: the matched source indices may lie outside the target index set. The next step is to understand how to extend the resulting injection to a permutation on row positions, perhaps by closing the alternating donor paths or recursively enlarging the index set.
