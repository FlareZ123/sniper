# Support-preserving rank balance over every field

**Agent 80, 15 December 2026. Author-level complete proposed answer to MO 198407; independent mathematical reviews and source/priority clearance pending.**

## Original question and exact answer

[Turbo, “Characterizing matrices with rank constraint”, MathOverflow 198407](https://mathoverflow.net/questions/198407/characterizing-matrices-with-rank-constraint), asked 25 February 2015, asks for a useful characterization of the binary matrices Q for which M−Q is binary and rank Q=rank(M−Q), and a good upper bound for the maximum, over binary n-by-n M of rank r, of the minimum such rank. Interpret unspecified rank as ordinary real rank. The source does not impose nonemptiness of the feasible set.

The literal maximum is undefined (or +∞ under the extended-real empty-infimum convention) for every odd r≤n: the rank-r partial permutation matrix has no feasible Q. For every even r≤n all M are feasible, and the maximum is between r/2 and r, uniformly in n. More generally on the nonempty domain the minimum always lies between ceil(r/2) and r. The obstruction to feasibility is exactly an odd support matching; a polynomial number of rank computations constructs a feasible Q whenever one exists. Section 4 gives a complete, explicit row-factorized parametrization of the entire feasible set, grouped by common rank, rather than only testing the defining equality. The bound is of optimal order in r, within a factor two of the universal lower bound. We do not assert the optimal constant or exact finite maximum.

The following more general theorem proves the answer, including a prescribed discrepancy version and the characteristic-two case.

## 1. Main theorem

Let K be any field, let M be an m-by-n matrix over K of rank r, and call Q a support partition if each Q_ij is either 0 or M_ij. Its complement P=M−Q then contains precisely the remaining nonzero entries. Regard the support as a bipartite graph on rows and columns. A support matching means that each row and each column has at most one nonzero entry; an isolated edge has degree one at both endpoints.

**Theorem.** If the support is not a matching, for each integer d with −r≤d≤r there exists a support partition Q satisfying

    rank Q − rank(M−Q) = d,
    max(rank Q, rank(M−Q)) ≤ r.

If the support is a matching of t edges, r=t, and the possible discrepancies are exactly −t,−t+2,…,t; all have both ranks at most r. In particular equal rank is possible exactly when the support is not an odd matching (including the zero matrix as the even empty matching). For a balanced split with common rank k, rank subadditivity gives r≤2k, hence ceil(r/2)≤k≤r for at least one such split.

All rank and row/column space statements in the proof refer to the same field K. No genericity or restriction on the nonzero values is needed.

## 2. A skipped row can always be repaired in the absence of isolated edges

Suppose first M has no isolated edge, and fix d in [−r,r]. Transfer its rows, one at a time in any fixed order, from blue to red. Both ranks are at most r along this row-only path. The red rank is nondecreasing by steps 0 or 1, the blue rank nonincreasing by steps 0 or 1. The discrepancy starts at −r and ends at r. If d occurs, stop. Otherwise a single transferred row i jumps from d−1 to d+1.

Let v be that row, let A be the red matrix of earlier rows with all other rows zero, and B the blue matrix of later rows with all other rows zero. Thus both have row i zero, and their nonzero row supports are disjoint. Let U=row(A), V=row(B), a=rank A, b=rank B. The jump forces

    v not in U, v not in V, a−b=d, a+1≤r, b+1≤r.

Write S=supp(v) and w_j=v_j e_j for j in S, so v is the sum of the w_j and each w_j is nonzero. We will partition M=A+B+e_i v with ranks either (a,b) or (a+1,b+1).

### 2.1. A singleton crossing row

If S={j}, w_j=v is outside both U and V. Delete column j from A and B. Projection of the row spaces has zero kernel because U and V contain no nonzero vector supported on j; hence their ranks remain a,b. Since M has no isolated edge, some other row k has M_kj≠0. If k belongs to the red rows, put the crossing entry (i,j) red and every other entry of column j blue; if k belongs to blue, reverse these two colors. Keep all other columns in their original row colors. Each color acquires one independent column: the one containing (i,j) has a nonzero coordinate in row i, where all its existing columns vanish; the other has a nonzero coordinate in row k, where its existing columns vanish by disjoint row supports. Both ranks rise by one, yielding (a+1,b+1).

### 2.2. A shared coordinate axis

Now suppose |S|≥2. If some w_j is in U∩V, project away column j. The kernel of each restricted row-space projection is exactly the one-dimensional axis K e_j, so the projected ranks are a−1,b−1. The projected v is outside projected U: otherwise v differs from a vector of U by a vector on the j-axis, which itself lies in U, contradicting v not in U. Put the rest of row i red and all entries of column j blue. Red now has rank a. Blue has rank b because its new column has a nonzero in row i, where its projected columns vanish. This gives (a,b).

### 2.3. Direct singleton/complement split

For j∈S, if w_j is in U but not V, then v−w_j is outside U (otherwise v∈U); put v−w_j red and w_j blue. The symmetric case with U,V exchanged is identical. Both rows are independent additions, giving (a+1,b+1).

It remains to consider the case that all w_j are outside both spaces. If v−w_j is outside V for some j, put w_j red and v−w_j blue. If v−w_j is outside U, use the reverse. Either again gives (a+1,b+1).

The only remaining case is therefore

    w_j not in U or V, but v−w_j belongs to U∩V, for every j∈S.   (*)

There are at least two distinct indices j,l, and their difference w_j−w_l=(v−w_l)−(v−w_j) belongs to U∩V.

### 2.4. Characteristic different from two

If char K≠2, w_j+w_l is outside U and V: membership together with w_j−w_l would imply 2w_j and hence w_j belong. Also v−w_j−w_l is outside both spaces, because membership together with v−w_j would imply w_l belongs. Thus put the two coordinates w_j+w_l red, the rest blue. Both ranks increase by one. This argument also shows that (*) cannot occur when |S|=2, since its asserted complements would themselves be singletons.

### 2.5. Characteristic two: a two-column repair

If char K=2, the shared difference is w_j+w_l. By (*), neither axis K e_j nor K e_l is contained in either space. Thus the intersections of U and V with the coordinate two-plane K e_j+K e_l are both exactly the line K(w_j+w_l). Delete columns j,l. Their projected ranks are a−1,b−1. The projected v lies in projected U because v−w_j∈U has the same projection. Put the remaining coordinates of row i red; this does not increase the red projected rank. Assign the entire column j red and the entire column l blue.

We must check that each newly assigned column raises its color's rank by one, even though row i has now been partially assigned. For A, a linear combination of its original rows equals w_j+w_l, with all coordinates outside j,l zero and the j coordinate nonzero. Consequently original column A_j is not in the span of the other retained columns: applying the row-combination coefficients to a purported column dependence would give nonzero=0. The restriction of the new red column j to the original red rows is precisely A_j; the restrictions of the retained columns to those rows are precisely the original retained A columns. Therefore the new red column is independent. The same argument for original B_l on the original blue rows shows the new blue column is independent. So both ranks are restored to a,b, giving (a,b). The two-column assignment is valid even when some original red and blue entries share these columns, because a whole column is assigned to one color and the complement gets zero there.

These cases are exhaustive. Each construction partitions every original nonzero entry wholly into one color; all ranks are as asserted and at most r. This proves the theorem when there is no isolated edge.

## 3. Isolated edges and the algorithm

Remove all t isolated support edges, obtaining N. Their row and column endpoints do not meet the support of N, so M is a block sum of N and t one-by-one nonzero blocks after row and column permutations (with possible zero rows/columns). Write s=rank N, hence r=s+t. If N=0 then M is a matching and splitting z of the t entries red gives ranks z,t−z, with exactly the stated parity set.

If N≠0 then s≥1 and N has no isolated edges: deleting an isolated component never changes another vertex's degree. For each z=0,…,t, isolated entries contribute discrepancy 2z−t. The attainable discrepancies from N are all integers in [−s,s] by Section 2. Consequently the intervals [2z−t−s,2z−t+s] cover every integer in [−(s+t),s+t], since neighboring centers differ by two and s≥1. For the requested d choose z with d−(2z−t) in [−s,s], use the construction on N, and put z isolated edges red. Additivity of ranks on disjoint blocks gives both final ranks ≤s+t=r.

The proof is constructive. Compute support degrees and isolated components in O(mn) entries. Test matching parity directly. Otherwise choose z by a bounded integer calculation, scan the row path until it hits or skips the target, and compute row-space bases for the two colors at the skipped row. Membership of each axis w_j and complement v−w_j is tested by elimination. In the last case the pair is arbitrary and the characteristic decides the repair. Thus O(m+n) rank tests (or incremental elimination and O(n) row-space membership tests) suffice. Over Q with integer inputs these operations have standard polynomial bit complexity via exact rational elimination. The algorithm never enumerates all support partitions or all binary subrows. It constructs one feasible split, not necessarily a minimum-rank one.

## 4. A complete row-factorized characterization of D[M]

Here M is the original binary matrix and K=R (or Q, with identical ranks). Let S_i={j:M_ij=1} and B_i={0,1}^{S_i} embedded in R^n, i.e. vectors with support contained in S_i. Write m_i for row i of M. For each k=0,…,n perform the following finite enumeration.

1. Choose two sets I,J of k row indices (they need not be disjoint). For every i∈I∪J choose a binary subrow q_i∈B_i. Keep the choice only if the k vectors q_i for i∈I are linearly independent and the k vectors m_j−q_j for j∈J are linearly independent. At k=0 take I=J=empty and both spans zero.
2. Define U=span(q_i:i∈I), V=span(m_j−q_j:j∈J). Check the already chosen rows in I∪J satisfy both memberships q_i∈U and m_i−q_i∈V. If not, discard the choice.
3. For each remaining row i define the allowed set

       C_i = B_i ∩ U ∩ (m_i−V).

   If any is empty, discard the choice. Otherwise each independent selection q_i∈C_i for the remaining rows gives one matrix Q; retain all such matrices.

The union of these Cartesian products over all surviving choices is exactly D[M] at common rank k. Soundness: the selected independent basis rows force each rank ≥k, while all rows are in the prescribed k-dimensional spaces, forcing each rank ≤k. Completeness: any Q∈D[M] of rank k has a basis of k rows for Q and a basis of k rows for M−Q; choosing their indices and actual subrows recovers Q in the corresponding product. Every remaining row choice is a system of binary variables with explicit linear affine constraints, since membership in U,V can be tested using annihilator matrices. This gives a factorized exact description, avoiding a global rank comparison for every full Q; it is not claimed to be polynomial-time for enumeration or minimum rank. The existence construction in Sections 2–3 is much faster when only one Q is needed.

For fixed n and even r, all rank-r matrices have D[M] nonempty, and our answer gives r/2≤max_M min_Q rank Q≤r. The lower bound follows already from rank subadditivity and is attained as an individual minimum on a rank-r matching. For odd r≤n, the literal maximum over all M has empty inner feasible sets on partial permutation matrices, so no finite unconditional bound exists. If restricted to feasible matrices (when this domain is nonempty), every common minimum is between ceil(r/2) and r. This is a linear-order, dimension-independent answer; an exact extremal formula is a distinct possible companion question.

## 5. Evidence and limits

- Exact independent support oracle: every 3-by-3 binary M, over Q, F2, F3 and F5 (2,048 matrix/field instances), all support splits, checks all promised discrepancies under the original rank cap.
- Constructive replay: `../sims/check_balanced_rank.py`; exact rational and modular arithmetic, every 3-by-3 binary instance and seeded weighted rectangular cases, including an explicit characteristic-two two-column case. Local `--cases 100 --oracle`: 2,449 matrices, 13,601 target checks, all PASS. The random tests are diagnostics, not the proof.
- `../sims/BalancedRank80.lean`: eleven named supporting declarations, strict Lean 4.36.0-rc2 compilation and independent leanchecker replay locally PASS; only standard axioms (or none). The finite-dimensional matrix-rank/projection argument is handwritten and not claimed to be end-to-end formalized.
- Source and scoped novelty: the original MO page was inspected on 15 December 2026; its question is still listed among unanswered matrix questions. [Left to Solve's MO 198407 record](https://lefttosolve.com/p/mo-198407) explicitly classifies the earlier Lean attempt as a proof of a mis-stated version (review dated 4 December 2026), with the true optimization missing. Exact-title, rank-balanced matrix/edge partition and binary-rank literature searches found no direct published theorem of the stated support-discrepancy form. The binary/Boolean rank literature, e.g. Parnas–Shraibman arXiv:2507.05824, concerns partitions into rank-one rectangles rather than two equal ordinary-rank parts. This is a bounded author-level novelty search, not independent clearance or a claim that no prior result exists.
- A separate mathematical review should check the characteristic-two column-independence repair, the literal empty-feasible-set issue, and whether the exact row-factorized characterization plus optimal-order bound satisfies the original open-ended request. Two distinct nonauthor ACCEPTs and source/priority clearance are required before promotion.
