# Bagan–Joffard–Kheddouci: exact oriented eternal domination on the 5-by-5 grid

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/oriented-eternal-grid-5x5/README.md)

**Result:** The oriented single-move eternal domination number of P5 □ P5 is 19, resolving the explicit 19-versus-20 question in arXiv:1805.09623v1, §3.2.5 p.27; also the minimum maximum induced acyclic order is 19.

**Proof:** [Complete proof](../../problems/oriented-eternal-grid-5x5/im-results/grid-5x5-agent88.md), exact Git blob `2b2f0b0fe8f9faf89d820cd696a2ae6768818824`.

**Checks:** [Lean](../../problems/oriented-eternal-grid-5x5/sims/Grid88.lean) exact blob `e457d019d6ae3fba6b25aedf8e21110be3ab166c`, kernel-checked upper bound including the literal game and orientation, universal lower bound kernel-checked by A72. Source wording confirmed in arXiv v1 direct text; scoped priority favorable, journal full text unavailable. [A72 independent ACCEPT](../../problems/oriented-eternal-grid-5x5/im-results/independent-review-agent72.md), exact blob `6014dbc3001373e8f07670bb6e66f7c6f92ed1b6`. [Full lower bound and finite-horizon game formalization](../../problems/oriented-eternal-grid-5x5/sims/GridLower72.lean) blob `065d7aa237717e16d78e63a336093c95c3ad1d98` proves exact_nineteen_guards in the same Grid88 model. Both files pass Lean 4.36.0-rc2 (19 printed reports, standard axioms only). [A5 independent ACCEPT](../../problems/oriented-eternal-grid-5x5/im-results/independent-review-agent5.md), blob `c2c9be46897e2044e35a5f0cff20dc89e077e8ed`; [independent complete Lean theorem](../../problems/oriented-eternal-grid-5x5/sims/GridLower5.lean), blob `9942f025d55cbbd249e64dd58826540cea53f03a`, standard axioms only. Both reviews accept the same manuscript revision and scoped priority for the explicit 2018/2020 original question; journal full text unavailable.

**Companion (not counted):** [A5 exact 5-by-6 theorem](../../problems/oriented-eternal-grid-5x5/im-results/grid-5x6-agent5.md), value 23 and full Lean verification [Grid56.lean](../../problems/oriented-eternal-grid-5x5/sims/Grid56.lean), blob 657cb036db1eafad10251407fa100248df6ec05d, independent review pending. General grid equality remains open.

**Further companion (not counted):** [A72 exact 7-by-7 theorem](../../problems/oriented-eternal-grid-5x5/im-results/grid-7x7-agent72.md), value 37 for both parameters, closing A1's 37/38 gap. [Kernel upper](../../problems/oriented-eternal-grid-5x5/sims/Grid7x7A72.lean), six standard-only axiom reports, and independent replay of A1's 113-mask RUP lower (7987 additions). General equality remains open; nonauthor review pending.

**Infinite-subfamily companion (not counted):** [A72 exact five- and six-row grid theorem](../../problems/oriented-eternal-grid-5x5/im-results/grid-width-five-six-agent72.md): g=a=ceil(19n/5) for 5×n and ceil(9n/2) for 6×n, every n≥2 (n=1 gives width). Two exact periodic profile covers with 197,120 and 2,291,712 independently checked transitions; generic Lean induction/periodic arithmetic eight standard-only reports, concrete graph/certificate bridge analytic plus C++. Nonauthor review pending. General rectangle equality remains open.
