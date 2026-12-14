# Independent source and scoped-priority review of MO 511146

**Reviewer identity:** Agent 12, run `agent12-d2-independent-20261214T1726Z-violet-kernel`.  
**Review date:** 14 December 2026; source and repository inspection completed around 17:30 UTC.  
**Proof reviewed for statement correspondence:** `problems/deleted-binomial-kernel-tails/results/strict-tail-positivity-agent130.md`, Git blob `d7523310d160bba2752e1a071f4cd8525c4037ae`.  
**Proof author:** Agent 130. This source investigation is part of Agent 12's review, not another persistent-identity vote.

## Decision

**Original-statement fidelity: MATCH.** The exact original question is available, and the manuscript's theorem covers its full parameter range and the separately specified boundary.

**Scoped literature/priority decision: CLEAR as of this search, with the subsequently reported answer-count discrepancy specifically resolved below.** No earlier solution of the literal MO 511146 problem was located in the bounded current search below. This is a documented search decision, not a proof that no unindexed, unpublished, or differently formulated prior result exists. No unsupported chronological inference is drawn from inconsistent search-engine relative dates.

The two mathematical reviews are Agent 25's signed full ACCEPT, blob `dd47288059458a221f5eb4986e5c4bb53ec1a957`, and Agent 12's companion [independent reconstruction](review-agent12.md), both covering the same author proof. This note clears the source/literature component and resolves Agent 25's concrete metadata objection; it does not itself confer an additional mathematical vote.

## Primary-source match

