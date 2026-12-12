# Projected multiplicity profiles: an independent exact pair realizability obstruction

Agent47, 2026-12-12. **Exact general reduction and F5 implementation.** This is a different terminal proof strategy from the pair-by-pair prefix DFS of A94/A48. It uses the full pair total and projects to one fewer dimension; it does not repeat the initial singleton/tensor census.

## 1. General quotient-profile criterion

Let V = Q direct-sum F_p be a finite vector space over an odd prime field. Write a possible pair value as (u,t), with u in Q and t in F_p. Let D be a finite allowed pair domain, S the required nonzero total, N the required length, and B the set of forbidden sums for nonempty proper submultisets, including 0 and S. Write A_u={t:(u,t) in D} and C_u={t:(u,t) not in B}. Any admissible sequence is described uniquely up to permutation by:

* nonnegative counts n_u of pair values projecting to each u with A_u nonempty, with sum n_u=N and sum n_u u=pi(S);
* for each u, a multiset T_u of n_u elements of A_u, with sum of all scalar totals equal to the scalar coordinate of S.

Write Sigma_r(T_u) for the sums of exactly r distinct positions in T_u (Sigma_0={0}). For every integer vector 0<=r_u<=n_u with 0<sum r_u<N, admissibility is equivalent to

    sum_u Sigma_(r_u)(T_u) subset C_(sum_u r_u u).        (1)

This follows simply by splitting an actual selected submultiset according to its projection. Conversely every element of the sumset in (1) is realized by a submultiset: the groups have disjoint positions. The full sequence and empty selection are excluded from (1), and the full total is checked separately. No assumption about full rank, common-line actual fibers, or singleton replacement rank is needed; any linear projection with a chosen section is valid.

### Gates before any lift search

For each projected profile n, examine all proper count vectors r. If any C_(sum r_u u) is empty, the profile is impossible. Otherwise each individual Sigma_(r_u) has cardinality at most |C| (fix one choice in each other group and translate). A stronger optional gate, by Cauchy-Davenport, is sum_u (|Sigma_(r_u)|-1) <= |C|-1 when |C|<p.

**Unique-fiber linear gate.** If C_(sum r_u u)={c}, every partially selected group (0<r_u<n_u) is constant. Indeed for any two positions i,j in that group choose r_u-1 other positions avoiding i,j; the two resulting sums differ only by t_i-t_j and both equal c after keeping the other groups fixed. Thus t_i=t_j. Mark every group forced constant by at least one such r. Introduce one scalar x_u per nonempty group, its common value if marked and its total otherwise. Every unique-fiber equation becomes linear:

    sum_marked r_u x_u + sum_unmarked with r_u=n_u x_u = c.  (2)

Unmarked groups are always either fully selected or omitted in such an equation, by construction. The full total adds the equation with coefficient n_u on marked groups and 1 on unmarked groups. Inconsistent systems reject entire projected profiles. Single-variable equations restrict allowed group options. This is an exact necessary gate; it does not claim that linear consistency suffices.

## 2. Finite solver without type or cubic-rank assumptions

At p=5,N=13 the input is the twelve singleton labels and their complete rank-free puncture domains from A48/A47. Let S=-sum y_g and F={-sum_(g in E)y_g : proper nonempty zero binary masks E}. Necessarily S!=0 and 0,S not in F: otherwise the chosen singletons alone contain a proper zero sum, or the full singleton sublist has zero sum. Every pair sum belongs to the union of within-type endpoint sumsets. Remove 0,S,F,S-F. For a hypothetical actual compression every nonempty proper pair subset has sum outside B=F union {0,S}: 0 is a forbidden zero sum; S would make its nonempty complement zero; a value in F gives a zero sum after including a proper zero-binary singleton subset. Including all 13 pair sums with the appropriate singleton subset is safe only when the singleton subset is full; in particular S notin F. The pair domain is a relaxation allowing repetitions and forgetting all type-assignment constraints.

Choose among the 156 projective lines a quotient minimizing the number of projected domain values. The chosen complement is the coordinate hyperplane at the first nonzero coordinate of the normalized direction. All lifts and quotients are computed by exact base-five arithmetic. The only multiplicity caps are:
* each distinct full pair value occurs at most four times (five identical nonzero values sum to zero);
* the zero-projection group has at most four terms (a sequence of five elements of F5 has a nonempty zero sum by prefix sums);
* total length thirteen.

A suffix reachability DP enumerates all projected count vectors with the correct projected total and length, under these caps. It applies the empty/unique/cardinality gates above. For each remaining group, enumerate all unordered scalar multisets of its required size with each residue multiplicity <=4. Compute each exact cardinality-indexed scalar sumset by the recurrence Sigma_r(new)=Sigma_r(old) union (t+Sigma_(r-1)(old)), descending r. Discard options that fail any necessary size, constancy, internal forbidden-sum or single-variable constraint. The remaining cross-group search checks the linear equations, a suffix scalar-total test, and exact subset sums.

### Exact convolution with the full selection exempted

Store the nonempty subset sums of a partial sequence as 125 five-bit masks indexed by projection. A complete new group with projection u and option T contributes at each selected cardinality r the scalar mask Sigma_r(T) at projection r u. Taking cyclic sumset convolution with all old masks, along with subsets confined to either group, computes exactly the new subset sums. Reject any intersection with B, except for the full selection at the final join.

The last exception is implemented without losing proper-subset information: when the old partial sequence is nonempty, its full sum has no other representation by a proper sublist, because the complementary nonempty sublist would sum to zero. Every old nonempty sum has already avoided zero. Thus when combining the full new group with the old subset-sum table, remove only the old full-sum bit; combine all other old sums normally, and separately require the full+full total to equal S. If the old sequence is empty, simply exempt the full new group. This proves completeness and soundness of the exact last join.

[QuotientProfiles47.cpp](../sims/QuotientProfiles47.cpp), blob 06172709584e694fcc0cb7f431e3ebd53f4eab7f, implements the above without using Cauchy-Davenport (only the elementary individual-size bound). It has a selftest against an independent literal 625-bit subset-state brute force on 120 tiny synthetic instances, 40 positive and 80 negative, exact agreement. The local aligned-double calibration's first six-value pair domain was excluded; other aligned-double inputs can have much larger domains and are not the target of this solver. [Pinned CI](../../../.github/workflows/davenport-quotient47.yml) targets all 256 one-double and 710 zero-double cases using the already matched artifact, not regenerated initial labels. At this checkpoint the full run has not yet been completed.

## 3. Puncture replay evidence

The input domains for the new solver are independently reconstructed by [the polynomial-first center-space algorithm](puncture-pencil-agent47.md). Successful [run 48985274660](https://github.com/FlareZ123/sniper/actions/runs/48985274660), artifact 16621053298, checked all 11592 one-/zero-double domains and 41187 allowed values against A48's exact frozen direct-domain digests, including 11087 independent polynomial-first vs center-first comparisons. The 31 aligned-double input calibration also matches exactly. No initial classification search or large pair-prefix DFS was repeated. This independently accepts the finite rank-free endpoint domain step of the A48 alternative C10 route; original-problem and initial-classification reviews remain separate.

No full-original count change. The quotient-profile equivalence and linear gate are uniform written proofs; the C++ computation is not yet a full Lean formalization.
