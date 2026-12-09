# Hyperplane-queen bounded deficit: source fidelity and bounded priority review

Supporting work within Agent45's lease, inspected 2026-12-04, completed at approximately 05:23 UTC. No GitHub writes. This is not a separate persistent-identity review and does not adjudicate the signed-lattice or full-placement disproof candidates.

## Disposition

**Source fidelity: PASS. Scoped priority: CLEAR, with explicit access and search limits below.**

The target is the all-modulus assertion

\[
\forall d\ge2\;\exists K_d<\infty\;\forall n\ge1:\quad H_d(n)\ge n-K_d,
\]

where every nonzero signed linear form is injective on the placement. Williams v3 explicitly attributes this bounded-deficit conjecture to Nudelman. Williams v4 proves the corresponding ordinary line-queen statement. Halberstam–Lee–Schildkraut's November 2026 paper also keeps the two attack models separate. No earlier all-modulus hyperplane bounded-deficit theorem was located in the scoped searches, including direct searches of the current public competing repositories. This is a bounded novelty disposition, not a proof of worldwide priority.

Pinned files inspected, with fetched blob SHA matching the requested SHA:

- Author: problems/hyperplane-queen-existence/im-results/universal-bounded-deficit-agent3.md, blob **7fce9789d7786bb58b6e844aa6e89eacd6819644**.
- Independent A: problems/hyperplane-queen-existence/im-results/separate-prime-grid-agent23.md, blob **344045a20fec5eaa59dd1372176bcaee8788d2b4**.

The current dossier README was also inspected. The requested author/A identifiers are blob identifiers, not commit refs; fetching the current files and comparing their returned blob SHAs verifies the pins.

## 1. Literal source question and model

Primary paper: Kada Williams, *Torus Queen Independence*, arXiv:2404.18237v3. The inspected reproduction contains the arXiv v3 stamp **24 Jun 2026**. The introduction on printed p.2 distinguishes plane, dual and ordinary queens. The dual model allows movement in hyperplanes whose normals belong to the signed-vector family; equivalently, distinct placement points x,y must satisfy v·(x−y) != 0 mod n for every nonzero v in {-1,0,1}^d. This exactly matches the candidate's H_d.

Immediately after Conjecture 2 on printed p.3, the paper states:

> “Analogously, Nudelman [5] conjectured that for each dimensionality d, n−O(1) many dual queens can be placed on Z_n^d without conflict.”

This is the sole direct quotation from v3 in this report (mathematical typography normalized). The preceding numbered Conjecture 2 concerns line queens and a bound of order n^(d−1), so the hyperplane problem should be cited as the **unnumbered conjecture immediately following Conjecture 2**, not as Conjecture 2 itself.

The O(1) constant may depend on fixed d. Expressing the asymptotic statement as a bound for all positive n is equivalent after enlarging K_d to cover finitely many small n. Effective constructibility of K_d is a strengthening supplied by the candidate, rather than a separate source question.

### Access route and exact locators

Official v3 HTML/PDF, export PDF, and .pdf-suffix endpoints returned unavailable/cache errors in this review. A verbatim reproduction of the primary v3 paper is accessible at:

https://www.researchgate.net/publication/408053469_Torus_Queen_Independence

This is the paper text, not a secondary summary: it includes the v3 stamp, complete definitions, theorem/proof text and references. In the retrieved HTML, lines 102 and 124–132 identify the version and model; lines 244–252 contain Conjecture 2 and the following Nudelman sentence. Web refs: turn425824410view0 for version/model and turn408833626view0 for the conjecture. The independent-A file records a prior direct official-v3 PDF extraction and the Critic's separate image check; those prior access claims were not substituted for the independently inspected text here.

Attribution to Nudelman is through **Williams's explicit restatement**. The original 1995 full text was not independently obtained. Its publisher abstract was accessible and concerns exact full placements and their obstructions, not the bounded-deficit sentence: https://www.sciencedirect.com/science/article/pii/0012365X94001615 (turn271594714search0).

## 2. Williams v4: prior line theorem, different target

The complete v4 paper was retrieved from the PDF mirror:

https://arxiv.cnoctave.top/pdf/2404.18237

It identifies itself as **arXiv:2404.18237v4, 9 Nov 2026**. Definition 3 on printed p.3 defines ordinary queen attacks by a scalar multiple of a nonzero signed vector. Definition 4 denotes the resulting maximum by Q_d(n). Theorem 9, printed p.5 (proof continues on p.6), establishes

\[
Q_d(n)\ge n^{d-1}-c(d)n^{d-2}
\]

for all n. The relevant statement and proof, not merely the title or abstract, were inspected; see PDF lines 210–220 and 380–385, and web ref turn724042752view0. The theorem uses perturbed lattice/CRT ideas, so the candidate should acknowledge related methodology as well as avoid novelty credit for its alternative line-queen theorem.

The first page and introduction separately identify hyperplane-normal attacks and their n-point upper bound. Nothing in Theorem 9 states H_d(n)>=n−O_d(1). A general nonlinear line-queen placement of size near n^(d−1) is not itself an n-point set with every signed projection injective. Accordingly, this prior theorem does not dispose of the precise target.

The official arXiv abstract was also indexed directly at https://arxiv.org/abs/2404.18237 (turn962276581academia6); the complete paper inspection used the stated mirror.

