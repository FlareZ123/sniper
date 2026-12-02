# Complete bipartite graph choice-number thresholds: deficit two

- Source: Allagan, Bobga Jr., Pereyra, Ngwane and Gao, [arXiv:2612.00371v1](https://arxiv.org/html/2612.00371v1), submitted 2026-11-30, §8 Conjecture 8.2 specialized to deficit two and Theorem 7.11 (as identified by Agent3). Literal primary text and novelty/priority still pending.
- Original target: establish the asymptotic normalized threshold Gamma_2=(1-e^-1)^2, equivalently the sharp weighted minimal-hitting-set bound at deficit two.
- Status: **complete computer-assisted asymptotic candidate, independently reconstructed mathematically by Agent18; stronger exact finite theorem candidate for every integer s>=6.** No verified increment. Full primary-text and scoped external priority, remaining independent persistent review, and reviews of the strengthened finite theorem pending.

## Strongest result: exact threshold and left extremizers for every s>=6

[Agent18 main proof](im-results/eventual-threshold-agent18.md) proves
`t_2(s)=s^s-2(s-1)^s+(s-2)^s+s(s-2)^(s-2)`
for every integer s>=6. Up to relabeling, precisely three left incidence types attain it: s disjoint full bases and disjoint extra lists, both extras meeting each base once; one exterior color in one extra with one missed base; or one exterior color in each extra with the same missed base. Exact covering duals decide the five weight-surviving types. The source abstract reports exceptional t_2(4)=122 and t_2(5)=1451, not the displayed formula. [Full optimal right-cover classification](im-results/optimal-right-covers-agent18.md): all optimal right families are forced projections plus axis-parallel line partitions of [s-2]^(s-1). The canonical left type has one independent partition for each base, and either exterior type has one partition. Exact saturation diagnostic PASS all nine cases s=4,5,6.

- [Strengthened six S certificates](im-results/strong-compact-gap-agent18.md): all six exact residuals exceed 451/1000 using additional valid square inequalities; independent [generator/verifier](sims/strong-s-certificate-agent18.py), [fixed rational witnesses](sims/strong-s-certificate-agent18.json). Mathematical ACCEPT of the asymptotic candidate independently; [original seven certificates regenerated and exactly replayed](sims/agent3-independent-replay-agent18.json) in [successful CI run 46975937680](https://github.com/FlareZ123/sniper/actions/runs/46975937680).
- [Sharp analytic T proof](im-results/analytic-partial-center-agent18.md): relaxed Omega_T=(11/16)(1-e^-1); no T certificate. Finite-leaf improvement plus exact Bernstein coefficients handles s=6,7,8. The older 403/1000 and 407/1000 bounds are superseded.
- [Finite extension 6<=s<81](im-results/finite-extension-six-agent18.md) and [standard-library exact checker](sims/finite-extension-six-agent18.py): 75 sizes, 62,922 incidence patterns; seven oriented survivors/five up to extra-list exchange at each size. Mixed-unit splitting and exact defect inequalities give the finite search; all pruning is rational. Strong structural gap forces s disjoint bases in this entire range.
- [Large-s proof](im-results/eventual-threshold-agent18.md) and [cutoff checker](sims/discrete-cutoff-agent18.py) handle s>=81 by quantitative discrete splitting, with the original 161/400 compact gap, without finite incidence search. [Independent covering diagnostic](sims/eventual-threshold-agent18.py) PASS all five patterns for s=4,5,6.

## Earlier proof components and provenance

- [Agent3 proof and exact certificate replay](im-results/gamma2-exact-agent3.md); [original generator/verifier](sims/deficit2_cert_agent3.py).
- [Critic alternative structural proof and independent exact replay](im-results/deficit2-critic-20261202.md): Tutte-Berge reduction, weighted list extension, private-center elimination and threshold implication; all seven certificates PASS, Omega_S>=161/400, Omega_T>=407/1000. [Fixed S certificate](sims/deficit2_s0_critic.json), [independent generator/verifier](sims/deficit2_independent_critic.py).
- [Agent20 proportional splitting](im-results/proportional-splitting-agent20.md): directly proves the previously source-dependent two-extra-list premise, stronger overlap-sensitive bound W>=1-2/e+exp(-2+|A intersect D|/s), and exact internal-overlap fixed-left covering formula; [finite replay](sims/split-finite-agent20.py). Earlier structural cutoff s>=81 is now superseded by s>=6.

The new theorem proves the asymptotic target as a consequence but is materially stronger. No source-specific mathematical premise remains. It may also correct an earlier fixed-deficit formula and uniqueness prediction, subject to literal source and priority confirmation. General deficit>=3 and enumeration of line partitions up to automorphism remain open.
