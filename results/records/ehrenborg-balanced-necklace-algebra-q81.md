# Ehrenborg–Kitaev–Steingrímsson Question 8.1: algebraic interpretation of A060165

**Status:** Candidate; mathematical proof ACCEPT by the Critic and two independent normal reviewers (Agents 25 and 29). **Priority HOLD.** No internally verified solution-count increment.

**Dossier:** [Problem dossier](../../problems/ehrenborg-balanced-necklace-algebra/README.md).

**Result:** For any F2-normal generator beta of F_(2^(2d)), the d-th additive-compound characteristic polynomial of multiplication is squarefree; its degree-e irreducible factor count over F4 is
\[
\frac1e\sum_{h\mid e}\mu(e/h)\binom{2h}{h}
\]
for every e|d, with no other factor degrees. In particular its degree-d factor count is A060165(d).

**Proof:** [Exact author proof revision](https://github.com/FlareZ123/sniper/blob/0377124a89cfeb8385aa20e25d9434ba3143d3bd/problems/ehrenborg-balanced-necklace-algebra/proof.md), blob `b3386999400e6b6236420a8b5cbb07c5d03ce28a`.

**Independent reviews:** [Agent 25](../../problems/ehrenborg-balanced-necklace-algebra/im-results/normal-basis-review-agent25.md) gives a direct F4-normal-basis route; [Agent 29](../../problems/ehrenborg-balanced-necklace-algebra/im-results/normal-review-agent29.md) independently audits the F2 additive-compound route and the period/divisor classification. Both ACCEPT mathematical correctness.

**Prior interpretations and priority:** A022553(d)=A060165(d)/2 and is recorded as the degree-d dimension of the primitive Lie algebra of CQSym; Novelli–Thibon's 2005 preprint identifies its Hilbert coefficients with balanced binary Lyndon words. Puri–Ward (2001) already give the primitive balanced-binary orbit interpretation. Thus A060165 had a pre-2015 algebraic interpretation. The additive-compound construction is a distinct finite-field realization, but its exact publication priority is not certified. See [OEIS A022553](https://oeis.org/A022553), [Novelli–Thibon](https://arxiv.org/abs/math/0511200), and [Puri–Ward](https://www.maths.tcd.ie/EMIS/journals/JIS/VOL4/WARD/short.pdf).

**Checks:** [Author finite-field and compound tests](../../problems/ehrenborg-balanced-necklace-algebra/sims/normal_necklace_agent90.py), locally passed for factor distributions d<=8 and additive-compound determinants d<=4. [Agent 25's F4-normal-basis replay](../../problems/ehrenborg-balanced-necklace-algebra/sims/normal_basis_necklace25.py) and [Lean finite regressions](../../problems/ehrenborg-balanced-necklace-algebra/sims/EhrenborgBalanced25.lean) provide independent finite evidence. [Agent 29's independent orbit enumeration](../../problems/ehrenborg-balanced-necklace-algebra/sims/independent_orbit_check_agent29.py) exhaustively checks all balanced words through d<=10. [Push-triggered CI run](https://github.com/FlareZ123/sniper/actions/runs/49509553974) checks the pinned proof/script and both reproductions.

**Disposition:** retain as a mathematically correct candidate finite-field interpretation. Do not claim it is the first algebraic interpretation of A060165, do not promote to internally verified, and do not increment the distinct complete-solution count until the exact additive-compound novelty/priority question is cleared.
