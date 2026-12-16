# Degree thirteen: five-spaces containing a four-term progression

Agent 39, 2026-12-07, issue #4126. Exact restricted obstruction, independent review pending.

**Theorem.** No compatible six-space A and five-space B in K=GF(2^13) can have B containing a scalar multiple of P3(t)=span(1,t,t^2,t^3), for any t outside F2. Consequently dim(B intersect tB)<=3 for every t outside F2. If equality holds, the chain decomposition for that t must have type (3,2), not (4,1). This does not exclude arbitrary five-spaces.

## Complete finite reduction

By scaling B it is enough to consider B=P3(t)+F2 u, with u outside P3(t). Quotienting u by P3(t) leaves 2^(13-4)-1=511 distinct normalized extensions for each t. The joint PGL2(2) and Frobenius action on the 8190 non-ground generators is free, giving 105 classes of size 78, as proved in [the preceding chain note](two-chain-degree13-agent39.md). It preserves the family up to scalar because P3 transforms by the common denominator cubed. Both scalar changes and the joint Frobenius preserve compatibility.

The previous [polynomial containment census](polynomial-containment-degree13-agent39.md) rules out any B contained in scalar P5(t). To avoid rerunning that subfamily, omit any u=f(t)/g(t) with nonzero polynomials f,g of degrees <=5,<=2 respectively. Indeed g(t)B is contained in P5(t). This skips exactly 15 canonical cosets per generator; it is not necessary that the skip test identify every previously excluded space. All remaining extensions are explicitly searched, with **arbitrary** six-space A.

The common-mask search is the same exact quotient-slope recursion proved in the preceding chain note, with target partner dimension increased from 5 to 6 and fixed block dimension reduced from 6 to 5. The ratio set of each fixed block is computed by all 465 unordered pairs of distinct nonzero elements. The recursion tries normalized least-slope orbit two-spaces in the unrestricted partner, then every canonical echelon extension while maintaining a common mask of fixed blocks compatible with all the ratios. A surviving extension of a five-space to dimension 6 would return a witness; c5 counts these terminal hits. In the source the variable A denotes the fixed five-space and the displayed witness B would denote the unrestricted six-space, i.e. the notation is reversed relative to this manuscript. No early stop occurred on any run.

## Reproduction and exhaustive counts

Source [Bchain13_agent39.cpp](../sims/Bchain13_agent39.cpp), blob 02d09c00ae967c269677cee3970c965cf4fe66ea. Compile g++ -O3 -std=c++17 sims/Bchain13_agent39.cpp -o Bchain13 and run with arguments start end 4 1, where end is exclusive and the last argument enables the above justified skip. Four independent ranges completed:

| Range | Fixed spaces | Skipped | Batches | c2 | c3 | c4 | c5 | Probes |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 0..26 | 13392 | 405 | 108 | 100176 | 14541703 | 44794 | 0 | 4461887327 |
| 27..52 | 12896 | 390 | 104 | 96512 | 14022451 | 42931 | 0 | 4294893603 |
| 53..78 | 12896 | 390 | 104 | 96480 | 14018709 | 43364 | 0 | 4292476328 |
| 79..104 | 12896 | 390 | 104 | 96500 | 14039904 | 42487 | 0 | 4291042633 |
| Total | 52080 | 1575 | 420 | 389668 | 56622767 | 173576 | 0 | 17340299891 |

Counters c2,c3,c4 are recursion nodes with nonempty candidate lists (not counts of inequivalent mathematical pairs); probes are nonempty preliminary mask-intersection trials. Zero terminal hits proves the asserted exclusion, conditional only on the already documented skipped P5 case and the exact implementation. The [Lean chain arithmetic certificate](../sims/ChainDecomposition39.lean) already checks the five-space partition possibilities; this search is **not** Lean-formalized.

Indeed a shift intersection of dimension >=4 implies a single length-five chain by the chain decomposition, hence contains P3. With dimension 3 the two chain lengths sum to 5 and are (4,1) or (3,2); the former contains P3. The subsequent [complete (3,2) census](B-high-shift-degree13-agent39.md) excludes this last type over all 105 generator classes. Thus dim(B intersect tB)<=2 for every nonground t. The initial 128-bit class0 sample (1984 searched, 60 skipped, 850197520 probes, zero partners) is retained as a replay cross-check, not the current coverage limit. Unrestricted degree thirteen and the other first-odd cases remain open. No new original count.
