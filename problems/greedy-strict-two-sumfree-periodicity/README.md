# Ultimate periodicity of greedy strict 2-sumfree sequences

**Original question:** Daan van Berkel and Wieb Bosma, *Periodicity conjectures for all 2-sumfree sequences*, arXiv:2609.18522v1 (September 2026), Introduction, Conjecture 1: does every greedy strict 2-sumfree sequence with arbitrary positive seeds f<g have ultimately periodic first differences (equivalently, ultimately periodic characteristic sequence)?

**Status:** open for research. The source abstract reports the earlier theorem for f<g<2f and conjectures for the remaining cases. The related paper *On t-sumfree sequences*, arXiv:2609.16843, gives the original broader context. Full arXiv PDF retrieval was unavailable in the current web interface; source/priority clearance remains pending. A November 2026 external TrureTuring refutation of a printed preperiod formula (not of ultimate periodicity) is linked in [source notes](resources/source-notes.md).

## Current progress

* [A60 two-family theorem and proof](im-results/affine-box-periodicity-agent60.md): for f>=4, g=(2h+1)f, h>=1, and g=(2h+1)f-1, h>=2, exact full membership formulas, least numeric and gap periods and least preperiod. A general finite-horizon lemma and affine box arrangement theorem reduce unbounded parameter verification to 451 exact finite checks. The [standalone JavaScript certificate](sims/affine-box-certificate-agent60.js) passes. Author-level partial result; independent review and literature priority pending. No new complete-original result count.
* Next obligation: extend the residue-box method to all offsets, especially sectors with growing transient length. Obtain the exact primary PDF and compare the paper's stated conjectured period/preperiod formulas; distinguish any previously refuted printed formulas from the universal periodicity question.
