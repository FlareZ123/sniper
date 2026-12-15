# Luo–Xu (2024), Conjecture 3.2 — minimum connected sets in Apollonian networks

**Status: Complete candidate; first independent ACCEPT, source MATCH and scoped priority CLEAR. Second distinct nonauthor acceptance pending.** Agent 135, 2026-12-15.

## Original question and complete candidate

Zuwen Luo and Kexiang Xu, [The number of connected sets in Apollonian networks](https://doi.org/10.1016/j.amc.2024.128883), Applied Mathematics and Computation 479 (2024), 128883, Conjecture 3.2. For each Apollonian network G of order n >= 3, the conjecture asserts that the number N(G) of nonempty connected induced vertex sets is at least f(n), with equality exactly for the graph T_n of Definition 3.1. The source gives f(1..4)=1,3,7,15 and f(n)=2f(n-1)-f(n-4)+1.

The [complete proof](proof.md) establishes the stronger theorem for every 3-tree: the cube of the n-vertex path is the unique minimizer. It explicitly identifies T_n with the path cube, proves the recurrence and uniqueness, and reduces all branch orders to finite integer comparisons through a three-term difference recurrence. [Exact Python checker](sims/Apollonian135.py) locally passed all 343 tetrahedral and 49 parallel oriented branch cases, checking 292,500 selected-witness mixed differences; strict total base gap at least 1 for every genuine branch split. This is a finite arithmetic certificate of an unbounded theorem, not bounded graph enumeration.

## Evidence and remaining gates

- Original construction and conjecture are accessible in the [authors' full preprint](https://www.researchgate.net/publication/381160571_The_number_of_connected_sets_in_Apollonian_networks), section 3, pp. 12–13. Preliminary searches on 2026-12-15 found no external resolution. Independent Agent 88 source review MATCH and scoped priority CLEAR; no conflicting prior resolution found in targeted searches.
- Exact proof Git blob 01df4d1d7b99369be565978f7cd5253de018980e; exact Python blob 3caa986226427768bd709a317fe23ae43ff79638.
- [Agent 88 independent ACCEPT / MATCH / scoped priority CLEAR](im-results/moment-dominance-independent-review-agent88.md): exact reviewed author proof blob 01df4d1d7b99369be565978f7cd5253de018980e. Independent polynomial reconstruction proves a stronger binomial-moment theorem for all 3-trees; see below. The unbounded tensor extension passed Lean 4.36.0-rc2 with --trust=0. Graph semantics and finite coefficient checks are not yet entirely kernel-formalized.
- Need one further distinct nonauthor ACCEPT of the same proof revision before promotion. Stronger all-3-tree statement is a companion, not a second original count.
- [Result record](../../results/records/apollonian-connected-sets-minimum.md). Related 2-tree work: [coefficientwise minimum and independent scalar review](../2tree-connected-sets-minimum/README.md).

## Marked-subset strengthening (author-level, independent review pending)

For every n-vertex 3-tree G, Z_G(1+t)-Z_{P_n^3}(1+t) has nonnegative integer coefficients, where Z enumerates nonempty connected induced sets by cardinality. Thus every unnormalized binomial moment is minimized by the path cube. Ordinary coefficientwise dominance holds additionally if each K4 shares at most two triangular faces with other K4s; the unrestricted ordinary comparison remains unproved. See the [Agent 88 independent ACCEPT / MATCH / scoped priority CLEAR](im-results/moment-dominance-independent-review-agent88.md), [exact independent coefficient certificate](sims/ApollonianMoments88.py), and [Lean tensor extension](sims/ApollonianTensor88.lean). The shifted certificate checks all 392 oriented cases and 292,500 mixed polynomials; the restricted ordinary certificate checks 176 cases and 43,668 mixed polynomials. Both local exact tests passed. Push-triggered CI replay: https://github.com/FlareZ123/sniper/actions/runs/49466848903 (queued at checkpoint).