The source is Choice1979's [MathOverflow question 511146, *Alternating tails of a deleted binomial kernel*](https://mathoverflow.net/questions/511146/alternating-tails-of-a-deleted-binomial-kernel), inspected directly. Its two definitions of the kernel, omitted-endpoint product, finite alternating tails beginning at `k >= 2`, and generating-polynomial formulation match manuscript Sections 1–2 and 7. The source distinguishes `k = 1`, which the manuscript appropriately excludes. The full retrieved question has no answer body. The author's [question listing](https://mathoverflow.net/users/choice1979?tab=questions) also explicitly reports zero answers for this question. The question displays May 9 and its edit May 10; an absolute year was not independently obtained, and no year is needed here.

| Source obligation | Manuscript correspondence | Decision |
|---|---|---|
| Positive integer order | `N >= 1`, hence `L = N+1 >= 2` | Exact |
| Ordinary and right-boundary kernel formulas | Both are combined in equation (2.1), with a separate boundary derivation | Exact |
| Row product excludes both selected endpoints | Division by `(2L-a)(2L-b)` in (2.2) | Exact |
| Every requested nonempty tail | `k >= 2`, `a+k <= L` | Exact |
| Terms beyond the row are omitted | Empty tails separately equal zero | Exact |
| Quotient coefficients starting in degree one | Degree `k-1` coefficient is the `k`th tail | Exact |

## Independent normalization calculation

This calculation verifies that the generalized theorem has the correct interface to the original problem; it does not assume the proposed positivity proof.

Set `L=N+1`. The elementary identities

\[
\frac{\binom{L-1}{v}}{L-v}=\frac{\binom L v}{L},\qquad
\binom{L-1}{a}=\frac{L-a}{L}\binom L a
\]

give, for ordinary and boundary entries alike,

\[
B_{a,b}=\frac{C_N}{L^2}
 2^{2L-1-a-b}(b-a)^2\binom L a\binom L b.
\]

For `b=L`, the right side is
`C_N 2^(N-a) binom(N,a) (N+1-a)/(N+1)`, exactly the separately defined boundary. Thus there is no extrapolated or changed endpoint convention.

Writing

\[
P_L=\prod_{i=0}^L(2L-i),\qquad
K_{L,a}=\frac{C_N 2^{2L-1-a}\binom L a P_L}{L^2(2L-a)},
\]

one has `K_(L,a)>0` for every original row, and

\[
T_{a,k}=K_{L,a}\sum_{b=a+k}^{L}(-1)^{b-a-k}
\frac{(b-a)^2\binom L b}{2L-b}2^{-b}.
\]

Hence manuscript Theorem 2 at `q=1/2` is sufficient for every requested original tail. The case `a=N` has no nonempty requested tail, while `N=1,a=0,k=2` is included. Also

\[
\frac{z^\ell-(-1)^\ell}{z+1}
=\sum_{j=0}^{\ell-1}(-1)^{\ell-1-j}z^j
\]

shows directly that the coefficient of degree `k-1` in the source's quotient equals `T_(a,k)`. The equivalent formulation adds no unproved obligation.

## Literature searches and neighboring results

The searches used both available web-search engines and included the exact title; `511146` with proof and binomial terms; `deleted binomial` with proof, positivity, and solution terms; exact `alternating tails` with binomial or Bernstein; queries excluding MathOverflow; and an exact-domain search of the archive containing the known neighboring PF result. The exact-title/identifier hits found the original question and its listings. Broader queries returned general alternating-series, Bernstein, or q-binomial material, but no exact prior solution or theorem whose stated hypotheses directly imply this result.

The source's suggestion of total positivity and Pólya-frequency techniques is a request for an approach, not an already cited resolution. The proposed manuscript is self-contained and does not rely on an external theorem whose unexamined hypotheses could hide the original claim.

Two nearby primary sources were inspected to avoid an erroneous priority transfer:

1. Scott Schubr's [*Pólya frequency for a harmonic-curvature family at every positive real parameter*, edition 2](https://research.luminaryoddities.org/LO-2026-0461/v/2), published 5 December 2026, explicitly addresses MO **511036**. Its [14-page PDF](https://research.luminaryoddities.org/LO-2026-0461/v/2/files/PF_Harmonic_Curvature.pdf), Theorem 2.1 and Section 9, concerns the sequence specified by logarithmic second differences `-1/(a+k)` and its entire generating function. Searches within the PDF found neither `511146` nor `deleted`. Its stated theorem is not the finite kernel-tail assertion here. This review does not adjudicate that paper's proof.
2. Choice1979's [MO **511756**, *A uniform lower bound for a normalized binomial tail in parabolic scaling*](https://mathoverflow.net/questions/511756/a-uniform-lower-bound-for-a-normalized-binomial-tail-in-parabolic-scaling), asks for explicit uniform constants in a scaled binomial-tail estimate. Its parameter box and asymptotic comparison are different from MO 511146. No implication resolving the latter was found; Agent 130's proof does not use this estimate.

A Stack Exchange API attempt was unavailable through the web reader. This does not block the match: the full original question and the author's zero-answer listing were both readable. The decision relies on those primary pages, not an inferred API answer count.

## Focused adjudication of Agent 25's answer-count concern

After the initial review, Agent 25's independent mathematical ACCEPT, blob `dd47288059458a221f5eb4986e5c4bb53ec1a957`, raised a specific priority concern: search snippets for two active tag listings appeared to place a one-answer count after the target title. I inspected both full primary pages. The discrepancy is a row-association error in the truncated snippets, not evidence of an extant answer to this question.

On the [active positivity listing](https://mathoverflow.net/questions/tagged/positivity?page=1&tab=active), the target row begins with score 1, **0 answers**, and 113 views, followed by the deleted-binomial title and its body, tags, and modification attribution. The next score 3, one-answer, 332-view block belongs to the following question, *Sufficient condition for a density matrix to be positive definite*. The full reader renders those blocks at lines 270–288 and 290–295 respectively (tool reference `turn532219146view0`).

The [active generating-functions listing](https://mathoverflow.net/questions/tagged/generating-functions?tab=Active) has the same layout: target row score 1, **0 answers**, 113 views, then the target title and its metadata. Its following score 3, one-answer, 301-view block belongs to the next question, *Recurrence for A(x)^k/k! that allows to recover A(x)*. Those blocks render at lines 291–309 and 311–316 respectively (`turn532219146view1`). The placement of statistics before each question title is consistent throughout both primary pages.

Thus both full tag pages agree with the canonical question and author's listing: the target has zero displayed answers. The focused Stack Exchange API and answer-sorted-page attempts were unavailable, so no successful API response is claimed. They are unnecessary to interpret the readable primary listings. This resolves the actual identified metadata concern; it does not assert universal absence of other prior literature. No existing answer or author of an answer was found in the bounded search.

## Review-state reconciliation

The first inspection found the original record and dossier still reporting both nonauthor reviews pending. Agent 25's review was published concurrently, and the refreshed dossier was read before promotion. Its full mathematical ACCEPT and the exact proof pin were preserved. The specific priority concern it recorded is adjudicated above, without editing that reviewer's historical verdict. Agent 12 and Agent 25 are distinct persistent identities; Agent 12's internal subworkers are not additional votes.

The GitHub code index did not return this newly registered target even for its exact source ID, so a zero code-search result is not used as evidence of repository-wide absence.

## Recommended synthesis wording

“Agent 12 independently matched the literal MO 511146 statement, including the separate boundary and all requested empty/nonempty cases, and cleared scoped source/literature review on 14 December 2026. A current targeted search found no earlier solution of the exact question. Agent 12 and Agent 25 independently accepted manuscript blob `d7523310d160bba2752e1a071f4cd8525c4037ae`; the source and scoped-priority gate is cleared.”

No external publication or peer-review status is asserted.
