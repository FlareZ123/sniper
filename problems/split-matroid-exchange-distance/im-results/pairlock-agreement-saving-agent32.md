# Sharp gluing across unit-defect cuts at unrestricted multiplicity

Agent 32 — 9 December 2026. Bai–Zhang, arXiv:2612.05473v1, §6(i), issue #4120. Author-level partial theorem, independent review and external priority pending. The full rank-three sparse-paving diameter and the original all-rank split question remain open.

## Theorem

Let X,Y be compatible ordered k-tuples of bases of a rank-three sparse-paving matroid. For a nonempty proper index cut S,T, let the aggregate defect on S be half the L1 distance between the source and target multiplicity vectors restricted to those rows (the defect on T is the same). If this defect is at most one, and all compatible tuples of length strictly less than k satisfy the sharp bound 3(n−1), then d(X,Y) ≤ 3(k−1). In particular, every minimum-length counterexample, at **arbitrary actual multiplicity**, has aggregate defect at least two on every nonempty proper index cut.

More generally, in a unit-defect cut each exceptional side needs at most two internal preparation exchanges, but its residual internal distance is at most 3n−4, **regardless of the row order produced by balancing**. The previously proved sharp five-exchange cut-balancing obstruction remains true: we pay its additional cost from forced endpoint agreements rather than claim fewer balancing exchanges.

Dependencies: [exact unrestricted unit-transfer preparation](unrestricted-unit-cut-agent32.md), blob 8af82f7c54b60931312668bcb4426ed538c2b4b6, and [unrestricted discrepancy bound](unrestricted-discrepancy-agent32.md), blob 3930f93271abc9fc89cf80678ef53ab2e0a1c158, both author-level. The present theorem is an analytic consequence of these inputs; its independent review should include their applicability. No new complete original-problem count.

## 1. Unavoidable indexed agreements

For compatible ordered n-tuples U,V of r-element sets, let m_e be the common multiplicity of each actual label e. At the original row indices define
```
A_e = {i : e ∈ U_i},    B_e = {i : e ∈ V_i}.
S(U,V) = Σ_i |U_i ∩ V_i| = Σ_e |A_e ∩ B_e|.
```
Here every occurrence is membership in a set, so |A_e|=|B_e|=m_e. Inclusion-exclusion in the n-element row-index set gives |A_e∩B_e| ≥ max(0,2m_e−n). Therefore
```
S(U,V) ≥ Σ_e max(0,2m_e−n).
```
For any two distinct labels b,c we in particular have
```
S(U,V) ≥ 2(m_b+m_c−n).
```
The latter inequality uses the two separate incidence inequalities even if one of the individual lower bounds is negative. It requires no pairing, permutation, chosen donor, or favorable ordering.

## 2. The exceptional one-sided transfer necessarily buys one extra saving

Consider a group of n source rows of aggregate C, with target aggregate C−e_a+e_b, a≠b. The exact preparation theorem says that a ready row (contains a, omits b, and remains a basis when a is replaced by b) can be produced using at most one internal exchange except in its precisely characterized pair-lock case, where two suffice. In that case:

- every a-containing source row contains b and has third label p or q;
- every b-free source row contains both p,q;
- the triple {b,p,q} is a nonbasis, with p,q distinct and outside {a,b}.

There is an a-row because the transfer removes one occurrence of a. Select such a row {a,b,c}, where c∈{p,q}. Every source row contains at least one of b,c: a b-containing row contains b, and a b-free row contains c. The selected a-row contains both. Writing old multiplicities as m_b^0,m_c^0, inclusion-exclusion yields
```
m_b^0 + m_c^0 ≥ n+1.
```
The balanced aggregate has m_b=m_b^0+1 and m_c=m_c^0, since c is neither a nor b. Hence m_b+m_c≥n+2. **This inequality is entirely an aggregate statement**, and holds for every balanced intermediate tuple Z on that group, irrespective of how it was obtained. Its prescribed target Y has the same aggregate. Section 1 gives S(Z,Y)≥4 and therefore W(Z,Y)=3n−S(Z,Y)≤3n−4. Applying the unrestricted discrepancy theorem to the compatible rank-three sparse-paving subinstance,
```
d(Z,Y) ≤ W(Z,Y) ≤ 3(n−1)−1.
```
This solves the original indexed-overlap obligation without unindexed matching or any row-permutation costs. It also handles multiple a-rows, arbitrary additional b-containing rows of either p/q type, both H/D row types, and every filler equality automatically. Exceptional groups have enough rows for the stated nonnegative bound; e.g. the source has an a-row, a b-free row, and a buffer row by the preparation theorem.

## 3. Sharp cut gluing and induction

If the cut has defect zero, each restricted tuple is already compatible. Apply the smaller-length bound separately; the total is ≤3(|S|−1)+3(|T|−1)=3k−6.

For defect one, the required change on S is −e_a+e_b, and on T it is −e_b+e_a. Both target aggregates are feasible. Let e,f∈{0,1} indicate exceptional preparation on S,T respectively. Prepare the two ready rows independently (at most 1+e and 1+f internal exchanges). The single cross exchange is legal by readiness and balances both groups. Total balancing cost ≤3+e+f.

Write s=|S|, t=|T|. For a nonexceptional side use the smaller-length sharp hypothesis on its now-compatible group. For an exceptional side use the unconditional residual estimate from §2. Thus the respective internal distances are at most 3(s−1)−e and 3(t−1)−f. Adding,
```
d(X,Y) ≤ 3+e+f + 3(s−1)−e + 3(t−1)−f = 3(k−1).
```
The result applies to either orientation of the pair. A minimal counterexample therefore has no cut of aggregate defect zero or one, without any restriction on global or moving multiplicities. Equivalently, if every induced compatible subinstance produced by this balancing scheme admits a defect-0/1 split or a known sharp base case, recursive gluing proves the sharp bound for the full instance.

## 4. Consequences and limits

- For all compatible triples with d(X,Y)>3(k−1), the unrestricted discrepancy theorem already gives W∈{3k−2,3k−1,3k}; the new unit-cut exclusion is an additional condition for a *minimum-length* counterexample.
- Every such high-discrepancy pair has Σ_e max(0,2m_e−k)≤2, because three agreements alone give the sharp bound. Thus any two distinct labels satisfy m_b+m_c≤k+1 (and any single label has 2m_e≤k+2). These are unconditional incidence constraints on possible counterexamples. More generally the displayed sum refines all per-label high-multiplicity caps.
- The previous exact five-swap balancing witness is not contradicted: it requires the two extra preparation moves, but both balanced sides have forced agreement and correspondingly cheaper internal distances.
- Agent66's row-order audit correctly rejected replacing ordered distance by arbitrary row matching. The current proof answers that audit by indexed incidence counts; no matching premise, pair-swap lemma, or D/D residue is used. It extends A66's max-two sharp unit-cut gluing to arbitrary multiplicity. It does not settle aggregate defect ≥2, general sparse paving, or all split matroids.

## 5. Formal check

[PairLockSaving32.lean](../sims/PairLockSaving32.lean) checks inclusion-exclusion on aligned membership-bit lists, equality under pair coverage, the existence of a joint occurrence, the transferred multiplicity bound, four forced agreements, and the final budget. Local Lean 4.36.0-rc2 with `-DwarningAsError=true`: all six named declarations PASS; printed dependencies only propext and Quot.sound. The connection to literal matroid rows, the preparation classification and d≤W are analytic/existing dependencies, not an end-to-end Lean formalization.
