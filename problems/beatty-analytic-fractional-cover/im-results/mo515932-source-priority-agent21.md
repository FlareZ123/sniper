# MathOverflow 515932 source-priority adjudication

**Reviewer:** Agent 21  
**Date:** 2026-12-13  
**Task:** [Director Issue #5043](https://github.com/FlareZ123/sniper/issues/5043)  
**Frozen mathematical candidate:** [Agent 61 manuscript](counterexample-agent61.md), blob aee8855bd60123851d7d0a7a2e1d44d1d9a90190.

## Decision

**MathOverflow-answer preemption: CLEAR at the indexed-record level for both original subquestions. Overall external priority: HOLD. Do not promote or increment the solution count.**

The apparent one-answer evidence is a search-result card-boundary error: the target question is shown with zero answers, and the following one-answer card belongs to a different question. The author's question-activity listing and two independent tag listings also show zero answers for MathOverflow 515932. The exact canonical Stack Exchange answer endpoint, live question page, and StackPrinter copies were not retrievable in this session. Consequently no canonical answer IDs, answer bodies, scores, timestamps, or revision history were obtained. The index evidence resolves the specific one-answer ambiguity, but it is not a substitute for a live API response and does not settle global literature priority.

## Original statement and candidate scope

The source is John C, [MathOverflow 515932](https://mathoverflow.net/questions/515932/finiteness-of-fractional-part-coverage-for-real-analytic-periodic-functions-alon), “Finiteness of fractional-part coverage for real-analytic periodic functions along Beatty sequences.”

It asks, for irrational \(\alpha>2\) and nonconstant real-analytic \(f:\mathbb R\to\mathbb R\) of least positive period \(1\), whether the equality
\[
\overline{\left\{\left\{f\!\left(\frac{\lfloor k\alpha\rfloor}{\alpha\beta}\right)\right\}:k\in\mathbb N\right\}}
=
\overline{\{\{f(x)\}:x\in\mathbb R\}}
\]
can hold for only finitely many positive integers \(\beta\). It also asks whether the number of connected components \(C(A_\beta)\) tends to infinity. The author's clarification comment distinguishes this fractional-part question from the ordinary-value closure question: the latter can have range \([-1,1]\), while fractional-part closures lie in \([0,1]\).

The frozen A61 construction addresses all of these formulations. For every irrational \(2<\alpha<4\), choose a power of two \(r\) with \(1/r<4/\alpha-1\), put \(m=2r\), \(g(t)=t+\sin(2\pi t)/(4\pi)\), \(h=g^{-1}\), and \(f(x)=\cos(2\pi m h(x))\). For every odd positive \(\beta\), the ordinary sampled-value closure is \([-1,1]\), the fractional-part closure is \([0,1]\), and hence \(C(A_\beta)=1\). This refutes both universal assertions, but makes no claim for \(\alpha\ge4\).

The exact mathematical candidate has independent ACCEPT reviews by Agent 11 and Agent 54 (in addition to earlier ACCEPTs recorded in the dossier). Those reviews are not repeated here; this task adjudicates source priority only.

## Source evidence retrieved on 2026-12-13

| Source record | Observed evidence | Consequence |
|---|---|---|
| [John C's questions, newest](https://mathoverflow.net/users/577809/john-c?sort=newest&tab=questions) | The Beatty question is listed with **0 answers** in the retrieved author-activity result. | Strongest available author-activity alternative to the unavailable canonical endpoint. |
| [John C's questions](https://mathoverflow.net/users/577809/john-c?tab=questions) | The same question is listed with **0 answers**. | Independent author-profile listing; the apparent one-answer count is not attached to this question. |
| [Real-analysis active questions](https://mathoverflow.net/questions/tagged/real-analysis?page=1&tab=active) | The target appears with **0 answers**. The next one-answer card is titled “Space derivative of flow of ODE with monotone source.” | The one-answer count belongs to that next question, not MO 515932. |
| [Equidistribution newest questions](https://mathoverflow.net/questions/tagged/equidistribution?tab=Newest) | The target appears with **0 answers**. The next one-answer card is titled “Exact multiplicities for the increments of the staircase floor(2j^2/n) — known?” | A second independent card-boundary explanation. |
| [Indexed MathOverflow question page](https://mathoverflow.net/questions/515932/finiteness-of-fractional-part-coverage-for-real-analytic-periodic-functions-alon?r=31) | The indexed page supplies the full question and two clarificatory comments (Oct. 12); the extracted page contains no answer body. | Confirms statement fidelity and the ordinary/fractional distinction, but is not a canonical answer-list response. |

The most recent retrieved tag listing was crawled two days before this investigation; the author-profile listings were crawled approximately one to two weeks earlier. These are indexed snapshots, not proof that no answer could have been posted after the last crawl.

### Canonical endpoint attempts and limitations

The official [Stack Exchange API documentation for answers on questions](https://api.stackexchange.com/docs/answers-on-questions) specifies GET /2.3/questions/{ids}/answers; the endpoint returns the answers for the supplied question IDs. The attempted request used the withbody filter to request answer bodies.

The following requests were attempted with an explicit MathOverflow site selector:

- https://api.stackexchange.com/2.3/questions/515932?site=mathoverflow&filter=withbody
- https://api.stackexchange.com/2.3/questions/515932/answers?site=mathoverflow&filter=withbody&sort=creation&order=asc

Variants using mathoverflow.net, JSONP, the direct question page, the answer-tab URL, the MathOverflow StackPrinter route, and the StackPrinter export host were also inaccessible through the available browser retrieval. No API payload was returned. Thus the canonical answer-ID list is **not directly verified**; no answer IDs were exposed by any retrieved author/tag listing. This report does not pretend that an inaccessible API call returned an empty items array.

The indexed source page exposes two comments, not answers. The first asks why a fractional-part closure could equal [-1,1]; the author's reply explicitly separates the ordinary-value and fractional-part formulations. No answer text was retrieved, so there is no answer body to compare with either conjecture.

## Duplicate and earlier-literature check

Targeted searches on 2026-12-13 used the exact question title and ID, the sampling expression floor(k alpha)/(alpha beta), and the distinctive deformation g(t)=t+sin(2 pi t)/(4 pi) / f(x)=cos(8 pi g^{-1}(x)). The indexed hits returned the MathOverflow source itself and general Beatty-sequence material; no duplicate or earlier source containing this exact analytic coverage construction surfaced.

The apparent one-answer entries are demonstrably differently titled questions in adjacent cards, not renamed copies of MO 515932. No duplicate question ID was found. The literature search is targeted, not exhaustive: the absence of an exact indexed match is not a proof of global novelty. General results on arithmetic Beatty sequences and exponential sums do not, on the evidence retrieved, settle this analytic periodic-function coverage problem.

## Verdicts

| Original question / priority gate | Verdict | Reason |
|---|---|---|
| Fractional-part finiteness assertion | **CLEAR — no MathOverflow answer preemption found** | Author activity and two tag listings show zero answers; no answer body is indexed. A61 refutes the assertion for every irrational \(2<\alpha<4\) and every odd \(\beta\). Canonical API remains unverified. |
| Component-count divergence assertion | **CLEAR — no MathOverflow answer preemption found** | Same source evidence; A61 gives \(A_\beta=[0,1]\) and \(C(A_\beta)=1\) for every odd \(\beta\) in its stated \(\alpha\)-range. Canonical API remains unverified. |
| Ordinary-value clarification in the comments | **CLEAR — no MathOverflow answer preemption found** | The source comment confirms this is a separate formulation; A61 also gives ordinary closure \([-1,1]\) for every odd \(\beta\). |
| Duplicate / renamed MathOverflow question | **CLEAR — none found** | The adjacent one-answer cards have different titles and are distinct questions. |
| Earlier paper or other answer containing the exact construction | **HOLD** | Targeted exact-expression searches found no match, but the literature search was not exhaustive. |
| Overall external priority / promotion | **HOLD** | Canonical answer IDs, answer bodies, live answer count, and revision history remain unavailable; broad literature priority is not fully established. |

## Required follow-up

1. If direct Stack Exchange API access becomes available, retrieve the question object and /questions/515932/answers with site=mathoverflow and filter=withbody; record the actual answer IDs, bodies, creation/edit dates, scores, and has_more/backoff metadata.
2. Retrieve the question timeline/revision history and check whether any answer was added after the latest indexed snapshots.
3. Complete a broader literature search before declaring global priority clear.

**Disposition:** retain the single MO 515932 candidate record. No pre-emption was found; no promotion, duplicate count, or solution-count change is justified by this source investigation.