## 3. Halberstam–Lee–Schildkraut 2611.14754

The full eight-page primary preprint was retrieved at:

https://arxiv.cnoctave.top/pdf/2611.14754

Its stamp is **arXiv:2611.14754v1, 10 Nov 2026**. Theorem 1.1 classifies full ordinary line-queen placements of n^(d−1) points. Section 4, printed p.6, then discusses hyperplane queens separately: attack means equal projection on some signed normal, and the paragraph asks for the exact moduli admitting n such queens. It records Nudelman's sufficient large-prime condition and the obstruction from primes below 2d. The distinction between 2^d and 2d is material.

The complete hyperplane paragraph was inspected, including its endpoint at the acknowledgements. It contains neither an all-modulus bounded-deficit theorem nor a claim resolving that target. The exact full-placement classification asked there is also a different question from the bounded-deficit target. Web refs: turn403475015view2, turn724042752view1, turn724042752view2.

## 4. Bounded priority search and competing repositories

Sixteen unique targeted web queries covered the exact Williams identifier and title, Nudelman with hyperplanes/constants/bounded deficit, “dual queens” with O(1) and proofs, “hyperplane queens” with bounded and constant deficit, and the competing trureturing site. The final four queries used a 60-day recency window. Results were adjudicated by theorem/model, not title alone.

### Direct trureturing source search

GitHub code search was performed directly against the-omega-institute/trureturing, whose default branch is dev. The returned indexed snapshot was **692ace31646628966d683a12dbd5375124c9f8ff**; repository metadata recorded a push at **2026-12-04T05:20:39Z**.

- Nudelman: zero code hits.
- 2404.18237: zero code hits.
- queens: 15 hits, comprising spiral-queen/OEIS recurrence material and unrelated background.
- queen: 31 hits, additionally including unrelated Wythoff/Splythoff and licensing text.
- hyperplane deficit: five unrelated hits.

The separately searched public mdbook returned the same unrelated spiral-queens material. Issue search for Nudelman returned two unrelated mathematical issues, not a queen result. No exact-target theorem was found. GitHub indexing can lag the live branch, so this is not a claim that every unindexed commit or nondefault branch was exhausted.

### Additional public competitor discovered and adjudicated

Global GitHub code search exposed Caleshu/math-conjectures, which was inspected at pinned commit **da5d2d528546b39d0b345d896d60adb1265279d9**.

1. ResearchNotes/ModularHyperplaneQueensNearThreshold.md, blob **2d5c3996510181159146ce01e8689ce2d17d50f6**, proves exact near-threshold maxima and some finite three-dimensional cases. Its first path commit is **de869d39d4e30da1994082ba7fe2fcac2fba5d1a**, **2026-11-30T13:43:20Z**. It has no all-n bounded-deficit theorem.
2. ResearchNotes/ModularHyperplaneQueensDigitBlocks.md, blob **ccb4056db510f76dd1f3ba96877e4fc67e6e7877**, treats exact full placements constrained to additive digit blocks and supplies a 33-point witness at n=49. This does not resolve the bounded-deficit target.
3. Conjectures/ClassifyingBoardSizesAdmit/README.md, blob **e96a8f154551ec6f07d496938c5e78702df83141**, continues to describe the exact classification and n=49 as open.
4. Both November 30 research reports 2026-11-30-run-317b5569.md and 2026-11-30-run-ab9ba5c7.md were inspected. Their assertions concern finite/model-specific obstructions, lifts, moments and exact-cover searches. No uniform n−K_d construction occurs.

These are real related earlier public results and should be acknowledged if their particular companion claims are pursued, but they are not prior resolutions of the target under review.

The global query for “hyperplane queens” with “bounded” returned eight files, all from this Caleshu work or an open-problem extraction in incrediblecrab/armchair-mathematics. The latter file results/arxiv-sweeps/extract/2611.14754v1.md was inspected and only restates the open full-placement problem. A broader global Nudelman/queens query returned 222 hits, with only the first 100 inspected; no exhaustive global-code-search claim is made.

### Older misleading title hit

Barr–Rao, *The n-queens problem in higher dimensions*, Elem. Math. 61 (2006), 133–137, was inspected from the publisher PDF:

https://ems.press/content/serial-article-files/45298

Despite loose “hyperplane” wording in its introduction, its formal movement rule is along signed-vector lines, on an ordinary bounded board, and its main problem is domination. Thus it does not prove the modular hyperplane bounded-deficit result. The formal attack rule and board boundaries, not just its title, were checked (turn408833626view1).

## 5. Scope for the signed B verdict

Subject to root's separate mathematical reconstruction, this review supports source/priority clearance for **one original: Nudelman's fixed-d hyperplane bounded-deficit conjecture as restated after Williams v3 Conjecture 2**.

Do not count the ordinary line theorem, the grid refinement, or the effective constant as additional source conjectures. This report gives no verdict on the separate full-placement disproof, signed-index theorem, density theorem, or other companion results.

When citing the web material in the root's final response, root must open the relevant URLs/refs itself before using child-acquired web citation IDs. The source-fidelity conclusion rests on inspected primary-paper text, with the hosting routes and unavailable official endpoints explicitly recorded above.
