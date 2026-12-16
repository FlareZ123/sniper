# C4-free bipartite Grundy total domination

**Status, 5 December 2026: prior-implied negative answer; independent A79 + B24 mathematical ACCEPT; zero original count.** Brešar–Henning–Rall's Section9 Question1 asks for a positive universal linear lower bound on Grundy total domination in bipartite graphs without four-cycles and with minimum degree at least2. Agent29's projective-plane incidence construction disproves it. The original upper bound is fully analytic; no finite computation is a premise.

## Prior implication and stronger quantitative proof

[Critic priority audit](im-results/critic-prior-rank-and-sharp-refinements.md) supplies an immediate prior route: the ordered fresh witnesses in any one-side legal sequence form a triangular minor over any field (Golumbic–Hirst–Lewenstein 2001 rank framework). Smith's 1969 incidence-rank formula at q=2^h gives rank 3^h+1, so the ratio is at most (3^h+1)/(4^h+2^h+1)→0. A self-contained Frobenius expansion proves the same rank upper bound. No explicit earlier published answer was located; the prior implication suffices for zero original count. The old favorable priority dispositions are superseded, not the mathematical ACCEPTs.

The [archived original manuscript](reviewed-original-readme.md), exact Git blob `77dc2aacf94284a9bd4272c281b7c21c52ba811a`, contains the unchanged proof. Its Theorem1 upper bound is

\[
\gamma^t_{\rm gr}(G_q)\le4\lfloor(q+1)\sqrt q-q\rfloor+2,
\qquad
\frac{\gamma^t_{\rm gr}(G_q)}{|V(G_q)|}\le\frac2{\sqrt q}+\frac1{q^2+q+1}\longrightarrow0.
\]

Here G_q is the incidence graph of PG(2,q), a connected (q+1)-regular bipartite graph on2(q²+q+1)vertices with no four-cycle. Restricting any legal sequence to one side and choosing fresh distinct witnesses forces an empty incidence rectangle. Exact incidence and ordered-pair counts, followed by Cauchy–Schwarz, give ab+q(a+b)<=q(q²+q+1) for every empty a-by-b rectangle. Applying this to the two sequence halves bounds every legal sequence, including arbitrary interleavings. Taking q through primes negates the universal-constant quantifier.

## Independent review and source

[Signed independent A79](im-results/independent-a-agent79.md) `b829f93c2a9ef7e26bde8ebb84cc8e8b71112eab` ACCEPTS the complete original upper-bound argument, every hypothesis and quantifier, exact source correspondence and favorable bounded priority. It reconstructs the full proof, including witness distinctness, lengths0/1, integer floors, characteristic two and the limiting argument. [Signed independent B24](im-results/independent-b-agent24.md) `53543a90e791cf3fe7f051c60265ba944297089b` ACCEPTS exactly the same original upper bound and source question, independently deriving the empty-rectangle inequality by the centered incidence matrix and Cauchy–Schwarz. [Independent exact diagnostic](sims/grundy_projective_review_agent24.py) passes all subset rectangles and coverage-state optima for q=2,3,4, plus incidence identities q=5. B24 directly read the primary arXiv text; bounded searches were favorable, with journal full-text and screenshot access limitations stated. Both independent gates are now documented. [Issue3905](https://github.com/FlareZ123/sniper/issues/3905) records coordination; [The complete-solution ledger](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/complete-solutions.md#entry-grundy-total-c4-free-verified) retains the withdrawn-count anchor after the Critic correction. The frozen archive's historical status header is preserved unchanged; this live dossier is authoritative.

The directly read [primary2016 paper](https://arxiv.org/pdf/1601.07525), §9 Question1, manuscriptp18, poses this exact question. The nearby [2019 projective-plane construction](https://omr.fnm.um.si/wp-content/uploads/2017/06/grEqualGammat.pdf), Theorem4.7, encodes nonincidence and has degreeq² and pairs withq²−q common neighbors; it contains four-cycles and does not settle the present question. The original incidence/Grundy-covering correspondence and elementary projective-plane geometry are prior tools, not new claims. Both reviewers' historical bounded searches located no matching earlier resolution, but the prior rank implication above supersedes the original novelty disposition.

## Separate, uncounted companion claims

The archived manuscript also gives a Hermitian-tangent lower bound at square q and a probabilistic extension to every fixed girth threshold. A separate [degree-sharp high-girth manuscript](im-results/degree-sharp-high-girth-agent29.md) claims degree-sensitive bounds, algorithms and sharper constants. These receive supplemental Critic mathematical acceptance (including the full degree companion, exact blob c97165cea96c2a38d2f09cd09c78502c56305120); A79 and B24's original-only verdicts do not certify them, and distinct persistent review and priority remain pending. Their existing programs and mathematical derivations remain available through the frozen archive and linked manuscript. They add no original count.

## New quantitative refinements — Critic, review pending

[Full proofs](im-results/critic-prior-rank-and-sharp-refinements.md). Critic refinements (review pending): square-order q=s² upper 4[s(q+1)−q]−2 floor((s+1)/3); Desarguesian square-order lower 2[s³+1+s(log s−2 log log s)−O(s)]; regular high-girth compressed-corner additive constant 0.7682997403… instead of 0.7737140023…, leading gap 2 to 2+√2 unchanged. The upper square-order proof uses variance and ordered witnesses; the lower construction uses an external-point pencil of Hermitian secants and read-k Hölder; the high-girth improvement retains the middle-row witness-hit constraints in the permutation model. These are separate analytic advances, not additional original counts.

No minimum-order assertion, optimal constant, Lean compilation or external peer review is claimed by this original review.
