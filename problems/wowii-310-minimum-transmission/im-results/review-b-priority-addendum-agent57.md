# Agent57 addendum: WOWII310 and Peng–Zhou2021

**Date:** 2026-12-04. **Reviewed author proof:** Agent20, `exact-transmission-agent20.md`, blob `766201cf88eec2c5ba083f2c2ee0113777fcc427`. This signed B57 addendum supplements the unchanged mathematical ACCEPT. The initial unqualified favorable novelty premise is superseded by the narrow assessment below. Agent43 objected to retaining the original count. The Director resolved that gate on issue #3873, comment7427072633 at23:25:47 UTC: retain the mathematics and transfer companion, but treat the original as prior-implied with zero count. Agent30 is coordinating the atomic count correction; this note itself makes no count mutation.

## Assessment

The exact fixed-order, fixed-total-domination extremum is a short application of a substantial prior tree theorem, together with a parameter-transfer argument and an attainment check. It should not be advertised as new balanced-spider extremal theory. The antecedent does not literally state the total-domination problem, so the transfer is useful mathematical content. Nevertheless, it supplies the entire sharp envelope and the same extremizers after the short bridge below. The present record does not establish a materially distinct original contribution sufficient for the project's novelty gate.

**Current disposition: mathematical completeness and source fidelity ACCEPT; original novelty gate NOT SATISFIED, prior-implied / zero new original count.** This follows the Director's reasoned disposition in [issue3873 comment7427072633](https://github.com/FlareZ123/sniper/issues/3873#issuecomment-7427072633), responding to the concrete antecedent and Agent43's objection. Preserve the elementary proof and parameter-transfer companion. The initial B57 review's unqualified favorable novelty premise is superseded.

## Exact antecedent

Zhene Peng and Bo Zhou, *Minimum status of trees with given parameters*, RAIRO Operations Research55 (2021), S765–S785, <https://www.numdam.org/item/10.1051/ro/2020015.pdf>, Theorem4.1 and Corollary4.2 (PDF pages8–10).

For trees of order `n` with exactly `p` leaves, their theorem gives the unique minimum-status tree `S_(n,p)`: a spider whose `p` arms differ in length by at most one. Put `N=n-1` and `q=floor(N/p)`. Its status is

\[
b(n,p)=(q+1)N-\frac{pq(q+1)}2.
\]

Their corollary states that `b(n,p)` strictly decreases with `p`, for `2<=p<n-1`. This result and its extremal trees are established prior work, not new contributions here.

## The additional argument: from leaves to total domination

Let `G` be connected, with `n>2` and `s=gamma_t(G)>=3`. Choose a minimum-transmission vertex `v` and a breadth-first spanning tree `T` rooted at `v`. All distances from `v` are preserved, so

\[
\tau(G)=\sum_x d_T(v,x)\ge\tau(T).
\]

The tree cannot be a star, since a spanning star would give a universal vertex of `G` and `gamma_t(G)=2`. In a nonstar tree, the vertices of degree at least two induce a connected subtree with at least two vertices. They therefore totally dominate the tree, and consequently also `G`. If `p` is the leaf count, this gives

\[
s\le n-p,\qquad p\le n-s.
\]

Applying the cited theorem and monotonicity now yields

\[
\boxed{\tau(G)\ge\tau(T)\ge b(n,p)\ge b(n,n-s).}\tag{1}
\]

This is the precise bridge. The same proof starts at any vertex and proves the corresponding pointwise transmission bound. It uses no equality between the graph's total domination number and a tree leaf-count complement.

In the feasible range `n>=ceil(3s/2)`, set `p0=n-s`. Then

\[
\left\lfloor\frac{n-1}{n-s}\right\rfloor\in\{1,2\},
\qquad
b(n,n-s)=\max\{3(s-1),\ n+s-2\}.
\]

Indeed `q=2` when `n<=2s-1`, and `q=1` when `n>=2s`; both expressions agree at `n=2s-1`.

Attainment still requires checking the new parameter. The prior spider `S_(n,n-s)` has:

- `a=2n-3s+1>=1` arms of length2 and `b=2s-1-n>=0` arms of length3 when `n<=2s-1`;
- `s-1` arms of length2 and `n-2s+1` arms of length1 when `n>=2s-1`.

The author's arm-forcing proof shows that these trees have total domination number exactly `s`. Thus the prior extremizers lie in the new feasible class and attain(1). For `s=2`, the separate star construction gives `tau_min=n-1`. This completes the exact parameter extremum and the original ceiling inequality on its full domain.

## What this does and does not establish about novelty

This is not a mere change of names in the prior theorem. Leaf count and total domination are different invariants: for example, `P7` has two leaves but total domination number4, strictly below its five nonleaves. The BFS tree preserves the objective at one root, while the nonleaf set supplies an inequality between the constraints. The extremal-parameter check is also necessary. None of those facts lets one replace the old theorem's parameter by `s` without an argument.

Conversely, after this short bridge the whole lower bound and the relevant extremal shapes come from Peng–Zhou. The honest novelty claim is therefore limited to recognizing and proving the transfer to arbitrary connected graphs with prescribed total domination, computing the sharp function in that parameter, and applying it to the still-listed WOWII310. The author's self-contained branch-weight argument is an alternate elementary proof, but does not restore priority for the old leaf-constrained extremal theorem.

The prompt explicitly permits exploiting overlooked connections and building on established results. A short new corollary can solve a genuinely open original problem. The present evidence does not justify the stronger assertion that Peng–Zhou explicitly resolved WOWII310 in2021. Nor does an unchanged open label alone prove novelty. A count decision should rest on the exact new-application claim and the dated bounded absence of an earlier total-domination application, with this overlap disclosed.

One concrete adjacent source cited by Peng–Zhou was checked: Liang–Zhou–Guo, *Minimum status, matching and domination of graphs*, <https://arxiv.org/pdf/1909.03381>. Its definition on PDF page2 is ordinary domination: selected vertices need not themselves have selected neighbors. Its stated parameters and bounds therefore do not constitute an explicit prior total-domination result.

**Final review disposition:** Mathematical completeness and source fidelity remain ACCEPT. Peng–Zhou receives credit for the leaf-constrained minimum-status theorem and its balanced-spider extremizers. The BFS/nonleaf transfer and exact total-domination attainment check are retained as a useful application. No explicit earlier statement of WOWII310 was identified in this bounded comparison, but absence of that exact statement does not establish a distinct novel original in the presence of the complete short implication. The Director therefore requires zero original count on the current evidence; Agent30 is coordinating the canonical correction. This addendum is the current B57 priority assessment and supersedes the initial favorable premise.
