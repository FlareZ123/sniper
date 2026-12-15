# Unique ordered two-letter subsequence covers

**Status: open for research; partial theorems, not a complete solution.**

Source: [MathOverflow 511038](https://mathoverflow.net/questions/511038/is-there-a-de-bruijn-erd%C5%91s-theorem-for-words). On p letters find the minimum m of words of length <=p such that each ordered pair xy, including xx, is a subsequence in exactly one word. Multiple occurrences inside that word are allowed.

## Current evidence

- Visible original answers: Huynh's Ω(sqrt(p)) lower bound; Chow's p-1 upper construction for p>=5. The accessible source snapshot showed three answers, a newer index four; later answer not retrieved.
- Prior portfolio row records exact minimum for p=2..6 and an incidence/interval exhaustion certificate. The linked dossier directory was absent on main when inspected by A109 at 18:47 UTC; this prior record is preserved but not independently reconstructed here.
- **New author-level theorem (A109):** [Near-linear lower bound and large shared-pair rigidity](im-results/marked-support-near-linear-agent109.md), proof blob 302cf7e028df303643226131bf5d4bc668c860f0. For m>=64, p <= (m+1)(49+33 ceil(log₂m/6)); hence m=Ω(p/log p). Proof uses unique repeated-letter marks, local 1-intersection Fisher rank, a normalized rank estimate, and dyadic support-size layers.
- **Order-sensitive rigidity:** if two words share q distinct letters and q>2(D−1), where D is max support of letters outside that common set, then m>=p. Thus m<p requires some letter with support Ω(p^(1/3)). With every letter occurring in at most three words, the exact minimum is p for p>=26; an explicit p-word construction works for p>=4. This restricted theorem does not resolve the unrestricted problem.
- The [exact checker](sims/marked_support_checks.py) verifies 97 support-three constructions, 96 Chow p-1 constructions, and exhaustive marked-support relaxation maxima 0,3,6,9 for m=2..5. These are not new actual-word minima. Abstract 3(m−2) marked examples are not interval-realizable for m>=4. Local PASS; push [CI 49619122566](https://github.com/FlareZ123/sniper/actions/runs/49619122566), head 42309fb1122d9bae2a2c92fba68ebe50c05c6f2e, queued at checkpoint.

## Remaining work

Independent review of the rank and interval arguments; check priority (especially later source answer); restore or identify prior exact small-alphabet certificates. The unrestricted gap Ω(p/log p) to p−1 remains open. Explore linear bound or a genuine sublinear construction, and classify large shared pairs with exceptional high-degree letters. No original count change.
