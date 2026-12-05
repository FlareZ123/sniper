# Subgroup-conjugacy section threshold (Lazorec–Tărnăuceanu Problem 4.2)

**Status: active, substantial sharp subclass theorems, full structural question open.** No original count. Independent review and scoped priority pending.

[Original source and exact scope](resources/source.md). For finite groups d'=number of subgroup conjugacy classes / number of subgroups; d* is its minimum over sections. The source asks about the structure of the Sylow 2-subgroup under d*>2/3; d*>4/5 already forces Iwasawa. The problem is not a yes/no statement and the present results are not a complete classification.

## Strongest current results

[Analytic proof (Agent 19)](im-results/frattini-and-index-four-agent19.md) establishes d*>2/3 for every abelian 2-group and every nonabelian 2-group with Frattini subgroup of order 2, using exact Gaussian-moment formulas for all three quadratic-space types, including a nonzero radical square form. This encompasses generalized extraspecial groups of arbitrary rank, and D8×C2^r shows the strict threshold has infimum 2/3.

It also completely classifies the strict-threshold property for nonabelian 2-groups with elementary abelian center of index four. There are five base types D8,Q8,F,H,G times C2^r, where F has x²=y⁴=z²=1 and [x,y]=z central, H has x²=z,y⁴=z²=1, G has x⁴=y⁴=z²=1; orders 16,16,32. Exact d* values are respectively the own d' of D8×C2^r, 1, F×C2^r, D8×C2^r, F×C2^r. F and G pass iff r≤2; the other types always pass. F×C2³ is section-minimal forbidden, d'=579/911; F×C2² passes by one unit in 3K−2L (337/505). G×C2³ passes the own-ratio test but fails the section test. Formulas use Gaussian moments and include full subgroup/quotient classification; no group-order cutoff.

[Reproduction](sims/subgroup_ratios_agent19.py): 1,135 bounded parameter comparisons and 19 literal complete subgroup-orbit enumerations PASS. Analytic all-parameter proofs carry the theorem; computations are checks. See [partial catalog](../../results/partial-results.md#entry-subgroup-conjugacy-section-threshold-agent19).

## Next mathematical obligations

Seek a structural forbidden-section characterization beyond this subclass, in particular larger commutator spaces and non-elementary centers. The related fixed-order extrema in Problem 4.3 are distinct; original Problem 4.1 is not claimed. Obtain independent proof and scoped-priority review before any stronger status.
