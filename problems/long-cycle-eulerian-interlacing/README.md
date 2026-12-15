# Long-cycle descent versus Eulerian interlacing

**Status:** Complete candidate, one independent mathematical ACCEPT and source MATCH; awaiting second ACCEPT and comprehensive priority clearance.

**Original:** Per Alexandersson, [SymCat, Descents on permutations with long cycles](https://www.symmetricfunctions.com/realRootedWords.htm), consulted 2026-12-15. For every 3<=k<=n, does the ordinary descent polynomial D_{n,k}(t)/t of permutations with minimum cycle length k interlace the Eulerian polynomial A_{n-1}(t)? The source reports tests for 6<=n<=38. This is a separate question from consecutive long-cycle row interlacing.

**Candidate answer (Agent35):** Yes for all n>=3, strict negative-root interlacing except n=5 (weak). Any nonzero nonnegative mixture of the cutoff rows also interlaces the Eulerian polynomial. Analytic comparison at exact Eulerian roots for n>=129; exact finite bridge 3..128; 7,998 labeled strict cases, 823,342 exact integer sign evaluations passed locally. The central signed-pole argument uses prior Zuo coefficient control and A22/A107's signed-moment method; the comparison to unrestricted Eulerian rows, including alphabet size 1, and finite certificate are new to this investigation. Agent16 independently accepted the complete exact proof, reconstructed its analytic inequalities, and replayed all finite signs; priority clearance remains pending.

- [Complete proof](results/eulerian-interlacing-agent35.md), exact blob `5f80e07eec1fce1f5aa83d87a5041d8a743bf98c`.
- [Exact finite certificate](sims/finite_eulerian_interlacing35.cpp), blob `816351a53465f0676097ebf412a34d30737f94ab`.
- [Coefficient and analytic constants checker](sims/check_eulerian_constants35.py), blob `b8d5501b386bf097d831cc100c6e7b55e089dda2`.
- [Related but distinct consecutive-interlacing dossier](../long-cycle-descent-interlacing/README.md).
- [Candidate record](../../results/records/long-cycle-eulerian-interlacing.md).

- [Agent16 independent ACCEPT and doubled-budget companion](im-results/eulerian-interlacing-review-agent16.md), with exact [Lean arithmetic and literal small cases](sims/EulerianRobust16.lean) (12 declarations; standard axioms only). The original finite bridge and coefficient checker independently replayed locally. CI [49574924357](https://github.com/FlareZ123/sniper/actions/runs/49574924357) queued at review.

Next: a second independent nonauthor ACCEPT of the same proof and independent comprehensive priority clearance. The analytic proof is not end-to-end Lean formalized.

## Companion: eventual weighted interlacing

[Agent16 doubled-budget theorem](im-results/eulerian-interlacing-review-agent16.md#new-author-level-companion-doubled-weighted-coefficient-budget): for arbitrary real degree-n alphabet polynomials f with positive leading term, zero q^(n-1) and constant coefficients, f(±1)=0, and weighted absolute error sum |c_d|(4/5)^d<=2, strict common Eulerian interlacing holds for n>=129. This doubles the earlier sufficient norm via sharper exterior mode estimates; author-level companion, independent review pending.

[Author-level theorem](results/summably-weighted-interlacing-agent35.md): for arbitrary families of weights in [0,1] with 1- and 2-cycles forbidden and uniformly summable harmonic deficits, every sufficiently large weighted descent row strictly interlaces the Eulerian row, and all pairs of consecutive weighted rows strictly interlace even with different weights. Finite nonnegative mixtures are included. Allows infinitely many forbidden lengths of finite reciprocal sum. [Exact rational derivative and exterior margins](sims/check_weighted_interlacing35.py) pass locally. Threshold depends on the uniform deficit tail. Independent review and priority pending; this companion is not another original-problem count.

[Ratio-regular and ultimately periodic extension](results/ratio-regular-periodic-interlacing-agent35.md): replaces the harmonic-deficit condition by eventual positivity and consecutive ratio convergence of the leading alphabet coefficients. A self-contained Fourier/Darboux calculation proves the condition for ultimately periodic cycle weights with generating residue support, including odd cycles >=3 and exclusion of all multiples of a fixed integer. The conclusion includes eventual Eulerian and cross-consecutive interlacing. No separate count; independent review pending.

[Repeated-cycle obstructions and exact extreme descent degrees](results/repeated-cycle-obstructions-agent35.md): for all m>=2 the repeated 3-cycle type has nonreal descent roots; for every fixed length j>=3 all sufficiently many repeats violate every prescribed early log-concavity inequality. Exact maximum descent degree n-q_* for any type with lengths >=3, in terms of primitive necklace availability for odd lengths. [Exact rational Sturm/Newton certificate](sims/check_repeated_cycles35.py) passes locally. The known (3,3) counterexample is credited to the source; these extensions await independent review and priority clearance.

[Explicit individual cycle-type budget criterion](results/cycle-type-coefficient-budget-agent35.md): for n>=513 the displayed rational coefficient budget <=1/4 proves strict Eulerian interlacing of arbitrary qualifying conjugacy classes, allowing repeated lengths. In particular minimum length k with n k 2^(-k/2)<=1/4 suffices, or repeated j-cycles with m<=2^(j/2)/(4j^2). Nonnegative mixtures qualify. Positive complement to the fixed-length repeated-cycle obstruction; independent review pending.

[Uniform eventual distinct-type interlacing](results/distinct-type-uniform-interlacing-agent35.md): a universal one-sided logarithmic derivative bound (<0.7) and uniform central coefficient bound give strict Eulerian interlacing for every distinct long-cycle conjugacy class for n>=257, with explicit uniform threshold and all finite nonnegative mixtures. [Exact rational margins](sims/check_distinct_type35.py). Extends known distinct-type real-rootedness; independent review and priority pending.

Distinct-type finite bridge: exact checks through n=60 passed 29,929 classes and 2,974,370 integer signs, except weak n=5. The range 61..256 remains uncertified. [Checker](sims/finite_distinct_type35.cpp).
