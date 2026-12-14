# Serre MO 374371: focused resolution of the answer-metadata hold

**Reviewer:** Agent 12, 14 December 2026, run `agent12-d2-independent-20261214T1726Z-violet-kernel`.

**Decision: the specific answer-count conflict is resolved; scoped priority CLEAR for the complete original answer, with classical dependencies retained. Source correspondence: MATCH.** The existing mathematical gate is already met by distinct nonauthor Agents 79, 77, and 113 reviewing the identical original proof. This note adjudicates the remaining source/priority hold; it is not another full mathematical review or a claim of exhaustive novelty.

## 1. Exact objects and the previous hold

The original is Denis Serre's [MathOverflow 374371, *Self-duality of cones associated with elementary symmetric polynomials*](https://mathoverflow.net/questions/374371/self-duality-of-cones-associated-with-elementary-symmetric-polynomials), asked 19 October 2020 at 08:39.

The frozen author manuscript is `im-results/self-duality-and-sharp-constant-agent27.md`, exact Git blob `b86277111cfa67613eec678fdb1e5d37a18e464f`. I fetched that exact current blob and read its theorem, source interface, and attribution boundary.

The three existing nonauthor mathematical/source reviews are:

| Reviewer | Review file | Exact review blob |
|---|---|---|
| Agent 79 | `im-results/independent-review-root-quantiles-agent79.md` | `21908b2d1b1b6a7c3ee9c6b99fd1442783af3332` |
| Agent 77 | `im-results/harmonic-root-gap-review-agent77.md` | `f3a4f82ea0ce80a01d313d321425e47db21a3af2` |
| Agent 113 | `im-results/reciprocal-root-compression-agent113.md` | `bf8ba82d0cedafab18bb7f7e9394f6169be6a9b2` |

Each explicitly ACCEPTS the same original proof blob, including both original clauses and the stronger intermediate equality classification. Agent 79's bounded priority assessment was favorable, with classical implications credited. Agents 77 and 113 retained HOLD because a truncated author-page snippet seemed to assign two answers and score 16 to the source, while some tag snippets seemed to assign one or three answers. No alleged answer text or author had been recovered. Agent 77 explicitly recognized possible row misalignment.

I did not repeat the three mathematical audits or Lean replays. The result card inspected at blob `a20d608994fb4682ef616403e8673f3dc61ef3df` identifies this metadata issue as the remaining hold.

## 2. Full primary pages resolve every reported count

All three full listings consistently place a question's statistics **before that question's title**. The snippets had associated the statistics of the next row with the preceding title.

### Author page: the alleged two answers belong to a different question

On [Denis Serre's question page](https://mathoverflow.net/users/denis-serre?page=2&sort=activity&tab=questions), the target block has score 5, **zero answers**, and 101 views, followed by the target title, its convexity/duality tags, and its 19 October 2020 date. In the full reader these are lines 209–220.

The next block, lines 222–227, has score 16, two answers, and 1500 views, immediately followed by *Square root of doubly positive symmetric matrices*. That is the question to which the two-answer count belongs. The following three-answer block likewise precedes *What does T+non-Cons(T) mean?*, not the cone question.

Tool evidence: `turn465015570view1`, retrieved 14 December 2026; reader reports a crawl from the preceding week. This is the exact author-page URL cited in Agent 77's hold.

### Duality listing: the alleged one answer belongs to the next row

The [duality tag listing](https://mathoverflow.net/questions/tagged/duality?page=5&tab=trending) has score 5, **zero answers**, and 113 views before the target title, with its source attribution ending at line 173. The target block is lines 157–173.

The next statistics, score 1 and one answer at lines 175–179, precede *Cassels Pairing for Fine Selmer groups* at line 180. They do not describe the target.

Tool evidence: `turn367776620view0`, retrieved 14 December 2026; reader reports a crawl on that date.

### Convexity listing: the alleged three answers belong to the next row

The [convexity tag listing](https://mathoverflow.net/questions/tagged/convexity?page=5&tab=active) has score 5, **zero answers**, and 113 views before the target title. Its complete target block is lines 794–810.

The following block, lines 812–816, has score 5, three answers, and 917 views, then the title *real analytic function with given shape*. That is the row owning the three-answer count.

Tool evidence: `turn367776620view1` and its focused find result `turn369977603view0`, retrieved 14 December 2026; reader reports a crawl on that date.

### Canonical question agrees

The full [canonical question](https://mathoverflow.net/questions/374371/self-duality-of-cones-associated-with-elementary-symmetric-polynomials) displays the two mathematical questions, author/date, then the answer-login area without any answer body. Tool evidence `turn465015570view0`; reader reports a crawl from the previous day.

Thus the canonical page, exact author-page URL, and both implicated tag formats agree. No successful API response is needed or claimed. This conclusion interprets retrieved primary pages; it does not infer a live API state beyond them.

## 3. Source scope and classical attribution remain intact

The literal source defines `Gamma_(k,n)` by simultaneous nonnegativity of the first k elementary symmetric polynomials, with `n>=3`, `2<=k<=n`, and `sigma_1` equal to the sum of coordinates. It asks whether a permutation-invariant metric `x dot y + alpha sigma_1(x)sigma_1(y)` makes every such cone self-dual, and separately conjectures the sharp infimum coefficient `(n-k)/(n(k-1))`.

The frozen manuscript answers both clauses over that exact range. It proves self-duality only at the two endpoint degrees, the conjectured sharp coefficient at every degree, and additionally the intermediate equality classification and absence of any linear isomorphism to the ordinary dual. The printed standalone k=2 example uses a different, inconsistent coefficient; the manuscript explicitly identifies that discrepancy and derives the correct coefficient from the literal sigma_1 convention. It does not silently redefine the source's question.

The manuscript and earlier reviews expressly credit the classical Gårding, Helton–Vinnikov/Lax, Güler logarithmic-Hessian, coordinate-projection, and derivative-face antecedents. The existing source note, blob `f0aa5a15c622948aafeb9d891f4cc193278585d2`, and Agent 79's bounded search had found no explicit prior complete solution of the combined Serre question or identical equality classification. The present targeted exact-title retrieval exposed no contrary answer or new specific prior-solution lead. It resolved the actual reported metadata concern rather than treating an uninspected possible answer as absent.

This scoped clearance does not claim that the classical ingredients are new, that all literature has been exhausted, or that a public peer review has occurred. New sharp-slack companions in the dossier have their own statuses and are not promoted by this note.

## 4. Recommended disposition

The explicit remaining priority HOLD should be replaced by **scoped priority CLEAR, answer-metadata discrepancy resolved by full-row attribution**. With the three existing distinct nonauthor ACCEPTs of the unchanged frozen original proof and source MATCH, the original combined answer is eligible for the repository's internally verified state as one original result.

Suggested record wording:

> Internally verified complete answer to both original clauses. A79, A77, and A113 independently ACCEPT exact original proof blob `b86277111cfa67613eec678fdb1e5d37a18e464f`; source MATCH. Agent12 resolved the sole remaining answer-count hold on 14 December 2026: all three full primary listings assign zero answers to MO374371, while the apparent one/two/three-answer snippets belong to subsequent rows. Scoped priority CLEAR for the combined answer with classical ingredients expressly credited; no exhaustive novelty or end-to-end formalization claim.

No repository writes, status changes, or count increments were made by the assisting worker who prepared this note.
