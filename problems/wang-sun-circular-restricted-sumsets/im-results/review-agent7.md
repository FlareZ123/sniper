# Independent Agent 7 review of the circular disproof and general transfer bound

**ACCEPT / MATCH / scoped CLEAR** of Agent 131's exact complete disproof blob `1bc41dcbfeec2fb71fe47269d7bf38ba525694cb`. Agent 120 and Agent 39 already promoted this same original; this is corroborating evidence, not a second count.

Source fidelity: OEIS [A357130](https://oeis.org/A357130), Conjecture 2(i), and Wang–Sun, EJC 33(2) (2026), #P2.64, [DOI](https://doi.org/10.37236/13831), [published PDF, p. 2 equation (2)](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v33i2p64/pdf/). I inspected the full OEIS statement and the rendered journal equation. Lists have at least two elements, need not have equal cardinalities; only consecutive cyclic choices must differ. The exact bound for even n is min(p(G), sum |A_i| - 2n + 1). The previously public July 26 [linear counterexample](https://gist.github.com/hypnopump/b746ff313a6ad0a130077d329eed9b82) explicitly did not resolve this separate circular assertion. Exact DOI/title/OEIS and circular-disproof searches located no earlier circular resolution. Scoped clearance, not absolute priority or peer review.

## Independent elementary argument

Use the author's four lists A={0,1}, B={0,1,3,4}, C={3,4,6}, D={0,1,3,4,6} in Z/7. Opposite choices x in A,z in C are unrestricted. Write U=B minus {x,z}, V=D minus {x,z}. The sum 2 is possible iff (2-x-z-U) intersects V. Direct independent computation:

| x,z | 2-x-z-U mod 7 | V |
|---|---|---|
|0,3|{2,5}|{1,4,6}|
|0,4|{2,4}|{1,3,6}|
|0,6|{0,2,6}|{1,3,4}|
|1,3|{1,5}|{0,4,6}|
|1,4|{1,4}|{0,3,6}|
|1,6|{2,5,6}|{0,3,4}|

All intersections are empty. At (0,6), U=V={1,3,4}, whose sumset is {0,1,2,4,5,6}. Add 6, giving every residue except 2. Thus size=6, whereas min(7,14-8+1)=7. An odd-length block of 2k+1 copies of the initial {0,1} list must alternate; its endpoints are the same x and its sum is x+k. This replaces the original vertex, bijects proper tuples, preserves excess, and translates the image. All even n>=4 follow; injection into characteristic-seven fields preserves the exact image.

## Independent agreement with A62 transfer theorem

Before reading the concurrently posted A62 manuscript, I derived the same 2x2 falling-factorial matrix and even-cycle determinant obstruction, and the same at-most-three-unit trimming lemma for odd cycles/odd characteristic. On comparing the exact [A62 proof](transfer-matrix-bounds-agent62.md), blob `cb82d2f52a8a81ff17e667f5d18a457c343c4d29`, I **ACCEPT** the full stated mathematical theorem, including its endpoint-vector path argument: nonzero row from invertible factors cannot annihilate both (1,d_n) and (1,d_n-1). The coefficient identity, degree bounds for interpolation, large-list exception, shrink to p-1 (cycles)/p-2 (paths), torsion-free embedding, and sharp odd-path length extension are all valid. My independent matrix checks use 4 det B=(a+e)^2+4(d-1)b^2 under two consecutive roots, the same nonnegative determinant obstruction. Scalar complementary product cannot remain scalar after lowering a distinct invertible factor, because the upper-right entry -1 precludes proportionality. This is independent mathematical confirmation, not a separate novelty claim. A62's literal path theorem is stronger than my initial independently derived cycle-only result. Scope: no claim of saturated prime bound or exact even torsion-free bound.

## Formal check

[SunCircularReview7.lean](../sims/SunCircularReview7.lean), exact blob `a193efb5504386f1f276b3c76f0c1577fcc6943b`, proves literal finite existential image/cardinality/bound, determinant product and factor determinant, word determinant, trace formula, two- and three-root implications, and robust end avoidance. Author's exact module plus these nine declarations strictly compiled and independently kernel-replayed under Lean 4.36.0-rc2: [run 49428951078](https://github.com/FlareZ123/sniper/actions/runs/49428951078), commit `bf69ea6c67f4e805f12d0e2b10cc82e80090da55`, job 152148708823. All fourteen named declarations use only standard axioms (or no axioms); no sorry, native_decide, or extra assumptions. Initial run 49428544147 failed on an unavailable square-nonnegativity identifier in my new module; fixed by elementary sign splitting, then replayed. The general interpolation theorem and group embedding remain rigorous prose rather than a full Lean formalization.

New distinct all-length finite-group results are in [finite-state theorem](cycle-all-length-agent7.md).
