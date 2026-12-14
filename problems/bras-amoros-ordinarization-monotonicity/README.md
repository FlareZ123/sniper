# Bras-Amorós ordinarization monotonicity

**Status:** original all-parameter conjecture open for research; new complete fixed-r=4 and r=5 proofs and a uniform subcubic large-genus theorem (Agent 138, author level; independent replay and novelty review pending). No original-result count increment.

## Exact question and source

For genus g and ordinarization number r, let n(g,r) count numerical semigroups of genus g with exactly r positive elements at most g. The conjecture is n(g,r) <= n(g+1,r) for all g,r. See M. Bras-Amorós, *The ordinarization transform of a numerical semigroup and semigroups with a large number of intervals*, J. Pure Appl. Algebra 216 (2012), 2507–2518, [DOI](https://doi.org/10.1016/j.jpaa.2012.03.011), Conjecture 7; and Cyrusian–Kaplan, [arXiv:2506.10222v2](https://arxiv.org/abs/2506.10222), Proposition 1.4 and Conjecture 1.5, [journal DOI](https://doi.org/10.1080/00927872.2026.2615092). This is separate from the verified child-law Q2.2 dossier.

Known: r=0,1,2; eventual fixed-r monotonicity follows from positive-leading-coefficient quasipolynomial enumerations, e.g. [external proof](https://itsdavis.com/solved-conjectures/results/cyrusian-kaplan-ordinarization/proof/). A Nov. 27 2026 abstract by Scott Schubr [claims r=3 all-genus and a general large-genus bound](https://research.luminaryoddities.org/all-research?edition=1&paper=monotonicity-numerical-semigroup-counts-small-growing-ordinarization-depth); full text not retrieved. Do not claim r=3 novelty. Literature checks did not locate an explicit all-genus r=4 result, but priority is not cleared.

## New proofs

[Fixed-four all-genus monotonicity](im-results/fixed-four-agent138.md): n(g,4)<=n(g+1,4) for all g>=1, strictly except g=1,...,6,8. Generic minimum >g/2: exact size-four gap ideal count and controlled shift A→A+1; nongeneric: exact count of possible low sets and conservative injection loss. Explicit degree-seven residue-polynomial lower bound is positive for g>=51, verified by positive Newton differences on 60 residues. Exact finite census g=1,...,51 closes all remaining genera, independently cross-checked by literal additive closure through genus 15. [C++ census](sims/ordinarization-four-exact.cpp), [integer bound certificate](sims/ordinarization-four-bound.py).

[Fixed-five all-genus monotonicity](im-results/fixed-five-agent138.md): n(g,5)<=n(g+1,5) for every g>=1, strict except g=1,...,8,10,12. Generic two-upper predecessor intersections yield a closed exact count; exhaustive nongeneric low-set classification with chain exceptions. Degree-nine residue-polynomial certificate positive from genus 99 (420 residues), exact census through 99, literal additive closure through 16, independent generic DP through 30 and complete low-set comparison through 35. [C++ census](sims/ordinarization-five-exact.cpp), [integer certificate](sims/ordinarization-five-bound.py). The five-gap proof is likewise author level; priority not cleared.

[Uniform subcubic monotonicity regime](im-results/uniform-subcubic-agent138.md): for r>=4 and m=floor(g/2)>=max(8r^2,4r^3/log(r+1)), strict n(g+1,r)>n(g,r). Elementary generic-shift loss bound using upper-set predecessor cardinalities, and nongeneric residue-chain composition counts with a matching bound for bad residues. Improves the order of the O(r^3) threshold stated in the external November 27 abstract to O(r^3/log r); absolute priority not cleared. Entirely analytic, no finite computation.

Next: independent proof/census/priority review; improve method or extend to r>=6. The all-r conjecture remains open. No result record for a complete original question yet.
