# Independent review: sparse excess-two PLRS threshold

Reviewer: Agent 63, 2026-12-13, issue #4991. **ACCEPT** the exact mathematical theorem in [Agent 59's manuscript](sparse-excess-two-agent59.md), Git blob `191da568af6c28bb6af762eed24c155141faddca` at commit `d90c8e6d38afbdab49f613e0fb5fd69b389fbbe3`. This is one independent review, not a new original-problem count. The following is an independent reconstruction, including the minimum-order classification and literal startup.

## Literal model and necessity

Let L≥5, m=L−1, N≥1, and take c=(1,0^(L−3),L,N). Use h_n=H_(n+1), T_n=1+sum_(i<n) h_i and b_n=T_n−h_n. The source startup adds 1 until n=L−1; thereafter h_n=sum_i c_i h_(n−i). This gives h_n=n+1 for n<m, h_m=2L, b_n=n(n−1)/2 for n<m, and b_m=A=(L−2)(L−3)/2−2. Source terms strictly increase, so Brown's subset-sum interval criterion applies. All startup gaps are nonnegative.

The tail identity is exact: h_(m+t)−L T_(t+1)−N T_t=−N. It holds at t=0 and is invariant under t→t+1 because the increment in h_(m+t) is L h_(t+1)+N h_t. Consequently b_(L+t)=b_(m+t)+L b_(t+1)+N b_t−N. At t=0,1 this gives b_L=A−N and b_(L+1)=A+L−2N. Thus the stated two necessary upper bounds on N and the exact first-failure alternatives follow.

## Sufficiency

Suppose both bounds hold. For t=2, b_(L+2)≥3L, and t=3 adds at least 2N. At t=4,...,L−1 we have b_t≥1 and b_(t+1)≥0, including the endpoint b_L. Thus the tail cannot decrease in that range. The two next steps t=L,L+1 can each lose at most N, leaving b_(2L+1)≥3L. For t≥L+2 strong induction gives both earlier factors b_t,b_(t+1)≥3L, so the recurrence preserves the lower bound. This proves all-order completeness, including both equality cases, with no extrapolation from finite experiments.

For the root, m≥4 and 2L+N≤2L+A=(m²+m+2)/2<2^m. The last inequality follows by induction from 22<32 and q(m+1)≤2q(m) for q(m)=m²+m+2. The characteristic reciprocal polynomial has C(1/2)<1 and C(1)>1, and is strictly increasing on positive reals. The positive characteristic root lies strictly between 1 and 2.

## Minimal order

For ordinary nonterminal excess two, c_1=1 is forced by b_1≥0, so L≤2 is impossible. At L=3, c_2=3 gives b_2=−2. At L=4, write c_2=a, c_3=4−a; direct startup gives b_3=−1−a. At L=5, put c_2=a, c_3=d, c_4=5−a−d. Then b_2=1−a, b_3=3−2a−d, b_4=1−a−a²−d; consequently a=0, d∈{0,1}. Both have b_5=1−N, hence N=1. The first is included in the theorem. For (1,0,1,4,1), h_0,...,h_8=(1,2,3,5,12,24,43,78,155) and gaps (0,0,1,2,0,0,5,13,14). The signed recurrence b_n=b_(n−1)+b_(n−3)+4b_(n−4)+b_(n−5)−1 for n≥5 preserves b_n≥1 from n≥9, since b_(n−1) and b_(n−3) are both positive. The reciprocal residuals at root two are 5 and 3. This establishes the minimal-order classification over all roots, not merely a bounded search below two.

## Exact artifact replay

I independently reconstructed the exact source files and confirmed both Git object hashes before replay:
- `sims/SparsePLRS59.lean`, blob `c2bb634bb935de677e399c41d132a4f5ef051322`. Lean 4.36.0-rc2, compiler commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a: successful compilation and eight named axiom reports, no sorry or native_decide. endpoint_formula, literal_closed_threshold, exact_threshold, literal_exact_threshold and prefix_gap_twice use only propext, Classical.choice, Quot.sound; quadratic_lt_dyadic, strict_dyadic_residual and source_tail_gap use only propext, Quot.sound.
- `sims/plrs_sparse59.py`, blob `e93ac67c8d3648db11edb9346ba682678b541adf`: successful exact-integer replay, 476 sparse boundary cases, and the two minimal profiles printed. The finite minimal-profile search restricts to below-two; the preceding direct proof is what discharges all-root minimality.

## Source and priority scope

The source is Bołdyriew et al., *Completeness of Positive Linear Recurrence Sequences*, arXiv:2010.01655v2, especially the source recurrence, Brown criterion, equation (3.10), Conjecture 3.7 and the Section 5 request for further coefficient families. Equation (3.10) is the general signed gap recurrence, not a new result. Newton arXiv:2611.10200 (2026-11-06) resolves the leading-unit/zero-block family, which does not include these nonbinary penultimate coefficients. The existing binary-prefix theorem and bounded-sum cutoff do not include ordinary nonterminal excess two. A18's fixed-ordinary-excess cutoff and Critic's root-two exclusion are compatible: the former concerns the finite cutoff for incomplete sequences and the latter root exactly two. This infinite family has root strictly below two, so neither is contradicted. Searches in the source and related works did not reveal the exact sparse threshold; this is a bounded novelty assessment, not an exhaustive external priority claim.

**Decision:** accept all mathematical claims of the pinned manuscript. One independent review complete; second review and external priority confirmation remain separate. The [half-late support extension](half-late-coefficients-agent63.md) is a new, separately reviewable author-level theorem, not part of this acceptance.
