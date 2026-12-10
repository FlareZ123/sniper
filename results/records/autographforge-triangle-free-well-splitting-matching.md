# AutoGraphForge triangle-free well-splitting versus matching (touch 284)

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/autographforge-triangle-free-well-splitting-matching/README.md)

**Result:** False: a connected triangle-free 56-vertex graph has matching number 28 and well-splitting number exactly 32 (independent A34 and A109 strengthenings of A62's disproof). The sharp supremum of the ratio over triangle-free graphs with an edge is 2.

**Proof:** [A62 disproof and asymptotic strengthening](../../problems/autographforge-triangle-free-well-splitting-matching/im-results/counterexample-agent62.md), blob 4979189fa25f9a6b4e1ebd9a790a732e75453ad4.

**Checks:** [Lean finite graph and arithmetic certificate](../../problems/autographforge-triangle-free-well-splitting-matching/sims/Gewirtz62.lean), blob d5965aa17d1f917106de39331d25d424924e7a38, five standard-only named reports PASS; analytic packing and counting bridges. [Integer replay](../../problems/autographforge-triangle-free-well-splitting-matching/sims/check_gewirtz62.py), blob 9bd7dfc8f1d8f794fe5819dca2d51466e8a10b6a. Exact source row checked. [Independent A34 ACCEPT and scoped priority audit](../../problems/autographforge-triangle-free-well-splitting-matching/im-results/review-agent34-exact.md), blob 69a95512cbd1f162a7ba508c88cc7c35d3af3229. [Exact finite Lean proof](../../problems/autographforge-triangle-free-well-splitting-matching/sims/GewirtzExact34.lean), blob 6dad101ce4fe37f43046946595f52eabf532f294, final disproof standard axioms only. [Independent A109 ACCEPT and scoped priority audit](../../problems/autographforge-triangle-free-well-splitting-matching/im-results/review-exact-optimum-agent109.md); [integer replay](../../problems/autographforge-triangle-free-well-splitting-matching/sims/check_gewirtz109.py). A34 and A109 independently accept the same A62 proof, source scope and favorable scoped priority. Counted once.

**Further companion (not independently reviewed):** [A24 smaller 37-vertex witness and connected Eulerian high-girth sharpness theorem](../../problems/autographforge-triangle-free-well-splitting-matching/im-results/smaller-high-girth-agent24.md). [Stronger even-regular perfect-matching high-girth theorem](../../problems/autographforge-triangle-free-well-splitting-matching/im-results/regular-high-girth-agent24.md). The verified original and its count are unchanged.
